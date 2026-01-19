#Include 'Protheus.ch'

/*/{Protheus.doc} AmbEmail
Função completa para envio de e-mail 
@author Fabio S. Assarice	
@since 10/09/2017
@version P11.8
@return N/A
@description - Função completa para envio de e-mail
/*/

User Function AmbEmail(cFrom,cPara,cCC,cCCO,cHtml,cSubject,aAnexos)
	Local	nI			:=	0
	Local 	lRet		:=	.F.
	Local 	cPop   		:= 	""                  						// Endereco do servidor POP3
	Local 	nPOPPort   	:= 	000                                 		// Porta do servidor POP
	Local	lAuth		:=	GetMv("MV_RELAUTH")							// Servidor de e-mail necessita de autenticação
	Local	lTLS		:=	GetMv("MV_RELTLS")							// Utilizar ou não conexão segura TLS
	Local	lSSL		:=	GetMv("MV_RELSSL")							// Utilizar ou não conexão segura SSl	
	Local 	nTime 		:= 	GetMv("MV_RELTIME")    						// Timeout SMTP
	Local 	cUser      	:= 	Alltrim(GetMv("MV_RELAUSR"))        		// Usuario que ira realizar a autenticacao	
	Local 	cPass     	:= 	Alltrim(GetMv("MV_RELPSW"))					// Senha do usuario
	Local 	cSMTP  		:= 	Alltrim(GetMv("MV_RELSERV"))				// Endereco do servidor SMTP
	Local 	oMail		:=	tMailManager():New()
	Local 	oMessage 	:= 	tMailMessage():New()              
	Local 	nSMTPPort	:= 	000                             		    // Porta do servidor SMTP
	Local	aTmp		:=	{}
	Local	nErr		:=	0
	Local	nTentat		:=	5
	
	Default cFrom		:=	GetMv("MV_RELFROM")   
	Default	cSubject	:=	""                                               
	Default	aAnexos		:=	{}

	
	If ":" $ cSMTP
		aTmp := StrToKarr(cSMTP,":")
		cSMTP := aTmp[1]
		nSMTPPort := Val(aTmp[2])
	Else
		nSMTPPort := 587
	EndIf
	
	oMail:SetUseTLS(lTLS)
	oMail:SetUseSSL(lSSL)

	oMail:Init( cPop , cSMTP , cUser , cPass , nPOPPort , nSMTPPort )

	If 	oMail:SetSMTPTimeOut( nTime ) != 0
		Alert('AmbEmail: Falha ao definir timeout!')
	Else
		nErr := oMail:SmtpConnect()
		If 	nErr <> 0
			Alert('AmbEmail: Falha ao conectar: ' + oMail:GetErrorString(nErr))
			If 	oMail:SmtpDisconnect() <> 0
				Alert("AmbEmail: Erro ao desconectar do servidor SMTP")
			EndIf
		Else	
			nErr := oMail:SmtpAuth( cUser , cPass )
	
			If 	nErr <> 0
				Alert('AmbEmail: Falha ao autenticar: ' + oMail:GetErrorString(nErr))
				nErr := oMail:SmtpDisconnect() 
				If 	nErr <> 0
					Alert('AmbEmail: Falha ao desconectar : ' + Upper(oMail:GetErrorString(nErr)))
				EndIf
			Else   
				oMessage:Clear()
				oMessage:cFrom    		:= 	cUser
				oMessage:cReplyTo       :=  Alltrim(cFrom)
				oMessage:cTo      		:= 	Alltrim(cPara)
				oMessage:cCC      		:= 	Alltrim(cCC)
				oMessage:cBCC     		:= 	Alltrim(cCCO)
				oMessage:cSubject		:= 	cSubject
				oMessage:cBody    		:= 	cHtml
	
				If	Len(aAnexos) > 0 
					For nI := 1 to Len(aAnexos)
						nErr := oMessage:AttachFile( aAnexos[nI] ) 
						If 	nErr == -1
							Alert('AmbEmail: Falha ao adicionar um anexo à mensagem: ' + oMail:GetErrorString(nErr))
						EndIf
					Next nI
				EndIf
				
				For nI := 1 to nTentat
					nErr := oMessage:Send( oMail ) 
					If	nErr == 0
						Exit
					EndIf
				Next nI     
	
				If 	nErr <> 0
					Alert('AmbEmail: Falha ao enviar : ' + Upper(oMail:GetErrorString(nErr)))
				Else
					lRet := .T.
					nErr := oMail:SmtpDisconnect() 
					If 	nErr <> 0
						Alert('AmbEmail: Falha ao desconectar : ' + Upper(oMail:GetErrorString(nErr)))
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	
RETURN ( lRet )


