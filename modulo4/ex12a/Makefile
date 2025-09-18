prog: asm.o main.o
	gcc -g asm.o main.o -o prog
		
asm.o: asm.c
	gcc -Wall -g -c asm.c -o asm.o
		
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o prog
			
run: prog
	./prog
