#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "tbiconn.CH"

/*/{Protheus.doc} FEnvMail 
Fun��o padr�o para envio de emails e worklflows
@author Leandro Pereira (e.Consiste)
@since 30/09/2016
@return Nil
/*/
User Function FEnvMail(cUser,cPass,cDestinatario,cAssunto,cCorpo,cAnexo,cCopia,cCopiaO)      

//Local aAreaAnt := GetArea()
//Local cBaseProt	:= AllTrim(GetSRVProfString("TOPALIAS","INVALIDO")) 		
Local nCnt

Local oServer		:= Nil
Local oMessage		:= Nil
Local nErr			:= 0
Local cPopAddr 		:= AllTrim(SuperGetMV("MV_WFPOP3", .T., ""))	// Endereco do servidor POP3
Local nPOPPort 		:= SuperGetMV("MV_WFPORTP", .T., 995)								// Porta do servidor POP
Local cSMTPAddr		:= AllTrim(SuperGetMV("MV_RELSERV",.T.,"smtp.office365.com"))		// Endereco do servidor SMTP
Local nSMTPPort 	:= SuperGetMV("MV_PORSMTP",.T.,587)									// Porta do servidor SMTP
Local nSMTPTime 	:= 60 	// Timeout SMTP
//Local lSSL			:= SuperGetMv("MV_RELSSL",.T.,.T.)

Default cUser			:= AllTrim(SuperGetMV("MV_RELACNT",.F.,"workflow@triunfoconcebra.com.br"))	//Usuario que ira realizar a autenticacao
Default cPass 	    	:= AllTrim(SuperGetMV("MV_RELPSW",.F.,"C@rTh03l"))				//Senha do usuario
Default	cDestinatario	:= cUser		
Default	cAssunto  		:= "Sem Assunto"
Default	cCorpo			:= "Corpo"
Default	cAnexo			:= Nil
Default	cCopia			:= ""
Default	cCopiaO			:= ""

/*	If AllTrim(cBaseProt) <> "VALOREMPRD" 
		cAssunto := "(BASE TESTE) " + AllTrim(cAssunto)
	EndIf
*/
	// Verifica se o endereço do servidor possui a porta
	If AT(":",cSMTPAddr) > 0
		cSMTPAddr := SubStr(cSMTPAddr,1,AT(":",cSMTPAddr) - 1)
	EndIf
	
	// Instancia um novo TMailManager
	oServer := tMailManager():New()

	// Usa SSL na conexao
	oServer:setUseSSL(.F.)
	oServer:SetUseTLS(.T.)
	
	// Inicializa
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, nPOPPort, nSMTPPort)

	// Define o Timeout SMTP
	If oServer:SetSMTPTimeout(nSMTPTime) != 0
		Conout("[ERROR]Falha ao definir timeout")
		MsgAlert("Falha ao definir o Timeout SMTP.", "FENVMAIL")
		Return .F.
	EndIf

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	If nErr <> 0
		Conout("[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr))
		MsgAlert("Falha ao conectar no servidor de email.", "FENVMAIL")
		oServer:smtpDisconnect()
		Return .F.
	EndIf

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	If nErr <> 0
		Conout("[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr))
		MsgStop("Falha ao autenticar no servidor.", "FENVMAIL")
		oServer:smtpDisconnect()
		Return .F.
	EndIf

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom		:= cUser		  						// Remetente   
	
	oMessage:cTo		:= cDestinatario						// Destinatario
	oMessage:cCC		:= cCopia								// Copia
	oMessage:cBCC		:= cCopiaO								// Copia oculta
	
	oMessage:cSubject	:= cAssunto								// Assunto
	oMessage:cBody		:= cCorpo 								// Corpo do e-mail
	oMessage:cReplyTo	:= cDestinatario						// Email de Resposta

	//Adiciona um anexo
	If !Empty(cAnexo)
		If ValType(cAnexo) == 'A'
			//adiciona uma tag informando que � um attach e o nome do arq
			For nCnt := 1 To len(cAnexo) Step 1
				
				cDrive	:= ""
				cDir	:= ""
				cNome	:= ""
				cExt	:= ""
				SplitPath( cAnexo[nCnt], @cDrive, @cDir, @cNome, @cExt )
			
				If oMessage:AttachFile(cAnexo[nCnt]) >= 0
					oMessage:AddAtthTag( 'Content-Disposition: attachment; filename=' + cNome + cExt + '')
				Else
					MsgStop("Erro ao anexar o arquivo", "FENVMAIL")
					Return .F.
				EndIf
			Next
		Else
			cDrive	:= ""
			cDir	:= ""
			cNome	:= ""
			cExt	:= ""
			SplitPath( cAnexo, @cDrive, @cDir, @cNome, @cExt )
			If oMessage:AttachFile( cAnexo ) < 0
				MsgStop("Erro ao anexar o arquivo", "FENVMAIL")
				Return .F.				
			else
				oMessage:AddAtthTag( 'Content-Disposition: attachment; filename='+cNome + cExt +'')
			EndIf
		EndIf
	EndIf

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	
	If nErr <> 0
		Conout("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr))
		MsgStop("Falha ao enviar email", "FENVMAIL")
		oServer:smtpDisconnect()
		Return .F.
	EndIf
	
	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return (.T.) 

/*
***********************************************
* Progrma: TestaMail    Autor: Eduardo Pessoa *
* Descri��o: Envia email.                     *
* Data: 12/04/2008                            *
* Parametros:                                 *
*                                             *
***********************************************
*/ 
User Function TestaMail(aParam)

Local _cHTML := ""

default aParam      := {"01", "01"}	//usado para debug

	If SELECT("SX2") == 0
		If !Empty(aParam[1])
			RpcSetType(3)
			RpcSetEnv(aParam[1],aParam[2],,,"GPE")
			Sleep(2000)
		Else
			return
		EndIf
	Endif
 
	_cHTML:='<HTML><HEAD><TITLE></TITLE>'
	_cHTML+='<META http-equiv=Content-Type content="text/html; charset=windows-1252">'
	_cHTML+='<META content="MSHTML 6.00.6000.16735" name=GENERATOR></HEAD>'
	_cHTML+='<BODY>'
	_cHTML+='<H1><FONT color=#ff0000>Envio de informa��es confidenciais</FONT></H1>'
	_cHTML+='<TABLE cellSpacing=0 cellPadding=0 width="100%" bgColor=#afeeee background="" '
	_cHTML+='border=1>'
	_cHTML+='  <TBODY>'
	_cHTML+='  <TR>'
	_cHTML+='    <TD>Voce est� participando</TD>'
	_cHTML+='<TD>123</TD></TR>'
	_cHTML+='  <TR>'
	_cHTML+='    <TD>de um teste de envio</TD>'
	_cHTML+='    <TD>456</TD></TR>'
	_cHTML+='  <TR>'
	_cHTML+='    <TD>de email!!!</TD>'
	_cHTML+='    <TD>789</TD></TR></TBODY></TABLE>'
	_cHTML+='<P>&nbsp;</P>'
	_cHTML+='<P><A href="https://www.codigofonte.com.br">Clique nesse '
	_cHTML+='link!!!</A></P></BODY></HTML>'
	 
	// Envia o e-mail
	U_FEnvMail(,,"eder.fernandes@econsiste.com;ederbarfer@gmail.com","TESTE DE  ENVIO DE EMAIL...",_cHTML,Nil,,)
 
Return
