#include "protheus.ch"
/*/{Protheus.doc} MT450ITE
Ponto de entrada acionado na passagem de item na liberação de credito estoque automatica.
@type function
@version  
@author tevez
@since 04/08/2021
@return variant, return_description
/*/
User function MT450ITE

	Local aSC9area := SC9->( GetArea() )
	Local aArea    := GetArea()

	Local cAlias  := ParamIXB[1]

	if SuperGetMV("MV_SPARK",.F.)

		DBSelectArea("SC9")
		DBGoto((cAlias)->RECNO)
		U_MT450DRES(SC9->C9_PRODUTO,SC9->C9_LOCAL) //chamada da função que trata as reservas.
	endif
	RestArea(aSC9area)
	RestArea(aArea)
Return
