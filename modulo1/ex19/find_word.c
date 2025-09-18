#include <stddef.h>

/*
 * Função utilizada para verificar se a letra apresentada é lowercase
 * ou uppercase
 */
 
int equalsChar(char *word1, char *word2){
	char char1;
	char char2;
	
	if(*word1 >= 97 && *word1 <= 122){
		char1 = *word1-32;
	}else{
		char1 = *word1;
	}
	
	if(*word2 >= 97 && *word2 <= 122){
		char2 = *word2-32;
	}else{
		char2 = *word2;
	}
	
	if(char1 == char2){
		return 1;
	}else{
		return 0;
	}
}

/*
 * A função apresentada procura uma palavra dentro de uma dada frase e
 * devolver o address de onde encontrou a palavra.
 * 
 * Para encontrar a palavra usamos a funçãoa cima apresentada para
 * verificar se os caracteres são iguais. Se isto se verificar, entramos
 * numa estrutura "if" que verifica se a palavra não chegou ao seu fim.
 * Se isto se verificar, damos return ao endereço inicial da palavra
 */
char* find_word(char *word, char *initial_order){
	while(*initial_order != '\0'){
		char i=0;
		while(equalsChar((word+i), (initial_order+i)) == 1 || *(word+i) == '\0'){
			if(*(word+i) == '\0' && i>0){
				return initial_order;
			}
			i++;
		}
		initial_order++;
	}
	return NULL;
}
