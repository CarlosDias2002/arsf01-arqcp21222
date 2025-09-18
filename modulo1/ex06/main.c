#include <stdio.h>
#include "function.h"

int main(){
	int x = 4, y = 3;
	int *ptr = &x;
	power_ref(ptr, y);
	printf("4 to the power of 3 is = %d\n", x);
	return 0;
}
