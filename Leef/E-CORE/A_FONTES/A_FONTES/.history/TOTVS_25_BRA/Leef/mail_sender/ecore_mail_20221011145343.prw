#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#include "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#include "parmtype.ch"
#include "tbiconn.ch"
#Include "TOPCONN.CH"
#include "fileio.ch"



// ##################################################################################
// LEEF TECNOLOGIA -                                                               ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 18/02/2021                                                          ##
// Objetivo..: Enviar email                                                        ##
// ##################################################################################

User Function SLMAIL(c_cPara,c_aAnexo,c_HTML,c_cCco,c_cAssunto,c_cFrom)
	Private oProcess
	Private cPara     := c_cPara
	Private cAssunto  := ''
	Private cCc       := '' 
	Private cFrom       := '' 
	Private cCco      := '' 
	Private cHTML     := ''
	Private aAnexo    := c_aAnexo
	Private cDe       := AllTrim( GetMV('MV_RELFROM',.F.,'')	)
	Private lRetMailLF := .T.
	default c_HTML := ''
	default c_cCco := 'billing@e-core.com;comercial@e-core.com'
	default c_cAssunto  := " ## INVOICE TEST  ###  " // c_cAssunto
	default c_cFrom		:= cDe
	cFrom := c_cFrom
	cAssunto  := c_cAssunto
	cHTML:=c_HTML
	cCco:=c_cCco
	SLMOne()
Return(lRetMailLF)

Static Function SLMOne()
//	Local xRet
	Local oMailServer
	Local oMessage
	Local mtarea    := getarea()
	Local cLogoD    := ""
	Local lMv_Logod := .T.
	Local _xn
	Local cMailSer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	Local cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	Local cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	Local lMailAuth	:= GetMV('MV_RELAUTH',.F.,.T.)
	Default cAssunto:= ""

