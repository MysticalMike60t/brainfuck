s/[^][<>+.,-]//g
y/><+-.,[]/RLIDOGBE/
s/R/++p;/g
s/L/--p;/g
s/I/++*p;/g
s/D/--*p;/g
s/O/putchar(*p);/g
s/G/*p=getchar();/g
s/B/while(*p){/g
s/E/}/g
1i\
#include <stdio.h>\
static unsigned char tape[30000], *p = tape;\
int main(void) {
$a\
return 0; }
