#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"


/*/{Protheus.doc} xConout
Função que substitui a rotina original Conout

@type function
@author Rafael Scheibler
@since 17/03/2021
@version P12.1.25

@return char
/*/

User function xConout(cMensagem)

Private nStart    := Seconds()

    FwLogMsg("INFO" , /*cTransactionId*/, "KLL", FunName(), "", "01",cMensagem, 0, (nStart - Seconds()), {}) // nStart é declarada no inicio da função

Return


//Rotina para teste de e-mails
User Function TSTMail()

Local oServer
Local oMessage

Local cPopAddr  := GETMV( "ES_POP3") 	// Endereco do servidor POP3
Local cSMTPAddr := GETMV( "ES_SMTP") 	// Endereco do servidor SMTP
Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
Local lSSL      := GETMV( "MV_RELTLS")  	// Usa SSL
Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio
Local cAssunto	:= "TESTA ENVIO DE EMAILS"
Local cDestin	:= "suporte@safholland.com.br"
Local cCopia	:= "user.protheus@safholland.com.br"
Local cBcc		:= ""

Private cMsgEnv := ""

//PREPARA MENSAGEM ORIGINAL PARA TODOS OS E-MAILS QUE SERÃO ENVIADOS
cMsgEnv := "<p>Ol&aacute; Equipe de TI KLL</p> "
cMsgEnv += "<p>Os e-mails est&atilde;o sendo enviados corretamente:</p> "
cMsgEnv += "<p>POP3: "+cPopAddr+"</p> "
cMsgEnv += "<p>Porta POP3: "+CVALTOCHAR(cPOPPort)+"</p> "
cMsgEnv += "<p>SMTP: "+cSMTPAddr+"</p> "
cMsgEnv += "<p>Porta SMTP: "+CVALTOCHAR(cSMTPPort)+"</p> "
cMsgEnv += "<p>Remetente: "+cRemetente+"</p> "
cMsgEnv += "<p>Login: "+cUser+"</p> "
cMsgEnv += "<p>Senha: "+cPass+"</p> "
cMsgEnv += "<p>SSL: "+IIF(lSSL,"SIM","NÃO")+"</p> "
cMsgEnv += "<p>TLS: "+IIF(lTLS,"SIM","NÃO")+"</p> "
cMsgEnv += "<p>TimeOut: "+CValTochar(nSMTPTime)+"</p>"

    oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )

	oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com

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
	oMessage:cBody    := cMsgEnv

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return
