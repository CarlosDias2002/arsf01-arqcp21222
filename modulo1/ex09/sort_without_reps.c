/*
 * Função utilizada para ordenar o array obtido na função
 * "sort_without_reps".
 */

void array_sort2(int *vec, int n){
	int keep=0;
	for(int i=0; i<n; i++){
		for(int j=i+1; j<n; j++){
			if(*(vec+i) > *(vec+j)){
				keep = *(vec+i);
				*(vec+i) = *(vec+j);
				*(vec+j) = keep;
			}
		}
	}
}

/*
 * A função apresentada copia todos os elementos de um array para um
 * outro array vazio, eliminando os repetidos. Por fim, também returna
 * a quantidade de elementos colocados no novo array.
 * 
 * Para verificar se um elemento é repetido é se utilizada duas 
 * estruturas "for", que iram percorrer o array antigo e o array novo.
 * Dentro da segunda estrutura "for" encontra-se uma estrutura "if" que
 * observa se um elemento do novo array é igual ao elemento de array
 * antigo. Se forem será incrementado uma variável "repeated".
 * 
 * Após o fim da segunda estrutura "for" temos uma estrutura "if" que
 * verifica se a variável "repeated" foi incrementada. Se este for o 
 * caso, a estutura "if" será ignorada, se não for então ocorre a 
 * estrutura "if" que permitirá copiar o elemento do array antigo para
 * o novo. Também é incrementada a variavel que indica a quantidade de 
 * elementos presentes no novo array
 */
 
int sort_without_reps(int *str, int n, int *desc){
	int placed = 0;
	for(int i=0; i<n; i++){
		int repeated = 0;
		for(int j=0; j<placed; j++){
			if(*(desc+j) == *(str+i)){
				repeated++;
			}
		}
		if(repeated == 0){
			*(desc+placed) = *(str+i);
			placed++;
		}
	}
	array_sort2(desc,placed);
	return placed;
}
