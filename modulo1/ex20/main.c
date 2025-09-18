#include <stdio.h>
#include "function.h"

int main(){
	
	char setence[] = "This phrase contains the word banana, banana 2 times";
	char word[] = "banana";
	char* ptr[sizeof(setence)/sizeof(char)];
	find_all_words(setence, word, ptr);
	printf("The word \"%s\" appears in the phrase \"%s\" in the address' %p and %p\n", word, setence, ptr[0], ptr[1]);
	return 0;
	
}
