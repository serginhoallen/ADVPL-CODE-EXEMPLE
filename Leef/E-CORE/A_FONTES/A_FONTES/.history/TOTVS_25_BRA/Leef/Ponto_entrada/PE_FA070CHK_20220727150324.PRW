#include "Protheus.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE "TOTVS.CH"
User Function FA070CHK()
	Local aAlias   := GetArea()
	Local cTxtUser := ""
	Local lRet     := .T.
	if SE1->(FieldPos("E1_CBBANCO")) > 0  //testa se foi aplicado o Upstr e Criada as tabelas e campos
		If !Empty(SE1->E1_CBBANCO)
			cTxtUser := "Título enviado para a Cobrança Online Xml. "+CRLF+"Verificar antes de realizar a baixa." + CRLF
			cTxtUser += "Relamente Confirma a Baixa ? "
            If !MsgYesNo(cTxtUser)
                lRet     := .F.
            endif
    	EndIf
		RestArea(aAlias)
	endif
Return lRet
