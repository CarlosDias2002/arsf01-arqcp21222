steps: asm.o main.o
	gcc -g asm.o main.o -o steps
		
asm.o: asm.s
	gcc -Wall -g -c asm.s -o asm.o
		
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o steps
			
run: steps
	./steps




