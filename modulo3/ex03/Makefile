prog_avg: main.o str_copy_porto2.o
		gcc -g main.o str_copy_porto2.o -o prog_avg
			
main.o: main.c str_copy_porto2.h
		gcc -Wall -g -c main.c -o main.o
		
str_copy_porto2.o: str_copy_porto2.s
		gcc -Wall -g -c str_copy_porto2.s -o str_copy_porto2.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
