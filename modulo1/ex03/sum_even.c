int sum=0;

/*
 * A função apresentada calcula a soma de todos os numeros pares de uma
 * dada array, dando return do mesmo.
 * 
 * Para verificar todos os membros do array é utlizada uma estrutura for
 * do tamanho indicado pela utilizador. De seguida irá se dividir o
 * atual apontado do array por 2, verificando o resto. Se o resto da
 * divisão for igual a 0, então esse resultado será somado à variavel 
 * sum (indica a soma dos numeros pares). Se o resultados for diferente
 * de 0 então irá se avançar um elemento do array.
 */
int sum_even(int *p, int num){
	for(int i=0; i<num; i++){
		if( *p % 2 == 0){
			sum+=*p;
		}
		p++;
	}
	return sum;	
}
