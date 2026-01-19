#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#DEFINE _sEnter  CHR(13)+CHR(10)

/*/{Protheus.doc} zMailForn
Função para enviar aviso aos clientes via rotina automatica envia para os 6000 iniciais
@author Sérgio
@since 22/03/2024
@version 1.0

/*/

User Function EnvAviUm(aParam)
	Local cTitulo := "Aviso Importante:"
	Local _lMenu       := .F.

//===================================================================================================================================
	Local cEmp         := aParam[1]
	Local cFil         := aParam[2]
	Local aTab         := {"SA1"}
	Local cAliasnew    := GetNextAlias()
	Local nX           := 0
	Local cValida      := ""


	Static cPara       := ""
	Static cTeste      := "serginhosimoes60@gmail.com;serginhoortoria@gmail.com"
	Static cDiwi       := "ti@diwibom.com.br,jante@diwibom.com.br,financeiro@diwibom.com.br"

	Static cAssunto    := "Aviso Importante"
	Static cCorpo      := ""
	Static cQuery      := ""
	Static aEmail      := {}
	Static aAnexos     := {}
	Static lMostraLog  := .F.
	Static lUsaTLS     := .F.


	If Select("SA1") <> 0
		_lMenu := .t.
	Endif

	If !_lMenu
		PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFil TABLES "SA1"
	Endif

	if lNotSch
		Return(.T.)
	endif
	
	RpcClearEnv()
	RPCSETTYPE(3) // para não consumir licenças

	If !(RpcSetEnv(cEmp, cFil,,,"FAT","zEnvMail",aTab,,,,))
		conout(empfil+"ERRO NO SCHEDULE DE ENVIO")
		RETURN .T.
	EndIf

	cCorpo := ''
	cCorpo += ' <html>' + _sEnter
	cCorpo += ' <head>' + _sEnter
	cCorpo += ' </head>' + _sEnter
	cCorpo += ' <body>' + _sEnter
	cCorpo += '     <b style="color:red;">' + cTitulo + '</b>' + '<br>'+ '<br>'+ _sEnter
	cCorpo += '     <b>Fique atento aos falsos e-mails de cobrança!</b> ' + '<br>' + _sEnter
	cCorpo += '     <p>A Diwibom Distribuidora Produtos Alimenticios LTDA utiliza apenas as extensões @diwibom.com.br</p> ' + _sEnter
	cCorpo += '     <p>Desconsidere qualquer outra extensão nos endereços de e-mail diferente dessa.</p> '+  _sEnter
	cCorpo += '     <p>Não acesse os links da mensagem ou faça qualquer pagamento.</p> '+  _sEnter
	cCorpo += '     <p>Em caso de dúvida favor ligar para (054)3218-3300 falar com setor financeiro.</p>
	cCorpo += '     <br>' + _sEnter
	cCorpo += ' </body>' + _sEnter
	cCorpo += ' </html>' + _sEnter

	cQuery += "SELECT A1_FILIAL, A1_COD, A1_EMAIL " + _sEnter
	cQuery += " FROM SA1010 A1" + _sEnter
	cQuery += " WHERE A1_EMAIL NOT LIKE '%@diwibom.com.br%' " + _sEnter
	cQuery += "  AND A1_EMAIL NOT LIKE '%@DIWIBOM.COM.BR%'" + _sEnter
	cQuery += "  AND A1_EMAIL <>''" + _sEnter
	cQuery += "  AND A1_COD <= '014028'" + _sEnter
	cQuery += "  AND A1_MSBLQL = '2'" + _sEnter
	cQuery += "  AND A1.D_E_L_E_T_<>'*'" + _sEnter//TIRAR DPS
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	//Envio do primeiro email para Diwibom
	if !Empty(cCorpo) .AND. !Empty(cDiwi)
		cPara := cDiwi
		EnviaM(cPara, cAssunto, cCorpo, aAnexos, lMostraLog, lUsaTLS)
	endif

	//Monta o corpo do e-Mail que será enviado
	WHILE  (cAliasnew)->(!Eof())

		aEmail := StrTokArr((cAliasnew)->A1_EMAIL,';')//Produção

		For nX := 1 To  len(aEmail)

			If  cValida <>  aEmail[nX]

				if '@diwibom' $  aEmail[nX] .OR. '@DIWIBOM' $  aEmail[nX]
					cPara += ""
				else
					if nX == 1
						cPara += Alltrim(aEmail[nX])
					elseif nX > 1
						cPara += ';'+ Alltrim(aEmail[nX])
					endif
				endif

			endif

			cValida := (cAliasnew)->A1_EMAIL

		Next

		//cPara := cTeste  //Envia o email definido no teste la no topo

		if !Empty(cCorpo) .AND. !Empty(cPara)
			//cPara := cTeste
			EnviaM(cPara, cAssunto, cCorpo, aAnexos, lMostraLog, lUsaTLS)
		endif

		cPara := ""

		if (cAliasnew)->A1_COD == "022292"
			ConOut("!========================Fim!========================!")
		endif

		(cAliasnew)->(dbSkip())

	Enddo

	RestArea((cAliasnew))

