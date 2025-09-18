#include <stdio.h>
#include "asm.h"

char byte1=1, byte2=1;

int main(void) {

	printf("Byte1: %d - %x\n", byte1, byte1 );
	printf("Byte2: %d - %x\n", byte2, byte2 );
	short res = concatBytes();
	printf("Final Value: %d - %x\n", res, res);
	return 0;
}
