prog_avg: swap.o main.o
	gcc -g swap.o main.o -o prog_avg
	
swap.o: swap.c
	gcc -g -Wall -c swap.c -o swap.o
	
main.o: main.c
	gcc -g -Wall -c main.c -o main.o
	
clean:
	rm -f *.o prog_avg

run: prog_avg
	./prog_avg
