#include <stdio.h>
#include "asm.h"

int main(void){
	int b = 3;
	printf("%d", calc(1, &b, 3));
	return 0;
}
