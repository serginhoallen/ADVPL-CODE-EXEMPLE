#include 'protheus.ch'
#include 'parmtype.ch'


/*/{Protheus.doc} AGWMSA07
//TODO Função para enviar as Ordens de Separação ( Pedido de Venda ) para o WMS
@author Marcelo Alberto Lauschner
@since 23/07/2018
@version 1.0
@return ${return}, ${return_description}
@param cInCB7ORDSEP		, characters, descricao
@param aInCB8ITENS		, array		, descricao
@param cInComent		, characters, descricao
@param cInPrio			, characters, descricao
@param cInStrategyName	, characters, descricao
@param cInDeliveryDate	, characters, descricao
@param lInStartPicking	, logical	, descricao
@param lInCompleteOnly	, logical	, descricao
@param lInSepByCluster	, logical	, descricao
@param lInIsVAS			, logical	, descricao
@type function
/*/  
User function AGWMSA07(cInCB7ORDSEP,aInCB8ITENS,cInComent,cInPrio,cInStrategyName,cInDeliveryDate,lInStartPicking,lInCompleteOnly,lInSepByCluster,lInIsVAS,cDestination,cInCarga)
	
	Local	lRet
	
	lRet	:= sfOrder(cInCB7ORDSEP,aInCB8ITENS,cInComent,cInPrio,cInStrategyName,cInDeliveryDate,lInStartPicking,lInCompleteOnly,lInSepByCluster,lInIsVAS,cDestination,cInCarga)

Return lRet



