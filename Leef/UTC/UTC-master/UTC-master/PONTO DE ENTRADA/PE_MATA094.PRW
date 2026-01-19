

#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#INCLUDE "TOPCONN.CH"
#Include 'Protheus.ch'
USER FUNCTION MATA094()
	Local aParam     := PARAMIXB
	Local xRet       := .T.
	Local oObj       := Nil
	Local cIdPonto   := ''
	Local cIdModel   := ''
	Local nOper      := 0
	Local cCampo     := ''
	Local cTipo      := ''

	//Se tiver parâmetros
	If aParam <> NIL
		ConOut("> "+aParam[2])

		//Pega informações dos parâmetros
		oObj     := aParam[1]
		cIdPonto := aParam[2]
		cIdModel := aParam[3]

		//Valida a abertura da tela
		If cIdPonto == "MODELVLDACTIVE"
			nOper := oObj:nOperation
            
			//Se for Exclusão, não permite abrir a tela
			If nOper == 5
				xRet := .F.
			EndIf
		
			//Pré configurações do Modelo de Dados
		ElseIf cIdPonto == "MODELPRE"
			xRet := .T.

			//Pré configurações do Formulário de Dados
		ElseIf cIdPonto == "FORMPRE"
			nOper  := oObj:GetModel(cIdPonto):nOperation
			cTipo  := aParam[4]
			cCampo := aParam[5]

			//Se for Alteração
			If nOper == 4
				//Não permite alteração dos campos chave

			EndIf

			//Adição de opções no Ações Relacionadas dentro da tela
		ElseIf cIdPonto == 'BUTTONBAR'
			/*xRet := {}
			aAdd(xRet, {"* Titulo 1", "", {|| Alert("Botão 1")}, "Tooltip 1"})
			aAdd(xRet, {"* Titulo 2", "", {|| Alert("Botão 2")}, "Tooltip 2"})
			aAdd(xRet, {"* Titulo 3", "", {|| Alert("Botão 3")}, "Tooltip 3"})
*/
			//Pós configurações do Formulário
		ElseIf cIdPonto == 'FORMPOS'
			xRet := .T.

			//Validação ao clicar no Botão Confirmar
		ElseIf cIdPonto == 'MODELPOS'
			//Se o campo de contato estiver em branco, não permite prosseguir


			//Pré validações do Commit
		ElseIf cIdPonto == 'FORMCOMMITTTSPRE'

			//Pós validações do Commit
		ElseIf cIdPonto == 'FORMCOMMITTTSPOS'

			//Commit das operações (antes da gravação)
		ElseIf cIdPonto == 'MODELCOMMITTTS'

			//Commit das operações (após a gravação)
		ElseIf cIdPonto == 'MODELCOMMITNTTS'
		//	nOper := oObj:nOperation

			//Se for inclusão, mostra mensagem de sucesso
			If (nOper == 3 .OR. nOper == 4)
			
			DbSelectArea("SCR")
			cStrSql := "UPDATE "+ RETSQLNAME("SCR") 
			cStrSql += " SET CR_OBS ='" + SCR->CR_OBS + "'"
			cStrSql += " WHERE CR_FILIAL = '"+SCR->CR_FILIAL +"' AND "
			cStrSql += " CR_NUM = '"+SCR->CR_NUM +"'"   

			lResult := TCSQLEXEC(cStrSql)
			If lResult < 0
				Return MsgStop("Erro durante a Inclusão ou Alteração: " + TCSQLError())
			EndIf 
			 TCUnlink()
			EndIf
			
			
			

		EndIf
	EndIf

RETURN xRet

