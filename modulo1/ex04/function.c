void upper1(char *str){
	int size = 0;
	
	// passe through all of the string's character as an array and if their value is greater than 97
	// and lower than 122(hexadecimal code of lowercase letters) 
	// subtracts 32 from their hexadecimal value(hexadecimal code of uppercase letters)
	while (str[size] != '\0'){
		if (str[size] >= 97 && str[size] <= 122)
		{
			str[size] -= 32;
		}
		size++;
	}
}
