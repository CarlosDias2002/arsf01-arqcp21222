#include <stdio.h>
#include "where_is.h"

int main(){
	char str[] = "arara";
	char c = 'a';
	int vec[99];
	char *ptr1 = str;
	int *ptr2 = vec;
	int timesFound = where_is(ptr1,c,ptr2);
	printf("Times Found: %d\n", timesFound);
	for(int i=0; i<timesFound; i++){
			printf("On index: %d\n", *(ptr2+i));
	}
	return 0;
}
