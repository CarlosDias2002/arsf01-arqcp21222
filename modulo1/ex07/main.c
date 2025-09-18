#include <stdio.h>
#include "array_sort1.h"

int main(){
	int vec[] = {8,9,2,3};
	int *ptr = vec;
	array_sort1(ptr,4);
	for(int i=0; i<4; i++){
		printf("%d\n", *(ptr+i));
	}
	return 0;
}
