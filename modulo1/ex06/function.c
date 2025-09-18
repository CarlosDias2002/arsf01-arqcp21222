void power_ref(int *x, int y){
	
	//baseline for every power wich is 1
	int power = 1;
	
	
	
	//If y is a positive integer this part of the code runs a algorith that multiples X by X, Y times
	if (y > 0)
	{
		for (int i = 0; i < y; i++){
			power = power * *x;
		}
		*x = power;
	} 
	
	//If y is a negative integer this part of the code runs a algorith that devides 1 by X, Y times
	else
	{
		for (int i = 0; i < -y; i++){
			power = power / *x;
		}
		*x = power;
	}
}
