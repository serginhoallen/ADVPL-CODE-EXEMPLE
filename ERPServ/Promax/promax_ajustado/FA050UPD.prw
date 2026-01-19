#INCLUDE "TOTVS.CH"

User Function FA050UPD()

	Local lRet := .T.

	if cModulo <> "GFE"
		If AllTrim(SE2->E2_PREFIXO) <> 'EIC' .And. !FwIsInCallStack("MATA953") .And. !INCLUI .And. !ALTERA
			If !(AllTrim(__cUserID) $ AllTrim(GetMV('ES_USRFIN'))) .And. (AllTrim(SE2->E2_TIPO) <> 'PR')
				lRet := .F.
				FwAlertError('Apenas usuários do financeiro podem excluir títulos que não são do tipo PR', 'FA050UPD_R01')
			EndIf
		EndIf
	EndIf

Return lRet
