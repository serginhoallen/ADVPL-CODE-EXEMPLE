
#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TBICONN.CH'
#DEFINE  ENTER CHR(13)+CHR(10)
User Function TSTMAIL()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |ENVIA_EMAIL º Autor |Fabiano Pereira     º Data ³23/02/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Programa para verificar se e-mail eh valido 				          º±±
±±º caso e-mail nao seja valido, programa envia email 1 a 1.              º±±  
±±º                                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
*******************************************************************************************************************
//User Function FibEnvEmail()
*******************************************************************************************************************
Private cNomeRotina	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=01, ParamIxb[01], ''), '')
Private cRemetente	:= 	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=02, ParamIxb[02], ''), '')
Private cAssunto	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=03, ParamIxb[03], ''), '')
Private cRecebe		:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=04, ParamIxb[04], ''), '')
Private cCopia		:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=05, ParamIxb[05], ''), '')
Private cCopOcult	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=06, ParamIxb[06], ''), '')
Private cCorpoEmail	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=07, ParamIxb[07], ''), '')
Private cAnexo		:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=08, ParamIxb[08], ''), '')
Private lApagaArq	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=09, ParamIxb[09],.F.),.F.)
Private lConecta	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=10, ParamIxb[10],.T.),.T.)
Private lDesconecta	:=	IIF(Type('ParamIxb')== 'A', IIF(Len(ParamIxb)>=11, ParamIxb[11],.T.),.T.)

Private aRetorno	:=	{}
Private _lEnviou	:=	.F.
Private cNaoRecebeu	:=	''
Private cError    	:= 	''
Private cTRecebe	:=	''
Private cTCopia		:=	''
Private cTCopOculta	:=	''

Private	aRecebe		:=	{}
Private	aCopia		:=	{}
Private	aCopOculta	:=	{}
Private	aTodosEmail	:=	{}
                     
Private cServer   	:= 	AllTrim(GetMv("MV_RELSERV")) 
Private cAccount  	:= 	AllTrim(GetMV("MV_RELACNT")) 
Private cPassword 	:= 	AllTrim(GetMv("MV_RELPSW") ) 
		cRemetente	:= 	cAccount	//IIF(Empty(cRemetente), AllTrim(GetMV("MV_RELAUSR")), cRemetente)	
			
Private lTesteR		:=	'' 
Private cPortRec	:=	''
Private cPortEnv	:=	''
                                      

Private cTpConexao	:=	''
Private lAutent		:=	GetMv("MV_RELAUTH")
Private lSegura		:=	.F.
Private lSSL		:=	.F.
Private lTLS 		:=	.F.

Private cArqConfig	:=	''
Private cDominio   	:= 	''
Private cEmailProb	:=	''
Private	oServer		:= 	Nil
Private	nConfig		:= 	Nil
Private	uConectou 	:= 	Nil

Private lConout		:=	.T.
Private cTpEnvio	:=	''




IIF(!ExisteSX6('ES_TMAILM'), CriarSX6('ES_TMAILM', 'C','UTILIZA CLASSE TMailManager ou SendMail PARA ENVIAR EMAIL? ', 'SendMail'), )
cTpEnvio := AllTrim(Upper(GetMv('ES_TMAILM')))	//	TMailManager ou SendMail


/*
cRemetente	:= 	AllTrim(TMPCFG->NOME_EMP)
cDominio	:=	AllTrim(TMPCFG->DOMINIO)
nPortEnv	:=	Val(TMPCFG->PORTA_ENV)
nPortRec	:=	Val(TMPCFG->PORTA_REC)
cEmailProb	:=	AllTrim(TMPCFG->PROB_EMAIL)

cTpConexao	:=	AllTrim(TMPCFG->TIPOEMAIL)
lAutent		:=	TMPCFG->AUTENTIFIC
lSegura		:=	TMPCFG->SEGURA
lSSL		:=	TMPCFG->SSL
lTLS 		:=	TMPCFG->TLS
*/          


