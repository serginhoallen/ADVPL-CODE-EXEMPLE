#include 'protheus.ch'
#include 'parmtype.ch'
#include 'topconn.ch'

/*/{Protheus.doc} AGWMSA06
//Função para retornar se o Webservice de consulta do Status do Aviso de recebimetno está Ok ou não
@author marce
@since 07/07/2018
@version 1.0
@return lRet		, Logical	, .T./.F. se a chamada foi concluída com sucesso
@param cKeySD1		, characters, Chave SD1 para identificar o aviso - adviceExternal
@param nQtdConf		, numeric	, Quantidade Conferida. Variável deve ser passada como Referencia
@type function
/*/
User function AGWMSA06(cKeySD1,nQtdConf,lExibeItens,lAtuSD1,lInFinish,cRetAdviceInfo)

	// Variável Array
	Local	aAreaOld		:= GetArea()
	// Variável Caractere
	Local	cNumAdvice		:= ""
	// Variável Lógica
	Local	lIntSpark		:= GetNewPar("MVSPARKINT",.T.) 					//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
	Local	lRet			:= .T.

	Default	lExibeItens		:= .T.
	Default	lAtuSD1			:= .F.
	Default lInFinish		:= .F.
	Default cRetAdviceInfo	:= ""

	// Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
	If !lIntSpark
		Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return lRet
	Endif

	If sfExist(cKeySD1)
		lRet	:= sfadviceInfo(cKeySD1,@nQtdConf,lExibeItens,lAtuSD1,@lInFinish,@cRetAdviceInfo)
	Endif

	RestArea(aAreaOld)

Return lRet


