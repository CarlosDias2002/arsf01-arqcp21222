#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int result = mixed_sum(0xffff0000, 0xffff, 16);
	printf("%d\n", result);
	return 0;
}

