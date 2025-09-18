prog_avg: main.o zero_count.o
		gcc -g main.o zero_count.o -o prog_avg
			
main.o: main.c zero_count.h
		gcc -Wall -g -c main.c -o main.o
		
zero_count.o: zero_count.s
		gcc -Wall -g -c zero_count.s -o zero_count.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
