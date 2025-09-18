power_ref: function.o main.o
		gcc -g function.o main.o -o power_ref
		
function.o: function.c
		gcc -g -Wall -c function.c -o function.o
		
main.o: main.c
		gcc -g -Wall -c main.c -o main.o
		
clean:
		rm -f *.o power_ref
		
run: power_ref
		./power_ref
