#Include 'Protheus.Ch'

//==========================================================================================================
// Titulo  : FA050ALT
// Objetivo: Bloqueia alterações no título
// Autor   : Gustavo Augusto Rodrigues
// Data    : 27/06/2024
//==========================================================================================================

User Function FA050ALT()

	Local lRet	:= .T.

	If !__cUserID $ GetMV('ES_USRFIN') .OR. M->E2_TIPO <> 'PR' .AND. cUserName <> FWLeUserlg('E2_USERLGI')
		MsgStop('Apenas o usuário que fez a inclusão pode alterar o título')
		lRet := .F.
	EndIf

Return lRet
