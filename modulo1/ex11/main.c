#include <stdio.h>
#include "palindrome.h"

int main(){
	char str[] = "Never odd or even";
	char *ptr = str;
	if(palindrome(ptr) == 0){
		printf("Not palindrome\n");
	}else{
		printf("Palindrome\n");
	}
	return 0;
}
