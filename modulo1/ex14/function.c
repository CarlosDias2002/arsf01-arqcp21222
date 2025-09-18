void frequencies(float *grades, int n, int *freq){
	
	
	//for loop that passes through all the frequences values
	 for (int i = 0; i < 21; i++)
	 {
		 //starts the frequencies values with 0
		 *(freq + i) = 0;
		 
		 // looks through the grades values and encrements the respective value 
		 for (int j = 0; j < n; j++)
		 {
			 if (*(grades + j) >= i && *(grades + j) < i + 1)
			 {
				 *(freq + i) += 1;
			 }
		 }
	 }
}
