#include "asm.h"

int sum_multiples_x(char* vec, int x){
	 
	char byte = (char)(x >> 8);
	int sum = 0;
	
	if (byte == 0)
	{
		return sum;
	}
	
	while(*vec != 0){
		if(*vec % byte == 0)
			sum += *vec;
			
		vec++;
	}
	
	return sum;
	
}