IIF(lConout, Conout( ENTER+ENTER+'INICIO DA ROTINA: ' + cNomeRotina +' -  DATA: '+DtoC(Date())+" - Hora: "+Time()), )
	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³		RECEBE EMAIL           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cRecebe	+=	IIF(Len(cRecebe)>1, IIF(Right(AllTrim(cRecebe),1)!=';',';',''), '')
Do While !Empty(cRecebe)   
	nPontoVirg 	:= At(";", cRecebe )-1
		
	If 	nPontoVirg <= 0
		Exit
	Endif

	Aadd(aTodosEmail, 	Left(cRecebe, nPontoVirg)+ 	IIF( '@' $ Left(cRecebe, nPontoVirg),		';', '@'+cDominio+';') )
	cTRecebe	+=	AllTrim(Left(cRecebe, nPontoVirg)+ 	IIF( '@' $ Left(cRecebe, nPontoVirg),	';','@'+cDominio+';') )
	cRecebe		:=	AllTrim(Right(cRecebe, ( Len(cRecebe)-nPontoVirg-1) )  )
EndDo
cTRecebe := IIF(Right(cTRecebe,1)==';',SubStr(cTRecebe,1,Len(cTRecebe)-1),cTRecebe)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³		COPIA  EMAIL           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cCopia	+=	IIF(Len(cCopia)>1, IIF(Right(AllTrim(cCopia),1)!=';',';',''), '')
Do While !Empty(cCopia)   
	nPontoVirg 	:= At(";", cCopia )-1
	If nPontoVirg <= 0
		Exit
	Endif
	
	Aadd(aTodosEmail, 	Left(cCopia, nPontoVirg)+ IIF(  '@' $ Left(cCopia, nPontoVirg),	'',	'@'+cDominio+';') )
	cTCopia		+=	AllTrim(Left(cCopia, nPontoVirg)+ IIF(  '@' $ Left(cCopia, nPontoVirg),'',	'@'+cDominio+';') )
	cCopia		:=	AllTrim(Right(cCopia, ( Len(cCopia)-nPontoVirg-1) ))
EndDo
cTCopia := IIF(Right(cTCopia,1)==';',SubStr(cTCopia,1,Len(cTCopia)-1),cTCopia)
              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³		COPIA OCULTA           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                  
cCopOcult	+=	IIF(Len(cCopOcult)>1, IIF(Right(AllTrim(cCopOcult),1)!=';',';',''), '')
Do While !Empty(cCopOcult)   
	nPontoVirg 	:= At(";", cCopOcult )-1
	If nPontoVirg <= 0
		Exit
	Endif
	
	Aadd(aTodosEmail, 	Left(cCopOcult, nPontoVirg)+ IIF(  '@' $ Left(cCopOcult, nPontoVirg),			'',	'@'+cDominio+';') )
	cTCopOculta		+=	AllTrim(Left(cCopOcult, nPontoVirg)+ IIF(  '@' $ Left(cCopOcult, nPontoVirg),	'',	'@'+cDominio+';') )
	cCopOcult		:=	AllTrim(Right(cCopia, ( Len(cCopOcult)-nPontoVirg-1) ) )
EndDo
cTCopOculta := IIF(Right(cTCopOculta,1)==';',SubStr(cTCopOculta,1,Len(cTCopOculta)-1),cTCopOculta)


                               
If !ENVIA_TODOS()
	lRet := ENVIA_1_A_1()
EndIf

If lApagaArq
	FErase(cAnexo)
EndIf

IIF(lConout, Conout( 'FIM DA ROTINA: ' + cNomeRotina +' -  DATA: '+DtoC(Date())+" - Hora: "+Time() +ENTER+ENTER), )

Return(aRetorno)
*********************************************************************************
Static Function ENVIA_TODOS()
*********************************************************************************
Local lEnviado	:=	.F.
Local cError	:=	''
Local nErro
                      

**************************************************
	IIF(lConecta, Conecta_Server('ENVIA_TODOS'),)
**************************************************


