#include <stdio.h>
#include "asm.h"

int num=10;
char vec1[]="0000--0000";
char vec2[]="1111--1111";
char *ptr1=vec1;
char *ptr2=vec2;
int i;
int main(){
	printf("\nPRE SWAP\n");
	printf("%s", ptr1);
	printf("\n");
	printf("%s", ptr2);
	
	swap();
	
	printf("\nPOST SWAP\n");
	printf("%s", ptr1);
	printf("\n");
	printf("%s", ptr2);
	return 0;
}
