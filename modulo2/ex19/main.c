#include <stdio.h>
#include "asm.h"

short current=0, desired=0;

int main(){
	printf("Current temperature:");
	scanf("%hd", &current);
	printf("Desired temperature:");
	scanf("%hd", &desired);
	int times = needed_time();
	printf("It took %d seconds to reach the desired time \n", times);
	return 0;
}
