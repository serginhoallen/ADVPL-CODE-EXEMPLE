#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ WSRH006  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que adiciona a rota (ipServer)/rest/OP001 no		  ¦¦¦    
¦¦¦webservice, recebe o JSON e valida ele, apos validacao envia para      ¦¦¦ 
¦¦¦funcao OP002 que executa as operacoes de escrita no Protheus           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


#DEFINE STR001 'Rota_AtualizarCadastro'

WSRESTFUL WSRH006 DESCRIPTION STR001 FORMAT APPLICATION_JSON

	WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/WSRH006'

END WSRESTFUL

WSMETHOD POST WSSERVICE WSRH006

	local lRet := .T.
	local cJsonEnv := ""
	local cJsonRet := ""
	local oJson := nil

	Local dBkpDt  := dDataBase

	local cCPF := ""
	local cEmail := ""
	local cDDD := ""
	local cTelefone := ""
	local cToken := ""
	local DtTok := StoD("")
	local HrTok := ""

	local cLetras :=  ""
	local CodLetras := ""
	local cRan5 := ""
	local cRan12 := ""

	local gdRecNo := 0
	local gdFilial:= ""
	local cMatricula := ""
	local cTentativa := ""
	local estagiario := "0"
	local i := 1

	Private lLogJson := GetMv("MV_XOPJSON",,.F.)//Habilita Log dos JSON integracao Open X Protheus
	private cDir := GetMV("MV_XENVDIR",,"\aditivos\") //Define o diretorio para salvar os PDFs

	u_GwLog(cDir + "WSRH006.log","Inicio do Programa WSRH006")

	::SetContentType("application/json")
	//cRequest recebe o conteudo do JSON
	cJsonEnv := ::GetContent()
	cJsonEnv := DecodeUTF8(cJsonEnv)

	/*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH006.log",cJsonEnv)

	If FWJsonDeserialize( cJsonEnv, @oJson )
		cCPF := oJson:cpf
		cTentativa := oJson:tentativa
		cEmail := oJson:email
		

		gdRecNo := u_ZZPRecNo(cCPF,cTentativa)

		DbSelectArea("ZZP")
		ZZP->(DbSetOrder(1))//ZZP_FILIAL, ZZP_MAT, ZZP_CIC, ZZP_TENTAT, R_E_C_N_O_, D_E_L_E_T_
		ZZP->(DbGoTo(gdRecNo))

		gdFilial := ZZP->ZZP_FILIAL
		cMatricula := ZZP->ZZP_MAT

		cRan12 := StrZero(Aleatorio(999999999999,1),12)
		cRan5 := StrZero(Aleatorio(99999,1),5)
		cLetras := StrZero(Aleatorio(999,1),3)

		for i := 1 to len (cLetras)
			do case
			case  substring(cLetras,i,1) == "1"
				CodLetras += "A"
			case substring(cLetras,i,1) == "2"
				CodLetras += "B"
			case substring(cLetras,i,1) == "3"
				CodLetras += "C"
			case substring(cLetras,i,1) == "4"
				CodLetras += "D"
			case substring(cLetras,i,1) == "5"
				CodLetras += "Z"
			case substring(cLetras,i,1) == "6"
				CodLetras += "X"
			case substring(cLetras,i,1) == "7"
				CodLetras += "Y"
			case substring(cLetras,i,1) == "8"
				CodLetras += "I"
			OTHERWISE
				CodLetras += "J"
			ENDCASE

		next i

		cToken := alltrim(gdFilial) +cRan12 + alltrim(cMatricula)+cRan5+alltrim(cTentativa)+ CodLetras//Filial(2) + 12 n randomico + matricula(6) + 5 n randomico + tentativa(2) + 3 letras
		DtTok := date()
		HrTok := time()

		cJsonRet := '{ "token":"'+cToken+'"}'

		if estagiario == "1"
			cURL := "https://atualiza.triunfoconcebra.com.br:3000/estagiario/lgpd/email/token/"+alltrim(cValtoChar(gdRecNo))
			//cURL := "https://atualiza.triunfoconcebra.com.br/estagiario/lgpd/token/"+alltrim(cValtoChar(gdRecNo))
		else
			cURL := "https://atualiza.triunfoconcebra.com.br:3000/lgpd/email/token/"+alltrim(cValtoChar(gdRecNo))
			//cURL := "https://atualiza.triunfoconcebra.com.br/lgpd/token/"+alltrim(cValtoChar(gdRecNo))
		endif
		lRet := fEnvEmail(cEmail,cUrl)

		DbSelectArea("ZZP")
		ZZP->(DbSetOrder(1))//ZZP_FILIAL, ZZP_MAT, ZZP_CIC, ZZP_TENTAT, R_E_C_N_O_, D_E_L_E_T_
		ZZP->(DbGoTo(gdRecNo))

		Reclock("ZZP",.F.)

		ZZP->ZZP_TOKEN := cToken
		ZZP->ZZP_DTTOK := DtTok
		ZZP->ZZP_HRTOK := HrTok
		//ZZP->ZZP_DDDCEL := cDDD
		//ZZP->ZZP_NUMCEL := cCelular
		ZZP->ZZP_EMAIL := cEmail
		//ZZP->ZZP_DDDFON := cDDDTel
		//ZZP->ZZP_TELEFO :=  cTelefone
		MsUnlock()

	endif

	if lRet
		u_GwLog(cDir + "WSRH006.log","Finalizado importacao com sucesso!")
		::SetResponse(EncodeUtf8(cJsonRet))
		//::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
		dDataBase := dBkpDt
	else
		EncodeUtf8((cError))
		SetRestFault(200, cError,.T.)
	endif

Return lRet



static function fEnvEmail(cEmail,cUrl)
	local lRet := .T.
	local cBcc := ""
	local cAssunto := ""
	local cBody := ""
	local cFile := ""
	Local cEoL   := chr(13)+chr(10)
	local cPathRelativo := ""

	local aArea := GetArea()
	//Dados envio e-mail
	local oServer  := Nil
	local oMessage := Nil
	local nErr     := 0
	local cPopAddr  := ""   // Endereco do servidor POP3
	local cSMTPAddr := AllTrim(GetMv('MV_XNRSMTP',,"smtp.office365.com:587")) //AllTrim(GetMv('MV_RELSERV'))   // Endereco do servidor SMTP
	local cPOPPort  := GetMv("MV_XNRPOP",,995)            // Porta do servidor POP
	local cSMTPPort := GetMv("MV_XNRSMTP",,587)            // Porta do servidor SMTP
	local cUser     := AllTrim(GetMv('MV_XNRUSR',,"noreply@triunfoconcebra.com.br"))   //  AllTrim(GetMv('MV_RELACNT'))   // Usuario que ira realizar a autenticacao
	local cPass     := AllTrim(GetMV("MV_XNRPSS",,"C0nc@2020"))   //AllTrim(GetMV('MV_RELAPSW'))   // Senha do usuario
	local nSMTPTime := GetMV("MV_RELTIME")            // Timeout SMTP
	local lSSL      := GetMV("MV_XNRSSL",,.T.)             // SSL
	local lTLS		:= GetMV("MV_XNRTLS",,.T.)			  // TLS
	local lAuth     := GetMV("MV_XNRAUTH",,.T.)			 //  Auth?
	//local cURL := GetMv("MV_XURLEN",,"pedidos.triunfoconcebra.com.br") //URL da API para tratar o download da capa do pedido de compras
	Local cEoL  := chr(13) + chr(10)

	local cAssunto :=  "Aditivo Contratual"
	local cCC  := cEmail
	local cBcc := ""
	//local cFile := ""
	local cBody := ""

	cAssunto := "Confirmação Atualização de E-mail Protheus"

	cBody	 := " <html> " + cEoL
	cBody	 += " <head> "+ cEoL
	cBody	 += " <meta charset='utf-8'> "+ cEoL
	cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "+ cEoL
	cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "+ cEoL
	cBody	 += " <title>Simple Theme</title> "+ cEoL
	//cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "+ cEoL
	cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "+ cEoL
	cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "+ cEoL
	cBody	 += " <!--[if lt IE 9]> "+ cEoL
	cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "+ cEoL
	cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "+ cEoL
	cBody	 += "     <![endif]--> "+ cEoL
	cBody += '<style>'+ cEoL
	cBody += 'table, th, td {'+ cEoL
	cBody += 'border: 1px solid black;'+ cEoL
	cBody += 'border-collapse: collapse;'+ cEoL
	cBody += '} '+ cEoL
	cBody += 'th, td { '+ cEoL
	cBody += 'padding: 5px; '+ cEoL
	cBody += '} '+ cEoL
	cBody += '</style> '+ cEoL
	cBody += " </head> "+ cEoL
	cBody += " <body> "+ cEoL
	cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "+ cEoL
	//cBody	 += " <p> " + cAssunto + " </p> "+ cEoL
	cBody	 += " </div > "+ cEoL
	cBody	 += "<p>Para confirmar a atualização de cadastro por favor clicar na URL abaixo.</p>"+ cEoL
	cBody	 += " <div class='container' > "+ cEoL
	cBody	 += "   <header>  " + cEoL//<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
	cBody	 += "       <table width='623' border='0'> "+ cEoL
	cBody	 += "         <tbody> "+ cEoL
	cBody	 += "           <tr> "+ cEoL
	cBody	 += "            <td width='159'>URL Confirmação:</td> "+ cEoL
	cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b><a href='"+cUrl+"'>" + cUrl+"</a> </b></td> "+ cEoL
	cBody	 += "        	</tr> "+ cEoL
	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "
	cBody 	 += "<i>E-mail enviado automaticamente. Não há necessidade de resposta. (WSRH006) "+cEoL
	cBody	 += " </div> "
	cBody	 += " </body> "
	cBody	 += " </html> "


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

		lRet := .F.
	endif

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	if nErr <> 0

		oServer:smtpDisconnect()
		lRet := .F.
	endif

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	if nErr <> 0

		oServer:smtpDisconnect()
		lRet := .F.

	endif

	// Cria uma nova mensagem (TMailMessage)
	oMessage 		  := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := AllTrim(cUser)
	oMessage:cTo      := cCC
	oMessage:cCC      := '' //AllTrim(GetMv("MV_RELFROM"))
	oMessage:cBCC     := "dp@triunfoconcebra.com.br"
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cBody

	if !Empty(cPathRelativo) .And. oMessage:AttachFile( cPathRelativo ) < 0
		lRet := .F.
	endif

	// Envia a mensagem
	nErr := oMessage:send(oServer)

	if nErr <> 0
		//if lGrvLog
		//    u_GwLog("JobSendMail.log","[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr) + cEoL)
		//endif
		//MsgInfo()
		oServer:smtpDisconnect("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr),"SendMail")
		lRet := .F.

	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

	restArea(aArea)
return lRet

