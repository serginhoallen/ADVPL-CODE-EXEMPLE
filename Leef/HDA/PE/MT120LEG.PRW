
/*/{Protheus.doc} MT120LEG
Ponto de entrada para inclusão de novo STATUS da legenda
@type function
@author Bruno Silva
@since 16/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT120LEG()     

	Local aArea    := GetArea()
	Local aLegenda := Paramixb[1]
	
	aAdd(aLegenda, {"BR_PINK"		,"Pedido Enviado por e-mail"})
	
	RestArea(aArea)
Return aLegenda