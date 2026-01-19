/*/{Protheus.doc} MT120COR
PE para adicionar novas cores na leganda do browse do pedido de venda.
@type function
@author Bruno Silva
@since 16/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT120COR()
	Local aArea := GetArea()
	Local aCores := {}
	Local i     
	aAdd(aCores, { " !Empty(SC7->C7_HENVMAI) .and. SC7->C7_QUJE = 0 .And. SC7->C7_HWFENVI == 'S' ","BR_PINK"}) //-- PEDIDO ENVIADO PARA O FORNECEDOR
	
	For i := 1 To Len(Paramixb[1])
		aAdd(aCores, { Paramixb[1][i][1] 	, Paramixb[1][i][2]}) //-- Pedido Usado em Pre-Nota	
	Next
	
	RestArea(aArea)
Return aCores