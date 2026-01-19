#Include 'Protheus.ch'

User Function AMBA045()

Local cQuery := ''    
Local cFilLpz := "'14'" 
Local cTipLpz := "'CTC'"
Local lRet   := .T.

If MsgYesNo('Confirma limpeza de títulos originados pela REPOM do banco Tribanco?')
	CursorWait()
	cQuery := "UPDATE " + RetSqlName("SE2") + " SET D_E_L_E_T_ = '*' "
	cQuery += " WHERE SUBSTRING(E2_FILIAL,1,2) IN ( " + cFilLpz + " )"
	cQuery += "   AND E2_PREFIXO IN ( " + cTipLpz + " ) "
	cQuery += "   AND D_E_L_E_T_ = ' '"
	If TCSqlExec( cQuery ) <> 0
		lRet := .F.
	EndIf
	If lRet 
		cQuery := "UPDATE " + RetSqlName("SE5") + " SET D_E_L_E_T_ = '*' "
		cQuery += " WHERE SUBSTRING(E5_FILIAL,1,2) IN ( " + cFilLpz + " )"
		cQuery += "   AND E5_PREFIXO IN ( " + cTipLpz + " ) "
		cQuery += "   AND D_E_L_E_T_ = ' '"
		If TCSqlExec( cQuery ) <> 0
			lRet := .F.
		EndIf
	EndIf 
	CursorArrow()	
	If lRet
		MsgAlert('Limpeza dos títulos da REPOM finalizada com sucesso!','ATENÇÃO')
	Else
		MsgAlert('Ocorreram erros durante a limpeza. Contate o suporte do sistema!','ATENÇÃO')
	EndIf				
EndIf

Return
