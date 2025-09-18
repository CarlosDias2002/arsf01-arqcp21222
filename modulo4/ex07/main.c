#include <stdio.h>
#include "asm.h"

int main(void){
	short vec[] ={1,2,3,4,5,6};
	int result = count_even(vec, 6);
	printf("%d", result);
	return 0;
}
