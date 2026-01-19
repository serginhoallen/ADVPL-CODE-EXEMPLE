#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} GRVCT4
Ponto de entrada para verificar se atualiza Saldos 
@author Fabio S. Assarice	
@since 22/05/2017
@version P11.8
@return Logico, Caso retorne falso o processo continua porém os Saldos não serão atualizados
@description - Agilizar a apuração de resultado - Estava demorando mais de 2 dias, com esse PE demora 15 min.
/*/

User Function GRVCT4()
	Local	lRet    	:=    .F.

Return(lRet)


