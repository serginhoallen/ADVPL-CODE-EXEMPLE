#Include 'Protheus.Ch'

//==========================================================================================================
// Titulo  : FA050ALT
// Objetivo: Bloqueia alterações no título
// Autor   : Gustavo Augusto Rodrigues
// Data    : 27/06/2024
//==========================================================================================================

User Function FA050ALT()

	Local lRet	:= .T.

	if cModulo <> "GFE"
		If (AllTrim(SE2->E2_PREFIXO) <> 'EIC') .And. !FwIsInCallStack("MATA953") .And. !(AllTrim(__cUserID) $ AllTrim(GetMV('ES_USRFIN'))) .And. (AllTrim(SE2->E2_TIPO) <> 'PR')
			lRet := .F.
			FwAlertError('Apenas usuários do financeiro podem alterar títulos que não são do tipo PR', 'FA050ALT_R01')
		EndIf
	EndIf

Return lRet
