// lUCAS HENRIQUE BORGES
// ALLAN PIERRY DE MELO MARQUES

programa {

// variaveis globais para serem acessadas em mais de uma funcao
	inteiro vitoriasJogador1 = 0, vitoriasJogador2 = 0
	inteiro turno = 0

// funcao para verificar onde o jogador fez ponto: horizontal, vertical ou diagonal
  funcao logico verificaVitoria (cadeia tabela[][]){
   

    se (tabela[0][0] == tabela[0][1] e tabela[0][1] == tabela[0][2] e (tabela[0][0] == "X" ou tabela[0][0] == "O") ){
    	   turno = turno + 1
        retorne verdadeiro
    }
    
    senao se (tabela[1][0] == tabela[1][1] e tabela[1][1] == tabela[1][2] e (tabela[1][0] == "X" ou tabela[1][0] == "O") ){
      turno = turno + 1
      retorne verdadeiro
    }
    
    senao se (tabela[2][0] == tabela[2][1] e tabela[2][1] == tabela[2][2] e (tabela[2][0] == "X" ou tabela[2][0] == "O")){
    	 turno = turno + 1
      retorne verdadeiro
    }

     senao se (tabela[0][0] == tabela[1][0] e tabela[1][0] == tabela[2][0] e (tabela[0][0] == "X" ou tabela[0][0] == "O")){
      turno = turno + 1
      retorne verdadeiro
    }
    
    senao se (tabela[0][1] == tabela[1][1] e tabela[1][1] == tabela[2][1] e (tabela[0][1] == "X" ou tabela[0][1] == "O")){
    	 turno = turno + 1
      retorne verdadeiro
    }
    
    senao se (tabela[0][2] == tabela[1][2] e tabela[1][2] == tabela[2][2] e (tabela[0][2] == "X" ou tabela[0][2] == "O")){
    	 turno = turno + 1
      retorne verdadeiro
    }

     senao se (tabela[0][0] == tabela[1][1] e tabela[1][1] == tabela[2][2] e (tabela[0][0] == "X" ou tabela[0][0] == "O") ){
      turno = turno + 1
      retorne verdadeiro
    }
    
    senao se (tabela[0][2] == tabela[1][1]  e tabela[1][1] == tabela[2][0] e (tabela[0][2] == "X" ou tabela[0][2] == "O")){
    	 turno = turno + 1
      retorne verdadeiro
    }

    retorne falso
}


// funcao que a cada jogada reescreve o tabuleiro mostrando onde cada jogador está
  funcao reescreverTabuleiro(inteiro casa, inteiro vezJogador, cadeia &tabela[][]) {
    cadeia jogador
    
    
    se (vezJogador % 2 == 0){  
      jogador = "O"
    }
    senao {
      jogador = "X"
    }

    se (casa == 1){
      tabela[0][0] = jogador
    }
    senao se (casa == 2){
      tabela[0][1] = jogador
    }
    senao se (casa == 3){
      tabela[0][2] = jogador
    } 
    senao se (casa == 4){
      tabela[1][0] = jogador
    }    
    senao se (casa == 5){
      tabela[1][1] = jogador
    }  
    senao se (casa == 6){
      tabela[1][2] = jogador
    }  
    senao se (casa == 7){
      tabela[2][0] = jogador
    } 
    senao se (casa == 8){
      tabela[2][1] = jogador
    } 
    senao se (casa == 9){
      tabela[2][2] = jogador
    } 



  escreva("\n")
  escreva("    ", tabela[0][0] ," | ",tabela[0][1] ," | ",tabela[0][2], "\n")
  escreva("   ___|___|____\n")
  escreva("    ", tabela[1][0] ," | ",tabela[1][1] ," | ",tabela[1][2], "\n")
  escreva("   ___|___|____\n")
  escreva("    ", tabela[2][0] ," | ",tabela[2][1] ," | ",tabela[2][2], "\n")
  escreva("      |   |    \n")

}

// funcao para alternar a vez dos jogadores

  funcao jogarPartida() {
  inteiro casa
  cadeia tabela[3][3]
  logico vitoria = verdadeiro
  inteiro player = 1
  logico vencedor 
  
 

  tabela[0][0] = "¹"
  tabela[0][1] = "²"
  tabela[0][2] = "³"

  tabela[1][0] = "⁴"
  tabela[1][1] = "⁵"
  tabela[1][2] = "⁶"

  tabela[2][0] = "⁷"
  tabela[2][1] = "⁸"
  tabela[2][2] = "⁹"


  escreva("\n")
  escreva("    ", tabela[0][0] ," | ",tabela[0][1] ," | ",tabela[0][2], "\n")
  escreva("   ___|___|____\n")
  escreva("    ", tabela[1][0] ," | ",tabela[1][1] ," | ",tabela[1][2], "\n")
  escreva("   ___|___|____\n")
  escreva("    ", tabela[2][0] ," | ",tabela[2][1] ," | ",tabela[2][2], "\n")
  escreva("      |   |    \n")


	enquanto(vitoria == verdadeiro) {

		se(player == 1) {
			escreva("\nJogador 1 insira o número da casa que você deseja escrever (1 ao 9): ")
			leia(casa)
			reescreverTabuleiro(casa, player, tabela)

			vencedor = verificaVitoria(tabela)

			se(vencedor == verdadeiro) {
				escreva("\nO jogador 1 venceu!\n\n")
				vitoriasJogador1 = vitoriasJogador1 + 1
				vitoria = falso
				menu()
			}
				
			player = player + 1
		}

		senao {
			escreva("\nJogador 2 insira o número da casa que você deseja escrever (1 ao 9): ")
			leia(casa)
			reescreverTabuleiro(casa, player, tabela)

			vencedor = verificaVitoria(tabela)

			se(vencedor == verdadeiro) {
				escreva("\nO jogador 2 venceu!\n\n")
				vitoriasJogador2 = vitoriasJogador2 + 1
				vitoria = falso
				menu()
			}
			
			player = player - 1
			}
	    }
  }


// exibe o menu inicial
  funcao menu() {

  	logico rep = verdadeiro 
  	inteiro opcao

  	enquanto (rep == verdadeiro) {

  		escreva("\n------- BEM VINDO AO JOGO DA VELHA -------\n")
  		escreva("\nEscolha uma opção abaixo para continuar:\n")
  		escreva("\n1 - Jogar Partida \n")
  		escreva("\n2 - Ver placar de vencedores X e O \n")
  		escreva("\n3 - Sair do programa \n")
  		leia(opcao)

  		se (opcao > 3 ou opcao < 1) {
  			escreva("Escreva opção inválida")
  			rep = verdadeiro
  		}

  		senao se (opcao == 1) {
  			jogarPartida()
  			rep = falso
  		}

  		senao se (opcao == 2) {
  			verificaPlacar(vitoriasJogador1, vitoriasJogador2)
  			rep = falso
  		}

  		senao {
  			turnoPartida(turno)
  			rep = falso
  		}
  		
  	}
  }

// exibe o placar quando chamada
  funcao verificaPlacar(inteiro jogadorX, inteiro jogadorO) {

  		escreva("\n-------PLACAR DOS JOGADORES--------\n")
  		escreva("JOGADOR X: ", jogadorX , " vitórias\n")
  		escreva("JOGADOR O: ", jogadorO , " vitórias\n")
  		menu()
  }


// exibe turno
funcao turnoPartida (inteiro rodada) {
	escreva("Quantidade de partidas: ", rodada)
}


  funcao inicio() {

  	menu()

  } 
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 5728; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */