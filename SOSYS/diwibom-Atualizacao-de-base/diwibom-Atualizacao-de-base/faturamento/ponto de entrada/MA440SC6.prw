#include 'protheus.ch'
#include 'parmtype.ch'
#include 'Totvs.ch'

/*--------------------------------------------------------------------------------------------------*
| Func:  MT440VLD()                                                     									 |
| Autor: Valmor Marchi                                              											 |
| Data:  10/11/2021                                                   									 	 |
| Desc:  Ponto de entrada para validação da execução da rotina de processamento da liberação 		 |	
|        automatica de pedido de venda. Executado pelo programa MATA440						        												 |	
|		 https://tdn.totvs.com/pages/releaseview.action?pageId=6784366						 					 |
|																																	 |
| Alterações .:  /                                                            						    |
*--------------------------------------------------------------------------------------------------*/
User Function MA440SC6()
	Local lRet := .T.
/*	
	If !Empty(SC5->C5_BLOQFIN)
		lRet := .F.
	EndIf
*/	
	//20201223 - Marchi - Integração B2B
	If FWCodEmp() == '01'
		If Alltrim(SC5->C5_TPINTEG) == "B2BUNI" .And. (SC5->C5_B2BPAY <> 'AP' .And. SC5->C5_B2BLCOK <> 'S')
			MSGSTOP("Pedido com pagamento não confirmado. Não é possível preparar o Documento de Saída.","Pedido B2B Sem Pagamento")
			lRet := .F.
		EndIf
	EndIf
	
	
Return lRet
