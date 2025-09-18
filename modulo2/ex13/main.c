#include <stdio.h>
#include "asm.h"

int base=0, height=0;

int main(){
	printf("Value of base:");
	scanf("%d", &base);
	printf("Value of height:");
	scanf("%d", &height);
	int res = getArea();
	printf("Area of triangle %d\n", res);
	return 0;
}
