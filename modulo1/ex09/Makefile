prog_avg: sort_without_reps.o main.o
	gcc -g sort_without_reps.o main.o -o prog_avg
	
sort_without_reps.o: sort_without_reps.c
	gcc -g -Wall -c sort_without_reps.c -o sort_without_reps.o
	
main.o: main.c
	gcc -g -Wall -c main.c -o main.o
	
clean:
	rm -f *.o prog_avg

run: prog_avg
	./prog_avg
