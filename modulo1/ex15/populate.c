/*
 * Esta função irá preencher todo o array com números aleatorios. O
 * intervalo de numeros aleatorios é definido pelo variavel "limit", em
 * que o utilizador pode definir o valor maximo que o gerador pode gerar
 */

#include <stdlib.h>
#include <time.h>

void populate(int *vec, int num, int limit){
	srand(time(NULL));
	for(int i=0; i<num; i++){
		*(vec+i) = rand() % (limit + 1);
	}
}
