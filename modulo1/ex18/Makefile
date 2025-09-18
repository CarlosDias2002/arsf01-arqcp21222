compress_shorts: function.o main.o
		gcc -g function.o main.o -o compress_shorts
		
function.o: function.c
		gcc -g -Wall -c function.c -o function.o
		
main.o: main.c
		gcc -g -Wall -c main.c -o main.o
		
clean:
		rm -f *.o compress_shorts
		
run: compress_shorts
		./compress_shorts
