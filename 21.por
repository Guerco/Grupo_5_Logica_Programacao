/*
Questão 21 - Encontrar a Linha com Maior Soma em uma Matriz 5x5

Descrição: Desenvolva um algoritmo que leia uma matriz 5x5
e encontre a linha cuja soma dos elementos seja a maior 
entre todas.

Aluno: Felipe Braga Gomes
*/


programa
{
	const inteiro TAM_LINHA = 5, TAM_COLUNA = 5
	
	funcao inicio()
	{
		inteiro matriz[TAM_LINHA][TAM_COLUNA]
		inteiro soma_linhas[TAM_LINHA]
		inteiro idx_maior = 0

		para (inteiro i = 0; i < TAM_LINHA; i++) {			
			soma_linhas[i] = 0
			
			para (inteiro j = 0; j < TAM_COLUNA; j++) {
				escreva("Insira o elemento da coordenada (", i)
				escreva(", ", j, "): ")
				leia(matriz[i][j])
				soma_linhas[i] += matriz[i][j]
			}
			se (soma_linhas[i] > soma_linhas[idx_maior])
				idx_maior = i
		}

		limpa()
		escreva("Matriz final:\n")
		para (inteiro i = 0; i < TAM_LINHA; i++) {
			para (inteiro j = 0; j < TAM_COLUNA; j++) {
				escreva(matriz[i][j], " ")
			}
			escreva("\n")
		}

		escreva("A linha ", idx_maior)
		escreva(" é aquela cuja soma dos elementos seja a maior entre todas.")
		escreva("\nObservação: a contagem começa na linha 0.")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 373; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = {soma_linhas, 19, 10, 11};
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */