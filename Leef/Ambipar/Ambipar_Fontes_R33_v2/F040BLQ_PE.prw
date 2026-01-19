#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} F040BLQ
Ponto de Entrada para bloqueio de rotina no Contas a Receber
@author Fabio S. Assarice	
@since 18/08/2017
@version P11.8
@return Lógico, lRet - Permitir acesso a operação da rotina
@description - Permitir acesso a alterar ou excluir algum título à um determinado grupo de usuários - Solicitado por Thiago Silva e Maria Flavia
/*/

user function F040BLQ()
	Local	lRet		:=	.T.
	
	If ( ALTERA .or. ! INCLUI) .and. ! U_AMBVLDGP("000086")
		Alert("Seu usuário não tem acesso para fazer esta operação! Gr:000086")
		lRet := .F.
	EndIf
	
return(lRet)