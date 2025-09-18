#include <stdio.h>
#include "asm.h"



int main(void) {
	s1=1;
	s2=1;
	printf("S1: %d - %x\n", s1, s1 );
	printf("S2: %d - %x\n", s2, s2 );
	short res = crossSumBytes();
	printf("Final Value: %d - %x\n", res, res);
	return 0;
}
