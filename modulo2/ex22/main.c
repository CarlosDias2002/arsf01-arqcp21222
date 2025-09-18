#include <stdio.h>
#include "f.h"
#include "f2.h"
#include "f3.h"
#include "f4.h"


int i=10, j=10;

void print(int result){
	printf("Values i = %d, j = %d, result = %d\n\n", i, j, result);
}

int main(void) {
	int result = f();
	puts("f() equals:");
	print(result);
	
	i = 10, j = 11;
	result = f();
	puts("f() not equals:");
	print(result);
	
	i = 11, j = 10;
	result = f2();
	puts("f2() bigger:");
	print(result);
	
	i = 10, j = 11;
	result = f2();
	puts("f2() smaller or equal:");
	print(result);
	
	i = 11, j = 10;
	result = f3();
	puts("f3() bigger or equal:");
	print(result);
	
	i = 10, j = 11;
	result = f3();
	puts("f3() smaller:");
	print(result);
	
	i = 11, j = 10;
	result = f4();
	puts("f4() bigger than 10:");
	print(result);
	
	i = 6, j = 3;
	result = f4();
	puts("f4() smaller than 10:");
	print(result);
	
	
	return 0;
}
