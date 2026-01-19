#include "PROTHEUS.CH"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³MT100AGR ºAutor ³Gregory Araujo   º Data ³ 29/12/10          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos lançar a nota de entrada             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT100AGR()

	Local cAliasSD1 := GetArea()
	Local aDadosMail:= {}
	Local aItens	:= {}
	Local cMsg		:= ""
	Local cPrograma := FUNNAME()
	Local cUserExec := ALLTRIM(UsrRetName(RetCodUsr()))

	If Inclui

		dbSelectArea("SE2")
		dbSetOrder(1)
		If !(dbSeek(xFilial("SE2")+SF1->F1_SERIE+SF1->F1_DOC)) //Caso não encontre dados de títulos a pagar

			DbSelectArea("SD1")
			DbSetOrder(1)
			DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.T.)
			While !Eof() .and. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA==SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
				cIt	:= SD1->D1_ITEM
				cCod:= SD1->D1_COD
				CTES:= SD1->D1_TES
				cCF	:= Posicione( "SF4", 1, xFilial( "SF4" ) + cTES, "SF4->F4_CF" )
				cDupl := Posicione( "SF4", 1, xFilial( "SF4" ) + cTES, "SF4->F4_DUPLIC" )

				if "S" $ upper(cDupl)
					aAdd(aItens, {cIt, cCod, cTes, cCF} )
				endif

				DbSkip()
			EndDo

			if len(aItens) > 0

				aAdd(aDadosMail, SF1->F1_DOC)
				aAdd(aDadosMail, SF1->F1_SERIE)
				aAdd(aDadosMail, SF1->F1_FORNECE)
				aAdd(aDadosMail, SF1->F1_LOJA)
				aAdd(aDadosMail, _SolNat)
				aAdd(aDadosMail, cPrograma)
				aAdd(aDadosMail, cUserExec)
				aAdd(aDadosMail, aItens)
				cMsg := mt100agrbd(aDadosMail)

				envMail(cMsg)

			endif

		EndIf //dbSeek

	EndIf //inclui

	RestArea(cAliasSD1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³envMail  ³ Autor ³ Gregory Araujo        ³ Data ³16.02.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função para montagem do corpo do email                    -³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static function mt100agrbd(aDadosMail)

	Local aItens := {}
	Local cMensagem := ""
	Local nI := 1

	cMensagem += '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"> '
    cMensagem += '<html> '
    cMensagem += '<head> '
    cMensagem += '  <meta content="text/html; charset=ISO-8859-1" http-equiv="content-type"> '
    cMensagem += '  <title> GERAÇÃO DE DOCUMENTO DE ENTRADA SEM DUPLICATAS</title> '
    cMensagem += '</head> '
    cMensagem += '<body> '
    cMensagem += '<br> '
    cMensagem += 'Email de controle de geração de duplicatas na inclusão de documento de entrada.:'
    cMensagem += '<br> '

    cMensagem += '<br> '
    cMensagem += '<table border=1 width=65%>'
    cMensagem += '<tr>'
    cMensagem += '<td align=center width=15% ><b> Documento </b></td>'
    cMensagem += '<td align=center width=25% ><b> Série </b></td>'
    cMensagem += '<td align=center width=25% ><b> Fornecedor </b></td>'
    cMensagem += '<td align=center width=25% ><b> Loja </b></td>'
    cMensagem += '<td align=center width=25% ><b> Natureza </b></td>'
    cMensagem += '<td align=center width=25% ><b> Programa </b></td>'
    cMensagem += '<td align=center width=25% ><b> Usuario </b></td>'
    cMensagem += '</tr>'

    cMensagem += '<tr>'
    cMensagem += '<td align=center> ' + aDadosMail[ 1 ] + '</td>'
    cMensagem += '<td align=center> ' + aDadosMail[ 2 ] + '</td>'
    cMensagem += '<td align=center> ' + aDadosMail[ 3 ] + '</td>'
    cMensagem += '<td align=center> ' + aDadosMail[ 4 ] + '</td>'
    cMensagem += '<td align=center> ' + aDadosMail[ 5 ] + '</td>'
    cMensagem += '<td align=center> ' + aDadosMail[ 6 ] + '</td>'
    cMensagem += '<td align=center> ' + aDadosMail[ 7 ] + '</td>'
    cMensagem += '</tr>'

    cMensagem += '<br> '

    cMensagem += '<table border=1 width=65%>'
    cMensagem += '<tr>'
    cMensagem += '<td align=center width=25% ><b> Item </b></td>'
    cMensagem += '<td align=center width=25% ><b> Código </b></td>'
    cMensagem += '<td align=center width=25% ><b> TES </b></td>'
    cMensagem += '<td align=center width=25% ><b> CFOP </b></td>'
    cMensagem += '</tr>'

    aItens := aDadosMail[8]
    // Imprime varias informacoes que irao auxiliar na identificacao da origem e do problema
    For nI := 1 To Len( aItens )

        cMensagem += '<tr>'
        cMensagem += '<td align=center> ' + aItens[nI][1] + '</td>'
        cMensagem += '<td align=center> ' + aItens[nI][2] + '</td>'
        cMensagem += '<td align=center> ' + aItens[nI][3] + '</td>'
        cMensagem += '<td align=center> ' + aItens[nI][4] + '</td>'
        cMensagem += '</tr>'

    Next
    cMensagem += '</table>'

    cMensagem += '<br> '
    cMensagem += '<br> '
    cMensagem += '<br> '
    cMensagem += 'E-mail enviado automaticamente, favor não responder. <br> '
    cMensagem += '<br> '
    cMensagem += 'Processado em ' + DtoC( Date() ) + ' às ' + Time() + ' hr '
    cMensagem += '<br> '

    //Memowrit( "\cprova\MT100AGR_Email.html", cMensagem )

Return(cMensagem)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³envMail  ³ Autor ³ Rafael Scheibler       ³ Data ³05.12.2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função para envio de email                                -³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function envmail(cMsg)

	Local oServer
	Local oMessage


	local cPopAddr  := "mail.solutio.inf.br"   		// Endereco do servidor POP3
	local cSMTPAddr := "mail.solutio.inf.br"     		// Endereco do servidor SMTP
	local cPOPPort  := 110                    		// Porta do servidor POP
	local cSMTPPort := 587                    		// Porta do servidor SMTP
	local cUser     := "workflow@solutio.inf.br"	// Usuario que ira realizar a autenticacao
	local cPass     := "102030"             		// Senha do usuario
	local nSMTPTime := 60                     		// Timeout SMTP

	Local cRemetente:= "workflow@solutio.inf.br"
	Local cAssunto	:= "Documento de entrada gerado sem duplicatas - KLL."
	Local cDestin	:= "ezequiel.machado@safholland.com.br;renato.machado@safholland.com.br"
	Local cCopia	:= ""
	Local cBcc		:= ""

	oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )

	// Usa SSL na conexao - Server smtp da solutio
	//oServer:setUseSSL(.F.)

	// Inicializa
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	if oServer:SetSMTPTimeout(nSMTPTime) != 0
	  U_xConout("[ERROR]Falha ao definir timeout")
	  return .F.
	endif

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cMsg

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

return .T.
