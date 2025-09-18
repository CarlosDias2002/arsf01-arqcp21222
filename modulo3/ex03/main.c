#include <stdio.h>
#include "str_copy_porto2.h"

char *ptr1;
char *ptr2;

int main(void){
	char str[] = "vvbVbvbvVVb bv";
	char str2[100];
	ptr1=str;
	ptr2=str2;
	str_copy_porto2();
	printf("New word: %s \n", str2);
	return 0;
}
