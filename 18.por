        /*
Questão 18 - Soma da Diagonal Secundária de uma Matriz 4x4

Descrição: Escreva um programa que calcule e exiba a soma dos elementos da diagonal secundária de uma matriz 4x4.

Aluno: Gabriel Guerço
*/

programa{
	inclua biblioteca Util --> u

	funcao desenharMatriz(inteiro m[][]) {
		inteiro totalLinhas = u.numero_linhas(m)
		inteiro totalColunas = u.numero_colunas(m)

		para(inteiro i = 0; i < totalLinhas; i++) {
			para(inteiro j = 0; j < totalLinhas; j++) {
				escreva(m[i][j]," ")
			}
			escreva("\n")
		}
	}
	
	funcao inteiro somaDiagonalSecundaria(inteiro m[][]) {
		inteiro soma = 0
		inteiro TOTAL_COLUNAS = u.numero_colunas(m)

		// Diagonal só existe para matrizes quadradas
		se (TOTAL_COLUNAS != u.numero_linhas(m)) retorne -1

		// Itera sobre as colunas de forma decrescente e incrementa as linhas "manualmente"
		inteiro i = 0
		para (inteiro j = TOTAL_COLUNAS - 1; j >= 0 ; j--) {
			soma += m[i][j]
			i++
		}

		retorne soma
	}
	
	funcao inicio() {
		/*
		// Matriz Teste
		inteiro matriz[3][3]

		matriz [0][0] = 0
		matriz [0][1] = 0
		matriz [0][2] = 3

		matriz [1][0] = 0
		matriz [1][1] = 3
		matriz [1][2] = 0

		matriz [2][0] = 2
		matriz [2][1] = 0
		matriz [2][2] = 0
		*/
		const inteiro TAM_MATRIZ = 4
		
		inteiro matriz[TAM_MATRIZ][TAM_MATRIZ]

		para(inteiro i = 0; i < TAM_MATRIZ; i++) {
			para(inteiro j = 0; j < TAM_MATRIZ; j++) {
				// Descomentar abaixo para preencher apenas a diagonal principal
				// se (j != TAM_MATRIZ - i - 1) matriz[i][j] = 0 senao
				matriz[i][j] = u.sorteia(1, 9)
			}
		}

		inteiro soma = somaDiagonalSecundaria(matriz)

		se (soma == -1) {
			escreva("ERRO - A matriz não é quadrada.")
			retorne
		}

		escreva("== Matriz sorteada ==\n")
		desenharMatriz(matriz)
		escreva("\n")
		escreva("Soma da diagonal secundária da matriz: ")
		escreva(soma, "\n")
	}
}