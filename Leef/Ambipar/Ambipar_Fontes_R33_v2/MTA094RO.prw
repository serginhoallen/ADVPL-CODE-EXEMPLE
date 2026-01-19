#include 'protheus.ch'


/*/{Protheus.doc} MTA094RO
O Ponto de Entrada MTA094RO, localizado na rotina de Liberação de Documento, permite adicionar opções no item Outras Ações.
O Ponto de Entrada MTA094RO será executado no momento em que é montado o Array aRotina dentro da função MenuDef().
			Esta rotina substitui a MTA097MNU_PE.PRW
@author Wanderson Torrezan	
@since 27/12/2018
@version P12.1.7
@return aRotina
@description - Incluir o Botão para envio de e-mail - Solicitado por Victor B.
/*/
user function MTA094RO()
	Local aRotina:= PARAMIXB[1]
	aAdd(aRotina,{ "Enviar E-mail", "U_COMAZ002()", 0 , 6, 0, .F.})	 
return(aRotina)