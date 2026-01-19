#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A261TOK
O ponto sera disparado no inicio da chamada da funcao de validacao
geral dos itens digitados. Serve para validar se o movimento pode
ser efetuado ou nao.

@type function
@author Jean Rehermann
@since 07/08/2020
@version P12.1.17

@return _lRet
/*/

User Function A261TOK()

	Local _lRet := .T.
	Local nX    := 0

	If IsInCallStack("MATA261") .And. !( IsInCallStack("U_KLLA107T") .Or.;
										 IsInCallStack("U_KLLTW01" ) .Or.;
										 IsInCallStack("U_KLLTW02" ) .Or.;
										 IsInCallStack("U_KLLP520" ) .Or.;
										 IsInCallStack("U_KLLTRMIG") )

		For nX := 1 To Len(aCols)

			If !( Empty( aCols[nX,1] ) .Or. Empty( aCols[nX,6] ) ) .And. AllTrim(aCols[nX,1]) != AllTrim(aCols[nX,6])
				MsgAlert("Produto de destino deve ser igual ao produto de origem! Linha: "+ cValToChar(nX))
				_lRet   := .F.
				Exit
			EndIf

		Next

	EndIf

Return( _lRet )
