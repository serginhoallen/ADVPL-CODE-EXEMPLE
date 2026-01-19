#include 'totvs.ch'
#Include 'Protheus.ch'

/*/{Protheus.doc} MA103BUT
Inclui botoes na Enchoice Bar da inclusao/Classificação de NF Entrada.
@type function
@author Bruno Silva
@since 25/07/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MA103BUT()
	Local _aArea   := GetArea()		
	Local aButtons := {}	
	
	If l103Class .And.  !INCLUI	
		aadd(aButtons,{"BUDGET",   {|| U_FB103COM()},"Pré-Classificar","Pré-Classificar" })		
	EndIf
	aAdd(aButtons,{"CTE Associado", {||U_ShowCte(.t.)} ,"CTE Associado" })  // machado 091020	
	RestArea(_aArea)
Return (aButtons)
