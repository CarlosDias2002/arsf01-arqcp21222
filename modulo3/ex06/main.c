#include <stdio.h>
#include "encrypt.h"

char *ptr1;

int main(){
	char vec[]= "abcde AB 2";
	ptr1=vec;
	int changes = encrypt();
	printf("Chanegs: %d \n", changes);
	printf("Encrypted: %s \n", vec);
	return 0;
}
