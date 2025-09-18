#include <stdio.h>
#include "vec_add_one.h"

long *ptrvec;
int num = 5;

int main(void){
	long vec[]={1,2,3,4,5};
	ptrvec=vec;
	vec_add_one();
	for(int i=0; i<num; i++){
		printf("New value: %ld \n", *(ptrvec+i));
	}
	return 0;
}
