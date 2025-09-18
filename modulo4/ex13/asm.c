int rotate_left(int num, int nbits){
	int shifted = num << nbits;
	
	int rot_bits = num >> (32 - nbits);
	
	
	return shifted | rot_bits;
	
}
