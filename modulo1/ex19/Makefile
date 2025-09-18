prog_avg: find_word.o main.o
	gcc -g find_word.o main.o -o prog_avg
	
find_word.o: find_word.c
	gcc -g -Wall -c find_word.c -o find_word.o
	
main.o: main.c
	gcc -g -Wall -c main.c -o main.o
	
clean:
	rm -f *.o prog_avg

run: prog_avg
	./prog_avg
