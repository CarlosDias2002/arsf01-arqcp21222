prog_avg: main.o str_copy_porto.o
		gcc -g main.o str_copy_porto.o -o prog_avg
			
main.o: main.c str_copy_porto.h
		gcc -Wall -g -c main.c -o main.o
		
str_copy_porto.o: str_copy_porto.s
		gcc -Wall -g -c str_copy_porto.s -o str_copy_porto.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
