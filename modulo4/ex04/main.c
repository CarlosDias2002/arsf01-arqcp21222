#include <stdio.h>
#include "asm.h"

int main(void){
	int num = 0;
	int result = sum_smaller(2, 3, &num);
	printf("%d", result);
	return 0;
}
