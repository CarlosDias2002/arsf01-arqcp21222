#include <stdio.h>
#include "function.h"

int main(){
	
	int vec[] = {5, 4,3,2,1,5};
	int sum_odd = odd_sum(vec);
	printf("The sum of the odd values of vec = {5, 4, 3, 2 ,1 ,5} is %d\n",sum_odd);
	return 0;

}
