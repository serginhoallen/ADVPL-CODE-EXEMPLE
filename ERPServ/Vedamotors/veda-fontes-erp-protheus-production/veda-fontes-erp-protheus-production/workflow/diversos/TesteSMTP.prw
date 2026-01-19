#INCLUDE 'PROTHEUS.CH'

User Function TesteSMTP()
	Local oServer  := tMailManager():New()
    Local oMessage := tMailMessage():new()
    Local nRet     := 0   
               
    //Endereco do servidor POP3.
    Local cPopAddr  := "pop.gmail.com"
    //Endereco do servidor SMTP.      	
    Local cSMTPAddr := "smtp.gmail.com"
    //Porta do servidor POP.     		  
    Local cPOPPort  := 995  
    //Porta do servidor SMTP.                  
    Local cSMTPPort := 465 
    //Usuario que ira realizar a autenticacao (Se o servidor exigir autenticacao).                 
    Local cUser     := "vedamotors@gmail.com"    
    //Senha do usuario (Se o servidor exigir autenticacao).		
    Local cPass     := "vkx3pm25"
    //Timeout SMTP.             
    Local nSMTPTime := 180                      
               
    //Remetente da mensagem.  
    Local cFrom		:= "vedamotors@gmail.com"   
    //Destinatário da mensagem. 
    Local cTo		:= "informatica@vedamotors.com.br; tonied@bol.com.br"                 
                       
 
    //Realiza as configurações iniciais para envio de email. 
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)
     
    //Realiza a definição do TIMEOUT SMTP. 
    oServer:SetSMTPTimeout(nSMTPTime)

    //Realiza a conexão no servidor SMTP.  
    nRet := oServer:smtpConnect()
	
	If !( nRet == 0 )
      	QQOut("Falha ao conectar no servidor SMTP : " + oServer:getErrorString(nRet))
      	oServer:smtpDisconnect()
		Return .F.
	Else
		QQOut("Conexão no servidor SMTP realizada.")
	EndIf
            
    //Realiza a autenticação no servidor SMTP.  
	If (!Empty(cUser) .And. !Empty(cPass)) 
      
		nRet := oServer:smtpAuth(cUser, cPass)  
	      
		If !( nRet == 0 )
	      	QQOut("Falha ao autenticar no servidor SMTP : " + oServer:getErrorString(nRet))
	      	oServer:smtpDisconnect()
			Return .F.
		Else
			QQOut("Autenticação no servidor SMTP realizada.")
		EndIf     
	EndIf
      
    oMessage:clear()
    oMessage:cFrom    := cFrom
    oMessage:cTo      := cTo
    oMessage:cSubject := "Assunto - teste conexao"
    oMessage:cBody    := "Corpo"
      
    //Realiza o envio de mensagem. 
    nRet := oMessage:send(oServer)
    
    If !(nRet == 0)
	    QQOut("Falha ao enviar  mensagem: " + oServer:getErrorString(nRet))
	    oServer:smtpDisconnect()
	    return .F.   
	Else
		QQOut("Mensagem enviada.")    
	Endif      
    
    //Encerra a conexão com o servidor SMTP. 
    oServer:smtpDisconnect()
Return .T.
