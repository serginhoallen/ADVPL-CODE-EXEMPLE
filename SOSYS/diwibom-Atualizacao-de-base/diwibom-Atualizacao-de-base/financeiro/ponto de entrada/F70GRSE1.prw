#INCLUDE "PROTHEUS.CH"

/*--------------------------------------------------------------------------------------------------*
| Func:  F70GRSE1()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  03/10/2020                                                   								|
| Desc:  O ponto de entrada F70GRSE1 é chamado após a baixa do título a receber(Manual ou Automática).|
		 https://tdn.totvs.com/display/public/mp/F70GRSE1+-+Referente+a+baixa+proveniente+do+CNAB+--+34779|
		 
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function F70GRSE1()
	//20201002 - Marchi - Atualização do limite de crédito do cliente no B2B
	_aArea := GetArea()
	
	If FwCodEmp() = '01'
		DbSelectArea("SA1")
		DbSetOrder(1)
		If SA1->(DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
			//U_DWPB2B06(SA1->A1_COD, SA1->A1_LOJA,SA1->A1_LC)	
		EndIf
		SA1->(DbCloseArea())
	EndIf
	
	RestArea(_aArea)

Return