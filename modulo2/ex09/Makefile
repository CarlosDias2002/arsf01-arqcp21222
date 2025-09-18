prog_avg: main.o asm.o
		gcc -g main.o asm.o -o prog_avg
			
main.o: main.c asm.h
		gcc -Wall -g -c main.c -o main.o
		
asm.o: asm.s
		gcc -Wall -g -c asm.s -o asm.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
