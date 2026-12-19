#!/bin/bash

if [[ $EUID -ne 0 ]]; then
    echo "Error: Must be run as root"
    exit 1
fi

if ! command -v lastlog2 >/dev/null 2>&1; then
    echo "Error: lastlog2 is not installed"
    exit 1
fi

count=0
current_time=$(date +%s)
limit=$((30 * 24 * 60 * 60))

while IFS=: read -r user pass uid gid info home shell
do
    if (( uid < 1000 || uid >= 60000 )); then
        continue
    fi

    if [[ "$user" == "${SUDO_USER:-root}" ]]; then
        continue
    fi

    case "$shell" in
        */nologin|*/false)
            continue
            ;;
    esac

    status=$(passwd -S "$user" | awk '{print $2}')

    if [[ "$status" != "P" ]]; then
        continue
    fi

    if ! login_info=$(LC_ALL=C lastlog2 -u "$user"); then
        echo "Error: Cannot check login for $user"
        exit 1
    fi

    login_date=$(printf '%s\n' "$login_info" |
        grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' |
        head -n 1)

    if [[ -z "$login_date" ]]; then
        continue
    fi

    login_time=$(date -d "$login_date" +%s) ||
        continue

    inactive=$((current_time - login_time))

    if (( inactive > limit )); then
        if usermod -L "$user"; then
            echo "Account locked: $user"
            count=$((count + 1))
        else
            echo "Error: Cannot lock $user"
            exit 1
        fi
    fi

done < /etc/passwd

if (( count == 0 )); then
    echo "No accounts to lock"
fi
