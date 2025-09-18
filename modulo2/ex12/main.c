#include <stdio.h>
#include "asm.h"


int A=6, B=3;
void test_values(){
	printf("A = %d, B = %d\n", A, B);
	char res = isMultiple();
	if (res == 1)
	{
		printf("A is a multiple of B\n\n");
	} else {
		printf("A is not a multiple of B\n\n");
	}
}

int main(void) {
	
	test_values();
	A = 2000000000;
	B = 900000000;
	test_values();
		
	return 0;
}
