/*
Questão 17 - Média de Altura de Homens e Mulheres

Descrição: Faça um programa que leia a altura e o sexo de 5 pessoas e 
calcule a média da altura das mulheres e dos homens separadamente. 
O programa deve encerrar quando o usuário digitar uma altura negativa.

Aluno: Gabriel Guerço
*/

programa {
	inclua biblioteca Util --> u
	inclua biblioteca Matematica --> m
	
	const inteiro TOTAL_PESSOAS = 5

	funcao real calculaMediaVetor(real vetor[]) {
		real soma = 0
		inteiro totalValidos = 0

		para(inteiro i = 0 ; i < u.numero_elementos(vetor) ; i++) {
			// ignora valores não preenchidos
			se (vetor[i] > 0) {
				soma += vetor[i]
				totalValidos++
			}
		}

		retorne soma/totalValidos
	}
	
	funcao inicio(){	
		real altura
		caracter sexo

		real alturasM[TOTAL_PESSOAS], alturasF[TOTAL_PESSOAS]

		escreva("===== Informe altura e sexo das 5 pessoas =====\n\n")
		para (inteiro i = 0 ; i < TOTAL_PESSOAS ; i++) {
			// Lendo e validando os dados
			escreva("Altura da pessoa ", i+1, " (X.X):")
			leia(altura)

			// Mínimo de 1cm, apenas para não fixar um valor muito arbitrário
			se(altura < 0.01) {
				escreva("\n\tERRO: Altura inválida! Encerrando o programa.\n")
				retorne
			}

			escreva("Sexo da pessoa ", i+1, " (M/F):")
			leia(sexo)

			se(nao (
					sexo == 'M' ou sexo == 'm' ou
					sexo == 'F' ou sexo == 'f'
				)) {
				escreva("\n\tERRO: Sexo inválido (M/F)! Encerrando o programa.\n")
				retorne
			}

			escreva("\n")

			// Armazenando os dados
			se (sexo == 'M' ou sexo == 'm') {
				alturasM[i] = altura
			} senao {
				alturasF[i] = altura
			}
		}

		limpa()

		escreva("===== Médias das Alturas =====")
		escreva("\n\tHomens: ", m.arredondar(calculaMediaVetor(alturasM), 2))
		escreva("\n\tMulheres: ", m.arredondar(calculaMediaVetor(alturasF), 2))
	}
}