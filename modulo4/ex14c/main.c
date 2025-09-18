#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int num = 3;
	activate_2bits(&num, 4);
	printf("%d\n", num);
	return 0;
}
