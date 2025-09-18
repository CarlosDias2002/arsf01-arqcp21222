#include <stdio.h>
#include "function.h"

int main(){
	float grades[] =  {8.23, 12.25, 16.45, 12.45, 10.05, 6.45, 14.45, 0.0, 12.67, 16.23, 18.75};
	int size = sizeof(grades)/sizeof(grades[0]);
	int preq[21];
	frequencies(grades, size, preq);
	puts("The frequencies of grades in the array {8.23, 12.25, 16.45, 12.45, 10.05, 6.45, 14.45, 0.0, 12.67, 16.23, 18.75} is:\n");
	printf("	{");
	for (int i = 0; i < 21; i++)
	{
		printf("%d ", preq[i]);
	}
	puts("}");
	return 0;
}
