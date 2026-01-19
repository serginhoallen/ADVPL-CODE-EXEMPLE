#include "Protheus.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE "TOTVS.CH"
User Function FA070CHK()
	Local aAlias   := GetArea()
	Local cTxtUser := ""
	Local lRet     := (!(U_InCox() ))
	if !(lRet)	
		cTxtUser := "Título enviado para a Cobrança Online Xml. "+CRLF+"Verificar antes de realizar a baixa." + CRLF
		cTxtUser += "Realmente Confirma a Baixa ? "
        If MsgYesNo(cTxtUser)
            lRet     := .T.
        endif
	endif		
	RestArea(aAlias)
Return lRet
