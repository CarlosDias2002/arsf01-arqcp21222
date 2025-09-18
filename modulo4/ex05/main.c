#include <stdio.h>
#include "asm.h"

int main(void){
	int num = 0;
	int result = inc_and_square(&num, 5);
	printf("%d", result);
	return 0;
}
