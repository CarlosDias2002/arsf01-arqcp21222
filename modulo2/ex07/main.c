#include <stdio.h>
#include "asm.h"

short s1=0, s2=0;

int main(){
	printf("Valor s1:");
	scanf("%hd",&s1);
	printf("Valor s2:");
	scanf("%hd",&s2);
	short res=crossSumBytes();
	printf("The crossed sum of s1 with s2 is %d\n",res);
	return 0;
}
