#include "asm.h"

int activate_bit(int *ptr, int pos){
	 
	int temp = *ptr;
	
	int mask = (1 << (pos));
	
	int result = (*ptr | mask);
	
	*ptr = result;
	
	if (temp != *ptr)
		return 1;
	else 
		return 0;
	
}
