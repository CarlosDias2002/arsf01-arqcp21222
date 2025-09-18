#include <stdio.h>
#include "swap.h"

int main(){
	int vec1[4] = {1,2,3,4};
	int vec2[4] = {9,8,7,6};
	int *ptr1 = vec1;
	int *ptr2 = vec2;
	swap(ptr1,ptr2,4);
	for(int i=0; i<4; i++){
		printf("Valor trocado de vec1: %d\n Valor trocado de vec2: %d\n", *(ptr1+i), *(ptr2+i));
	}
	return 0;
}
