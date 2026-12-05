/*
Questão 5 - Ordenação de um vetor sem biblioteca 

Descrição: Crie um algoritmo que leia um vetor de 10 
posições e depois ordene seus valores em ordem crescente
sem usar funções prontas ou bibliotecas.

Aluno: Felipe Braga Gomes
*/


programa {
	const inteiro TAM_VETOR = 10

	funcao inicio() {
		inteiro numeros[TAM_VETOR]

		para (inteiro i = 0; i < TAM_VETOR; i++) {
			escreva("Insira o ", i + 1, "º elemento do vetor: ")
			leia(numeros[i])
		}
		
		limpa()
		escreva("Vetor original: ")
		imprime_vetor(numeros)

		ordena(numeros)

		escreva("\nVetor ordenado: ")
		imprime_vetor(numeros)
	}

	funcao imprime_vetor(inteiro vetor[]) {
		escreva("|")
		para (inteiro i = 0; i < TAM_VETOR; i++) {
			escreva(vetor[i], "|")
		}
	}

	// adaptacao do algoritmo de bubble sort
	funcao ordena(inteiro vetor[]) {
		logico trocou
		inteiro aux

		faca {
			trocou = falso
			para (inteiro i = 1; i < TAM_VETOR; i++) {
				se (vetor[i - 1] > vetor[i]) {
					aux = vetor[i]
					vetor[i] = vetor[i - 1]
					vetor[i - 1] = aux
					trocou = verdadeiro
				}
			}
		} enquanto (trocou)
	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 779; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */