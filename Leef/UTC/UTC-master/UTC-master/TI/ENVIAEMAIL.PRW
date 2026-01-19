
#include "Ap5Mail.ch"
#include "tbiconn.ch"
#include "protheus.ch"
#INCLUDE "TOTVS.CH"

*----------------------------------------------------------------------------------------------


User Function ENVIAEMAIL(cPara,cCopia,cConhCopia,cAssunto,cTexto,lHtml,nCont)



	Local lHtml        := Iif(ValType(lHtml)="U",.f.,lHtml)
	Local lOk          := .F.
	Local cAccount     := ""
	Local cPassword    := ""
	Local cServer      := ""
	Local cDe          := 'Informativos UTC Leaf <noreply@utcleaf.com.br>'
	Local CFILE:=""
	Default nCont   := 1

	If nCont==0
		RPCSetType(3)  //Nao consome licensas
		RpcSetEnv("01","0103",,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automáticas
	EndIf
	cAccount     := GetMv("MV_RELACNT")
	cPassword    := GetMv("MV_RELPSW")
	cServer      := GetMv("MV_RELSERV")

	Connect Smtp Server cServer Account cAccount Password cPassword Result lOk

	If GetMV("MV_BASEINT") != "P"
		cAssunto:="TESTE EM AMBINETE PROTOTIPO " + cAssunto
		cTexto:="TESTE EM AMBINETE PROTOTIPO, FAVOR DESCONSIDERAR O EMAIL  " + cTexto
	EndIf


	If     lOk
		If ! MailAuth(cAccount,cPassword)
			Get Mail Error cErrorMsg
			Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
			Disconnect Smtp Server Result lOk
			if !lOk
				Get Mail Error cErrorMsg
				Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
			endif
			Return ( .f. )
		EndIf
		If !Empty(cCopia)
			if lHtml
				If !Empty(cFile)
					Send Mail From cDe To cPara CC cCopia Subject cAssunto Body cTexto Attachment cFile Result lOk
				Else
					Send Mail From cDe To cPara CC cCopia Subject cAssunto Body cTexto Result lOk
				EndIf
			else
				If !Empty(cFile)
					Send Mail From cDe To cPara CC cCopia Subject cAssunto Body cTexto Format Text Attachment cFile Result lOk
				Else
					Send Mail From cDe To cPara CC cCopia Subject cAssunto Body cTexto Format Text Result lOk
				EndIf
			endif
		Else
			if lHtml
				If !Empty(cFile)
					Send Mail From cDe To cPara BCC cConhCopia Subject cAssunto Body cTexto Attachment cFile Result lOk
				Else
					Send Mail From cDe To cPara BCC cConhCopia Subject cAssunto Body cTexto Result lOk
				EndIf
			else
				If !Empty(cFile)
					Send Mail From cDe To cPara BCC cConhCopia Subject cAssunto Body cTexto Format Text Attachment cFile Result lOk
				Else
					Send Mail From cDe To cPara BCC cConhCopia Subject cAssunto Body cTexto Format Text Result lOk
				EndIf
			endif
		EndIf
		If ! lOk
			Get Mail Error cErrorMsg
			Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
		EndIf
	Else
		Get Mail Error cErrorMsg
		Help("",1,"AVG0001057",,"Error: "+cErrorMsg,2,0)
	EndIf
	Disconnect Smtp Server
If nCont==0
		RpcClearEnv()
	EndIf
Return
