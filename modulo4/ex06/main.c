#include <stdio.h>
#include "asm.h"

int main(void){
	char a1[] = "Hello";
	char a2[] = "Hello";
	printf("%d", test_equal(a1, a2));
	return 0;
}
