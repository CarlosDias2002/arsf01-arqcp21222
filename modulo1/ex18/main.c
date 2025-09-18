#include <stdio.h>
#include "function.h"

int main(){
 short arr[] = {1,2,3,4,5,6};
 int vec[3];
 compress_shorts(arr, 6, vec);
 printf("the compressed values of the vector arr = {1, 2, 3, 4, 5, 6} are vec = { %d, %d, %d}\n", vec[0], vec[1], vec[2]);
 return 0;
}
