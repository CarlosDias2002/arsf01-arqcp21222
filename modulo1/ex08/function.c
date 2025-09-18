void array_sort2(int *vec, int n){
	
	
	//A for loop that lopp through every singe element of the vector
	for (int i = 0; i < n; i++)
	{
		//looks trhough every integer that comes after the chosen one and if they are 
		//smaller swamps it for the the current one
		for (int j = i + 1; j < n; j++)
		{
			if (*(vec + i) > *(vec + j))
			{
				int temp = *(vec + i);
				*(vec + i) = *(vec + j);
				*(vec + j) = temp;
			}
		}
	}
}

