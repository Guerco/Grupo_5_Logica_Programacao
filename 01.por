/*
Questão 1 - Exibir os divisores de um número positivo

Descrição: Crie um programa que receba um número inteiro 
positivo e exiba todos os seus divisores. Não permita a 
digitação de números negativos e solicite a digitação de 
um número positivo

Aluno: Felipe Braga Gomes
*/


programa
{
	
	funcao inicio()
	{
		inteiro num
		
		faca {
			escreva("Insira um número positivo: ")
			leia(num)
			
			se (num < 0)
				escreva("Entrada inválida. Insira valores positivos.\n\n")
			senao se (num == 0)
				escreva("0 não possui divisores.\n\n")
			senao
				exibe_divisores(num)
		} enquanto (num <= 0)
	}

	funcao exibe_divisores(inteiro n) {
		escreva("Divisores de ", n, ": ")

		para (inteiro i = 1; i <= n; i++) {
			se (n % i == 0)
				escreva(i, " ")
		}
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 420; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */