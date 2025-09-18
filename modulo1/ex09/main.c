#include <stdio.h>
#include "sort_without_reps.h"

int main(){
	int vec[]={1,8,2,2,2,5,1,6,8,3};
	int copy[10];
	int *ptr1 = vec;
	int *ptr2 = copy;
	int placed = sort_without_reps(ptr1, 10, ptr2);
	printf("%d\n", placed);
	for(int i=0; i<placed; i++){
		printf("%d\n", *(ptr2+i));
	}
	return 0;
}
