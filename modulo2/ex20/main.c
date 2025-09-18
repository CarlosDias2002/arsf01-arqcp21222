#include <stdio.h>
#include "asm.h"

int num = 6;

void check(char check){
	printf("The value %d is ", num);
	if (check == 1)
	{
		printf("a negative and even number\n");
	} else if(check == 2)
	{
		printf("a negative and odd number\n");
	} else if(check == 3)
	{
		printf("a positive and even number\n");
	} else {
		printf("a positive and odd number\n");
	}
}

int main(void) {
	char value = check_num();
	check(value);
	num = 5;
	value = check_num();
	check(value);
	num = -6;
	value = check_num();
	check(value);
	num = -5;
	value = check_num();
	check(value);
}
