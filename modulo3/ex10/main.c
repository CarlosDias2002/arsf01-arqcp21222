#include <stdio.h>
#include "asm.h"

char vec1[]="this mes";
char vec2[]="sage exist";
char vec3[20];
char *ptr1=vec1;
char *ptr2=vec2;
char *ptr3=vec3;
int i=0;

int main(int ac, char** av){
	
	str_cat();
	printf("\n");
	printf("%s", ptr1);
	printf("\n");
	printf("%s", ptr2);
	printf("\n");
	printf("%s", ptr3);
	printf("\n");
	return 0;
}
