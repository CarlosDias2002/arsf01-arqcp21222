/*
 * Esta função verifica se 3 numeros consecutivos do array estão
 * ordenados por ordem crescente. Se se confirmar que estão, de facto,
 * por ordem crescente, então será devolvido um valor representativo de
 * verdadeiro, "1".
 * Se se confirmar o contrário e se devolvido um valor representativo
 * de falso "0".
 */

int check(int x, int y, int z){
	if(y-x == 1 && z-y == 1){
		return 1;
	}else{
		return 0;
	}
}