/*/{Protheus.doc} sfadviceInfo
//Executa a chamada do Webservice para retornar o Status do Aviso
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return lRet	,Logical	, Retorna .T./.F. se a chamada ao WS foi concluída com sucesso
@param cKeySD1	, characters, Chave SD1 para localizar Aviso
@param nQtdConf , numeric	, Quantidade conferida do Aviso. Deve ser passado como Referencia @nQte
@type function
/*/
Static Function sfadviceInfo(cKeySD1,nQtdConf,lExibeItens,lAtuSD1,lInFinish,cRetAdviceInfo)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aSD1WMS			:= {}
	Local 	aLotFrac		:= {}
	// Variáveis Bloco de Código
	Local	bLine
	// Variáveis Caractere
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time()
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "ManageAdviceWSBean?wsdl"
	Local 	cInChave		:= SF1->F1_CHVNFE 

	// Variáveis Lógica
	Local	lIncompleto		:= .F.
	Local 	lSeparaFalha	:= .F.
	// Variáveis Numéricas de Loops
	Local	iZ,iP,iJ
	// Variáveis Numéricas
	Local	nQteRec			:= 0
	Local	nQteOrig		:= 0
	Local 	nQteFalta		:= 0
	// Variáveis Objeto
	Local	oDlgSD1WMS
	Local	oSD1WMS
	Local	oPanelMeio
	Local	oXml
	Local	oWsdl 			:= TWsdlManager():New()
	// Variáveis Indefinidas
	Local	xRet

	If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 

	oWsdl:SetAuthentication(cWsUsr , cWsPsw)

	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet
		//ConOut( "Erro ParserURL: " + oWsdl:cError )
		MsgAlert("Erro ParseURL: " + oWsdl:cError)
		Return .F.
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		//ConOut( "Erro ListOperations: " + oWsdl:cError )
		MsgAlert("Erro ListOperations: " + oWsdl:cError)
		Return .F.
	Endif

	//VarInfo( "aOps", aOps )
	//Busca aviso para chegada de mercadoria com base nas informações inseridas, se existir, atualiza as informações, caso contrário cria um novo aviso.
	xRet := oWsdl:SetOperation( "adviceInfo" )

	If !xRet
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F.
	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_advice.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= 	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+= 		'<man:adviceInfo>'
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<arg0>'
	// (String) clientNumber: número do cliente, exemplo: “System”;
	cSoapMsg	+= 				'<clientNumber>'+cClientNumber+'</clientNumber>'

	// (String) externalAdviceNumber: número externo do aviso. Se informado busca um existente, caso contrário cria um novo;
	cSoapMsg	+= 				'<!--Optional:-->'
	cSoapMsg	+= 				'<externalAdviceNumber>'+Alltrim(cKeySD1)+'</externalAdviceNumber>'
	cSoapMsg	+= 			'</arg0>'
	cSoapMsg	+= 		'</man:adviceInfo>'
	cSoapMsg	+= 	'</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	//ConOut("---------------------")
	//ConOut("SendSoapMsg - adviceInfo")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	//cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		//ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		MsgAlert("Erro SendSoapMsg: " + oWsdl:cError)
		Return .F.
	Endif

	// Pega a mensagem de resposta
	//ConOut("---------------------")
	//ConOut("GetSoapResponse")
	oXML := TXMLManager():New()
	cXml	:= oWsdl:GetSoapResponse()

	//cTime	+= 	cXml

	//ConOut( cXml )

	// Pega a mensagem de resposta parseada
	//ConOut("---------------------")
	//ConOut("GetParsedResponse")
	//ConOut( oWsdl:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	//cTime	+= oWsdl:GetParsedResponse()
	//ConOut("---------------------")

	If !oXML:Parse( cXML )
		//ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F.
	Endif

	sfDebugXml(oXML,@aReturn,{"return","adviceState#receivedAmount#notifiedAmount","positResponse","itemData#amount#lot#bestBeforeEnd"})

	/*
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:adviceInfoResponse xmlns:ns2="http://manage_advice.ws.inventory.los.linogistix.de/">
         <return>
            <adviceState>FINISHED</adviceState>
            <receivedAmount>41980.00</receivedAmount>
            <notifiedAmount>41980.00</notifiedAmount>
            <positResponse>
               <itemData>01963</itemData>
               <amount>6130.0</amount>
               <lot>2006329</lot>
               <bestBeforeEnd>2022-07-31</bestBeforeEnd>
            </positResponse>
            <positResponse>
               <itemData>01963</itemData>
               <amount>35850.0</amount>
               <lot>2008186</lot>
               <bestBeforeEnd>2022-07-31</bestBeforeEnd>
            </positResponse>
         </return>
      </ns2:adviceInfoResponse>
   </soap:Body>
</soap:Envelope>
	*/
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)

		Aadd(aSD1WMS,{"",0,0,"",0,"",""})

		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
			//MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])

			If aReturn[iZ,iP,1] == "adviceState"
				cRetAdviceInfo	:= Alltrim(aReturn[iZ,iP,3])
				If cRetAdviceInfo	== "RAW"
					aSD1WMS[Len(aSD1WMS),1]	:= "RAW - Aviso novo sem movimentações"
					lIncompleto		:= .T.
				ElseIf cRetAdviceInfo	== "PROCESSING"
					aSD1WMS[Len(aSD1WMS),1]	:= "PROCESSING - Aviso em processo de conferência"
					lIncompleto		:= .T.
				ElseIf cRetAdviceInfo	== "GOODS_TO_COME"
					aSD1WMS[Len(aSD1WMS),1]	:= "GOODS_TO_COME - Aviso recebido com quantidade abaixo do que foi notificado"
					lInFinish		:= .T.
					lSeparaFalha	:= .T.
				ElseIf cRetAdviceInfo	== "OVERLOAD"
					aSD1WMS[Len(aSD1WMS),1]	:= "OVERLOAD - Aviso recebido com quantidade acima do que foi notificado"
					lInFinish		:= .T.
					lSeparaFalha	:= .T.
				ElseIf cRetAdviceInfo	== "FINISHED"
					aSD1WMS[Len(aSD1WMS),1]	:= "FINISHED - Aviso finalizado com Sucesso!"
					lInFinish	:= .T.
				Endif
			ElseIf aReturn[iZ,iP,1] == "receivedAmount"
				aSD1WMS[Len(aSD1WMS),3]	:= Val(aReturn[iZ,iP,3])
				nQtdConf	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "notifiedAmount"
				aSD1WMS[Len(aSD1WMS),2]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "amount"
				aSD1WMS[Len(aSD1WMS),5]	:= Val(aReturn[iZ,iP,3])
				aSD1WMS[Len(aSD1WMS),7]	:= cKeySD1
			ElseIf aReturn[iZ,iP,1] == "lot"
				aSD1WMS[Len(aSD1WMS),4]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "itemData"
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+ aReturn[iZ,iP,3] )
			ElseIf aReturn[iZ,iP,1] == "bestBeforeEnd"
				aSD1WMS[Len(aSD1WMS),6]	:= STOD(StrTran(aReturn[iZ,iP,3],"-",""))
			Endif
		Next
		//Se não veio validade
		If (Empty(aSD1WMS[Len(aSD1WMS),6]))
			aSD1WMS[Len(aSD1WMS),6] := STOD("")
		EndIf
	Next

	If !lInFinish
		Return .F.
	Endif

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgAlert(cTime)


	If Empty(SD1->D1_LOTECTL)
		lSeparaFalha := .T.
	Endif


	If aSD1WMS[1,2] <> aSD1WMS[1,3]
		lSeparaFalha := .T.
	Endif

	If Len(aSD1WMS) > 1
		If !Empty(SD1->D1_LOTECTL) .And. !(aSD1WMS[2,4] == Alltrim(SD1->D1_LOTECTL))  //Alltrim(SD1->D1_LOTECTL) !== Alltrim(aSD1WMS[2,4])
			lSeparaFalha := .T.
		Endif
		If !Empty(aSD1WMS[2,6]) .And. (aSD1WMS[2,6] - SD1->D1_DTVALID) <> 0 
			lSeparaFalha := .T.
		Endif
		If SD1->D1_QUANT <> aSD1WMS[2,5]
			lSeparaFalha := .T.
		Endif
	Endif

	// Verifica se deve exibir o item ou se houve o recebimento de mais de um lote ou então a quantidade recebida é diferente da notificada
	If Len(aSD1WMS) > 0 .And.;
			( lSeparaFalha .Or.;
			lExibeItens .Or.;
			Len(aSD1WMS) > 2 ) .And.;
			lAtuSD1

		// MsgAlert('AGWMSA06 ---- Dentro Teste')

		DEFINE DIALOG oDlgSD1WMS TITLE "Posição WMS do Produto " + Iif(lIncompleto,aSD1WMS[1,1],"") + SB1->B1_COD + "-" + SB1->B1_DESC  FROM 0,0 To 40,150
		DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

		oPanelMeio := TPanel():New(0,0,'',oDlgSD1WMS, oDlgSD1WMS:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


		@ 001,001 LISTBOX oSD1WMS ;
			FIELDS	"","","","","","","" ;
			HEADER	"Status",;			//	1 (String) adviceState: Informação do Status do Aviso
			"Quant.Notificada",;		//	2 (BigDecimal) notifiedAmount: número de peças notificadas;
			"Quant.Recebida",;			// 	3 (BigDecimal) receivedAmount: número de peças recebidas
			"Lote",;					// 	4 (String) lot: Número do Lote
			"Quant.Lote",;				// 	5 (BigDecimal) amount: Quantidade do Lote
			"Validade",;				// 	6 (Date) bestBeforeEnd: Data Validade
			"KeySD1 ( Filial(8) + Num.NF(9) + Série(3) + Fornecedor(6) + Loja(2) + Produto(30) + Item(4) ) ";					//  7 (String) KeySd1
			SIZE 242, 110 OF oPanelMeio PIXEL
		oSD1WMS:Align := CONTROL_ALIGN_ALLCLIENT

		bLine := { ||  aSD1WMS[oSD1WMS:nAt] }

		oSD1WMS:SetArray( aSD1WMS )
		oSD1WMS:bLine := bLine

		ACTIVATE MSDIALOG oDlgSD1WMS CENTERED ON INIT ( EnchoiceBar( oDlgSD1WMS, { || lAtuSD1 := .T., oDlgSD1WMS:End() }, { ||  lAtuSD1 := .F.,oDlgSD1WMS:End()  },,  ) )

		If lAtuSD1
			DbSelectArea("SD1")
			DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			If DbSeek(cKeySD1)

				nQteRec			:= 0
				nQteOrig		:= SD1->D1_QUANT

				// Lote em branco na SD1 / só um lote recebido no WMS / Quantidade recebida igual à notificada
				If Empty(SD1->D1_LOTECTL) .And. Len(aSD1WMS)==2 .And. nQteOrig == aSD1WMS[2,5]
					RecLock("SD1",.F.)
					SD1->D1_LOTECTL		:= aSD1WMS[2,4]
					SD1->D1_DTVALID		:= aSD1WMS[2,6]
					//SD1->D1_LOTEFOR		:= aSD1WMS[2,4]
					SD1->D1_NUMLOTE		:= " "
					If Empty(SD1->D1_DFABRIC)
					SD1->D1_DFABRIC		:= SD1->D1_EMISSAO
					Endif 
					MsUnlock()
					// Verifica validade do lote 
					sfVldValid(cInChave,SD1->D1_COD/*cB1cod*/,SB1->B1_DESC/*cB1Desc*/,aSD1WMS[2,4]/*CLoteCtl*/,aSD1WMS[2,6]/*dDtVldLote*/,SD1->D1_EMISSAO/*dDtFabric*/,SB1->B1_PRVALID/*nB1PrValid*/)

					// Lote preeenchido na SD1 / Lote recebido no WMS diferente do notificado na SD1 / só um lote recebido no WMS / Quantidade recebida igual a notificada
				ElseIf Len(aSD1WMS)==2 .And. !Empty(SD1->D1_LOTECTL) .And. !(aSD1WMS[2,4] == Alltrim(SD1->D1_LOTECTL)) .And. nQteOrig == aSD1WMS[2,5]
					RecLock("SD1",.F.)
					SD1->D1_LOTECTL		:= aSD1WMS[2,4]
					SD1->D1_DTVALID		:= aSD1WMS[2,6]
					//SD1->D1_LOTEFOR		:= aSD1WMS[2,4]
					SD1->D1_NUMLOTE		:= " "
					If Empty(SD1->D1_DFABRIC)
					SD1->D1_DFABRIC		:= SD1->D1_EMISSAO
					Endif 
					MsUnlock()
					// Verifica validade do lote 
					sfVldValid(cInChave,SD1->D1_COD/*cB1cod*/,SB1->B1_DESC/*cB1Desc*/,aSD1WMS[2,4]/*CLoteCtl*/,aSD1WMS[2,6]/*dDtVldLote*/,SD1->D1_EMISSAO/*dDtFabric*/,SB1->B1_PRVALID/*nB1PrValid*/)

					//Validade diferente
				ElseIf Len(aSD1WMS)==2 .And. !Empty(aSD1WMS[2,6]) .And. (aSD1WMS[2,6] - SD1->D1_DTVALID) <> 0
					RecLock("SD1",.F.)
					SD1->D1_LOTECTL		:= aSD1WMS[2,4]
					SD1->D1_DTVALID		:= aSD1WMS[2,6]
					//SD1->D1_LOTEFOR		:= aSD1WMS[2,4]
					SD1->D1_NUMLOTE		:= " "
					If Empty(SD1->D1_DFABRIC)
					SD1->D1_DFABRIC		:= SD1->D1_EMISSAO
					Endif 
					MsUnlock()

					// Verifica validade do lote 
					sfVldValid(cInChave,SD1->D1_COD/*cB1cod*/,SB1->B1_DESC/*cB1Desc*/,aSD1WMS[2,4]/*CLoteCtl*/,aSD1WMS[2,6]/*dDtVldLote*/,SD1->D1_EMISSAO/*dDtFabric*/,SB1->B1_PRVALID/*nB1PrValid*/)

					// 2 ou mais lotes recebidos no WMS /
				ElseIf Len(aSD1WMS)>= 3

					// Atribui valor de faltas
					nQteFalta 	:= nQteOrig - nQtdConf

					// Efetua chamada de fracionamento
					For iJ := 1 To Len(aSD1WMS)
						If !Empty(aSD1WMS[iJ,7])

							Aadd(aLotFrac,{aSD1WMS[iJ,4],; 	// D1_LOTECTL
								aSD1WMS[iJ,5] ,;			// D1_QUANT
								aSD1WMS[iJ,6],;				// D1_DTVALID
								aSD1WMS[iJ,7],;				// Chave SD1
								0,;							// Falta
								0})							// Avaria

							// Verifica validade do lote 
							sfVldValid(cInChave,SD1->D1_COD/*cB1cod*/,SB1->B1_DESC/*cB1Desc*/,aSD1WMS[iJ,4]/*CLoteCtl*/,aSD1WMS[iJ,6]/*dDtVldLote*/,SD1->D1_EMISSAO/*dDtFabric*/,SB1->B1_PRVALID/*nB1PrValid*/)
						Endif
					Next
					If Len(aLotFrac) > 0
						If nQteFalta > 0
							Aadd(aLotFrac,{"FALTAS",; 		// D1_LOTECTL
								nQteFalta ,;				// D1_QUANT
								dDataBase,;					// D1_DTVALID
								cKeySD1,;					// Chave SD1
								nQteFalta,;					// Falta
								0})							// Avaria
						Endif
						sfFraciona(aLotFrac	,nQteOrig,,nQteFalta)
					Endif

					// Lote preenchido na SD1  / 2 ou mais lotes recebidos no WMS
				ElseIf Len(aSD1WMS)>= 2 .And. (!(aSD1WMS[2,4] == Alltrim(SD1->D1_LOTECTL)) .Or. SD1->D1_QUANT <> nQtdConf )
					// Atribui valor de faltas
					nQteFalta 	:= SD1->D1_QUANT - nQtdConf

					For iJ := 1 To Len(aSD1WMS)
						If !Empty(aSD1WMS[iJ,7])

							Aadd(aLotFrac,{aSD1WMS[iJ,4],; 	// D1_LOTECTL
								aSD1WMS[iJ,5] ,;			// D1_QUANT
								aSD1WMS[iJ,6],;				// D1_DTVALID
								aSD1WMS[iJ,7],;				// Chave SD1
								0,;							// Falta
								0})							// Avaria
	
							// Verifica validade do lote 
							sfVldValid(cInChave,SD1->D1_COD/*cB1cod*/,SB1->B1_DESC/*cB1Desc*/,aSD1WMS[iJ,4]/*CLoteCtl*/,aSD1WMS[iJ,6]/*dDtVldLote*/,SD1->D1_EMISSAO/*dDtFabric*/,SB1->B1_PRVALID/*nB1PrValid*/)

						Endif
					Next

					If Len(aLotFrac) > 0
						If nQteFalta > 0
							Aadd(aLotFrac,{"FALTAS",; 		// D1_LOTECTL
								nQteFalta ,;				// D1_QUANT
								dDataBase,;					// D1_DTVALID
								cKeySD1,;					// Chave SD1
								nQteFalta,;					// Falta
								0})							// Avaria
						Endif
						// Efetua chamada de fracionamento
						sfFraciona(aLotFrac	,nQteOrig,,nQteFalta)
					Endif
				Else
					MsgAlert("Não entrou em validações!")
				Endif
			Endif
		Endif
	Endif

Return .T.

/*/{Protheus.doc} sfVldValid
Função para analisar se o lote está vencido 
@type function
@version  
@author Marcelo Alberto Lauschner
@since 28/09/2021
@param cInChave, character, param_description
@param cB1cod, character, param_description
@param cB1Desc, character, param_description
@param cLoteCtl, character, param_description
@param dDtVldLote, date, param_description
@param dDtFabric, date, param_description
@param nB1PrValid, numeric, param_description
@return variant, return_description
/*/
Static Function sfVldValid(cInChave,cB1cod,cB1Desc,cLoteCtl,dDtVldLote,dDtFabric,nB1PrValid)
	Local 	cMsgAux := "Produto '" + Alltrim(cB1cod) + "-" + Alltrim(cB1Desc) + " do Lote '"+cLoteCtl + "' "
	cMsgAux	+= " está com vencimento para dia " + DTOC(dDtVldLote) + ". " 
	cMsgAux += Iif(!Empty(nB1PrValid)," Prazo de validade default do Produto é de " + cValToChar(nB1PrValid) + " dias.","")
	cMsgAux	+= Iif(!Empty(dDtFabric),"Data de Fabricação: " + DTOC(dDtFabric), "Sem Data de Fabrição. Considerando data atual: " + DTOC(Date()) )

	If dDtVldLote < ( Iif(!Empty(dDtFabric),dDtFabric, Date()) + nB1PrValid ) 
		U_MLATUXML("LV"/*cOkMot*/,.F./*lAtuItens*/,/*cItem*/,cMsgAux/*cMsgAux*/,	/*nLinXml*/,cInChave/*cInChave*/,.F./*lAtuOk*/,/*cInAssunto*/,/*cDestMail*/,"D1_DTVALID"/*cInCpoAlt*/,DTOC(dDtVldLote)/*cInVlAnt*/,DTOC(Iif(!Empty(dDtFabric),dDtFabric, Date() ) + nB1PrValid) /*cInVlNew*/)	
	Endif 
Return 

/*/{Protheus.doc} sfInsert
//Função que efetuará a inserção dos registros na tabela auxiliar da integração
@author Marcelo Alberto Lauschner
@since 24/06/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfExist(cInExist)

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro
	Local 	lRet		:= .F.

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cD1Tbl+"1")		 //acrescenta a ordem de indice para a área aberta

	If DbSeek(cInExist)
		lRet		:= .T.
	Endif
	(cIdTbl)->(DbCloseArea())

Return lRet


/*/{Protheus.doc} sfFraciona
// Fracionamento de Itens da SD1 na Prenota conforme retorno do Webservice WMS
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Logical,
@param aInSD1WMS, array, descricao
@param nInQteRec, numeric, descricao
@param nInQteOrig, numeric, descricao
@param nInQteBloq, numeric, descricao
@param nInQteFalta, numeric, descricao
@type Static Function
/*/
Static Function sfFraciona(aLotFrac	,nInQteOrig,nInQteBloq,nInQteFalta )

	// Variáveis Array
	Local	aAreaOld	:= GetArea()
	Local	aStruSD1	:= SD1->(dbStruct())
	Local	aHeaderSD1	:= {}
	Local	aColsSD1	:= {}
	Local	aElemNumChg	:= {}
	Local	aBkSD1		:= {}
	Local	aAtuSD1		:= {}
	Local	aNewSD1		:= {}
	// Variáveis Caractere
	Local	cQry		:= ""
	Local	cMaxItem	:= "0001"
	// Variávels Lógica
	Local	lDelAtuSd1	:= .F.
	Local	lDelNewSd1	:= .F.
	// Variáveis Numéricas de Loop
	Local	nY
	Local	nX
	Local	iP
	Local   iR
	// Variáveis Numéricas
	Local	nPercRed	:=  0
	Local 	nQteResid	:=  nInQteOrig

	Default	nInQteBloq	:= 0
	Default nInQteFalta	:= 0
	aBkSD1	 := 	Array(Len(aStruSD1))

	// Reposiciona no SD1 original
	DbSelectArea("SD1")
	DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	If DbSeek(aLotFrac[1,4])	// KeySd1 original

		For nY := 1 To Len(aStruSD1)
			If aStruSD1[nY][2] # "V"
				aBkSD1[nY] 	:= SD1->(FieldGet(FieldPos(aStruSD1[nY][1])))
			EndIf
		Next nY

		aNewSD1		:= aClone(aBkSD1)
		aAtuSD1		:= aClone(aBkSD1)

		Aadd(aElemNumChg,"D1_QUANT")
		Aadd(aElemNumChg,"D1_QTSEGUM")
		Aadd(aElemNumChg,"D1_TOTAL")
		Aadd(aElemNumChg,"D1_VALDESC")
		Aadd(aElemNumChg,"D1_BASEICM")
		Aadd(aElemNumChg,"D1_VALICM")
		Aadd(aElemNumChg,"D1_BASEIPI")
		Aadd(aElemNumChg,"D1_VALIPI")
		Aadd(aElemNumChg,"D1_BASIMP5")
		Aadd(aElemNumChg,"D1_VALIMP5")
		Aadd(aElemNumChg,"D1_BASIMP6")
		Aadd(aElemNumChg,"D1_BRICMS")
		Aadd(aElemNumChg,"D1_ICMSRET")
		Aadd(aElemNumChg,"D1_VALFRE")
		Aadd(aElemNumChg,"D1_DESPESA")
		Aadd(aElemNumChg,"D1_SEGURO")

		// Verifico qual o último item da tabela de itens para permitir a adição fracioanda durante a carga automática.
		cQry := "SELECT COALESCE(MAX(D1_ITEM),'0001') MAXITEM "
		cQry += "  FROM " + RetSqlName("SD1") + " D1 "
		cQry += " WHERE D_E_L_E_T_ = ' ' "
		cQry += "   AND D1_FILIAL = '" + xFilial("SD1")+ "' "
		cQry += "   AND D1_DOC = '" + cNFiscal + "' "
		cQry += "   AND D1_SERIE = '" + cSerie + "' "
		cQry += "   AND D1_FORNECE = '" + cA100For + "' "
		cQry += "   AND D1_LOJA = '" + cLoja + "' "

		TCQUERY cQry NEW ALIAS "QMAX"

		If !Eof()
			cMaxItem	:= Padr(QMAX->MAXITEM,TamSX3("D1_ITEM")[1])
		Endif
		QMAX->(DbCloseArea())

		For iR := 1 To Len(aLotFrac)

			lDelAtuSd1	:= .F.
			lDelNewSd1	:= .F.
			cMaxItem	:= Soma1(Padr(cMaxItem,TamSX3("D1_ITEM")[1]))

			// Calcula o percentual do fracionamento. Quantidade Lote dividido por ( Quantidade Original menos Quantida já processada)
			nPercRed	:= 	aLotFrac[iR,2] / nInQteOrig
			nQteResid	-=  aLotFrac[iR,2]
			For nY := 1 To Len(aStruSD1)
				For iP := 1 To Len(aElemNumChg)
					If aStruSD1[nY][1] == aElemNumChg[iP]
						aNewSD1[nY]	:= Round(aBkSD1[nY] * nPercRed ,aStruSD1[nY,4])
						aAtuSD1[nY]	:= aBkSD1[nY] - aNewSD1[nY]

						// Se zerou o item - flag para deletar registro
						If "D1_QUANT" == Alltrim(aElemNumChg[iP])
							If nQteResid == 0
								lDelAtuSd1		:= .T.
								//ConOut("lDelAtuSD1 = .T. ")
							Endif
							If aNewSD1[nY] == 0
								lDelNewSd1	:= .T.
								//ConOut("lDelNewSd1	:= .T. ")
							Endif
						Endif
					Endif

				Next
				If aStruSD1[nY][1] == "D1_ITEM"
					aNewSD1[nY]	:= cMaxItem
				ElseIf aStruSD1[nY][1] == "D1_LOTECTL"
					aNewSD1[nY]	:= aLotFrac[iR,1]
					aAtuSD1[nY]	:= aLotFrac[iR,1]
				ElseIf aStruSD1[nY][1] == "D1_DTVALID"
					aNewSD1[nY]	:= aLotFrac[iR,3]
					aAtuSD1[nY]	:= aLotFrac[iR,3]

				ElseIf aStruSD1[nY][1] == "D1_LOTEFOR"
					aNewSD1[nY]	:= aLotFrac[iR,1]
					aAtuSD1[nY]	:= aLotFrac[iR,1]

				ElseIf aStruSD1[nY][1] == "D1_DFABRIC"
					aNewSD1[nY]	:= SD1->D1_EMISSAO
					aAtuSD1[nY]	:= SD1->D1_EMISSAO
				ElseIf aStruSD1[nY][1] == "D1_LOCAL" .And. nInQteFalta > 0 .And. aLotFrac[iR,5] > 0
					aNewSD1[nY]	:= GetNewPar("MVSPARKAVR","AV")
				ElseIf aStruSD1[nY][1] == "D1_LOCAL" .And. nInQteBloq > 0 .And. aLotFrac[iR,6] > 0
					aNewSD1[nY]	:=  GetNewPar("MVSPARKAVR","AV")
				Endif
			Next

			VarInfo("aLotFrac",aLotFrac)

			VarInfo("aAtuSD1",aAtuSD1)

			VarInfo("aNewSD1",aNewSD1)


			// Reposiciona no SD1 original
			DbSelectArea("SD1")
			DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			DbSeek(aLotFrac[iR,4])	// KeySd1 original
			// Atualiza o registro atual
			RecLock("SD1",.F.)
			// Verifica se zerou e deleta o registro
			If lDelAtuSd1
				DbDelete()
			Endif
			MsUnlock()

			// Insere o novo registro na SD1 Fracionado
			If !lDelNewSd1
				DbSelectArea("SD1")
				RecLock("SD1",.T.)
				For nY := 1 To Len(aStruSD1)
					SD1->(FieldPut(FieldPos(aStruSD1[nY][1]),aNewSD1[nY]))
				Next nY
				MsUnlock()
			Endif
		Next
	Endif
	RestArea(aAreaOld)

Return .T.

/*/{Protheus.doc} sfDebugXml
//Faz o parse do XML para obter os valores de retorno
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil
@param oXML			, object, Objeto XML
@param aReturn		, array , Array que será preenchido. Deve ser passado como Referencia
@param aTagSearch	, array , Array com lista de Tags que serão pesquisadas.
@type function
/*/
Static Function sfDebugXml(oXML,aReturn,aTagSearch)

	// Variáveis Caractere
	Local 	cTextOut	:= ""
	// Variáveis Numéricas
	Local 	nI
	Local	nLen
	// Variável Logica
	Local	lRet1
	Local	lRet2
	Local	lLoop
	// Variável Indefinida
	Local	xRet


	lLoop := .T.
	while lLoop
		cTextOut += "Name: " + oXML:CNAME + CRLF
		cTextOut += "Path: " + oXML:CPATH + CRLF
		cTextOut += "Value: " + oXML:CTEXT + CRLF
		If oXML:CNAME == aTagSearch[1]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf oXML:CNAME $ aTagSearch[2]
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		ElseIf oXML:CNAME == aTagSearch[3]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf oXML:CNAME $ aTagSearch[4]
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		Endif

		xRet := oXML:DOMHasAtt() //Retorna verdadeiro (.T.) caso possua algum atributo. Caso contrário, falso (.F.).
		if !xRet
			cTextOut += "No attributes" + CRLF
		else
			If  oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
				xRet := oXML:DOMGetAttArray()
				nLen := Len( xRet )
				cTextOut += cValToChar( nLen ) + " attributes:" + CRLF
				for nI := 1 to nLen
					cTextOut += "Attribute " + cValToChar( nI ) + CRLF
					cTextOut += "Name: " + xRet[nI][1] + CRLF
					cTextOut += "Value: " + xRet[nI][2] + CRLF
					cTextOut += ""
				next nI
			Endif
		endif
		xRet := oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
		cTextOut += "Next node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasPrevNode()
		cTextOut += "Previous node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasParentNode()
		cTextOut += "Parent node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasChildNode()
		cTextOut += "Children node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMChildCount()
		cTextOut += "# of Children: " + cValToChar( xRet ) + CRLF

		if oXML:DOMHasChildNode()
			xRet := oXML:DOMChildNode()
		elseif oXML:DOMHasNextNode()
			xRet := oXML:DOMNextNode()
		else
			lRet1 := oXML:DOMParentNode()
			if lRet1
				lRet2 := oXML:DOMNextNode()

				while !lRet2
					lRet1 := oXML:DOMParentNode()
					lRet2 := oXML:DOMNextNode()

					if !lRet1 .And. !lRet2
						//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
						Return
					endif
				enddo

				loop
			else
				cTextOut += "Error not possible, once it came from a parent" + CRLF
				//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
				Return
			endif
		endif

		if xRet == .F.
			cTextOut += "Error: " + oXML:Error() + CRLF
			//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
			Return
		endif
	enddo
	//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)

Return
