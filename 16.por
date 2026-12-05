/* 
Questão 16 - Contar Números Negativos em um Vetor

Descrição: Escreva uma função que receba um vetor de 10 números e retorne quantos são negativos.

Aluno: Gabriel Guerço
*/

programa {
	inclua biblioteca Util --> u

	funcao inteiro contaNegativosVetor(inteiro vetor[]) {
		inteiro totalNegativos = 0

		para(inteiro i = 0 ; i < u.numero_elementos(vetor) ; i++) {
			se (vetor[i] < 0) totalNegativos++
		}

		retorne totalNegativos
	}

	funcao inicio() {
		const inteiro TAM_VETOR = 10
		inteiro vetor[TAM_VETOR] // = {-1, 0, -2, -3, 0, -4, 0, -5, -6, 0}
		
		para(inteiro i = 0 ; i < TAM_VETOR ; i++) {
			vetor[i] = u.sorteia(-5, 5)
		}
		
		escreva("Total de números negativos no vetor: ", contaNegativosVetor(vetor))
	}
}
