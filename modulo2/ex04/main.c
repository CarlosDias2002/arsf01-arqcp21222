#include <stdio.h>
#include "asm.h"

int op1=0, op2=0;
	int main(void) {
	printf("Valor op1:");
	scanf("%d",&op1);
	printf("Valor op2:");
	scanf("%d",&op2);
	op3 = 3;
	op4 = 3;
	long res = sum_v3();
	printf("sum = %ld:0x%lx\n", res,res);
	return 0;
}
