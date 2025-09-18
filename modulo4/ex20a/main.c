#include <stdio.h>
#include "asm.h"

int main(void){
	char num[] = {3,5,6,7,8,0};
	int result = sum_multiples_x(num, 4);
	printf("%d\n", result);
	return 0;
}
