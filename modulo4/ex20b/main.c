#include <stdio.h>
#include "asm.h"

int main(void){
	char num[] = {3,5,11,12,7,4,0};
	int result = sum_multiples_x(num, 0xf0301);
	printf("%d\n", result);
	return 0;
}

