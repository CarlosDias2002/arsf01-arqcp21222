#include <stdio.h>
#include "upper2.h"

int main() {
	char string[] = "abc";
	char *str = string;
	upper2(str);
	printf("%s\n", str);
	return 0;
}
