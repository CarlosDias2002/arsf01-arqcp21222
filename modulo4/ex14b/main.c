#include <stdio.h>
#include "asm.h"

int main(void){
	int num = 3;
	int result = activate_bit(&num, 4);
	printf("%d\n", result);
	printf("%d\n", num);
	return 0;
}
