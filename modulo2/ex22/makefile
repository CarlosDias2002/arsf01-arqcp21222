calculator: f.o f2.o f3.o f4.o main.o
	gcc -g f.o f2.o f3.o f4.o main.o -o calculator
		
f.o: f.s
	gcc -Wall -g -c f.s -o f.o
	
f2.o: f2.s
	gcc -Wall -g -c f2.s -o f2.o
	
f3.o: f3.s
	gcc -Wall -g -c f3.s -o f3.o
	
f4.o: f4.s
	gcc -Wall -g -c f4.s -o f4.o
			
main.o: main.c
	gcc -Wall -g -c main.c -o main.o

clean:
	rm -f *.o calculator
			
run: calculator
	./calculator




