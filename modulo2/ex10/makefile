sum2ints: asm.o main.o
	gcc -g asm.o main.o -o sum2ints
		
asm.o: asm.s
	gcc -Wall -g -c asm.s -o asm.o
		
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o sum2ints
			
run: sum2ints
	./sum2ints




