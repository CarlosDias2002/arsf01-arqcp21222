#include <stdio.h>
#include "asm.h"

int array[] = {10,0,1};
int* ptrvec = array;
int num = 3;
int main(void) {
	array_sort();
	for(int i = 0; i < num; i++){
	printf("%d ",array[i]);
	}
	return 0;
}
