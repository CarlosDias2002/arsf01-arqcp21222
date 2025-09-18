#include <stdio.h>

int main(){
	int x=5;
	int* xPtr = &x;
	float y = *xPtr + 3;
	int vec[] = {10, 11, 12, 13};
	
	printf("x= %d y=%f\n", x, y);
	printf("The address in hexadecimal of x is %p and xPtr is %p\n", &x, &xPtr);
	printf("The value pointed by xPtr= %p \n", xPtr);
	printf("The address of vec is %p\n", vec);
	printf("The vector values are %d, %d, %d, %d\n", vec[0], vec[1], vec[2], vec[3]);
	printf("The vector adresses are %p, %p, %p, %p", &vec[0], &vec[1], &vec[2], &vec[3]);
	
	return 0;
	
	//b) The relationship between the addresses of vec is that it increases 4 bytes in size every iteration
	//c) Depending on the architecture of the computer it is expected to see different addresses
}
