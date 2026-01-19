#include 'protheus.ch'
#include 'parmtype.ch'
#include 'Totvs.ch'

/*--------------------------------------------------------------------------------------------------*
| Func:  MA440VLD()                                                     							|
| Autor: Valmor Marchi                                              								|
| Data:  23/12/2020                                                   								|
| Desc:  O ponto de entrada Ma440VLD será executado na confirmação da liberação de um pedido de     |
|		 vendas e será utilizado para que o usuário possa realizar validações antes de efetuar a    |
|		 autorização de liberação. 						        									|
|		 https://tdn.totvs.com/pages/releaseview.action?pageId=6784532								|
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/
User Function MA440VLD()
	Local lRet := .T.
/*	
	If !Empty(SC5->C5_BLOQFIN)
		lRet := .F.
	EndIf
*/	
	//20201223 - Marchi - Integração B2B
	If FWCodEmp() == '01'
		If Alltrim(SC5->C5_TPINTEG) == "B2BUNI" .And. (SC5->C5_B2BPAY <> 'AP' .And. SC5->C5_B2BLCOK <> 'S')
			If UPPER(UsrRetName(__CUSERID)) $ "DIOGO|ADMINISTRADOR|FATURAMENTO|JANETE" 
				If MsgYesNo("Pedido com pagamento não confirmado. Deseja liberar mesmo assim?", "Pedido B2B Sem Pagamento")
					lRet := .T.

					Reclock("SC5",.F.)
						SC5->C5_B2BPAY := "AP"
						SC5->C5_DTSTATS := DTOS(Date())	
						SC5->C5_MENNOTA := "COMPRA B2B PAGAMENTO JA REALIZADO (LM)"
					MsUnlock("SC5")

				Else
					lRet := .F.
				EndIf
			Else
				MSGSTOP("Pedido com pagamento não confirmado. Não é possível preparar o Documento de Saída.","Pedido B2B Sem Pagamento")
				lRet := .F.
			EndIf
		EndIf
		
	EndIf
	
	
Return lRet
