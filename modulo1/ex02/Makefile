copy_vec: function.o main.o
		gcc -g function.o main.o -o copy_vec
		
function.o: function.c
		gcc -g -Wall -c function.c -o function.o
		
main.o: main.c
		gcc -g -Wall -c main.c -o main.o
		
clean:
		rm -f *.o copy_vec
		
run: copy_vec
		./copy_vec
