#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include 'TbiConn.ch'

/*/{Protheus.doc} MT097GRV
Ponto de entrada na Liberação de Documentos (MATA094).
Orquestra a geração de PDF e envio de e-mail ao aprovar Pedido de Compras.

@author Desenvolvedor
@since 12/12/2025
@return lRet (Logico)
/*/
User Function MT097GRV()
	Local lRet      := .T.
	Local aParam    := PARAMIXB
	Local aDocto    := {}
	Local cNumPed   := ""
	Local cFilPed   := xFilial("SC7")
	Local cTipoDoc  := ""
	Local nOpcao    := 0

	// Validação de segurança dos parâmetros
	If ValType(aParam) == "A" .And. Len(aParam) >= 3
		aDocto := aParam[1] // Array com [Número, Tipo, ...]
		nOpcao := aParam[3] // 4=Confirmar (MVC) ou 1=Ok (Tradicional)

		If Len(aDocto) >= 2
			cNumPed  := ALLTRIM(aDocto[1])
			cTipoDoc := aDocto[2]
		EndIf
	EndIf

	// Executa apenas se for Confirmação 4 e Documento for Pedido de Compra (PC) /* Os pedidos estão indo como IP também */
	If nOpcao == 4 .And. AllTrim(cTipoDoc) == "PC" .OR. AllTrim(cTipoDoc) == "IP" .And. !Empty(cNumPed)

		// Encapsulamento com tratamento de erro
		Begin Sequence
			U_VLDPV(cFilPed, cNumPed)
		End Sequence

	EndIf

Return lRet

/*/{Protheus.doc} VLDPV
Orquestrador: Gera PDF e envia E-mail (Destinatário Fixo via MV_MAILTO).
/*/
User Function VLDPV(cXfilial, cPedido)
	Local cAliasNew    := getNextAlias()

	// Variáveis para E-mail
	Local cNomeForn  := ""
	Local cAssunto   := ""
	Local cHtml      := ""

	static  cTo        := ""
	static cServerPDF := ""
	// ----------------------------------------------------------------------
	// ETAPA 1: GERAÇÃO DO PDF
	// ----------------------------------------------------------------------
	cServerPDF := U_GRPDF(cXfilial, cPedido) // Gera o PDF em uma função separada


	If !Empty(cServerPDF) .And. File(cServerPDF)

		// ------------------------------------------------------------------
		// ETAPA 3: ENVIO DE E-MAIL
		// ------------------------------------------------------------------

		// 1. Define o destinatário fixo (Parametro ou Default solicitado)
		cTo := SuperGetMv("MV_MAILTO",.F., "edsondeluca@gmail.com")

		// 2. Busca apenas o NOME do fornecedor para compor o texto (Opcional, mas fica elegante)
		BeginSql Alias cAliasNew
            SELECT TOP 1 A2_NOME
            FROM %table:SC7% SC7
            INNER JOIN %table:SA2% SA2 ON
                SA2.A2_COD = SC7.C7_FORNECE AND
                SA2.A2_LOJA = SC7.C7_LOJA AND
                SA2.%notDel%
            WHERE
                SC7.C7_FILIAL = %exp:cXfilial% AND
                SC7.C7_NUM = %exp:cPedido% AND
                SC7.%notDel%
		EndSql

		If (cAliasNew)->(!EoF())
			cNomeForn := AllTrim((cAliasNew)->A2_NOME)
		Else
			cNomeForn := "Fornecedor" //Caso o A2_NOME esteja vazio
		EndIf
		(cAliasNew)->(DbCloseArea())

		// 3. Monta e Envia
		If !Empty(cTo)

			cAssunto := "Aprovação de Pedido: " + cPedido + " - " + cNomeForn

			// HTML Simples
			cHtml := '<html><body>'
			cHtml += '<div style="font-family: Arial, sans-serif; color: #333;">'
			cHtml += '  <h2 style="color: #0056b3;">Pedido Aprovado</h2>'
			cHtml += '  <p>O Pedido de Compra <b>' + cPedido + '</b> referente ao fornecedor <b>' + cNomeForn + '</b> foi aprovado.</p>'
			cHtml += '  <p>Segue documento em anexo.</p>'
			cHtml += '  <br>'
			cHtml += '  <p style="font-size: 12px; color: #999;">Mensagem automática Protheus.</p>'
			cHtml += '</div>'
			cHtml += '</body></html>'

			// Chamada ajustada: Sem CCO e com destinatário fixo
			// Parametros GMSendMail: cTo, cCC, cBCC, cAssunto, cMsgMail, lNoReply, cFileAttach, lSSL, lExchange
			U_GMSendMail( cTo, "", "", cAssunto, cHtml, .T., cServerPDF, .T., .T. )

			ConOut("[MT097GRV] E-mail enviado para: " + cTo + " | Pedido: " + cPedido)
		EndIf

	EndIf

