#include <stdio.h>
#include "asm.h"


int i = 6;

int main(void) {
	
	int result = function();
	printf("For i = %d the result is = %d \n", i, result);
		
	return 0;
}
