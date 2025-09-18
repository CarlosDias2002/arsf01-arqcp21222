crossSumBytes: asm.o main.o
	gcc -g asm.o main.o -o crossSumBytes
		
asm.o: asm.s
	gcc -Wall -g -c asm.s -o asm.o
		
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o crossSumBytes
			
run: crossSumBytes
	./crossSumBytes




