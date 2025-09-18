void upper2(char *str){
	unsigned char i=0;
	while( *(str+i) != '\0'){
		if(*(str+i) >= 97 && *(str+i) <= 122){
			*(str+i) -= 32;
		}
		i++;
	}
}


/*
 * A função apresentada verifica se uma dada palavra é palindromo.
 * 
 * Dá se ao uso de uma estrutura "while" para remover todos os
 * caracteres de espaço ou pontuação presente na frase ou palavra. Nesta
 * mesma estrutura iremos incrementar a variavel char "j" de modo a
 * depois podermos dar ao uso dela para percorrer a palavra num sentido
 * contrário.
 * Após eliminarmos todos os caracteres especiais, podemos confirmar se
 * a palavra existe. Se ela não existir, é devolvido um 0, indicando que
 * não é palindromo.
 * Se a palavra existir, entramos numa outra estrutura "while", onde
 * iremos comparar a letra inicial da palavra com a ultima letra. Se 
 * forem iguais, então incrementamos a variavel "i" e decrementamos a
 * variavel "j", de modo a podermos comparar as proximas letras. Se
 * forem diferentes, então damos return ao 0, indicador de que a palavra
 * não é um palindromo. Se esta ocasião nunca se verificar então dá-se 
 * return ao 1, indicador de que a palavra é um palindromo.
 */

int palindrome(char *str){
	char i = 0;
	char j = 0;
	char noSpaces[100];
	int size=0;
	
	while(*str != '\0'){
		if (*str != ' ' && *str != '.' && *str != ','){
			noSpaces[size]=*str;
			size++;
			j++;
		}
		str++;
	}
	
	if(j==0){
		return 0;
	}
	
	char *ptr = noSpaces;
	upper2(ptr);
	j-=1;
	while(j > i){
		if( *(ptr+i) != *(ptr+j)){
			return 0;
		}
		i++;
		j--;
	}
	return 1;
}