If Upper(cTpEnvio) == 'TMAILMANAGER'

	If uConectou == 0
	
		oMessage :=	TMailMessage():New()
	
		//Limpa o objeto
		oMessage:Clear()
	                                  
		//Popula com os dados de envio
		oMessage:cFrom		:= Lower(cRemetente)
		oMessage:cTo 		:= Lower(cTRecebe)
		oMessage:cCc 		:= Lower(cTCopia)
		oMessage:cBcc 		:= Lower(cTCopOculta)
		oMessage:cSubject 	:= cAssunto
		oMessage:cBody 		:= cCorpoEmail
		oMessage:AttachFile(cAnexo)

		//	oMessage:SetConfirmRead( .T. )
		// 	Adiciona um anexo, nesse caso a imagem esta no root

	   // 	Essa tag, é a referencia para o arquivo ser mostrado no corpo, o nome declarado nela deve ser o usado no HTML
	   //	oMessage:AddAttHTag( 'Content-ID: <ID_imagem.jpg>' )

	 	nErro 		:= 	oMessage:Send(oServer)
		cError		:=	IIF(nErro != 0, oServer:GetErrorString(nErro), '')
		lEnviado	:=	IIF(nErro != 0, .F., .T.)

	   	// DESCONECTA DO SERVIDOR
		**********************************************
			IIF(lDesconecta, DesConecta_Server(), )
		**********************************************
	EndIf


Else

	If uConectou
	
		 SEND MAIL FROM cAccount TO cTRecebe  CC cTCopia  BCC cTCopOculta SUBJECT cAssunto BODY cCorpoEmail ATTACHMENT cAnexo RESULT lEnviado
				
		If !lEnviado
			GET MAIL ERROR cError
		EndIf

		//DISCONNECT SMTP SERVER
		*********************************************
			IIF(lDesconecta, DesConecta_Server(), )
		*********************************************
	EndIf

EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  aRetorno X ENVIA_TODOS   	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aRetorno, {'ENVIA_TODOS'})
lLast := Len(aRetorno)
Aadd(aRetorno[lLast], {'ENVIOU', lEnviado})
Aadd(aRetorno[lLast], {'ERRO', 	  cError  })
Aadd(aRetorno[lLast], {'PARA',   cTRecebe})
Aadd(aRetorno[lLast], {'COPIA',  cTCopia })
Aadd(aRetorno[lLast], {'COPIA_OCULTA', cTCopOculta})

Return(lEnviado)
*********************************************************************************
Static Function ENVIA_1_A_1()
*********************************************************************************
Local lRetorno		:=	.F.
Local nErro			:=	0
Local  Y:= 0

***************************************************
	IIF(lConecta, Conecta_Server('ENVIA_1_A_1'), )
***************************************************


For Y:=1 To Len(aTodosEmail)

	cTRecebe := aTodosEmail[Y]

	If Upper(cTpEnvio) == 'TMAILMANAGER'

		If uConectou == 0                        
		
			oMessage :=	TMailMessage():New()
			oMessage:Clear()
			oMessage:cFrom		:= Lower(cRemetente)
			oMessage:cTo 		:= Lower(cTRecebe)
			oMessage:cSubject 	:= cAssunto
			oMessage:cBody 		:= cCorpoEmail
			oMessage:AttachFile(cAnexo)

		 	nErro 	 := oMessage:Send(oServer)
			cError	 :=	IIF(nErro != 0, oServer:GetErrorString(nErro), '')
			lEnviado :=	IIF(nErro != 0, .F., .T.)

		EndIf

	Else
		
		If uConectou
		
			SEND MAIL FROM cRemetente TO cTRecebe SUBJECT cAssunto BODY cCorpoEmail ATTACHMENT cAnexo	RESULT lEnviado	    	
	    	
			If !lEnviado
				GET MAIL ERROR cError                                   
			EndIf
        
        EndIf
        
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  aRetorno X ENVIA_1_A_1   	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Ascan(aRetorno, {|X| AllTrim(X[01]) == 'ENVIA_1_A_1' }) == 0
		Aadd(aRetorno, {'ENVIA_1_A_1'})
	EndIf
	lLast := Len(aRetorno)
	Aadd(aRetorno[lLast], {'ENVIOU', lEnviado})
	Aadd(aRetorno[lLast], {'ERRO', 	  cError  })
	Aadd(aRetorno[lLast], {'PARA',   cTRecebe})

Next


************************************************
	IIF(lDesconecta, DesConecta_Server(),)
