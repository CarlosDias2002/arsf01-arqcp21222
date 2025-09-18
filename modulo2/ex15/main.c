#include <stdio.h>
#include "asm.h"

int A=0, B=0, C=0, D=0;

int main(){
	printf("Value of A:");
	scanf("%d", &A);
	printf("Value of B:");
	scanf("%d", &B);
	printf("Value of C:");
	scanf("%d", &C);
	printf("Value of D:");
	scanf("%d", &D);
	int res = compute();
	printf(" ((A * B) + C) / D = %d\n", res);
	return 0;
}
