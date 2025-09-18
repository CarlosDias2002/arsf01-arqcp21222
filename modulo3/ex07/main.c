#include <stdio.h>
#include "decrypt.h"

char *ptr1;

int main(){
	char str[]= "abd dajb ps9";
	ptr1=str;
	int changes = decrypt();
	printf("Changes: %d \n", changes);
	return 0;
}
