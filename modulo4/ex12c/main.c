#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int asd[] = {1,3,7,15,31};
	int num = 5;
	int result = vec_count_bits_zero(asd, num);
	printf("%d", result);
	return 0;
}