Return



Static Function EnviaM(cPara, cAssunto, cCorpo, aAnexos, lMostraLog, lUsaTLS)
	Local aArea        := GetArea()
	Local nAtual       := 0
	Local lRet         := .T.
	Local oMsg         := Nil
	Local oSrv         := Nil
	Local nRet         := 0
	Local cFrom        := Alltrim(GetMV("MV_RELACNT"))
	Local cUser        := SubStr(cFrom, 1, At('@', cFrom)-1)
	Local cPass        := Alltrim(GetMV("MV_RELPSW"))
	Local cSrvFull     := Alltrim(GetMV("MV_RELSERV"))
	Local cServer      := Iif(':' $ cSrvFull, SubStr(cSrvFull, 1, At(':', cSrvFull)-1), cSrvFull)
	Local nPort        := Iif(':' $ cSrvFull, Val(SubStr(cSrvFull, At(':', cSrvFull)+1, Len(cSrvFull))), 587)
	Local nTimeOut     := GetMV("MV_RELTIME")
	Local cLog         := ""

	Static aAnexos     := {}
	Static lMostraLog  := .F.
	Static lUsaTLS     := .F.


	//Se tiver em branco o destinario, o assunto ou o corpo do email
	If Empty(cPara) .Or. Empty(cAssunto) .Or. Empty(cCorpo)
		cLog += "001 - Destinatario, Assunto ou Corpo do e-Mail vazio(s)!" + CRLF
		lRet := .F.
	EndIf

	If lRet
		//Cria a nova mensagem
		oMsg := TMailMessage():New()
		oMsg:Clear()

		//Define os atributos da mensagem
		oMsg:cFrom    := cFrom
		oMsg:cTo      := cPara
		oMsg:cSubject := cAssunto
		oMsg:cBody    := cCorpo

		//Percorre os anexos
		For nAtual := 1 To Len(aAnexos)
			//Se o arquivo existir
			If File(aAnexos[nAtual])

				//Anexa o arquivo na mensagem de e-Mail
				nRet := oMsg:AttachFile(aAnexos[nAtual])
				If nRet < 0
					cLog += "002 - Nao foi possivel anexar o arquivo '"+aAnexos[nAtual]+"'!" + CRLF
				EndIf

				//Se não, acrescenta no log
			Else
				cLog += "003 - Arquivo '"+aAnexos[nAtual]+"' nao encontrado!" + CRLF
			EndIf
		Next

		//Cria servidor para disparo do e-Mail
		oSrv := tMailManager():New()

		//Define se irÃ¡ utilizar o TLS
		If lUsaTLS
			oSrv:SetUseTLS(.T.)
		EndIf

		//Inicializa conexão
		nRet := oSrv:Init("", cServer, cUser, cPass, 0, nPort)
		If nRet != 0
			cLog += "004 - Nao foi possivel inicializar o servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
			lRet := .F.
		EndIf

		If lRet
			//Define o time out
			nRet := oSrv:SetSMTPTimeout(nTimeOut)
			If nRet != 0
				cLog += "005 - Nao foi possivel definir o TimeOut '"+cValToChar(nTimeOut)+"'" + CRLF
			EndIf

			//Conecta no servidor
			nRet := oSrv:SMTPConnect()
			If nRet <> 0
				cLog += "006 - Nao foi possivel conectar no servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
				lRet := .F.
			EndIf

			If lRet
				//Realiza a autenticação do usuario e senha
				nRet := oSrv:SmtpAuth(cFrom, cPass)
				If nRet <> 0
					cLog += "007 - Nao foi possivel autenticar no servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
					lRet := .F.
				EndIf

				If lRet
					//Envia a mensagem
					nRet := oMsg:Send(oSrv)
					If nRet <> 0
						cLog += "008 - Nao foi possivel enviar a mensagem: " + oSrv:GetErrorString(nRet) + CRLF
						lRet := .F.
					EndIf
				EndIf

				//Disconecta do servidor
				nRet := oSrv:SMTPDisconnect()
				If nRet <> 0
					cLog += "009 - Nao foi possivel disconectar do servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
				EndIf
			EndIf
		EndIf
	EndIf

	//Se tiver log de avisos/erros
	If !Empty(cLog)
		cLog := "zEnvMail - "+dToC(Date())+ " " + Time() + CRLF + ;
			"Funcao - " + FunName() + CRLF + CRLF +;
			"Existem mensagens de aviso: "+ CRLF +;
			cLog
		ConOut(cLog)

		If lMostraLog .And. ! IsBlind()
			Aviso("Log", cLog, {"Ok"}, 2)
		EndIf
	EndIf

	RestArea(aArea)
Return lRet

