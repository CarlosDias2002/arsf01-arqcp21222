#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int num[] = {4,5,6,7,8,9};
	changes_vec(num, 6);
	printf("%d\n", *num);
	return 0;
}
