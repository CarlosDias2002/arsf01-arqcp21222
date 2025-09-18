#include <stdio.h>
#include "sum_even.h"

int main(){
	int vec[4] = {1,2,3,4};
	int *ptr = vec;
	sum_even(ptr,4);
	printf("%d\n", sum);
	return 0;
}
