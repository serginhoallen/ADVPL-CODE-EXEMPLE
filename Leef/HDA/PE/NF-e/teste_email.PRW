#Include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"
#include "ap5mail.ch"
#INCLUDE "RPTDEF.CH"
#Include "totvs.ch"
User Function msg_nfee()
	Local lMailAuth
	Local cMensagem		:= ""
	local cAssunto		:= ""
	Local cTelRem 		:= "(54) 3298 2100 Ramal 2102"
	Local cMailRem
	Local cMailServer
	Local cMailConta
	Local cMailSenha
	Local cEmail
	Local cCnpjRem
	Local nErro			:=0
	Local xRet
	Local oMailServer
	Local oMessage
	Local cDataHoje
	Local cDataDeEnv
	Local cAssunto  := "Eita"
	Local cCc 		:=""
	Local cBCc 		:= ""
	Local cSubject  := "Boss"
	local lEnviado

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' TABLES 'SF2,SA1,SA2,SD2,SF3,SF4,SB1,SF1,SD1,SM0'  MODULO 'FAT'

	cMailServer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:= SuperGetMv( "MV_RELAUTH",,.T. )
	cMailRem	:= GetMv( "HD_REMET" )
	oMailServer	:= TMailManager():New()
	oMailServer	:SetUseTLS( .T. )
	oMailServer	:SetUseSSL( .T. )
	conout("Iniciando conexão Servidor")
	if ":"$cMailServer // remove a porta
		cMailServer:=left( cMailServer, at (":",cMailServer)-1 )
	endif
	nErro := oMailServer:Init( "", cMailServer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
	oMailServer:SetSmtpTimeout( 120 )      //seta um tempo de time out com servidor
	nErro := oMailServer:smtpconnect()
	conout("Conectado ao servidor email")
	if nErro != 0
		xMsg:="Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( lfRet )
		conout(xMsg)
		//alert(xMsg)
		return
	endif
	nErro := oMailServer:SetSMTPTimeout( 120 )
	if nErro != 0
		xMsg:="Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
		conout(xMsg)
		//alert(xMsg)
	endif
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		xMsg:="Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		//alert(xMsg)
		return
	else
	endif
	conout("Inicio autenticação")
	if lMailAuth  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
		xRet := oMailServer:SmtpAuth( cMailConta,cMailsenha )

		if xRet <> 0
			xMsg:="Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet )
			oMailServer:SMTPDisconnect()
			conout(xMsg)
			//alert(xMsg)
			return
		endif
	Endif
	//
	oMessage:=TMailMessage():New()  //Apos a conexão, cria o objeto da mensagem
	oMessage:Clear()
	DbSelectArea( "SM0" )
	cCnpjRem:= SM0->M0_CGC
	cTelRem	:= SM0->M0_TEL
	cDataDeEnv	:= MonthSum(date(),1)
	cDataHoje 	:= date()
	cEmail 		:="marcio@leef.com.br"
    // ;thomas.holz@hda.ind.br;jp@leef.com.br" //(cAliasSF2)->A1_EMAIL
	cAssunto:= ("TESTE DE EMAIL - CONEXAO 2 ")
	oMessage:Clear()
	oMessage:cFrom           := cMailRem
	oMessage:cTo             := cEmail
	oMessage:cCc             := ""
	oMessage:cBcc            := ""
	oMessage:cSubject        := cAssunto
	oMessage:MsgBodyType( "text/html" )
	cMensagem:= ""
	cMensagem += ' <head>'
	cMensagem += '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cMensagem += ' <meta charset="utf-8">'
	cMensagem += ' </head>'
	cMensagem += ' <html>'
	cMensagem += ' <body>'
	cMensagem += ' <section>'
	cMensagem += ' <font face="Times, Times New Roman, serif" size="2" color="#242020">'
	cMensagem += '      <p>TESTE MAIL/CONEXÃO LEEF 2  <p>'
	cMensagem += ' </font>'
	cMensagem += ' </section>'
	cMensagem += ' </body>'
	cMensagem += ' </html>'
	oMessage:cBody := cMensagem // Atribui corpo da mensagem
    cAnexo := ""
	SEND MAIL FROM cMailRem TO cEmail CC cCC BCC cBCC SUBJECT cAssunto BODY cMensagem ATTACHMENT cAnexo RESULT lEnviado
	//nErro := oMessage:Send( oMailServer ) //Envia o e-mail
	conout("Email enviado")
	If( nErro !=  0 )
		xMsg:="Não enviou o e-mail. "+ oMailServer:GetErrorString( nErro )
		conout(xMsg)
		//alert(xMsg)
	Endif
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		xMsg:="Não desconectou. " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		//alert(xMsg)
	EndIf
	conout("Fim do programa")
	//alert("Finalizando o Registro")
	RESET ENVIRONMENT
return

