#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int result = rotate_right(3, 1);
	printf("%d", result);
	result = rotate_left(3, 1);
	printf("%d", result);
	return 0;
}
