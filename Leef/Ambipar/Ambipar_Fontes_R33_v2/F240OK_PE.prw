#include 'protheus.ch'
#include 'parmtype.ch'


/*/{Protheus.doc} F240OK
Ponto de Entrada para controle de cancelamento de borderô
@author Fabio S. Assarice	
@since 13/10/2017
@version P11.8
@return Lógico, lRet  Permitindo ou não cancela-lo
@description - Apagar campo personalizado E2_ZDTBORD que vai para o BI
/*/

user function F240OK()
	Local	lRet		:=	.T.
	Local	cAliasQ		:=	GetNextAlias()	
	
	BeginSQL Alias cAliasQ
		SELECT 
			SE2.R_E_C_N_O_ AS E2REC 
		FROM 
			%TABLE:SE2% AS SE2
		WHERE 
			SE2.%NOTDEL%
			AND E2_NUMBOR = %EXP:SEA->EA_NUMBOR%
	EndSQL
	
	While  ! (cAliasQ)->(Eof()) 
		SE2->(dbGoTo((cAliasQ)->E2REC))
		RecLock("SE2",.F.)
			E2_ZDTBORD := StoD(" ")
		MsUnLock()		
		(cAliasQ)->(dbSkip())
	EndDo
	
	(cAliasQ)->(dbclosearea())
	
return(lRet)