Return

/*/{Protheus.doc} GRPDF
Gera PDF no Servidor (Mantido).
/*/
User Function GRPDF(cXfilial, cPedido)
	Local oPrinter
	Local oFont1, oFont2
	Local cQuery    := ""
	Local cAliasPC  := GetNextAlias()
	Local nLinha    := 0
	Local nTotalPed := 0
	Local cPathRet  := ""

	static cPcFile     := "PC_" + AllTrim(cPedido) + "_" + StrTran(Time(), ":", "") + ".pdf"

	cQuery := "SELECT C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_QUANT, C7_PRECO, C7_TOTAL, A2_NOME, A2_CGC "
	cQuery += "FROM " + RetSqlName("SC7") + " SC7 "
	cQuery += "INNER JOIN " + RetSqlName("SA2") + " SA2 ON "
	cQuery += "       A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA AND SA2.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE C7_FILIAL = '" + cXfilial + "' AND C7_NUM = '" + cPedido + "' AND SC7.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY C7_ITEM "

	MPSysOpenQuery(cQuery, cAliasPC)
	If (cAliasPC)->(EoF())
		(cAliasPC)->(DbCloseArea())
		Return ""
	EndIf

	oPrinter := FWMsPrinter():New(cPCFile, 6, .F., "", .T., , , , , , .F.)
	oPrinter:SetResolution(72)
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize(9)

	oFont1 := TFont():New("Arial",, -12, .T.)
	oFont2 := TFont():New("Arial",, -10, .F.)

	oPrinter:StartPage()

	oPrinter:Say(050, 050, "PEDIDO DE COMPRAS: " + cPedido, oFont1)
	oPrinter:Say(070, 050, "FORNECEDOR: " + alltrim((cAliasPC)->A2_NOME) + " (" + (cAliasPC)->A2_CGC + ")", oFont1)
	oPrinter:Say(090, 050, Replicate("-", 120), oFont2)

	nLinha := 120
	While !(cAliasPC)->(EoF())
		oPrinter:Say(nLinha, 050, (cAliasPC)->C7_ITEM, oFont2)
		oPrinter:Say(nLinha, 100, alltrim(SubStr((cAliasPC)->C7_PRODUTO,1,10)) + " - " + SubStr((cAliasPC)->C7_DESCRI,1,30), oFont2)
		oPrinter:Say(nLinha, 400, Transform((cAliasPC)->C7_TOTAL, "@E 9,999,999.99"), oFont2)
		nTotalPed += (cAliasPC)->C7_TOTAL
		nLinha += 15

		If nLinha > 750
			oPrinter:EndPage()
			oPrinter:StartPage()
			nLinha := 50
		EndIf
		(cAliasPC)->(DbSkip())
	EndDo

	nLinha += 20
	oPrinter:Say(nLinha, 050, Replicate("-", 120), oFont2)
	oPrinter:Say(nLinha+20, 300, "TOTAL DO PEDIDO: " + Transform(nTotalPed, "@E 9,999,999.99"), oFont1)

	oPrinter:EndPage()
	oPrinter:lViewPDF := .F.
	oPrinter:Print(.F.)

	cPathRet := oPrinter:cPathPDF+cPCFile
	(cAliasPC)->(DbCloseArea())

Return cPathRet

