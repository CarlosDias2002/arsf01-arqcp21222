#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int result = call_incr();
	printf("%d", result);
	return 0;
}
