#include <stdio.h>
#include "asm.h"

char A=0;
short B=0;
int C=0, D=0;

int main(){
	printf("Valor A:");
	scanf("%hhd",&A);
	printf("Valor B:");
	scanf("%hd",&B);
	printf("Valor C:");
	scanf("%d",&C);
	printf("Valor D:");
	scanf("%d",&D);
	long res = sum_and_subtract();
	printf("C+A-D+B with 64 bits is %ld\n",res);
	return 0;
}
