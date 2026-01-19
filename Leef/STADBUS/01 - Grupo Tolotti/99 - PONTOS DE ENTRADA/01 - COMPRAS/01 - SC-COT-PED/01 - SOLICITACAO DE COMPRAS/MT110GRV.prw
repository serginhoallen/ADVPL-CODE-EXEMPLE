#include 'totvs.ch'

/*/{Protheus.doc} MT110GRV
No laco de gravação dos itens da SC na função A110GRAVA, executado após gravar o item da SC, 
a cada item gravado da SC o ponto é executado.
@type function
@author Bruno Silva
@since 07/12/2016
@version 1.0
@param PARAMIXB[1], Logico, Indica se esta em processo de copia de SC.
@see http://tdn.totvs.com/display/public/PROT/MT110GRV
/*/
User Function MT110GRV()
	Local aArea := GetArea()
	Local lCopia :=  PARAMIXB[1]
	Local cNumSC := SC1->C1_NUM
	Local dDtAprov := STOD("")
	Local _nRecNo := SC1->(RecNo())	
	
	// Se a solicitação nao estiver liberada, limpa campo de Data da Aprvação
	If SC1->C1_APROV != "L"
		//Grava ou limpa data de aprovação da SC	
		U_FB105COM(cNumSC, dDtAprov, _nRecNo)		
	EndIf
	
	RestArea(aArea)
Return