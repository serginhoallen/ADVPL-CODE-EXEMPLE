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

User Function SLMAIL(c_cPara,c_cCopia,c_cCco,c_Assunto,c_aAnexo,c_Body,c_cDe)
	Private oProcess
	Private cPara       := c_cPara
	Private cAssunto    := ''
	Private cCc         := c_cCopia
	Private cCco        := c_cCco
	Private aAnexo      := {}
	Private cDe         := '' //c_cDe
	Private lRetMailLF  := .T.
	Private cBody       :='<html></html>'
	Private cReplayto   := c_cDe
	Default c_Assunto   := "VAZIO"
	Default c_aAnexo    := {}
	Default c_Body      :='<html></html>'
	aAnexo      :=c_aAnexo
	cAssunto    :=c_Assunto
	cBody       :=c_Body
	//cAssunto:="*** TESTE "+cAssunto+" TESTE ****"
	SLMOne()
	// SLMTwo()
Return(lRetMailLF)

Static Function SLMOne()
	Local cMailSer
	Local cMailConta
	Local cMailSenha
	Local lMailAuth
	Local xRet
	Local cTxtBody := ""
	Local oMailServer
	Local oMessage
	Local mtarea    := getarea()
	Local _xn
	lOCAL nErro
	cMailSer	:=    Alltrim(SuperGetMV( "MV_RELSERV" ))  //smtp.office365.com:587
	cMailConta	:=    Alltrim(SuperGetMv( "MV_RELACNT" ))  // protheus@agshidraulicos.com.br
	cMailSenha	:=    Alltrim(SuperGetMv( "MV_RELPSW" ))   // 
	lMailAuth 	:=    .T.                               // SuperGetMv( "MV_RELAUTH",,.T. )
	if empty(cDe)
	//	cDe:=cMailConta
	endif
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
	oMessage:= TMailMessage():New() //Apos a conexão, cria o objeto da mensagem
	oMessage:Clear()
	oMessage:cFrom           := cDe
	oMessage:cTo             := cPara
	oMessage:cCc             := cCc
	oMessage:cBcc            := cCco
	oMessage:cSubject        := cAssunto
	oMessage:cReplyTo 		 := cReplayto
	oMessage:MsgBodyType( "text/html" )
	cTxtBody:= cBody
	memowrit('c:\TOTVS\HTM'+FWTimeStamp()+'.htm',cTxtBody)
	For _xn:=1 to len(aAnexo)
		oMessage:AttachFile( aAnexo[_xn] )
	Next
	oMessage:cBody := cTxtBody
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





User Function HTM2PDF(cHTML,cNomPdf)
    Local oEdit
    Static oDlg
    DEFINE DIALOG oDlg TITLE "HTML2PDF" FROM 0, 0 TO 550, 800 PIXEL
    oEdit := tSimpleEditor():New(0, 0, oDlg, 3508, 2480)
    oEdit:TextFormat(1)
    oEdit:Load(cHtml)
    oEdit:Align := CONTROL_ALIGN_ALLCLIENT 
    oEdit:SaveToPDF(GetTempPath()+cNomPdf+".pdf")
    ACTIVATE DIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oEdit:SaveToPDF(GetTempPath()+cNomPdf+".pdf"),oDlg:End() },{|| oDlg:End()}) CENTERED
Return



USER FUNCTION LEEFTST()
U_SLMAIL('assis@leef.com.br','','',"TESTE ASSIS",,,'compras@agshidraulicos.com.br')
return
