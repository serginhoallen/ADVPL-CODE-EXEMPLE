#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} FA460CON
Ponto de entrada na validacao da condição de pagamentos da liquidacao.

@author Marcelo Ferreira
@since 17/05/2017
*/ 
//-------------------------------------------------------------------
User Function A460VALLIN()
Local lRet 		:= .T.
Local aLiqCol := Paramixb[1]
Local aLiqHdr := Paramixb[2]

lRet := .T.

Return lRet
