#INCLUDE "MATR110.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"
User Function EnvReport(cArquivo,mv_par15,cPedDe,cPedAte)

	Local cFornemail  := iif(!Empty(mv_par15),buscaforn(mv_par15),Space(5000) )
	Local cBody       := iif(!Empty(mv_par15),montabody(mv_par15,cPedDe,cPedAte),Space(5000) )

	static cC7DE := cPedDe
	static cC7ATE := cPedAte

	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oGet1","oGet2","oBtn1","oBtn2")

	if !Empty(cFornemail)
		cFornemail := cFornemail + Space(5000)
	endif

	oDlg1      := MSDialog():New( 256,379,598,842,"Relatório Pedido de Compras",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 016,096,{||"Envio do relatório"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
	oSay2      := TSay():New( 044,024,{||"Para:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay3      := TSay():New( 068,020,{||"Corpo:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)

// Usando TMultiGet para o campo de e-mails
	@ 044,048 GET oGet1 VAR cFornemail MEMO SIZE 144,020 OF oDlg1 PIXEL

	@ 068,048 GET oGet2 VAR cBody MEMO SIZE 144,058 OF oDlg1 PIXEL

	oBtn1      := TButton():New( 140,132,"Cancelar",oDlg1,{ ||oDlg1:End() },037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 140,176,"Enviar",oDlg1,{ || IIF(FWMsgRun(, {|oSay| sendcomail(cArquivo,AllTrim(cFornemail),AllTrim(cBody)) }, "Processando", "Enviando E-Mail"),oDlg1:End(),oDlg1:End()) },037,012,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)

Return

static function sendcomail(cArquivo,cFornemail,cBody)


	Local cPdfRelatorio := GetTempPath() + "totvsprinter\" + cArquivo
	Local cPdfExtra     := "\anexos\Condições Gerais de Contratação - Brasal Energia.pdf"
	Local cEmail        := alltrim(cFornemail)
	Local nRet          := 0
	Local oSrv, oMsg
	Local cFrom         := AllTrim(GetMV("MV_RELACNT"))
	Local cUser         := cFrom
	Local cPass         := AllTrim(GetMV("MV_RELPSW"))
	Local cSrvFull      := AllTrim(GetMV("MV_RELSERV"))
	Local cServer       := ""
	Local cSepara       := ";"
	Local aEmail        := {}
	Local nPort         := 0
	Local nX        := 0
	Local nTimeOut      := GetMV("MV_RELTIME")
	Local lUsaTLS       := .T.
	Local lRet          := .F.

	Static cTitulo  := ""

	__CopyFile(cPdfRelatorio, "\anexos\"+cArquivo)

	If Empty(cBody)
		cBody := "Emissao dos pedidos de compras ou autorizacoes de entrega cadastrados e que ainda nao foram impressos"
	EndIf

	If Empty(cEmail)
		MsgAlert("E-mail não informado!")
		Return
	endif

	cPdfRelatorio := "\anexos\"+cArquivo

	// Aguarda gravação do arquivo
	Sleep(2000)

	// Verifica se o PDF foi gerado
	If !File(cPdfRelatorio)
		MsgAlert("Erro: PDF do relatório não foi gerado!" + CRLF + "Caminho: " + cPdfRelatorio)
		Return
	EndIf

	aEmail := StrTokArr(cEmail,cSepara)

	For nX := 1 to len(aEmail)

		// Valida e-mail
		if !IsEmail(aEmail[nX])
			MsgAlert("E-mail "+aEmail[nX]+" não é valido!")
			Return
		EndIf

		if cC7DE == cC7DE
			cTitulo := "Condições Gerais de Compra - REF: "+alltrim(cC7DE)
		else
			cTitulo := "Condições Gerais de Compra - REF: "+alltrim(cC7DE) +" até "+ alltrim(cC7ATE)
		endif

		if cBody == cCorpo
			cBody := ' <html> '+ CRLF
			cBody += ' <head> '+ CRLF
			cBody += ' </head> '+ CRLF
			cBody += ' <body> '+ CRLF
			cBody += ' <p> Prezado(a) '+cNomeForn + CRLF
			cBody += ' <br> '+ CRLF
			IF cC7DE == cC7ATE
				cBody += ' <p> Em continuidade ao processo de aquisição referente ao pedido '+alltrim(cC7DE)+', encaminhamos abaixo as Condições Gerais de Compra aplicáveis a esta negociação.' + CRLF
			else
				cBody += ' <p> Em continuidade ao processo de aquisição referente aos pedidos '+alltrim(cC7DE)+' até o pedido '+alltrim(cC7ATE)+', encaminhamos abaixo as Condições Gerais de Compra aplicáveis a esta negociação.' + CRLF
			endif
			cBody += ' <br> '+ CRLF
			cBody += ' <p> Solicitamos a gentileza de confirmar o recebimento e ciência das condições. Caso haja dúvidas ou necessidade de esclarecimentos, estamos à disposição para tratativas.'+ CRLF
			cBody += ' <br> '+ CRLF
			cBody += ' <p> Importante: A aceitação das condições gerais é requisito para continuidade do processo de compra.'+ CRLF
			cBody += ' <br> ' + CRLF
			cBody += ' </body> '+ CRLF
			cBody += ' </html> '+ CRLF

		endif

		// Cria mensagem de e-mail
		oMsg := TMailMessage():New()
		oMsg:Clear()
		oMsg:cFrom    := cFrom
		oMsg:cTo      := alltrim(aEmail[nX])
		oMsg:cSubject := cTitulo
		oMsg:cBody    := cBody

		// Anexa PDFs
		If File(cPdfRelatorio)
			oMsg:AttachFile(cPdfRelatorio)
		Else
			MsgAlert("PDF do relatório não encontrado!")
			Return
		EndIf

		If File(cPdfExtra)
			oMsg:AttachFile(cPdfExtra)
		EndIf

		// Configura servidor SMTP
		cServer := Iif(':' $ cSrvFull, SubStr(cSrvFull, 1, At(':', cSrvFull)-1), cSrvFull)
		nPort   := Iif(':' $ cSrvFull, Val(SubStr(cSrvFull, At(':', cSrvFull)+1)), 587)

		oSrv := TMailManager():New()

		If lUsaTLS
			oSrv:SetUseTLS(.T.)
		EndIf

		// Conecta e envia
		nRet := oSrv:Init("", cServer, cUser, cPass, 0, nPort)

		If nRet == 0
			nRet := oSrv:SetSMTPTimeout(nTimeOut)
			nRet := oSrv:SMTPConnect()

			If nRet == 0
				nRet := oSrv:SMTPAuth(cUser, cPass)

				If nRet == 0
					nRet := oMsg:Send(oSrv)

					If nRet == 0
						lRet := .T.
					Else
						FWAlertError("Erro ao enviar: " + oSrv:GetErrorString(nRet), "Envio de Relatorio")
						Return
					EndIf
				Else
					FWAlertError("Erro na autenticação: " + oSrv:GetErrorString(nRet), "Envio de Relatorio")
				EndIf

				oSrv:SMTPDisconnect()
			Else
				MsgAlert("Erro ao conectar SMTP: " + oSrv:GetErrorString(nRet))
			EndIf
		Else
			MsgAlert("Erro ao inicializar conexão: " + oSrv:GetErrorString(nRet))
		EndIf

	Next

	IF lRet
		FWAlertSuccess("E-mail enviado com sucesso!", "Envio de Relatorio")
	ENDIF

Return .T.


static function buscaforn(mv_par15)

	Private cA2MAIL
	Static cC7Fornc := ALLTRIM(mv_par15)

	dbSelectArea("SA2")
	dbSetOrder(1)
	if dbseek(xFilial("SA2")+cC7Fornc+"01")
		cA2MAIL := iif(!Empty(SA2->A2_EMAIL),alltrim(SA2->A2_EMAIL),"")
	else
		msginfo("Fornecedor não encontrado")
	endif


Return cA2MAIL


static function montabody(mv_par15,cPedDe,cPedAte)

	static cNomeForn := ""
	static cCorpo   := ""


	dbSelectArea("SA2")
	dbSetOrder(1)
	if dbseek(xFilial("SA2")+cC7Fornc+"01")
		cNomeForn := Alltrim(SA2->A2_NOME)+" "
	endif

	cCorpo := "Prezado(a) "+cNomeForn + CRLF
	cCorpo += ""+ CRLF
	IF cPedDe == cPedAte
		cCorpo += "Em continuidade ao processo de aquisição referente ao pedido "+alltrim(cPedDe)+", encaminhamos abaixo as Condições Gerais de Compra aplicáveis a esta negociação." + CRLF
	else
		cCorpo += "Em continuidade ao processo de aquisição referente aos pedidos "+alltrim(cPedDe)+" até o pedido "+alltrim(cPedAte)+", encaminhamos abaixo as Condições Gerais de Compra aplicáveis a esta negociação." + CRLF
	endif
	cCorpo += ""+ CRLF
	cCorpo += "Solicitamos a gentileza de confirmar o recebimento e ciência das condições. Caso haja dúvidas ou necessidade de esclarecimentos, estamos à disposição para tratativas."+ CRLF
	cCorpo += ""+ CRLF
	cCorpo += "Importante: A aceitação das condições gerais é requisito para continuidade do processo de compra."+ CRLF
	cCorpo += "" + CRLF


return cCorpo


