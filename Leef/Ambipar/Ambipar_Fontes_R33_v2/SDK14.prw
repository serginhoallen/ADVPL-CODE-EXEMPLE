#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} SDK14
@author wanderson.torrezan
@since 16/09/2019
@version P12
@return Será introduzido na validação de usuário dos campos TS1_PREFIX e TS1_NUMSE2 para impedir duplicidades no financeiro.
/*/
user function SDK14()
	Local	lRet		:= .T.
	Local 	cAliasQry	:= GetNextAlias() 
	Local	cPrefixo	:= M->TS1_PREFIX
	Local	cTitulo		:= M->TS1_NUMSE2
	local   nCount 		:= 0
	
	BeginSQL Alias cAliasQry
		SELECT 
			TS1.R_E_C_N_O_ AS TS1REC
		FROM  
			%TABLE:TS1% TS1
		WHERE
			TS1.%NOTDEL% AND
			TS1.TS1_PREFIX = %EXP:cPrefixo% AND
			TS1.TS1_NUMSE2 = %EXP:cTitulo% 
	EndSQL		 
	(cAliasQry)->(DbGoTop())
	Count To nCount
	(cAliasQry)->(DbGoTop())
	(cAliasQry)->(dbCloseArea())
	
	lRet := (nCount == 0)
	if !lRet
		MsgAlert( 'Prefixo + No. Título já utilizado anteriormente. Verifique a numeração!!!', 'SDK14 - Validação Docs.Obrigatórios' )
	EndIf
	
return(lRet)