/*
 * A função apresentada devolve o número de vezes que encontra dado
 * caracter em uma palavra selecionada ao acaso.
 * 
 * De modo a verificar se um caracter da palavra é igual ao caracter
 * especificado, damos ao uso de uma estrutura "while" que irá percorrer
 * todos os membros da string individualmente.
 * Dentro dessa estrutura "while" encontra-se uma estrutura "if", que
 * irá comparar a posição que nos encontramos atualmente na palavra com
 * o caracter selecionado. Se forem iguais, então adicionamos o index
 * desse caracter a um vetor especializado para o mesmo, incrementando
 * também a variável que simboliza o numero de vezes que o caracter foi
 * encontrado ("timesFound").
 * Depois de se verificar a string por completo, damos return à variavel
 * "timesFound".
 */

int where_is(char *str, char c, int *vec){
	unsigned char i = 0;
	int j = 0;
	int index=0;
	int timesFound = 0;
	
	while(*(str+i) != '\0'){
		if(*(str+i) == c){
			*(vec+j) = index;
			j++;
			timesFound++;
		}
		index++;
		i++;
	}
	
	return timesFound;
}
