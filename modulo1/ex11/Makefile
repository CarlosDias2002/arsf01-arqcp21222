prog_avg: palindrome.o main.o
	gcc -g palindrome.o main.o -o prog_avg
	
palindrome.o: palindrome.c
	gcc -g -Wall -c palindrome.c -o palindrome.o
	
main.o: main.c
	gcc -g -Wall -c main.c -o main.o
	
clean:
	rm -f *.o prog_avg

run: prog_avg
	./prog_avg
