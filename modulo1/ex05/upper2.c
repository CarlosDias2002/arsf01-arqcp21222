/*
 * A função apresentada passará todos os elementos de uma string que
 * estejam em minusculas para maiusculas.
 * 
 * Para tornar todos os elementos de uma string em maisuculas teremos
 * de usar a tabela ASCII. Segundo a tabela ASCII sabemos que, em
 * decimal, todas as letras minusculas se encontram entre as posições
 * 97 e 122 e todas as letras maiusculas entre as posições 65 e 90.
 * Assim, podemos observar que existe uma diferença de 32 elementos
 * decimais entre as letras minusculas e maiusculas.
 * Deste modo, com o uso de uma estrutura "if" podemos descobrir se uma
 * letra de uma dada string é maiuscula, e, se este for o caso, podemos,
 * segundo a tabela ASCII, subtrair 32, tornando-a deste modo numa 
 * letra maiuscula.
 */
void upper2(char *str){
	unsigned char i=0;
	while( *(str+i) != '\0'){
		if(*(str+i) >= 97 && *(str+i) <= 122){
			*(str+i) -= 32;
		}
		i++;
	}
}
