#include <stdio.h>
#include "asm.h"


long num = 4;

int main(void) {
	
	long result  = steps();
	printf("When num = %ld the result is = %ld\n",num, result);
		
	return 0;
}
