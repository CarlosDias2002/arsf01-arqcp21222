#include <stdio.h>
#include "asm.h"



int main(void) {
	
	int area = getArea();
	printf("when a triangle has a base %d and height %d, it's area is = %d\n", base, height, area);
	
	base = 9;
	height = 8;
	area = getArea();
	printf("when a triangle has a base %d and height %d, it's area is = %d\n", base, height, area);
		
	return 0;
}
