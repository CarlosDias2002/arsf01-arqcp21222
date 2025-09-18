//copies the n first integers from vec1 to vec2
void copy_vec(int *vec1, int *vec2, int n){
	
	// run through the first n integers of vec1 and assigns 
	// their values to the same place in vec2
	for(int i = 0; i < n; i++){
		*(vec2 + i) = *(vec1 + i);
	}
}