/*/{Protheus.doc} sfOrder
//TODO Descrição auto-gerada.
@author marce
@since 23/07/2018
@version 1.0
@return ${return}, ${return_description}
@param cInCB7ORDSEP		, characters, descricao
@param aInCB8ITENS		, array		, descricao
@param cInComent		, characters, descricao
@param cInPrio			, characters, descricao
@param cInStrategyName	, characters, descricao
@param cInDeliveryDate	, characters, descricao
@param lInStartPicking	, logical	, descricao
@param lInCompleteOnly	, logical	, descricao
@param lInSepByCluster	, logical	, descricao
@param lInIsVAS			, logical	, descricao
@type function
/*/
Static Function sfOrder(cInCB7ORDSEP,aInCB8ITENS,cInComent,cInPrio,cInStrategyName,cInDeliveryDate,lInStartPicking,lInCompleteOnly,lInSepByCluster,lInIsVAS,cDestination,cInCarga)	

	// Variável Array
	Local	aOps
	Local	aReturn			:= {}
	// Variável Caractere
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "SparkOrderkBean?wsdl"
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cXml
	// Variável Numérica
	Local	nPosArticleRef	:= 1
	Local	nPosAmount		:= 2
	Local	nPosItem		:= 3
	Local	nPosBatchRef	:= 4
	Local 	nMinResiDays	:= 5
	// Variável Numérica de Loop
	Local	iZ
	Local	iV
	// Variável Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	// Variáel Indefinida
	Local	xRet

	Default	cInPrio			:= "100" // prio: prioridade de separação do pedido Pode ser: 25 - alta, 50- normal e 75 - baixa.
	Default cInComent		:= ""	// comment: conteúdo adicional da ordem;
	Default cInStrategyName	:= ""	// orderStrategyName: nome da estratégia de coleta;
	Default	cInDeliveryDate	:= sfDTOSXml(dDataBase + GetNewPar("MVSPARKA07",0))	// deliveryDate: data final para o pedido ser separado;
	Default cDestination	:= ""	// destination:  nome do destino dos produtos coletados. Exemplo: “Goods-Out”;
	Default	lInStartPicking	:= .F. 	// startPicking: inicia ou não a ordem de coleta;
	Default	lInCompleteOnly	:= .T. 	// completeOnly: inicia ou não a ordem de coleta se faltar um item no estoque;
	Default lInSepByCluster	:= .F. 	// separatedByCluster: separado por grupo de endereços;
	Default	lInIsVAS		:= .F.	// isVAS: é pedido de material especial; 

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
	xRet := oWsdl:SetOperation( "order" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F. 
	Endif

	cSoapMsg	:= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_createorderfull.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+=	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+= 		'<spar:order>'

	// (String) username: usuário, exemplo: “admin”;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<username>'+cWsUsr+'</username>'

	// (String) password: senha, exemplo: “admin”;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<password>'+cWsPsw+'</password>'

	// (String) clientRef: número de cadastro do cliente, exemplo: “System”;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<clientRef>'+cClientNumber+'</clientRef>'

	// (String) orderRef: número da ordem no ERP;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<orderRef>'+ cInCB7ORDSEP + '</orderRef>'

	For iV := 1 To Len(aInCB8ITENS)
		// (objeto) positions: objeto referente às posições da ordem, que contém:
		cSoapMsg	+= 			'<!--Zero or more repetitions:-->'
		cSoapMsg	+= 			'<positions>'

		// (String) clientRef: número de cadastro do cliente, exemplo: “System”;
		cSoapMsg	+= 				'<!--Optional:-->'
		cSoapMsg	+= 				'<clientRef>'+cClientNumber+'</clientRef>'

		// (String) batchRef: número do lote. Pode ser nulo;
		cSoapMsg	+= 				'<!--Optional:-->'
		cSoapMsg	+= 				'<batchRef>' + Alltrim(aInCB8ITENS[iV,nPosBatchRef]) + '</batchRef>'

		// (String) articleRef: número do produto, exemplo: “14006411”;
		cSoapMsg	+= 				'<!--Optional:-->'
		cSoapMsg	+= 				'<articleRef>' + Alltrim(aInCB8ITENS[iV,nPosArticleRef]) + '</articleRef>'

		// (String) addtionalContent: conteúdo adicional da posição;
		cSoapMsg	+= 				'<!--Optional:-->'
		cSoapMsg	+= 				'<additionalContent>' + Alltrim(aInCB8ITENS[iV,nPosItem]) + '</additionalContent>'

		// (BigDecimal) amount: quantidade a coletar da posição;
		cSoapMsg	+= 				'<!--Optional:-->'
		cSoapMsg	+= 				'<amount>' + cValToChar(aInCB8ITENS[iV,nPosAmount]) + '</amount>'

		// (String) madeToOrder: estoque especial;
		cSoapMsg	+= 				'<!--Optional:-->'
		cSoapMsg	+= 				'<madeToOrder></madeToOrder>'

		// (Int) minimumResidualDays: Numero de dias minimo para seleção de lote/validade
		If Len(aInCB8ITENS[iV]) >= nMinResiDays
			cSoapMsg	+= 				'<!--Optional:-->'
			cSoapMsg	+= 				'<minimumResidualDays>'+cValToChar(aInCB8ITENS[iV,nMinResiDays])+'</minimumResidualDays>'
		Endif 

		
		cSoapMsg	+= 			'</positions>'
	Next iV 

	// (String) documentUrl: URL do documento;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<documentUrl></documentUrl>'

	// (String) labelUrl: label da ordem, código para ser digitalizado;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<labelUrl></labelUrl>'

	// (String) destination: nome do destino dos produtos coletados. Exemplo: “Goods-Out”;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<destination>'+cDestination+'</destination>'

	// (String) orderStrategyName: nome da estratégia de coleta;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<orderStrategyName>'+cInStrategyName+'</orderStrategyName>'

	// (Date) deliveryDate: data final para o pedido ser separado;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<deliveryDate>'+cInDeliveryDate+'</deliveryDate>'

	// (int) prio: prioridade de separação do pedido Pode ser: 25 - alta, 50- normal e 75 - baixa.
	cSoapMsg	+= 			'<prio>'+cInPrio+'</prio>'

	// (boolean) startPicking: inicia ou não a ordem de coleta;
	cSoapMsg	+= 			'<startPicking>'+Iif(lInStartPicking,'true','false')+'</startPicking>'

	// (boolean) completeOnly: inicia ou não a ordem de coleta se faltar um item no estoque;
	cSoapMsg	+= 			'<completeOnly>'+Iif(lInCompleteOnly,'true','false')+'</completeOnly>'

	// (String) comment: conteúdo adicional da ordem;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<comment>'+cInComent+'</comment>'

	// (boolean) separatedByCluster: separado por grupo de endereços;
	cSoapMsg	+= 			'<separatedByCluster>'+Iif(lInSepByCluster,'true','false')+'</separatedByCluster>'

	// (boolean) isVAS: é pedido de material especial;
	cSoapMsg	+= 			'<isVAS>'+IIf(lInIsVAS,'true','false')+'</isVAS>'

	// (String) shipment: Carregamento
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<shipment>'+Alltrim(cInCarga)+'</shipment>'

	// String orderID: Número do pedido de venda
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<orderID>'+Alltrim(Substr(cInCB7ORDSEP,At("-",cInCB7ORDSEP)+1,6))+'</orderID>'

	cSoapMsg	+= 		'</spar:order>'
	cSoapMsg	+= 	'</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	//ConOut("---------------------")
	//ConOut("SendSoapMsg - createItemDataList")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	cTime	+= 	cSoapMsg 

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)
	
	
	If !xRet
		//ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),cTime,{"ok"},3)
		MsgAlert("Erro SendSoapMsg: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		//MemoWrite("c:\temp\send_soap_"+cInCB7ORDSEP+".txt",cSoapMsg)
		//ShellExecute("open","c:\temp\send_soap_"+cInCB7ORDSEP+".txt","","c:\temp\send_soap_"+cInCB7ORDSEP+".txt",1)
		Return .F. 
	Endif
	
	// Pega a mensagem de resposta
	//ConOut("---------------------")
	//ConOut("GetSoapResponse")
	oXML := TXMLManager():New()
	cXml	:= oWsdl:GetSoapResponse()

	cTime	+= 	cXml 

	//ConOut( cXml )

	// Pega a mensagem de resposta parseada
	//ConOut("---------------------")
	//ConOut("GetParsedResponse")	
	//ConOut( oWsdl:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	cTime	+= oWsdl:GetParsedResponse() 
	//ConOut("---------------------")

	If !oXML:Parse( cXML )
		//ConOut( "Erro oXmlParse: " + oWsdl:cError )
		cTime	+= oWsdl:cError
		MsgAlert(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	sfDebugXml(oXML,@aReturn,"return")

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgInfo(aReturn[iZ],"aReturn")
		If aReturn[iZ] == "true"
			//MsgInfo("Ordem de Separação " + cInCB7ORDSEP + " incluída com sucesso no WMS!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		ElseIf aReturn[iZ] == "false"
			MsgInfo("Ordem de Separação " + cInCB7ORDSEP + " incluída com sucesso no WMS!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Endif
		//return:true		
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T. 


/*/{Protheus.doc} sfDebugXml
// Efetua o Debug/Parser do XML para tratar possíveis retornos diferentes do XML
@author Marcelo Alberto Lauschner
@since 22/06/2018
@version 1.0
@return Nil
@param oXML			, object	, Objeto XML que será debugado
@param aReturn		, array		, Array que será populada com os valores dos retornos
@param cTagSearch 	, caractere	, Nome da Tag que será pesquisada 
@type function
/*/

Static Function sfDebugXml(oXML,aReturn,cTagSearch)

	// Variável Caractere
	Local 	cTextOut	:= ""
	// Variável Lógica
	Local	lLoop
	Local	lRet1
	Local	lRet2
	// Variável Numérica
	Local	nLen
	Local 	nI 
	// Variavel indefinida
	Local	xRet


	lLoop := .T. 
	while lLoop
		cTextOut += "Name: " + oXML:CNAME + CRLF
		cTextOut += "Path: " + oXML:CPATH + CRLF
		cTextOut += "Value: " + oXML:CTEXT + CRLF
		If oXML:CNAME == cTagSearch
			Aadd(aReturn,oXML:CTEXT)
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
		Endif

		If xRet == .F.
			cTextOut += "Error: " + oXML:Error() + CRLF
			//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
			Return
		Endif
	Enddo

Return 



/*/{Protheus.doc} sfDTOSXml
//Função para converter a Data Advpl em formato de data para o Soap XML
@author Marcelo Alberto Lauschner
@since 23/06/2018
@version 1.0
@return cDateRet	, charecters	, Retorna a data no formato para XML
@param 	dInDate		, date			, Recebe a data que será convertida
@param 	nInAddDay	, numeric		, Número de dias que deve ser somado/subtraído
@param 	cInTime		, characters	, Recebe a Hora:minutos:segundos se diferente de 00:00:00 para o retorno em formato XML
@type function
/*/
Static Function sfDTOSXml(dInDate,nInAddDay,cInTime)

	Local	cDateRet	:= Substr(DTOS( Date() ),1,4) + "-" + Substr(DTOS( Date() ),5,2) + "-" + Substr(DTOS( Date() ),7,2) +  "T"+ Time()
	Default	nInAddDay	:= 0
	Default cInTime		:= "00:00:00"
	If Empty(dInDate)
		cDateRet	:= ""
	Else
		cDateRet	:= Substr(DTOS( dInDate+nInAddDay ),1,4) + "-" + Substr(DTOS( dInDate+nInAddDay ),5,2) + "-" + Substr(DTOS( dInDate+nInAddDay ),7,2) +  "T" + cInTime
	Endif

Return cDateRet