User Function GMSendMail(cTo, cCC, cBCC, cAssunto, cMsgMail, lNoReply, cFileAttach, lSSL, lExchange)

	Local cMailConta    := GetMV("MV_RELACNT") //Conta utilizada para envio do e-mail
	Local cMailServer   := GetMV("MV_RELSERV") //Servidor utilizado para envio do e-mail
	Local cMailSenha    := GetMV("MV_RELPSW")  //Senha utilizada do e-mail para envio
	Local cMailNoReply  := ""
	Local cMailVerify   := ""
	Local cFileData     := "\libAprovacao\"+cPcFile
	Local nMailPort     := 587
	Local nRet          := 0
	Local nPosPort      := 0
	Local nXi           := 0
	Local aFiles        := {}
	Default cTo         := ""
	Default cCC         := ""
	Default cBCC        := ""
	Default cAssunto    := ""
	Default cMsgMail    := ""
	Default lNoReply    := .F.
	Default cFileAttach := ""
	Default lSSL        := .T.
	Default lExchange   := .T.

	if !empty(cFileAttach)
		//Verifico se existe a pasta no protheus data
		if !ExistDir("\libAprovacao\")
			MakeDir("\libAprovacao\") //se não existe eu crio
		elseif !file(cFileData) // se eu não encontrar o arquivo na pasta
			__CopyFile(cFileAttach, cFileData) //Copio ele para o protheus data pois o protheus tem permissão para enviar o pdf
		endif

	endif
	// Tratativa da porta SMTP
	If (nPosPort := At(":", cMailServer)) > 0
		cMailVerify := cMailServer
		cMailServer := SubStr(cMailVerify, 1, nPosPort - 1)
		nMailPort	:= Val(SubStr(cMailVerify, nPosPort + 1, 3))
	EndIf

	If lNoReply
		// Cria parametro com o endereco NoReply desejado
		cMailNoReply := Alltrim( SuperGetMV("MO_NOREPLY",, "fertgrow@fertgrow.com.br" ) )
	EndIf

	// Conexão com o server STMP ( Envio de e-mail )
	oServer := TMailManager():New()
	If lSSL
		oServer:SetUseTLS(.T.) //Indica se será utilizará a comunicação segura através de SSL/TLS (.T.) ou não (.F.)
	EndIf

	If !lExchange
		oServer:Init( "", cMailServer, cMailConta, cMailSenha )
	Else
		oServer:Init("", cMailServer, cMailConta, cMailSenha,, nMailPort)
	EndIf

	// Timeout com servidor de 1 min
	If (nRet := oServer:SetSmtpTimeOut(60)) <> 0
		Msgstop(oServer:GetErrorString(nRet))
		Msgstop("Timeout de conexao")
		Return(.F.)
	EndIf

	// Conexão SMTP
	If (nRet := oServer:SmtpConnect()) <> 0
		Msgstop(oServer:GetErrorString(nRet))
		Msgstop("Conta SMTP nao conectada")
		Msgstop(cMailServer)
		Msgstop(Str(nMailPort))
		Return(.F.)
	EndIf

	If (nRet := oServer:SMTPAuth(cMailConta, cMailSenha)) <> 0
		Msgstop(oServer:GetErrorString(nRet))
		Msgstop("Conta SMTP nao autenticada")
		Return(.F.)
	EndIf

	//Apos a conexão, cria o objeto da mensagem
	oMessage := TMailMessage():New()

	//Limpa o objeto
	oMessage:Clear()

	//Dados de envio
	oMessage:cFrom     := Iif( lNoReply, cMailNoReply, "fertgrowti@gmail.com")
	oMessage:cTo       := cTo
	oMessage:cCC       := cCC
	oMessage:cBCC      := cBCC
	oMessage:cSubject  := cAssunto
	oMessage:cBody     := cMsgMail

	If AllTrim(cMailServer) == "sender.claramail.com.br:587"
		oMessage:cFrom      := "Fertgrow <fertgrow@fertgrow.com.br>"
		oMessage:cReplyTo   := "fertgrow@fertgrow.com.br"
	EndIf

	//Anexo do pdf
	aFiles := StrTokArr( cFileData, ";")
	If !Empty(cFileData)
		For nXi := 1 To Len( aFiles )
			oMessage:AttachFile( aFiles[nXi] )
		Next nXi
	EndIf

	// Envio do e-mail
	If (nlRet := oMessage:Send(oServer)) <> 0
		Msgstop(oServer:GetErrorString(nlRet))
		Msgstop(cTo)
	EndIf

	//Disconecta do servidor
	If (nlRet := oServer:SmtpDisconnect()) <> 0
		Msgstop(oServer:GetErrorString(nlRet))
	EndIf

Return (.T.)
