
/*
| Projeto | ONDACOM
|---------|--------------------------------------------------------------------
| Funcao  | MTALCFIM  | Autor | Henrique Martins         | Data | 15/12/2024
|---------|--------------------------------------------------------------------
| Descr.  | Ponto de entrada para ALTERAR BLOQUEIO DE ALÇADA COMPRA MTALCFIM
|         | 
|---------|--------------------------------------------------------------------
| Param.  | NIL
|---------|--------------------------------------------------------------------
| Retorna | NIL
-------------------------------------------------------------------------------
*/
User function MTALCFIM()

	Local aDocto    := ParamIXB[1]
	Local dDataRef  := ParamIXB[2]
	Local nOper     := ParamIXB[3]
	Local cDocSF1   := ParamIXB[4]
	Local lResiduo  := ParamIXB[5]
	Local lRet      := .T.

//Customizações do usuário

	If aDocto[2] == "IP" .AND. FwIsInCallStack('MATA120')

		IF ALTERA

			If !_lAltQtd .or. !_lAltPgt .or. !_lAltPrc
				lRet      := .F.
			EndIf

		EndIf

	EndIf

Return(lRet)
