#include "asm.h"

void changes(int *ptr){
	int mask = 0xf00000;
	
	if ((*ptr & mask) > (7 << 20))
	{
		*ptr = *ptr ^ mask;
	}
	
}
