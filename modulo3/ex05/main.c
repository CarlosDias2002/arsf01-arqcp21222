#include <stdio.h>
#include "vec_avg.h"
#include "vec_sum.h"

int *ptrvec;
short num;

int main(){
	int vec[]={1,2,3,4,5};
	ptrvec=vec;
	num = sizeof(vec)/sizeof(vec[0]);
	int sum = vec_sum();
	int avg = vec_avg();
	printf("Sum: %d \n", sum);
	printf("Average: %d \n", avg);
	return 0;
}
