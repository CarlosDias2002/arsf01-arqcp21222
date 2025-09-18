#include <stdio.h>
#include "asm.h"


int op1=4, op2=5;
int main(void) {
	printf("op1 = %d, op2 = %d\n", op1, op2);
	long res = sum2ints();
	printf("op1 + op2 = %ld\n", res); 
	return 0;
}
