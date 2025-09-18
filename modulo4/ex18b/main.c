#include <stdio.h>
#include "asm.h"

int main(void){
	int num = -1;
	changes(&num);
	printf("%d\n", num);
	return 0;
}
