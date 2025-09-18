/*
 * A função apresentada recebe um array e organiza-o por ordem
 * ascendente.
 * 
 * De modo a organizar o array, é se utilizada duas estruturas "for". A
 * primeira irá percorrer todos os membros do array e a segunda, que
 * irá comparar o membro referido na primeira estrutura "for" com todos 
 * os outros membros presentes no array.
 * Para se efetuar a comparação usamos uma estrutura "if" dentro de o
 * segundo "for". Se, por exemplo, o membro na posição 1 for maior do
 * que o membro na posição 2, então esses dois membros irão trocar de
 * posição. Esta verificação ocorre para todos os elementos presentes
 * no array.
 */ 

void array_sort1(int *vec, int n){
	int keep = 0;
	for(int i=0; i<n; i++){
		for(int j=i+1; j<n; j++){
			if(vec[i]>vec[j]){
				keep = vec[i];
				vec[i]=vec[j];
				vec[j]=keep;
			}
		}
	}
}
