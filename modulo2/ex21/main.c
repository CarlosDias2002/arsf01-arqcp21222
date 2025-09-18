#include <stdio.h>
#include "asm.h"

int code=0, currentSalary=0;

int main(){
	printf("Code:");
	scanf("%d",&code);
	printf("Current Salary:");
	scanf("%d",&currentSalary);
	int res = new_salary();
	printf("New Salary %d\n",res);
	return 0;
}
