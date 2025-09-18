#include <stdio.h>
#include "zero_count.h"

char *ptr1;

int main(void){
	char str[] = "10010";
	ptr1 = str;
	int res = zero_count();
	printf("Number of 0 on string: %d\n", res);
	return 0;
}
