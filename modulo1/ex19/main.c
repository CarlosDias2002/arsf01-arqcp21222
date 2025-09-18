#include <stdio.h>
#include "find_word.h"

int main(){
	char string[] = "A Palavra.";
	char *str1=string;
	char find[] = "Palavra";
	char *str2=find;
	char *ptr = find_word(str2,str1);
	printf("%p\n",ptr);
	return 0;
}
