prog_avg: main.o encrypt.o
		gcc -g main.o encrypt.o -o prog_avg
			
main.o: main.c encrypt.h
		gcc -Wall -g -c main.c -o main.o
		
encrypt.o: encrypt.s
		gcc -Wall -g -c encrypt.s -o encrypt.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
