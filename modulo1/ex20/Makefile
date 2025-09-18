find_all_words: function.o main.o
		gcc -g function.o main.o -o find_all_words
		
function.o: function.c
		gcc -g -Wall -c function.c -o function.o
		
main.o: main.c
		gcc -g -Wall -c main.c -o main.o
		
clean:
		rm -f *.o find_all_words
		
run: find_all_words
		./find_all_words
