#include<limits.h>
int main(void)
{
  int a=4000000000;
  unsigned int b=4000000000;
  printf("a=%d, b=%u\n", a, b);
  printf("a=%d, b=%u\n", INT_MAX, UNIT_MAX);
  return 0;
}
/*x= a%INT_MAX*/
/*a=x, b=4000000000
a=2^31 -1, b=2^32 -1*/
