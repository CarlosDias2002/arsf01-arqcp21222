#include <stdio.h>
#include "function.h"

int main(){
	
	int vec[5] = {31, 4, -56, -78, 100};
	int *ptr = vec;
	array_sort2(ptr, 5);
	printf("the sorted array is vec = {%d ,%d ,%d ,%d ,%d}\n",vec[0],vec[1],vec[2],vec[3],vec[4]);
	return 0;
}
