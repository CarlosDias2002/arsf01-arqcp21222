 void compress_shorts(short* shorts, int n_shorts, int* integers){
	 
	 //for loop that encrements by 2 taking into account that the short array is allways odd in size
	 for (int i = 0; i < n_shorts; i += 2)
	 {
		 //pushes the short 2 bytes to the left making space for the next short turning them into an integer
		 *integers = (*(shorts + i + 1) <<16 ) + *((shorts + i));
		 integers++;
	 }
 }
