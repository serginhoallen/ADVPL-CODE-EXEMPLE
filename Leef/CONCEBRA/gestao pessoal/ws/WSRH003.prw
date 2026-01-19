#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ WSRH002  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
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

WSRESTFUL WSRH003 DESCRIPTION STR001 FORMAT APPLICATION_JSON

	WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/WSRH003'

END WSRESTFUL

WSMETHOD POST WSSERVICE WSRH003


	local lRet := .T.
	local cJsonEnv := ""
	local cJsonRet := ""
	local oJson := nil

	local cCPF := ""
	local cToken := ""
	local cDtNasc := ""

	local cPathRelativo := ""
	local cArqRel := ""
	local cDirPadrao := GetSrvProfString ("ROOTPATH","")
	local cDirCompleto := ""
	Local dBkpDt  := dDataBase

	local TokenSalvo := ""
	local lEnviado := .F.

	local cTentativa := ""

	Private lLogJson := GetMv("MV_XOPJSON",,.F.)//Habilita Log dos JSON integracao Open X Protheus
	private cDir := GetMV("MV_XENVDIR",,"\aditivos\") //Define o diretorio para salvar os PDFs
	private cDirPrinter := GetMV("MV_XPRINTER",,"C:\totvs\protheus_desenv\bin\appserverDesenv\printer.exe")
    /*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH003.log","Inicio do Programa WSRH003")

	::SetContentType("application/json")
	//cRequest recebe o conteudo do JSON
	cJsonEnv := ::GetContent()
	cJsonEnv := DecodeUTF8(cJsonEnv)
	/*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH003.log",cJsonEnv)

	If FWJsonDeserialize( cJsonEnv, @oJson )
		/*cCPF := oJson:cpf
		cTentativa := oJson:tentativa*/
		cToken := oJson:token
		estagiario := oJson:estagiario

		gdRecNo := val(cToken)//u_ZZPRecNo(cCPF,cTentativa)

		DbSelectArea("ZZP")
		ZZP->(DbSetOrder(1))//ZZP_FILIAL, ZZP_MAT, ZZP_CIC, ZZP_TENTAT, R_E_C_N_O_, D_E_L_E_T_
		ZZP->(DbGoTo(gdRecNo))

		TokenSalvo := ZZP->ZZP_TOKEN
		gdFilial := ZZP->ZZP_FILIAL
		cMatricula := ZZP->ZZP_MAT
		cEmail := ZZP->ZZP_EMAIL
		cDDD := ZZP->ZZP_DDDCEL
		cCelular := ZZP->ZZP_NUMCEL
		cDtNasc := DtoS(ZZP->ZZP_DTNASC)
		cSenha := alltrim(substring(cDtNasc,7,2)+substring(cDtNasc,5,2)+substring(cDtNasc,1,4))
		//cCorre := ZZP->ZZP_LCORRE
		cTentativa := ZZP->ZZP_TENTAT
	
		if lRet

				cArquivo := alltrim(gdFilial) + alltrim(cMatricula) + alltrim(cTentativa)

				u_RGPER013(cDir,cArquivo,gdRecNo)

				cPathRelativo := cDir+cArquivo+".pdf"
				cDirCompleto := cDirPadrao+cDir
				cArqRel := cArquivo+".rel"
				//Verificar se o arquivo existe
				lCriado := FILE(cDir + cArqRel)

			if lCriado
					cCommand := cDirCompleto + "printer.bat "+cDirCompleto+" "+cArqRel +" "+cSenha
					WaitRunSrv( cCommand, .T. , "D:\" )
			else
					cError :=cDir + cArqRel+" nao criado"
					u_GwLog(cDir + "WSRH003.log",cError)
					
			endif

				lCriado := FILE(cPathRelativo)

			if lCriado
					lEnviado := fEnvMail(cEmail,cPathRelativo)
			else
					cError :=cPathRelativo+" nao criado"
					u_GwLog(cDir + "WSRH003.log",cError)
					lRet := .F.
			endif


			if !lEnviado
				
					cError := " E-mail com arquivo PDF nao enviado "
					u_GwLog(cDir + "WSRH003.log",cError)
					
			endif
				cJsonRet := '{"sucesso": 0}'
		endif
			
	endif



	if lRet
		
		DtEnvio := date()
		HrEnvio := time()

		Begin Transaction

						DbSelectArea("ZZP")
						ZZP->(DbSetOrder(1))//ZZP_FILIAL, ZZP_MAT, ZZP_CIC, ZZP_TENTAT, R_E_C_N_O_, D_E_L_E_T_
						ZZP->(DbGoTo(gdRecNo))

			if estagiario == 0

							lRet := fAtuSRA(cEmail)
			endif
						/*DbSelectArea("SRA")
						SRA->(DbSetOrder(1)) //RA_FILIAL, RA_MAT, RA_NOME, R_E_C_N_O_, D_E_L_E_T_
			if(SRA->(DbSeek(gdFilial+cMatricula)))
							Reclock("SRA",.F.)
							SRA->RA_EMAIL := cEmail
							SRA->RA_DDDCELU := cDDD
							SRA->RA_NUMCELU := cCelular
							SRA->(MsUnlock())
			endif*/


			if lRet

					Reclock("ZZP",.F.)

					ZZP->ZZP_CONF := "1"
					ZZP->ZZP_ENVIAD := "1"
					ZZP->ZZP_DTENV := DtEnvio
					ZZP->ZZP_HRENV := HrEnvio
					ZZP->(MsUnLock())
			endif

		End Transaction

		if lRet
			u_GwLog(cDir + "WSRH003.log","Finalizado importacao com sucesso!")
			::SetResponse(EncodeUtf8(cJsonRet))
			//::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
			dDataBase := dBkpDt
		else
			u_GwLog(cDir + "WSRH003.log","Finalizado importacao com erro!")
			cJsonRet := '{"sucesso": -1}'
			::SetResponse(EncodeUtf8(cJsonRet))
			//EncodeUtf8((cError))
			//SetRestFault(200, cError,.T.)
			dDataBase := dBkpDt

			//Elimina o PDF
			fEliPDF(cPathRelativo)
			//Elimina o .rel
			fEliPDF(cDir + cArqRel)

			return .T.
		endif
	endif

	//Elimina o PDF
	fEliPDF(cPathRelativo)
	//Elimina o .rel
	fEliPDF(cDir + cArqRel)

Return lRet


/*static function getRecNo(cCPF)
	local gdRecNo := ""
	local TokenSalvo:= ""
	local gdFilial:= ""
	local cMatricula := ""
	local cTentativa := ""
	local cSenha := ""

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)


	cQuery := "SELECT top 1  ZZP_TOKEN,R_E_C_N_O_,ZZP_FILIAL,ZZP_MAT,ZZP_TENTAT,ZZP_EMAIL,ZZP_DDDCEL,ZZP_NUMCEL,ZZP_DTNASC  " + cEoL
	cQuery += "FROM " +RetSqlName("ZZP")+ cEoL
	cQuery += "WHERE D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZP_CIC = '"+cCPF+"'" +cEoL
	cQuery += "Order by ZZP_CIC,ZZP_MAT,ZZP_TENTAT DESC"+ cEoL

	u_GwLog(cDir + "WSRH003.log",cQuery)


	cQuery := ChangeQuery(cQuery)

	if Select("XZZP") > 0
		XZZP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZP"

	XZZP->(DbGoTop())


	if !XZZP->(EoF())
		TokenSalvo := XZZP->ZZP_TOKEN
		gdFilial := XZZP->ZZP_FILIAL
		cMatricula := XZZP->ZZP_MAT
		cTentativa :=  XZZP->ZZP_TENTAT
		cEmail := XZZP->ZZP_EMAIL
		cDDD := XZZP->ZZP_DDDCEL
		cCelular := XZZP->ZZP_NUMCEL
		cSenha := alltrim(substring(XZZP->ZZP_DTNASC,7,2)+substring(XZZP->ZZP_DTNASC,5,2)+substring(XZZP->ZZP_DTNASC,1,4))
		gdRecNo := XZZP->R_E_C_N_O_
	endif

return {gdRecNo,TokenSalvo,gdFilial,cMatricula,cTentativa,cEmail,cDDD,cCelular,cSenha}*/


static function fEnvMail(cEmail,cPathRelativo)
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
	local cCC  := ""
	local cBcc := ""
	//local cFile := ""
	local cBody := ""

	//Dados ZZH
	local lEnvio := .T.


	cCC += cEmail + ';'


	//cFile := cPathRelativo //Relatorio em PDF

	cBody	 := " <html> " + cEoL
	cBody	 += " <head> "+ cEoL
	cBody	 += " <meta charset='utf-8'> "+ cEoL
	cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "+ cEoL
	cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "+ cEoL
	cBody	 += " <title>Simple Theme</title> "+ cEoL
	cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "+ cEoL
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

   /* if nTipo == 1
        cBody += "<p><a href='"+cURL+"/pdf?id="+cChave+"'>Clique aqui</a> para baixar o PDF do Pedido de Compras "+pdFilial+"-"+pdNumero+" para faturamento e entrega. </p>"+ cEoL
elseif nTipo == 2
       
endif*/

    cBody += '<p>Por favor <b>Imprimir, assinar e entregar ao seu gestor o Aditivo Contratual,<font color="red"> juntamento com a  '+EncodeUtf8("c�pia ")+' do comprovante de '+EncodeUtf8("endere�o ")+'</font></b>. A senha do PDF '+EncodeUtf8("� ")+' sua data de nascimento no formado <b>DDMMAAAA</b>.</p>'+ cEoL
    
	cBody += "<i>E-mail enviado automaticamente. "+EncodeUtf8("N�o h� ")+" necessidade de resposta. (WSRH003)</i> "+cEoL
    cBody += "</body>"+ cEoL

	cBody := DecodeUTF8( cBody )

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

        lEnvio := .F.
endif

    // Conecta ao servidor
    nErr := oServer:smtpConnect()
if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.
endif

    // Realiza autenticacao no servidor
    nErr := oServer:smtpAuth(cUser, cPass)
if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.

endif

    // Cria uma nova mensagem (TMailMessage)
    oMessage 		  := tMailMessage():new()
    oMessage:clear()
    oMessage:cFrom    := AllTrim(cUser)
    oMessage:cTo      := cCC
    oMessage:cCC      := '' //AllTrim(GetMv("MV_RELFROM"))
    oMessage:cBCC     := cBcc
    oMessage:cSubject := cAssunto
    oMessage:cBody    := cBody

if !Empty(cPathRelativo) .And. oMessage:AttachFile( cPathRelativo ) < 0
        lEnvio := .F.
endif

    // Envia a mensagem
    nErr := oMessage:send(oServer)

if nErr <> 0
        //if lGrvLog
        //    u_GwLog("JobSendMail.log","[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr) + cEoL)
        //endif
        //MsgInfo()
        oServer:smtpDisconnect("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr),"SendMail")
        lEnvio := .F.

endif

    // Disconecta do Servidor
    oServer:smtpDisconnect()

    restArea(aArea)
return lEnvio

static function fEliPDF(cPathRelativo)
    //Define o diretorio para salvar os PDFs
  
    lArquivo := FILE(cPathRelativo)
	if lArquivo
        nErase := FErase( cPathRelativo, , .F. )
		if nErase == 0 .and. !(FILE(cPathRelativo))
		endif
	endif



return

static function fAtuSRA(cEmail)
local lRet := .T.
local cTentativa := ""
PRIVATE lMsErroAuto := .F.

	gdFilial := ZZP->ZZP_FILIAL
	cMatricula := ZZP->ZZP_MAT
	cEmail := ZZP->ZZP_EMAIL
	cDDD := ZZP->ZZP_DDDCEL
	cCelular := ZZP->ZZP_NUMCEL
	cDDDTel := ZZP->ZZP_DDDFON
	cTelefone := ZZP->ZZP_TELEFO

	cTpLog := ZZP->ZZP_NLOGTP
	cDsLog :=ZZP->ZZP_NLOGDS
	cNuLog := ZZP->ZZP_NLOGNU
	cBairro := ZZP->ZZP_NVBAI
	cComplemento := ZZP->ZZP_NVCOM
	cCodMun := ZZP->ZZP_NCODMU
	cEstado := ZZP->ZZP_NVEST
	cCep := ZZP->ZZP_NVCEP
	cMunicip := ZZP->ZZP_NVMUN
	cTentativa := ZZP->ZZP_TENTAT


	aCabec   := {}
	aadd(aCabec,{"RA_FILIAL" 		,gdFilial							,Nil		})
	aadd(aCabec,{"RA_MAT" 			,cMatricula							,Nil		})
	aadd(aCabec,{"RA_EMAIL" 		,cEmail							,Nil		})
	aadd(aCabec,{"RA_DDDCELU" 		,cDDD							,Nil		})
	aadd(aCabec,{"RA_NUMCELU" 		,cCelular								,Nil		})
	aadd(aCabec,{"RA_DDDFONE" 		,cDDDTel								,Nil		})
	aadd(aCabec,{"RA_TELEFON" 		,cTelefone							,Nil		})
	
	aadd(aCabec,{"RA_ENDEREC" 		,cDsLog							,Nil		})
	aadd(aCabec,{"RA_NUMENDE" 		,cNuLog								,Nil		})
	aadd(aCabec,{"RA_COMPLEM" 		,cComplemento								,Nil		})
	aadd(aCabec,{"RA_BAIRRO" 		,cBairro								,Nil		})
	aadd(aCabec,{"RA_ESTADO" 		,cEstado							,Nil		})
	aadd(aCabec,{"RA_MUNICIP" 		,cMunicip								,Nil		})
	aadd(aCabec,{"RA_CEP" 			,cCep							,Nil		})
	aadd(aCabec,{"RA_CODMUN" 		,cCodMun								,Nil		})
	aadd(aCabec,{"RA_LOGRTP" 		,cTpLog								,Nil		})
	aadd(aCabec,{"RA_LOGRNUM" 		,cNuLog								,Nil		})
	aadd(aCabec,{"RA_LOGRDSC" 		,cDsLog								,Nil		})
	
	MSExecAuto({|x,y,k,w| GPEA010(x,y,k,w)},NIL,NIL,aCabec,4)
	//-- Opcao 3 - Inclusao registro
	//-- Retorno de erro na execução da rotina
	If lMsErroAuto
		cNomeArq  := "ErrorLog-"+alltrim(gdFilial)+alltrim(cMatricula)+alltrim(cTentativa)+"-"+DtoS(date())+'-'+strtran(time(),':','-')+".txt"
		MostraErro(cDir, cNomeArq)
		lRet := .F.
	EndIf
	
	if lRet
		fEnvAtua(cEmail)
	endif

return lRet


static function fEnvAtua(cEmail,cPathRelativo)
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

	local cAssunto :=  "Altera��o de Cadastro"
	local cCC  := ""
	local cBcc := ""
	//local cFile := ""
	local cBody := ""

	//Dados ZZH
	local lEnvio := .T.


	cCC += cEmail + ';'


	gdFilial := alltrim(ZZP->ZZP_FILIAL)
	cMatricula := alltrim(ZZP->ZZP_MAT)
	cEmail := alltrim(ZZP->ZZP_EMAIL)
	cDDD := alltrim(ZZP->ZZP_DDDCEL)
	cCelular := alltrim(ZZP->ZZP_NUMCEL)
	cDDDTel := alltrim(ZZP->ZZP_DDDFON)
	cTelefone := alltrim(ZZP->ZZP_TELEFO)

	cTpLog := alltrim(ZZP->ZZP_NLOGTP)
	cDsLog := alltrim(ZZP->ZZP_NLOGDS)
	cNuLog := alltrim(ZZP->ZZP_NLOGNU)
	cBairro := alltrim(ZZP->ZZP_NVBAI)
	cComplemento := alltrim(ZZP->ZZP_NVCOM)
	cCodMun := alltrim( ZZP->ZZP_NCODMU)
	cEstado := alltrim( ZZP->ZZP_NVEST)
	cCep := alltrim(ZZP->ZZP_NVCEP)
	cMunicip := alltrim(ZZP->ZZP_NVMUN)

	cAntEnd := alltrim(ZZP->ZZP_LOGDS)
	cAntNum := alltrim(ZZP->ZZP_NLOGNU)
	cAntCom := alltrim(ZZP->ZZP_COMPLE)
	cAntBai := alltrim(ZZP->ZZP_BAIRRO)
	cAntMun := alltrim(ZZP->ZZP_MUNICI)
	cAntEst := alltrim(ZZP->ZZP_ESTADO)
	cAntCEP := alltrim(ZZP->ZZP_CEP)
	
	cNome := alltrim(ZZP->ZZP_NOME)

	cEndCompleto :=  alltrim(cAntEnd)+", "+iif(empty(cAntNum),"SN",alltrim(cAntNum))+", "+alltrim(cAntCom);
			+ ", "+ alltrim(cAntBai)

	//cFile := cPathRelativo //Relatorio em PDF

	cBody	 := " <!DOCTYPE html> " + cEoL
	cBody	 += " <head> "+ cEoL
	cBody	 += " <meta charset='utf-8'> "+ cEoL
	cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "+ cEoL
	cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "+ cEoL
	/*cBody	 += " <title>Simple Theme</title> "+ cEoL
	cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "+ cEoL
	cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "+ cEoL
	cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "+ cEoL
	cBody	 += " <!--[if lt IE 9]> "+ cEoL
	cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "+ cEoL
	cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "+ cEoL
	cBody	 += "     <![endif]--> "+ cEoL*/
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

   /* if nTipo == 1
        cBody += "<p><a href='"+cURL+"/pdf?id="+cChave+"'>Clique aqui</a> para baixar o PDF do Pedido de Compras "+pdFilial+"-"+pdNumero+" para faturamento e entrega. </p>"+ cEoL
elseif nTipo == 2
       
endif*/

	cBody	 += "<table> "
	cBody	 += "         <tbody> "
	cBody	 += "           <tr> "
	cBody	 += "            <td width='159'>Matricula: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cMatricula)+"</td> " 
	cBody	 += "        	</tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Nome: </td> " 
	cBody	 += "          	 <td>	"+ EncodeUtf8(cNome)+"</td> " 
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "            <td>E-mail:  </td> "
	cBody	 += "          	 <td>	"+EncodeUtf8(cEmail)+"</td> " 
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Celular: </td> "
	cBody	 += "          	 <td>("+EncodeUtf8(cDDD)+") "+cCelular +" </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "            <td>Telefone: </td> "
	cBody	 += "          	 <td>("+EncodeUtf8(cDDDTel)+") "+EncodeUtf8(cTelefone) +" </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	
	cBody 	 += "<p>"+EncodeUtf8("Endere�o")+" anterior:</p>"
	cBody	 += "<table > "
	cBody	 += "         <tbody> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td> Logradouro: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cAntEnd)+"</td> "
	cBody	 += "      	    </tr> "	
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>  "+EncodeUtf8("N�mero")+": </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cAntNum)+" </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Complemento:  </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cAntCom)+" </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Bairro: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cAntBai)+"</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "            <td>Cidade: </td> "
	cBody	 += "            <td>"+EncodeUtf8(cAntMun)+"</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Estado: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cAntEst)+"</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody    += "  			<td>CEP: </td> "
	cBody    += "  			<td>"+EncodeUtf8(cAntCEP)+"</td> "
	cBody	 += "      	    </tr> "
    cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	
	cBody 	+= "<p>"+EncodeUtf8("Endere�o")+" atualizado:</p>"
	cBody	 += "<table > "
	cBody	 += "         <tbody> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td> Logradouro: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cDsLog)+"</td> "
	cBody	 += "      	    </tr> "	
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td> "+EncodeUtf8("N�mero")+": </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cNuLog)+" </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Complemento:  </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cComplemento)+" </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Bairro: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cBairro)+"</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "            <td>Cidade: </td> "
	cBody	 += "            <td>"+EncodeUtf8(cMunicip)+"</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody	 += "          	 <td>Estado: </td> "
	cBody	 += "          	 <td>"+EncodeUtf8(cEstado)+"</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "        	<tr> "
	cBody    += "  			<td>CEP: </td> "
	cBody    += "  			<td>"+EncodeUtf8(cCep)+"</td> "
	cBody	 += "      	    </tr> "
    cBody	 += "        </tbody> "
	cBody	 += "     </table> "



	cBody += "<i>E-mail enviado automaticamente. "+EncodeUtf8("N�o h� ")+" necessidade de resposta. (WSRH003)</i> "+cEoL
    cBody += "</body>"+ cEoL
	cBody += "</html>"+ cEoL
	cBody := DecodeUtf8(cBody)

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

        lEnvio := .F.
endif

    // Conecta ao servidor
    nErr := oServer:smtpConnect()
if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.
endif

    // Realiza autenticacao no servidor
    nErr := oServer:smtpAuth(cUser, cPass)
if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.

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
        lEnvio := .F.
endif

    // Envia a mensagem
    nErr := oMessage:send(oServer)

if nErr <> 0
        //if lGrvLog
        //    u_GwLog("JobSendMail.log","[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr) + cEoL)
        //endif
        //MsgInfo()
        oServer:smtpDisconnect("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr),"SendMail")
        lEnvio := .F.

endif

    // Disconecta do Servidor
    oServer:smtpDisconnect()

    restArea(aArea)
return lEnvio
