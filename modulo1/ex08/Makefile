array_sort2: function.o main.o
		gcc -g function.o main.o -o array_sort2
		
function.o: function.c
		gcc -g -Wall -c function.c -o function.o
		
main.o: main.c
		gcc -g -Wall -c main.c -o main.o
		
clean:
		rm -f *.o array_sort2
		
run: array_sort2
		./array_sort2
