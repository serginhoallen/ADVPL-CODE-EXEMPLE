#include "protheus.ch"
#include "topconn.ch"
/*/{Protheus.doc} A010TOK
* Autor:	 PAULO ROBERTO SOARES
* Criação:  03/05/2016
* Descrição: Pontos de Entrada para duplicar o cadastro do produto para a filial 0102
* Alteração: Sérgio Simões   ---> Chamado 65154
* Data:      04/04/2023
* Descrição: Alteração no cadastro do produto da MATRIZ -> todas filial. 
* @type function
* @version  12.1.33
* @author leef.sergio
* @since 05/04/2023
* @return variant, nil
/*/
User Function A010TOK
	Local aArea := GetArea()                            // Pega a area a qual trabalha
	Local lRet  := .T.
	Local cCod  := SB1->B1_COD                          // Atribui o codigo do produto a variavel
	Local cFil  := ""                                   // Vai receber as filiais
	Local aPar  := STRTOKARR(GetMV("LF_COPIAB1") , ";") // Vai pegar as filiais no parametro
	local nBusca

	if xfilial("SB1")<>"0101"                           // Vai validar se esta na matriz
		return .T.
	endif
                                                        
	if ALTERA .and. !INCLUI                             // SE Altera e NÃO Inclui    
	                                                    // Atribui a memoria que esta nos campos nas variaveis
		cB1DESC    := M->B1_DESC                        
		cB1TIPO    := M->B1_TIPO
		cB1UM      := M->B1_UM
		cB1CODBAR  := M->B1_CODBAR
		cB1SEGUM   := M->B1_SEGUM
		cB1CONV    := M->B1_CONV
		cB1TIPCONV := M->B1_TIPCONV
		cB1POSIPI  := M->B1_POSIPI
		cB1QE      := M->B1_QE
		cB1REGMS   := M->B1_REGMS
		cB1MCONTRO := M->B1_MCONTRO
		cB1PESBRU  := M->B1_PESBRU
		cB1ETIQ    := M->B1_ETIQ
		cB5CEME    := M->B5_CEME
		cB5MVOLUME := M->B5_MVOLUME

		For nBusca:= 1 to Len(aPar)                      // Busca o elemento no parametro a atribui a filial a variavel 
			cFil := aPar[nBusca]
			DBSELECTAREA("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(cFil + cCod  ))
				RecLock("SB1",.F.)
				SB1->B1_DESC    := cB1DESC
				SB1->B1_TIPO    := cB1TIPO
				SB1->B1_UM      := cB1UM
				SB1->B1_TIPCONV := cB1TIPCONV
				SB1->B1_POSIPI  := cB1POSIPI
				SB1->B1_QE      := cB1QE
				SB1->B1_REGMS   := cB1REGMS
				SB1->B1_MCONTRO := cB1MCONTRO
				SB1->B1_PESBRU  := cB1PESBRU
				SB1->BQ_ETIQ    := cB1ETIQ
				SB1->B5_CEME    := cB5CEME
				SB1->B5_MVOLUME := cB5MVOLUME
				SB1->(DBUnlock())
				//-------------------------------------//
				DBSELECTAREA("SB5")
				SB5->(DbSetOrder(1))
				if SB5->(DbSeek(cFil + cCod  ))
					RecLock("SB5",.F.)
					SB5->B5_CEME    := cB5CEME
					SB5->B5_MVOLUME := cB5MVOLUME
					SB5->(DBUnlock())
				endif
			endif
		next
		RestArea(aArea)
	endif
Return lRet