//	cLogoD := GetSrvProfString("Startpath","") + "LGRL" + cEmpAnt + cFilAnt + ".BMP"
//	cLogoUP:= "LGRL" + cEmpAnt + cFilAnt + ".BMP"
	cLogoD := GetSrvProfString("Startpath","") + "LGRL" + cEmpAnt + cFilAnt + ".BMP"
	cLogoUP:= "LGRL" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "LGRL" + cEmpAnt + ".BMP"
		cLogoUP:= "LGRL" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
	lMailAuth 	:=    .T.                               // SuperGetMv( "MV_RELAUTH",,.T. )

	oMailServer:= TMailManager():New()
	oMailServer:SetUseTLS( .T. )
	oMailServer:SetUseSSL( .T. )
	if ":"$cMailSer // remove a porta
		cMailSer:=left( cMailSer, at (":",cMailSer)-1 )
	endif
	nErro := oMailServer:Init( "", cMailSer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
	oMailServer:SetSmtpTimeout( 120 )
	nErro := oMailServer:smtpconnect()
	if nErro != 0
		conout("Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( lfRet ))
		lRetMailLF := .F.
		return .F.
	endif
	nErro := oMailServer:SetSMTPTimeout( 120 ) //seta um tempo de time out com servidor
	if nErro != 0
		conout( "Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
		Alert("Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
		lRetMailLF := .F.
		return
	endif
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		conout( "Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro ) )
		alert("Falha ao conectar")
		lRetMailLF := .F.
		return .F.
	endif
     /*
    if lMailAuth
        xRet := oMailServer:SmtpAuth( cMailConta, cMailsenha )  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
        if xRet <> 0
            conout( "Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet ))
            Alert("erro autenticação")
            oMailServer:SMTPDisconnect()
            lRetMailLF := .F.
            return
        endif
    Endif
    */
	oMessage:= TMailMessage():New() //Apos a conexão, cria o objeto da mensagem
	oMessage:Clear()
	oMessage:cFrom           := cFrom
	oMessage:cReplyTo		 := cFrom
	oMessage:cTo             := cPara
	oMessage:cCc             := cCc
	oMessage:cBcc            := cCco
	oMessage:cSubject        := cAssunto
	oMessage:MsgBodyType( "text/html" )	
/*    
    _sArq := "\workflow\htm\speedleef.htm"
    _nHdl	:=	MemoRead(_sArq)
	if len(alltrim(_nHdl))<1
		msgalert ("NAo foi possivel abrir o arquivo " +  _sArq)
    endif    
    cTxtBody := _nHdl   

/// como pegar o logo padrao
 */
	if lMv_Logod
		cHTML:=Strtran(cHTML,'%LOGO%',cLogoUP)
		xRet:=oMessage:AttachFile(cLogoD)
		if xRet < 0
			cMsg := "Could not attach file " + cLogoD
			conout( cMsg )
		endif
	endif
	For _xn:=1 to len(aAnexo)
		xRet:=oMessage:AttachFile( aAnexo[_xn] )
		if xRet < 0
			cMsg := "Could not attach file " + aAnexo[_xn]
			conout( cMsg )
		endif
	Next
	if len(alltrim(cHTML)) > 0
		oMessage:cBody := cHTML
	endif
	nErro := oMessage:Send( oMailServer ) //Envia o e-mail
	If( nErro !=  0 )
		conout( "Não enviou o e-mail.", oMailServer:GetErrorString( nErro ) )
		lRetMailLF := .F.
	else
		conout("envio com sucesso")
	endif
	restarea(mtarea)
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		conout( "Não desconectou."+oMailServer:GetErrorString( nErro ) )
	EndIf
Return





/*
	#define POP3 0
	#define IMAP 1
	#define MAPI 2

user Function mail1()

	Local oServer
	Local oMessage
	Local xRet
	Local nNumMsg := 0
	Local cMailSer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	Local cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	Local cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	Local lMailAuth	:= GetMV('MV_RELAUTH',.F.,.T.)

	oMessage := TMailMessage():New()
	oServer := TMailMng():New( IMAP, 3, 6 )
	conout( "Protocol: " + cValToChar( oServer:nProtocol ) )
	conout( "Verbose: " + cValToChar( oServer:lVerbose ) )
	conout( "Keep Message: " + cValToChar( oServer:lKeepMsg ) )
	conout( "Connected: " + cValToChar( oServer:lConnected ) )
	conout( "SMTP Connected: " + cValToChar( oServer:lSMTPConnected ) + CRLF )
	conout( "Username: " + oServer:cUser )
	conout( "Password: " + oServer:cPass + CRLF )
	conout( "Server SSL Version: " + cValToChar( oServer:nSrvSSL ) )
	conout( "Server SSL Retry: " + cValToChar( oServer:lSrvRetrySSL ) )
	conout( "Server Address: " + oServer:cSrvAddr )
	conout( "Server Port: " + cValToChar( oServer:nSrvPort ) )
	conout( "Server Timeout: " + cValToChar( oServer:nSrvTimeout ) + CRLF )
	conout( "SMTP SSL Version: " + cValToChar( oServer:nSMTPSSL ) )
	conout( "SMTP SSL Retry: " + cValToChar( oServer:lSMTPRetrySSL ) )
	conout( "SMTP Address: " + cValToChar( oServer:cSMTPAddr ) )
	conout( "SMTP Port: " + cValToChar( oServer:nSMTPPort ) )
	conout( "SMTP Timeout: " + cValToChar( oServer:nSMTPTimeout ) + CRLF )
	conout( "SMTP Localhost: " + oServer:cSMTPLocalhost )
	conout( "Auth Login: " + cValToChar( oServer:lAuthLogin ) )
	conout( "Auth NTLM: " + cValToChar( oServer:lAuthNTLM ) )
	conout( "Auth Plain: " + cValToChar( oServer:lAuthPlain ) )
	conout( "Extend SMTP: " + cValToChar( oServer:lExtendSMTP ) + CRLF )

	oServer:cUser := cMailConta
	oServer:cPass := cMailSenha
	oServer:cSrvAddr := cMailSer
	oServer:cSMTPAddr := cMailSer

	conout( "Server Address: " + oServer:cSrvAddr )
	conout( "Server Port: " + cValToChar( oServer:nSrvPort ) )
	conout( "Server Timeout: " + cValToChar( oServer:nSrvTimeout ) + CRLF )
	conout( "SMTP Address: " + cValToChar( oServer:cSMTPAddr ) )
	conout( "SMTP Port: " + cValToChar( oServer:nSMTPPort ) )
	conout( "SMTP Timeout: " + cValToChar( oServer:nSMTPTimeout ) + CRLF )

	// Make IMAP connection
	// xRet := oServer:Connect()
	// if xRet != 0
	// 	conout( "Error on Connect: " + oServer:GetErrorString( xRet ) )
	// 	return
	// endif

	conout( "Connected: " + cValToChar( oServer:lConnected ) )
	conout( "SMTP Connected: " + cValToChar( oServer:lSMTPConnected ) + CRLF )

	// Get number of messages
	//  xRet := oServer:GetNumMsgs( @nNumMsg )
	//  if xRet <> 0
	//  	conout( "Error on GetNumMsgs: " + oServer:GetErrorString( xRet ) )
	//  	oServer:Disconnect()
	//  	return
	//  endif
//  
	//  conout( "Number of messages: " + cValToChar( nNumMsg ) + CRLF )
//  
	//  if nNumMsg > 0
	//  	conout( "Receiving message 1" )
//  
	//  	// Receives the first message
	//  	xRet := oMessage:Receive2( oServer, 1 )
	//  	if xRet != 0
	//  		conout( "Error on Receive2: " + oServer:GetErrorString( xRet ) )
	//  		oServer:Disconnect()
	//  		return
	//  	endif
	//
	//  	conout( "Message 1 received!" )
	//  	conout( "From: " + oMessage:cFrom )
	//  	conout( "To: " + oMessage:cTo )
	//  	conout( "Date: " + oMessage:cDate )
	//  	conout( "Subject: " + oMessage:cSubject )
	//  	conout( "Body: " + oMessage:cBody )
	//  	conout( "Number of attachments: " + cValToChar( oMessage:GetAttachCount() ) + CRLF )
	//  endif

	// Disconnect from IMAP server
//	xRet := oServer:Disconnect()
//	if xRet <> 0
//		conout( "Error on Disconnect: " + oServer:GetErrorString( xRet ) )
//		return
//	endIf

	conout( "Connected: " + cValToChar( oServer:lConnected ) )
	conout( "SMTP Connected: " + cValToChar( oServer:lSMTPConnected ) + CRLF )

	// Make SMTP connection
	xRet := oServer:SMTPConnect()
	if xRet <> 0
		conout( "Error on SMTP Connect: " + oServer:GetErrorString( xRet ) )
		return
	endIf

	conout( "Connected: " + cValToChar( oServer:lConnected ) )
	conout( "SMTP Connected: " + cValToChar( oServer:lSMTPConnected ) + CRLF )

	// Authenticate with the wrong credentials
	xRet := oServer:SMTPAuth( "user", "pass" )
	if xRet <> 0
		conout( "Error on SMTP Auth: " + oServer:GetErrorString( xRet ) + CRLF )
	endif

	// Authenticate with the right credentials
	xRet := oServer:SMTPAuth( oServer:cUser, oServer:cPass )
	if xRet <> 0
		conout( "Error on SMTP Auth: " + oServer:GetErrorString( xRet ) )
		return
	endif

	conout( "Authentication OK!" )

	// Compose a message
	oMessage:Clear()
	oMessage:cFrom := 'teste@e-core.com'
	oMessage:cTo := 'assis@leef.com.br'
	oMessage:cDate := cValToChar( Date() )
	oMessage:cSubject := "New Mail Class Test"
	oMessage:cBody := "Email sent with TMailMng, the new AdvPL e-mail class"

	// Send the message with the new class
	xRet:= oMessage:Send2( oServer )
	if xRet <> 0
		conout( "Error on Send2: " + oServer:GetErrorString( xRet ) )
	endif

	// Disconnectfrom the SMTP server
	xRet := oServer:SMTPDisconnect()
	if xRet != 0
		conout( "Error on SMTPDisconnect: " + oServer:GetErrorString( xRet ) )
		return
	endIf

	conout( "Connected: " + cValToChar( oServer:lConnected ) )
	conout( "SMTP Connected: " + cValToChar( oServer:lSMTPConnected ) + CRLF )

return
*/
