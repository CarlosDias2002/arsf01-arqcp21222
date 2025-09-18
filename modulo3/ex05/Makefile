prog_avg: main.o vec_sum.o vec_avg.o
		gcc -g main.o vec_sum.o vec_avg.o -o prog_avg
			
main.o: main.c vec_sum.h vec_avg.h
		gcc -Wall -g -c main.c -o main.o
		
vec_sum.o: vec_sum.s
		gcc -Wall -g -c vec_sum.s -o vec_sum.o
		
vec_avg.o: vec_avg.s
		gcc -Wall -g -c vec_avg.s -o vec_avg.o				
		
run: prog_avg
		./prog_avg
		
clean:
		rm -f *.o prog_avg