************************************************
Return()


*********************************************************************************
Static Function Conecta_Server(cCall)
*********************************************************************************
Local cError := ''

If Upper(cTpEnvio) == 'TMAILMANAGER'


	oServer    :=    TMailManager():New()
	
	If lSegura
		oServer:SetUseSSL(lSSL)					//		Define o envio de e-mail utilizando uma comunicação segura através do SSL - Secure Sockets Layer.
		oServer:SetUseTLS(lTLS)					//		Define no envio de e-mail o uso de STARTTLS durante o protocolo de comunicação.
	EndIf	
	
	
	
								//	SERVER RECEBIMENTO,	 SERVER ENVIO	,		EMAIL		,	    SENHA	  	  , PORTA RECEBIMENTO, PORTA ENVIO
	nConfig    :=    oServer:Init( AllTrim(cServer), 	 AllTrim(cServer), AllTrim(cAccount), AllTrim(cPassword), , nPortEnv )
	
	
	If lAutent
		oServer:SMTPAuth(oServer:GetUser(), AllTrim(cPassword))
	EndIf
	
	
	nTimeConect	:=	 IIF(oServer:GetSMTPTimeOut()!=0, oServer:GetSMTPTimeOut(), 60 )
	oServer:SetSMTPTimeout(nTimeConect)  
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	CONEXAO DE ENVIO == SMTP      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	uConecTou	:=	oServer:SmtpConnect() 
	cError 		:= 	IIF(uConectou != 0, oServer:GetErrorString(uConectou), '')
	
Else

	CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword Result uConectou 
	If lAutent
		MailAuth(cAccount,cPassword)     
	EndIf

EndIf


If Ascan(aRetorno, {|X| AllTrim(X[01]) == 'CONECTOU' .And. AllTrim(X[02]) == AllTrim(cCall) }) == 0 
	Aadd(aRetorno, {'CONECTOU', cCall, uConectou, cError})
EndIf

Return(uConectou)
*********************************************************************************
Static Function DesConecta_Server()
*********************************************************************************

If Upper(cTpEnvio) == 'TMAILMANAGER'
	If oServer:SmtpDisconnect() != 0
		IIF(lConout, Conout( "Erro ao desconectar do servidor SMTP" ), )
	EndIf
Else		
	DISCONNECT SMTP SERVER
EndIf

Return()


/*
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
	cMailServer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:= SuperGetMv( "MV_RELAUTH",,.T. )
	cMailRem	:= GetMv( "HD_REMET" )
	oMailServer	:= TMailManager():New()
	oMailServer:clear()
	oMailServer:SetUseTLS( .T. )
	oMailServer:SetUseSSL( .T. )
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
		//Alert(xMsg)
		return
	endif
	nErro := oMailServer:SetSMTPTimeout( 120 )
	if nErro != 0
		xMsg:="Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
		conout(xMsg)
		//Alert(xMsg)
	endif
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		xMsg:="Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		//Alert(xMsg)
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
			//lert(xMsg)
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
	/*
	cMensagem += ' <head>'
	cMensagem += '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cMensagem += ' <meta charset="utf-8">'
	cMensagem += ' </head>'
	cMensagem += ' <html>'
	cMensagem += ' <body>'
	cMensagem += ' <section>'
	cMensagem += ' <font face="Times, Times New Roman, serif" size="2" color="#242020">'
	
	cMensagem += ' TESTE MAIL/CONEXÃO LEEF 3 " 	 <p>'
	cMensagem += ' </font>'
	cMensagem += ' </section>'
	cMensagem += ' </body>'
	cMensagem += ' </html>'
	
	oMessage:cBody := cMensagem // Atribui corpo da mensagem
	nErro := oMessage:Send( oMailServer ) //Envia o e-mail
	conout("Email enviado")
	If( nErro !=  0 )
		xMsg:="Não enviou o e-mail. "+ oMailServer:GetErrorString( nErro )
		conout(xMsg)
		//Alert(xMsg)
	Endif
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		xMsg:="Não desconectou. " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		//Alert(xMsg)
	EndIf
	conout("Fim do programa")
	//Alert("Finalizando o Registro")
return*/
