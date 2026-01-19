#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT120BTR
Inclui Botão na tela de Rateio do Pedido de Compra
@author Fabio S. Assarice	
@since 07/07/2017
@version P11.8
@return N/A
@description - Incluir o Botão de Rateio por Arquivo de Texto 
/*/

user function MT120BTR()
	Local 	aRet 		:= 	PARAMIXB[1]
	
	Aadd(aRet,{'RATEIO' ,{|| U_AMBRTCC() },"Rateio TXT/CSV","Rateio TXT/CSV"})
	 
return aRet