#INCLUDE 'totvs.ch'
#INCLUDE 'FWMVCDEF.CH'


/*/{Protheus.doc} doWFUsu
(Função de envio de EMAIL)
@author ERPSERV
@since 07/2024
@version 1.0
@return
@example

@see (links_or_references)
/*/
User Function doWFUsu()

	Local cQuery := ''
	Local cAlsQuery  := GetNextAlias()
	Local cAlsUsr    := GetNextAlias()
	//Local nPosNFORI	 := aScan( aHeader, {|x| Alltrim(x[2]) == "D1_NFORI"		} )
	Local nPosPedido := aScan( aHeader, {|x| Alltrim(x[2]) == "D1_PEDIDO"		} )
	Local lMail      := .F.
	Private cPedido    := ''
	Private cMailAssun := ''
	Private cNumSol    := ''
	Private cBody      := 's'

	//RpcSetEnv("02","01")

	cPedido := aCols[nX][nPosPedido]

	If !EMpty(cPedido)
		//cPedido := '000042'
		cQuery += " SELECT DISTINCT SC1.C1_SOLICIT AS USUARIO, SC7.C7_NUMSC AS SOLICITACAO,
		cQuery += "  SC7.C7_NUM AS PEDIDO FROM "+RetSqlName("SC1")+" SC1
		cQuery += " INNER JOIN  "+RetSqlName("SC7")+" SC7 ON  SC7.C7_FILIAL  = SC1.C1_FILIAL
		cQuery += "                                   AND SC7.C7_NUMSC   = SC1.C1_NUM
		cQuery += "                                   AND SC7.D_E_L_E_T_ = ''
		cQuery += "WHERE SC7.C7_NUM = '" + cPedido+"' AND SC7.C7_FILIAL = '" + xFilial("SC7") + "'"

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAlsQuery, .F., .T. )

		If ! (cAlsQuery)->( Eof() )

			cQuery := "SELECT  USR_EMAIL EMAIL FROM SYS_USR WHERE USR_CODIGO = '"+ Alltrim((cAlsQuery)->USUARIO)+ "'"

			dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAlsUsr, .F., .T. )

			If ! (cAlsUsr)->( Eof() )

				cMAilTo  := (cAlsUsr)->EMAIL
			Endif

			If !Empty(cMAilTo)

				cNumSol     := (cAlsQuery)->SOLICITACAO
				cMailAssun  := 'SOLICITAÇÃO DE COMPRA ATENDIDA - '+ cNumSol
				cBody 		:= "Sua SC " + cNumSol + " foi atendida e já se encontra disponível no almoxarifado"

				cMailTo := 'janderson.lima@fertgrow.com.br' //remover após teste
				lMail := GPEMail(cMailAssun, cBody, cMailTo, {}, .F.)

				If lMail
					Aviso("E-Mail Enviado",'E-Mail enviado para janderson.lima@fertgrow.com.br',{"Ok"},3)
				ENdif

			Endif

		Endif
	Else
		Aviso("WorkFlow Não enviado",'Campo D1_PEDIDO não foi preenchido',{"Ok"},3)
	Endif
Return

Static function sendsolcomp()

	Local nTimeOut      := GetMV("MV_RELTIME")
	Local cPass         := AllTrim(GetMV("MV_RELPSW"))
	Local cSrvFull      := AllTrim(GetMV("MV_RELSERV"))
	Local cFrom         := AllTrim(GetMV("MV_RELACNT"))
	Private lRet        := .F.

	// Cria mensagem de e-mail
	oMsg := TMailMessage():New()
	oMsg:Clear()
	oMsg:cFrom    := cFrom
	oMsg:cTo      := cMailTo
	oMsg:cSubject := cMailAssun
	oMsg:cBody    := cBody

	// Configura servidor SMTP
	cServer := Iif(':' $ cSrvFull, SubStr(cSrvFull, 1, At(':', cSrvFull)-1), cSrvFull)
	nPort   := Iif(':' $ cSrvFull, Val(SubStr(cSrvFull, At(':', cSrvFull)+1)), 587)

	oSrv := TMailManager():New()

	If lUsaTLS
		oSrv:SetUseTLS(.T.)
	EndIf

	// Conecta e envia
	nRet := oSrv:Init("", cServer, cUser, cPass, 0, nPort)

	If nRet == 0
		nRet := oSrv:SetSMTPTimeout(nTimeOut)
		nRet := oSrv:SMTPConnect()

		If nRet == 0
			nRet := oSrv:SMTPAuth(cUser, cPass)

			If nRet == 0
				nRet := oMsg:Send(oSrv)

				If nRet == 0
					lRet := .T.
				Else
					FWAlertError("Erro ao enviar: " + oSrv:GetErrorString(nRet), "Envio de E-mail")
					Return
				EndIf
			Else
				FWAlertError("Erro na autenticação: " + oSrv:GetErrorString(nRet), "Envio de E-mail")
			EndIf

			oSrv:SMTPDisconnect()
		Else
			MsgAlert("Erro ao conectar SMTP: " + oSrv:GetErrorString(nRet))
		EndIf
	Else
		MsgAlert("Erro ao inicializar conexão: " + oSrv:GetErrorString(nRet))
	EndIf

Return lRet
