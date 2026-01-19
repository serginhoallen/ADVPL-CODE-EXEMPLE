#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT120BTR
Inclui Botão na tela de Rateio do Pedido de Compra
@author Henrique Martins - Conecta Erp	
@since 13/09/2022
@version P11.8
@return N/A
@description - Incluir o Botão de Rateio por Arquivo de Texto 
/*/

user function MT120BTR()
	Local 	aRet 		:= 	PARAMIXB[1]
	
	Aadd(aRet,{'RATEIO' ,{|| U_AMBRTCC() },"Rateio TXT/CSV","Rateio TXT/CSV"})
	 
return aRet
