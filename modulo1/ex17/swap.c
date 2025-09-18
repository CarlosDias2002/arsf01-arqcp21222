/*
 * A função apresenta recebe dois arrays com valores diferentes e troca
 * esses valores entre os dois arrays.
 * 
 * De modo a efetuar esta troca, dá-se ao uso de uma estrutura de 
 * repetição "for", onde guardamos o valor atual do array 1 numa 
 * variável provisória (keep) e de seguida atribuimos o valor da posição
 * "i" do array 2 ao array 1. Após esta atribuição, podemos atribuir o
 * valor da variavel provisória "keep" ao array 1.
 */

void swap(int *vec1, int *vec2, int size){
	int keep = 0;
	for(int i=0; i<size;i++){
		keep=*(vec1+i);
		*(vec1+i)=*(vec2+i);
		*(vec2+i)=keep;
	}
}
