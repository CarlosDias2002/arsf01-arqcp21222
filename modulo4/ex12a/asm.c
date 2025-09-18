#include "asm.h"

int count_bits_zero(int x){
	 
	int count = 0;
	 
	int n = 1;
	 
	for (int i = 0; i < 32; i++)
	{	
		if((n & x) == 0)
			count++;
		
		n = n<<1;
	}
	 
	
	return count;
}
