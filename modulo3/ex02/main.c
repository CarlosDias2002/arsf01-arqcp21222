#include <stdio.h>
#include "str_copy_porto.h"

char *ptr1;
char *ptr2;

int main(void){
	char str[] = "vvbvbvbvvvb bv";
	char str2[100];
	ptr1=str;
	ptr2=str2;
	str_copy_porto();
	printf("New word: %s \n", str2);
	return 0;
}
