#Include 'Protheus.ch'
#include 'totvs.ch'
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"
#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
#Include "TOPCONN.CH"
// ##################################################################################
// LEEF TECNOLOGIA -                                                               ##
// ------------------------------------------------------------------------------- ##
// Referencia: Chamado pelo MATA450 / MT450FIM(manual) e MT450END(automatico)      ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  () Ponto de Entrada                      ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | ALINE RIBEIRO                                     ##
// Data......: 04/12/2020                                                          ##
// Objetivo..: Envio de email com número do pedido e data prevista de saída da HDA ##
//                                                                                 ##
// ##################################################################################
User Function EnvPed(cNumPed)
	Local cMailSer
	Local cMailConta
	Local cMailSenha
	Local lMailAuth
	Local cMailRem
	Local xRet
    Local xNx
	Local cMensagem := ""
	Local cDataSaida
	Local cPedido
	Local oMailServer
	Local oMessage
	Local mtarea    := getarea()
	Local cAliasSC9 := SC9->(getarea())
	Local cAliasSA1 := SA1->(getarea())
	Local FILSC9    :=(xFilial("SC9"))
	Local FILSA1    :=(xFilial("SA1"))
	Local cTelRem   := "(54) 3298 2100 Ramal 2102"
	Local cHdaLogo  := "\workflow\htm\hdaLogo.jpg"
	Default cNumPed := ""
	//
	cMailSer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:= SuperGetMv( "MV_RELAUTH",,.T. )
	cMailRem    :=Alltrim(GetMv( "HD_REMET" ))
	//
	oMailServer:= TMailManager():New()
	oMailServer:SetUseTLS( .T. )
	oMailServer:SetUseSSL( .T. )
	//
	if ":"$cMailSer // remove a porta
		cMailSer:=left( cMailSer, at (":",cMailSer)-1 )
	endif
	//
	nErro := oMailServer:Init( "", cMailSer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
	oMailServer:SetSmtpTimeout( 120 )
	nErro := oMailServer:smtpconnect()
	//
	if nErro != 0
		conout("Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( lfRet ))
		return .F.
	endif
	//
	nErro := oMailServer:SetSMTPTimeout( 120 ) //seta um tempo de time out com servidor
	if nErro != 0
		conout( "Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
		Alert("ajuste expirou")
	endif
	//
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		conout( "Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro ) )
		alert("Falha ao conectar")
		return .F.
	endif
	//
	if lMailAuth
		xRet := oMailServer:SmtpAuth( cMailConta, cMailsenha )  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
		if xRet <> 0
			conout( "Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet ))
			Alert("erro autenticação")
			oMailServer:SMTPDisconnect()
			return
		endif
	Endif
	//
	if empty(cNumPed)
		cNumPed := SC9->C9_PEDIDO
	else
		DbSelectArea("SC9")
		DbSetOrder(1) //filial+pedido
		DbSeek(FILSC9 +cNumPed )
	EndIf
	//
	cPedido:= cNumPed
	cDataSaida  := SC9->C9_DATALIB
	cCodCli := SC9->C9_CLIENTE
	cCodLoj := SC9->C9_LOJA
	DbSelectArea("SA1")
	DbSetOrder(1)//Filial+codigo+loja
	DbSeek(FILSA1 + cCodCli + cCodLoj)
	cMail      := alltrim(SA1->A1_EMAIL) + ';assis@leef.com.br'  // Assis em 23/04/21 "contato@hda.ind.br"
	cAssunto    :="Envio do numero de pedido e data prevista de saida da HDA"
	oMessage:= TMailMessage():New() //Apos a conexão, cria o objeto da mensagem
	aEmail := Separa(cEmail,";",.T.)
	lTemErro:= .F.
	if len(aEmail)>0
		For xNx:=1 to len(aEmail)
			cEmail:= aEmail[xNx]
			oMessage:Clear()
			oMessage:cFrom           := cMailRem
			oMessage:cTo             := cConta
			oMessage:cCc             := ""
			oMessage:cBcc            := ""
			oMessage:cSubject        := cAssunto
			oMessage:MsgBodyType( "text/html" )
			cMensagem:= ""
			cMensagem += ' <head>'
			cMensagem += ' <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
			cMensagem += ' <meta charset="utf-8">'
			cMensagem += ' </head>'
			cMensagem += ' <html>'
			cMensagem += ' <body>'
			cMensagem += ' <section>'
			cMensagem += ' <font face="Times, Times New Roman, serif" size="2" color="#242020">'
			cMensagem += '      <p>Prezados, </p>'
			cMensagem += '      <p>Parabéns por adquirir produtos da HDA Iluminação LED, é um prazer para nós contribuir para redução dos custos de energia elétrica e melhoria da iluminação da sua empresa.</p>'
			cMensagem += '      <p>A partir de agora, nossa equipe de pós-venda estará à disposição para que a sua experiência como parceiro HDA seja extremamente satisfatória.</p>'
			cMensagem += '      <p>O seu pedido foi inserido em nosso sistema, o número interno para acompanhamento do mesmo é: ' + cPedido + '.</p>'
			cMensagem += ' </font>'
			cMensagem += ' <font face="Times, Times New Roman, serif"  font-weight: bold size="2" color="#242020">'
			cMensagem += '      <p>Considerando o prazo padrão da HDA, a data prevista de saída do pedido é dia: '+ DTOC(cDataSaida) +'.</p>'
			cMensagem += ' </font>'
			cMensagem += ' <font face="Times, Times New Roman, serif" size="2" color="#242020">'
			cMensagem += '      <p>Caso o seu pedido tenha um prazo de saída diferenciado, a data será informada em um novo e-mail na sequência.</p>'
			cMensagem += '      <p>Ficamos à disposição para qualquer dúvida!</p>'
			cMensagem += '      <BR>'  // Assis 23/03/21 - 50048 (interação Thomaz dia 11/03/21)
			cMensagem += '      <p>Atenciosamente,</p>'
			cMensagem += '      <p>Kátia Fabiane Schneider</p>'
			cMensagem += '      <p>Assistente Comercial</p>'
			cMensagem += '      <p>'+cTelRem+'</p>'
			cMensagem += ' </font>'
			cMensagem += '      <p><a href="https://www.hda.ind.br/"><font color="#43648B">hda.ind.br</font></a> / <a href="mailto:hda@hda.ind.br?subject=Hello%20again"><font color="#43648B">hda@hda.ind.br</font></a></p>'
			cMensagem += '		<p><a href="https://www.hda.ind.br/"><img src="hdaLogo.jpg" alt="imgHd"></a></p>'
			cMensagem += ' </section>'
			cMensagem += ' </body>'
			cMensagem += ' </html>'
			oMessage:AttachFile(cHdaLogo)
			//
			oMessage:cBody := cMensagem
			nErro := oMessage:Send( oMailServer ) //Envia o e-mail
			If( nErro !=  0 )
				lTemErro:=.T.
				conout("Não enviou o e-mail.", oMailServer:GetErrorString( nErro  ) + " LINHA 190" )
				Memowrit("MAILNF_30DPV_"+alltrim((cAliasSF2)->F2_DOC)+"_"+alltrim((cAliasSF2)->F2_SERIE) +"ERRO.TXT","Erro ao enviar- > " + oMailServer:GetErrorString( nErro ))
			endif
		Next
	endif
	If !(lTemErro )
		conout("envio com sucesso")
	endif
	restarea(cAliasSC9)
	restarea(cAliasSA1)
	restarea(mtarea)
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		conout( "Não desconectou."+oMailServer:GetErrorString( nErro ) )
	EndIf
Return
