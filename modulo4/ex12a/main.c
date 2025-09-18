#include <stdio.h>
#include "asm.h"

int main(void){
	int result = count_bits_zero(16);
	printf("%d", result);
	return 0;
}
