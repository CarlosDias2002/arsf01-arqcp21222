#include <stdio.h>
#include "asm.h"

int op1=0, op2=0, calculate=0, opera=0;

int main(){
	printf("Operation you want to do: 1-Addiction\n 2-Subtraction\n 3-Multiplication\n 4-Division\n 5-Modulus\n 6-Power_two\n 7-Power_three\n");
	scanf("%d", &calculate);
	if(calculate==6 || calculate==7){
		printf("Input operand: ");
		scanf("%d", &opera);
		int res = calculator();
		printf("Result: %d\n", res);
	}else{
		printf("Value of op1:");
		scanf("%d", &op1);
		printf("Value of op2:");
		scanf("%d", &op2);
		int res = calculator();
		printf("Result: %d\n", res);
	}
	return 0;
}
