#include "totvs.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE "TBICONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ JobSendMail  ¦ Autor ¦ Joao Elso        ¦ Data ¦ 2018/10/29¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao¦ Job de envio de e-mail								      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
User Function JobSendMail(cCC,cBcc,cAssunto,cBody,cFile,gwEmp,gwFilial)
	local oServer  := Nil
	local oMessage := Nil
	local nErr     := 0
	local cPopAddr  := "" // Endereco do servidor POP3
	local cSMTPAddr := "" //AllTrim(GetMv('MV_RELSERV'))   // Endereco do servidor SMTP
	local cPOPPort  := "" // Porta do servidor POP
	local cSMTPPort := "" // Porta do servidor SMTP
	local cUser     := "" //  AllTrim(GetMv('MV_RELACNT'))   // Usuario que ira realizar a autenticacao
	local cPass     := "" //AllTrim(GetMV('MV_RELAPSW'))   // Senha do usuario
	local nSMTPTime := "" // Timeout SMTP             
	local lSSL      := "" // SSL
	Local lTLS		:= "" // TLS
	Local lAuth     := "" //  Auth?
	local lGrvLog   := .F.//Grava Log

	Local cEoL := chr(13)+chr(10)

	Default cFile   := ''

	RpcSetType(3)
	RpcSetEnv(gwEmp,gwFilial,,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automáticas

	//PREPARE ENVIRONMENT EMPRESA gwEmp FILIAL gwFilial TABLES "SC7" 


	cPopAddr  := AllTrim(GetMv('MV_WFPOP3'))    // Endereco do servidor POP3
	cSMTPAddr := AllTrim(GetMv('MV_RELSERV')) //AllTrim(GetMv('MV_RELSERV'))   // Endereco do servidor SMTP
	cPOPPort  := GetMv("MV_PORPOP3")            // Porta do servidor POP
	cSMTPPort := GetMv("MV_PORSMTP")            // Porta do servidor SMTP
	cUser     := AllTrim(GetMv('MV_RELACNT'))   //  AllTrim(GetMv('MV_RELACNT'))   // Usuario que ira realizar a autenticacao
	cPass     := AllTrim(GetMV("MV_EMSENHA"))   //AllTrim(GetMV('MV_RELAPSW'))   // Senha do usuario
	nSMTPTime := GetMV("MV_RELTIME")            // Timeout SMTP             
	lSSL      := GetMV("MV_RELSSL")             // SSL
	lTLS		:= GetMV("MV_RELTLS")			  // TLS
	lAuth     := GetMV("MV_RELAUTH")			 //  Auth?

	lGrvLog := GetMv("MV_XWFLOG",,.F.)

	if lGrvLog
		u_GwLog("JobSendMail.log","Job Iniciado")
		u_GwLog("JobSendMail.log","Parametros:" )
		u_GwLog("JobSendMail.log","cCC: " + cCC )
		u_GwLog("JobSendMail.log","cBcc: " + cBcc)
		u_GwLog("JobSendMail.log","cAssunto: " + cAssunto )
		u_GwLog("JobSendMail.log","cBody: " +  cEoL + cBody )
		u_GwLog("JobSendMail.log","cFile: " + cFile )

	endif

	nPos := At(":",cSMTPAddr)
	if nPos > 0
		cSMTPAddr := SubStr(cSMTPAddr,1,nPos - 1)
	endif

	nPos := At(":",cPopAddr)
	if nPos > 0
		cPopAddr := SubStr(cPopAddr,1,nPos - 1)
	endif

	// Instancia um novo TMailManager
	oServer := tMailManager():New()    
	//oServer:set(lAuth)// Usa Auth?
	oServer:setUseSSL(lSSL)// SSL?
	oServer:SetUseTLS(lTLS)// TLS?
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	if oServer:SetSMTPTimeout(nSMTPTime) != 0  
		if lGrvLog
			u_GwLog("JobSendMail.log","[ERROR]Falha ao definir timeout" + cEoL)
		endif
		//MsgInfo("[ERROR]Falha ao definir timeout","SendMail")  
		return .F.
	endif 

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	if nErr <> 0 
		if lGrvLog
			u_GwLog("JobSendMail.log","[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr) + cEoL)
		endif
		//MsgInfo("[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr),"SendMail")   
		oServer:smtpDisconnect()  
		return .F.
	endif  

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	if nErr <> 0  
		if lGrvLog
			u_GwLog("JobSendMail.log","[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr) + cEoL)
		endif
		//MsgInfo("[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr),"SendMail")   
		oServer:smtpDisconnect()  
		return .F.

	endif

	// Cria uma nova mensagem (TMailMessage)
	oMessage 		  := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := AllTrim(GetMv("MV_RELFROM"))
	oMessage:cTo      := cCC
	oMessage:cCC      := '' //AllTrim(GetMv("MV_RELFROM"))
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cBody
	if !Empty(cFile) .And. oMessage:AttachFile( cFile ) < 0
		if lGrvLog
			u_GwLog("JobSendMail.log","[ERROR] Falha ao anexar arquivo " + cFile + ":" + oServer:getErrorString(nErr) + cEoL)
		endif
		//MsgInfo("[ERROR] Falha ao anexar arquivo " + cFile + ":" + oServer:getErrorString(nErr),"SendMail")  
		return(.F.)
	endif

	// Envia a mensagem
	nErr := oMessage:send(oServer)

	if nErr <> 0  
		if lGrvLog
			u_GwLog("JobSendMail.log","[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr) + cEoL)
		endif
		//MsgInfo()  
		oServer:smtpDisconnect("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr),"SendMail")  
		return(.F.)

	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

	if lGrvLog
		u_GwLog("JobSendMail.log","Finalizado com sucesso" + cEoL)
	endif

	RpcClearEnv()
return(.T.)


