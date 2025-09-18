#include <stdio.h>
#include "asm.h"

short s=0;

int main(){
	printf("Valor op1:");
	scanf("%hd",&s);
	short res=swapBytes();
	printf("Swapped bytes from 0x%x to 0x%x \n",s,res);
	return 0;
}
