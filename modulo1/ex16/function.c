#include <stddef.h>

char* where_exists(char* str1, char* str2){
	
	//while lopp that increments the setence string 1 by 1
	while (*str2 != '\0')
	{
		//the current position of the word that's being compared
		int position = 0;
		
		//checks character by character is the given word appers at this position returning the position of the character at the end of the word
		while (*(str2+position) == *(str1+position) || *(str1+position) == '\0')
		{
			if (*(str1 + position) == '\0' && position > 0) 
			{
				return str2;
			}
			position++;
		}
		str2++;
	}
	return NULL;
}
