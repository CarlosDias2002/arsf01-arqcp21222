prog: asm.o asm1.o main.o
	gcc -g asm.o asm1.o main.o -o prog
		
asm.o: asm.c
	gcc -Wall -g -c asm.c -o asm.o
	
asm1.o: asm1.c
	gcc -Wall -g -c asm1.c -o asm1.o
		
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o prog
			
run: prog
	./prog

