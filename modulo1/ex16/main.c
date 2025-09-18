#include <stdio.h>
#include "function.h"

int main(){
	
	char setence[] = "This phrase contains the word banana";
	char word[] = "banana";
	char* placement = where_exists(word, setence);
	printf("The word \"%s\" appears for the first time in the phrase \"%s\" in the address %p\n", word, setence, placement);
	return 0;
	
}
