#include <stdio.h>
#include "function.h"

int main(){
	char phrase[] = "this phrase should be capitalized";
	capitalize(phrase);
	printf("the phrase \"this phrase should be capitalized\" becomes \"%s\"\n",phrase);
	return 0;
}
