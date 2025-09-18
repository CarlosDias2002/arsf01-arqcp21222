int odd_sum(int *p){
	 //the first elemnte is the size of the array
	int size  = *p, sum = 0;
	p++;
	
	//for loop that checks if the current value is odd(p%2=0)
	// and then adds it to th rest of the odd values
	for (int i = 0; i < size; i++)
	{
		if (*p % 2 != 0)
		{
			sum += *p;
		}
		p++;
	}
	return sum;
}
