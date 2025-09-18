#include <stdio.h>
#include "asm.h"
#include "asm1.h"

int main(void){
	int result = call_proc();
	printf("%d", result);
	return 0;
}
