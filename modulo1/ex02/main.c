#include <stdio.h>
#include "function.h"

int main(){
	int vec1[5] = {1,2,3,4,5};
	int vec2[5] = {5,4,3,2,1};
	int *ptr1 = vec1, *ptr2 = vec2;
	copy_vec(ptr1, ptr2, 2);
	int i;
	for(i = 0; i < 5; i++){
		printf("%d\n", vec2[i]);
	}
	return 0;
}
