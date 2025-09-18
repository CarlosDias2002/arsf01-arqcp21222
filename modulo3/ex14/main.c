#include <stdio.h>
#include "asm.h"
#include "asm1.h"

short x=1;
short vec[]={1,0,1};
short *ptrvec=vec;
int num=3;
int res;

int main(){
	res=exists();
	if(res==1){
		//printf("\nX exists in vec.\n");
	}
	else{
		//printf("\nX doesn't exist in vec.\n");
	}
	printf("\nAmount of numbers different from X in vec: %d\n", vec_diff());
	return 0;
}
