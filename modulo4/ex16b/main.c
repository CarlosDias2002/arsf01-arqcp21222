#include <stdio.h>
#include "asm.h"

int main(void){
	int result = join_bits(0xffff0000, 0xffff, 16);
	printf("%d\n", result);
	return 0;
}

