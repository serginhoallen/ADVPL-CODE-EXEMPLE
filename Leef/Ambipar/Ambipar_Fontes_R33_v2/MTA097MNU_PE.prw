#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA097MNU
Ponto de Entrada para acrescentar rotinas à Liberação de Dctos.
@author Fabio S. Assarice	
@since 15/08/2017
@version P11.8
@return N/A
@description - Incluir o Botão para envio de e-mail - Solicitado por Victor B.
/*/

user function MTA097MNU()
	aAdd(aRotina,{ "Enviar E-mail", "U_COMAZ002()", 0 , 6, 0, .F.})	 
return