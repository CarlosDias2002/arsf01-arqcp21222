vec_sum: asm.o asm1.o main.o
	gcc -g asm.o asm1.o main.o -o vec_sum
		
asm.o: asm.s
	gcc -Wall -g -c asm.s -o asm.o
	
asm1.o: asm1.s
	gcc -Wall -g -c asm1.s -o asm1.o
		
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o vec_sum
			
run: vec_sum
	./vec_sum
