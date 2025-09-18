#include <stdio.h>
#include "asm.h"

int op1=0, op2=0;

int main(){
	printf("Valor op1:");
	scanf("%d",&op1);
	printf("Valor op2:");
	scanf("%d",&op2);
	char res = test_flags();
	printf("If 1, then activates either carry flag or overflow flag: %d\n", res);
	return 0;
}
