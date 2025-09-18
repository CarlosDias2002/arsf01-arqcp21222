int join_bits(int a, int b, int pos){
	 
	int result = 0;
	int mask = 0;
	
	for (int i = 0; i <= pos; i++)
	{
		mask |= 1 << i;
	}
	
	result |= a & mask;
	
	mask = 0;
	
	for (int i = pos + 1; i < 32; i++)
	{
		mask |= 1 << i;
	}
	
	result |= b & mask;
	
	return result;
	
}
