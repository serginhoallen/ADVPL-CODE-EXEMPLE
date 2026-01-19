#include 'protheus.ch'


/*/{Protheus.doc} FISTRFNFE
//Ponto de entrada - adiciona botoes na enchoice do Nfe-Sefaz
@author Celso RFene
@since 21/06/2019
@version 1.0
@type function
/*/
User Function FISTRFNFE()

	If cEmpAnt == "01"
		aadd(aRotina,{'# Env. Danfe','u_xAutoDanfe()' , 0 , 3,0,NIL})
	EndIf
	
Return()