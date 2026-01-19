#include "protheus.ch" 
#include "topconn.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} ATFA012
Ponto de Entrada na Inclusão do Ativo Imobilizado
@author  Totvs
@since   02/05/2024
@obs 	 Konecta
@version P12
/*/
//-------------------------------------------------------------------
User Function ATFA012()

Local aArea			:= GetArea()
Local xRet 			:= .T.
Local aParam     	:= ParamIxb
Local oObj       	:= Nil
Local cIdPonto   	:= ""
Local cIdModel   	:= ""
Local cSerie		:= ""

If aParam <> Nil

	oObj       := aParam[1]
	cIdPonto   := aParam[2]
	cIdModel   := aParam[3]
	
	If AllTrim(cIdPonto) == "MODELPOS" //Na validação total do modelo.

		cSerie	  := POSICIONE("SNG",1,xFilial("SNG")+M->N1_GRUPO,"NG_XSERIE")
		
		If !FUNNAME() $ 'MATA103|U_GATI001' .AND. (INCLUI .or. ALTERA) 
			If Empty(M->N1_XSERIE) .AND. cSerie == 'S'
				Help(NIL, NIL, "HELP", NIL, "O campo série é obrigatório para o Grupo de Bens informado!", 1, 0, NIL, NIL, NIL, NIL, NIL, {"Favor preencher o campo série."})
				xRet := .F.
			EndIf

			/*If Empty(M->N1_LOCAL)
				Help(NIL, NIL, "HELP", NIL, "O campo de Endereço é obrigatório!", 1, 0, NIL, NIL, NIL, NIL, NIL, {"Favor preencher o campo Endereço."})
				xRet := .F.
			EndIf*/

		EndIf

	ElseIf cIdPonto == 'MODELPRE' // Antes da alteração de qualquer campo do modelo. 

		xRet := .T.

	ElseIf cIdPonto == 'FORMPRE' // Antes da alteração de qualquer campo do formulário. 

		xRet := .T.

	ElseIf cIdPonto == 'FORMPOS' // Na validação total do formulário. 

		xRet := .T.

	ElseIf cIdPonto == 'FORMLINEPRE' // Antes da alteração da linha do formulário FWFORMGRID. 

		xRet := .T.

	ElseIf cIdPonto == 'FORMLINEPOS' // Na validação total da linha do formulário FWFORMGRID. 

		xRet := .T.

	ElseIf cIdPonto == 'MODELCANCEL' // No cancelamento do botão. 

		xRet := .T.

	ElseIf cIdPonto == 'FORMCOMMITTTSPRE' // Antes da gravação da tabela do formulário. 

		xRet := .T.

	ElseIf cIdPonto == 'FORMCOMMITTTSPOS' // Após a gravação da tabela do formulário. 

		xRet := .T.

	ElseIf cIdPonto == 'MODELCOMMITTTS' // Após a gravação total do modelo e dentro da transação. 

		xRet := .T.

	ElseIf cIdPonto == 'MODELCOMMITNTTS' // Após a gravação total do modelo e fora da transação. 

		xRet := .T.

	ElseIf cIdPonto == 'BUTTONBAR' // Acessar os dados do Grid em Rotinas MVC e criar botão na enchoicebar 

		xRet := .T. 

	EndIf

EndIf

RestArea(aArea)

Return(xRet)
