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
		inteiro matriz[TAM_LINHA][TAM_COLUNA], idx_linha

		le_matriz(matriz)
		idx_linha = obtem_linha_maior_soma(matriz)
		imprime_matriz(matriz)
		
		escreva("\nA linha ", idx_linha)
		escreva(" é aquela cuja soma dos elementos seja a maior entre todas.")
		escreva("\nObservação: a contagem começa na linha 0.")
	}
	

	/*
	as funcoes abaixo foram implementadas pensando na legibilidade do
	codigo e na clareza do output. entretanto, o probolema poderia
	ser resolvido com apenas dois laços aninhados: a soma das 
	elementos das linhas poderia ser feita após cada input e não há a
	necessidade de imprimir a matriz final
	*/
	funcao le_matriz(inteiro m[][]) {
		para (inteiro i = 0; i < TAM_LINHA; i++) {			
			para (inteiro j = 0; j < TAM_COLUNA; j++) {
				escreva("Insira o elemento da coordenada (", i)
				escreva(", ", j, "): ")
				leia(m[i][j])
			}
		}
	}

	funcao inteiro obtem_linha_maior_soma(inteiro m[][]) {
		inteiro soma_linhas[TAM_LINHA], idx_maior = 0
		
		para (inteiro i = 0; i < TAM_LINHA; i++) {
			soma_linhas[i] = 0
				
			para (inteiro j = 0; j < TAM_COLUNA; j++) {
				soma_linhas[i] += m[i][j]
			}
	
			se (soma_linhas[i] > soma_linhas[idx_maior])
				idx_maior = i
		}
		retorne idx_maior
	}

	funcao imprime_matriz(inteiro m[][]) {
		limpa()
		escreva("Matriz final:\n")
		para (inteiro i = 0; i < TAM_LINHA; i++) {			
			para (inteiro j = 0; j < TAM_COLUNA; j++) {
				escreva(m[i][j], " ")
			}
			escreva("\n")
		}
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 901; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = {matriz, 18, 10, 6};
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */