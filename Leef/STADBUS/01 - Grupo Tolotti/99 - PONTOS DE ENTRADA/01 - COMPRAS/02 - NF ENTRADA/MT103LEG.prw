#include 'totvs.ch'

/*/{Protheus.doc} MT103LEG
Adiciona novo item na descrição da leganda. Rotina MATA103.
@type function
@author TOTVS RS - Bruno Silva
@since 29/06/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function  MT103LEG()

	Local _aLegenda := PARAMIXB[1]	
	
	//F1_SAGUARD (0=Agurd. Classif.;1=Aguard. Receb.;2=Recebido).
	
	aAdd(_aLegenda, {"BR_BRANCO"    ,"Aguardando Recebimento"})
	
Return _aLegenda