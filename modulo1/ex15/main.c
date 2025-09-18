#include <stdio.h>
#include "populate.h"
#include "check.h"
#include "inc_nsets.h"

int main(){
	int size = 100;
	int vec[100];
	int *ptr = vec;
	populate(ptr,size,20);
	for(int i=0; i<size-2; i++){
		if(check(*(ptr+i),*(ptr+i+1),*(ptr+i+2)) == 1){
			inc_nsets();
		}
	}
	printf("Number of consecutive sets: %d\n", consecutive);
	return 0;
}
