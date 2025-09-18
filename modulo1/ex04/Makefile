upper1: function.o main.o
		gcc -g function.o main.o -o upper1
		
function.o: function.c
		gcc -g -Wall -c function.c -o function.o
		
main.o: main.c
		gcc -g -Wall -c main.c -o main.o
		
clean:
		rm -f *.o upper1
		
run: upper1
		./upper1
