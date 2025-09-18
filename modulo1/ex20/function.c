#include <stddef.h>
#include <stdio.h>

//Checks if the vharacter are the same ingloring case(like the one used in ex19)
int caseCheck(char* str1, char* str2){
	char c1, c2;
	if (*str1 >= 97 && *str1 <= 122)
	{
		c1 = *str1 - 32;
	} else
	{
		c1 = *str1;
	}
	
	if (*str2 >= 97 && *str2 <= 122)
	{
		c2 = *str2 - 32;
	} else
	{
		c2 = *str2;
	}

	if (c1 == c2)
	{
		return 1;
	} else
	{
		return 0;
	}
	
}

//finds the address of the first character of the searched for word
char* find_word(char* word, char* initial_addr){
	while (*initial_addr != '\0')
	{
		char position = 0;
		while (caseCheck((word+position), (initial_addr+position)) == 1 || *(word+position) == '\0')
		{
			if (*(word + position) == '\0' && position > 0) 
			{
				return initial_addr;
			}
			position++;
		}
		initial_addr++;
	}
	return NULL;
	
}

void find_all_words(char* str, char* word, char** addrs){
	
	//placeHolder pointer that takes into account the end point of the last search word aparition
	char* placeHolder = str;
	
	//while placeHolder is not equal to the last character of the string the loop will add the addres of the starting character to the array by caling find_word

	while (*placeHolder != '\0')
	{
		*addrs = find_word(word, placeHolder);
		placeHolder = *addrs;
		if (*addrs != NULL)
		{
			addrs++;
			placeHolder++;
			
		} else {
			return;
		}
		
	}
	
}
