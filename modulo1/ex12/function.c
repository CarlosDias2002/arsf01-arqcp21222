void capitalize (char *str){
	
	//capitalizes the first character of the setence in case it is a lowercase letter
	//using hexadecimal values of character that state thta charcter between the values of 97 and 122 are lowercase
	//and that their upper case forms are 32 values behind
	if (*str >= 97 && *str <= 122)
	{
		*str -= 32;
	}
	
	//looks for spaces followed by a lowercase character, if found said lowercase character will be capitalized using the rationale used before
	while (*str != '\0')
	{
		if (*str == ' ' && *(str + 1) != '\0' && *(str + 1) != ' ')
		{
			str++;
			if (*str >= 97 && *str <= 122)
			{
				*str -= 32;
			}
		}
		str++;
	}
}
