prog_avg: main.o decrypt.o
		gcc -g main.o decrypt.o -o prog_avg
			
main.o: main.c decrypt.h
		gcc -Wall -g -c main.c -o main.o
		
decrypt.o: decrypt.s
		gcc -Wall -g -c decrypt.s -o decrypt.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
