prog_avg: main.o vec_add_one.o
		gcc -g main.o vec_add_one.o -o prog_avg
			
main.o: main.c vec_add_one.h
		gcc -Wall -g -c main.c -o main.o
		
vec_add_one.o: vec_add_one.s
		gcc -Wall -g -c vec_add_one.s -o vec_add_one.o		
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
