#include <stdio.h>
#include "asm.h"

short array[] = {-1,-1,-1,-3};
short* ptrvec = array;
int num = 4;
short x = -3;

int main(void) {
	short* address = vec_search();
	
	printf("The result is %hn \n",address);
	
	
	return 0;
}
