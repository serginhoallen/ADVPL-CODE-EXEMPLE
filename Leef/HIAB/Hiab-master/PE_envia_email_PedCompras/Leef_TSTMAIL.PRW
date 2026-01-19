#INCLUDE "TbiConn.ch"
#INCLUDE "AP5MAIL.CH"

#include 'fivewin.ch'
#include 'topconn.ch'
#include "rwmake.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "fwprintsetup.ch"

#DEFINE  ENTER CHR(13)+CHR(10)
#define POP3 0
#define IMAP 1
#define MAPI 2
 
user Function mail1()
   
  Local oServer
  Local oMessage
  Local xRet
  Local nNumMsg := 0
Local cServer    := ALLTRIM(GetMv("MV_RELSERV")) // Nome do servidor de envio de e-mail
Local cAccount   := ALLTRIM(GetMv("MV_RELACNT")) // Conta a ser utilizada no envio de e-mail
Local cPassword  := ALLTRIM(GetMv("MV_RELPSW")) // Senha da conta de e-mail para envio
   
  oMessage := TMailMessage():New()
   
  oServer  := TMailMng():New( IMAP, 3, 6 )

  oServer:cUser := cAccount // alltrim(SuperGetMv('MV_RELACNT',.F.,''))
  oServer:cPass := cPassword//  alltrim(SupergetMv('MV_RELPSW',.F.,''))
  oServer:cSrvAddr := cServer // substr(alltrim(SuperGetMv("MV_RELSERV",.T.,'smtptls.cargotec.com')),1,at(':',alltrim(SuperGetMv("MV_RELSERV",.F.,'smtptls.cargotec.com')))-1)
  oServer:cSMTPAddr := cServer // substr(alltrim(SuperGetMv("MV_RELSERV",.T.,'smtptls.cargotec.com')),1,at(':',alltrim(SuperGetMv("MV_RELSERV",.F.,'smtptls.cargotec.com')))-1)
  oServer:nSrvPort :=587
  oServer:cSMTPAddr := cServer // substr(alltrim(SuperGetMv("MV_RELSERV",.T.,'smtptls.cargotec.com')),1,at(':',alltrim(SuperGetMv("MV_RELSERV",.F.,'smtptls.cargotec.com')))-1)
  oServer:nSMTPPort :=587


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
  conout( "Server Address: " + oServer:cSrvAddr )
  conout( "Server Port: " + cValToChar( oServer:nSrvPort ) )
  conout( "Server Timeout: " + cValToChar( oServer:nSrvTimeout ) + CRLF )
  conout( "SMTP Address: " + cValToChar( oServer:cSMTPAddr ) )
  conout( "SMTP Port: " + cValToChar( oServer:nSMTPPort ) )
  conout( "SMTP Timeout: " + cValToChar( oServer:nSMTPTimeout ) + CRLF )
   
  // Make IMAP connection
  xRet := oServer:Connect()
  if xRet != 0
    conout( "Error on Connect: " + oServer:GetErrorString( xRet ) )
    return
  endif
   
  conout( "Connected: " + cValToChar( oServer:lConnected ) )
  conout( "SMTP Connected: " + cValToChar( oServer:lSMTPConnected ) + CRLF )
   
  // Get number of messages
  xRet := oServer:GetNumMsgs( @nNumMsg )
  if xRet <> 0
    conout( "Error on GetNumMsgs: " + oServer:GetErrorString( xRet ) )
    oServer:Disconnect()
    return
  endif
   
  conout( "Number of messages: " + cValToChar( nNumMsg ) + CRLF )
   
  if nNumMsg > 0
    conout( "Receiving message 1" )
     
    // Receives the first message
    xRet := oMessage:Receive2( oServer, 1 )
    if xRet != 0
      conout( "Error on Receive2: " + oServer:GetErrorString( xRet ) )
      oServer:Disconnect()
      return
    endif
     
    conout( "Message 1 received!" )
    conout( "From: " + oMessage:cFrom )
    conout( "To: " + oMessage:cTo )
    conout( "Date: " + oMessage:cDate )
    conout( "Subject: " + oMessage:cSubject )
    conout( "Body: " + oMessage:cBody )
    conout( "Number of attachments: " + cValToChar( oMessage:GetAttachCount() ) + CRLF )
  endif
   
  // Disconnect from IMAP server
  xRet := oServer:Disconnect()
  if xRet <> 0
    conout( "Error on Disconnect: " + oServer:GetErrorString( xRet ) )
    return
  endIf
   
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
  oMessage:cFrom := oServer:cUser + "@cargotec.com"
  oMessage:cTo := oMessage:cFrom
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


USer Function tstleef1()
local aPara 		:= {'assis@leef.com.br','denise@leef.com.br'}
Local cAssu 	:= 'Testo do Assunto' 
Local cMsg 		:= 'Corpo do Email '
EnviarEmail('assis@cargotec.com', aPara,{},{},cAssu,	cMsg,{},.F.	)
Return Nil


Static Function EnviarEmail(cOrigem,aDest,aCC,aBcc, cAssunto,cMensagem,aAnexo,lConfirma)
Local cServer    := ALLTRIM(GetMv("MV_RELSERV")) // Nome do servidor de envio de e-mail
Local cAccount   :=  ALLTRIM(GetMv("MV_RELACNT")) // Conta a ser utilizada no envio de e-mail
Local cPassword  := ALLTRIM(GetMv("MV_RELPSW")) // Senha da conta de e-mail para envio
Local lResulConn := .T.
Local lResulSend := .T.
Local cError     := ""
lResulConn := MailSmtpOn( cServer, cAccount, cPassword)
If !lResulConn
  cError := MailGetErr()
  MsgAlert("Falha na conexao "+cError)
  MailSmtpOff()
  Return(.F.)
Endif

If lConfirma
 ConfirmMailRead(lConfirma)
EndIf
            //MailSend(cDe,    {cPara},{cCc}, {copia oculta}, cAssunto, cMsg,     {cAnexo},.F.)
lResulSend := MailSend(cOrigem,aDest,  aCC,   aBCC,           cAssunto, cMensagem,aAnexo,  .F.)
If !lResulSend
   cError := MailGetErr()
   MsgAlert("Falha no envio do e-mail " + cError)
   MailSmtpOff()
   Return(.F.)
Endif
ConfirmMailRead(.F.)
MailSmtpOff()
Return(.T.)
