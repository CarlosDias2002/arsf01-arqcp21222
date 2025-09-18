#include <stdio.h>
#include "asm.h"

int array[] = {-1,255,-1};
int* ptrvec = array;
int num = 3;

int main(void) {
	int result =sum_first_byte();
	printf("The result is %d \n",result);
	return 0;
}
