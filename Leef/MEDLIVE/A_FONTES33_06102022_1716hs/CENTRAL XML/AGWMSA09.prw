#include 'protheus.ch'
#include 'parmtype.ch'
#include 'topconn.ch'

/*/{Protheus.doc} AGWMSA09
// Consulta status de Ordem de Separação
@author Marcelo Alberto Lauschner
@since 20/07/2018
@version 1.0
@return ${return}, ${return_description}
@param cInCodB1, characters, descricao
@type function
/*/
User function AGWMSA09(cInCB7ORDSEP,cInRetStatus,lExibeItens,lFinishOrder,xOutLoteQte,lGetFull)


	Local		lRet			:= .T. 
	Private 	cRetStatus		:= ""
	Default		lFinishOrder	:= .F. 
	Default		xOutLoteQte		:= {}
	Default		lGetFull		:= .T. 

	If lFinishOrder
		lRet	:= sfFinishOrder(cInCB7ORDSEP,,lExibeItens)
	Else
		If lGetFull
			lRet	:= sfGetOrderStatus(cInCB7ORDSEP,,lExibeItens ,@xOutLoteQte)		
		Else
			DbSelectArea("CB7")
			DbSetOrder(1)
			If DbSeek(Substr(cInCB7ORDSEP,1,8))
				// Analiso como está o Status da Ordem de separação - para que se só consulte 1x se já efetivamente separada
				If CB7->CB7_STATUS	$ "0#1#X" // "000-Bruto (ainda não pode ser separado, o WMS não selecionou os estoques)"
					// "300-Modificável (pode ser separado)"
					// "500-Iniciado (começou a separação)"
					// "550-Pendente"
					lRet	:= sfGetOrderStatus(cInCB7ORDSEP,,lExibeItens ,@xOutLoteQte)					
				Endif

			Endif
		Endif

	Endif
	cInRetStatus	:= cRetStatus	

Return lRet	

/*/{Protheus.doc} getInventoryByArticle
//Função que executa o método getInventoryByArticle
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return ${return}, ${return_description}
@param cInCodB1, characters, descricao
@type function
/*/
Static Function sfGetOrderStatus(cInCB7ORDSEP,cInRetSts ,lExibeItens,xOutLoteQte)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aSB1WMS			:= {}
	// Variáveis Bloco Código
	Local	bLine
	// Variáveis Caractere
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "SparkManagerOrderBean?wsdl"
	Local	cQry	
	Local	cC9Carga		:= ""
	Local   cStsItem		:= ""
	// Variáveis Numéricas de Loops
	Local	iZ, iP
	// Variáveis Numéricas 
	Local	nVlrPedCarga	:= 0
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oSB1WMS
	Local	oDlgSB1WMS
	Local	oPanelMeio	
	Local	oXml
	// Variável Lógicas
	Local 	lIsCancel		:= .F. 
	//Variáveis Indefinidas
	Local	xRet

	Default	lExibeItens	:= .F.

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

	xRet := oWsdl:SetOperation( "getOrderStatus" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F. 
	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_managerorder.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+= 	'<spar:getOrderStatus>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<clientRef>'+cClientNumber+'</clientRef>'

	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<externalNumber>'+cInCB7ORDSEP+'</externalNumber>'
	cSoapMsg	+= 	'</spar:getOrderStatus>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	////ConOut("---------------------")
	////ConOut("SendSoapMsg - getOrderStatus")
	////ConOut(cSoapMsg)
	////ConOut("---------------------")
	cTime	+= 	cSoapMsg 
	//MemoWrite("c:\edi\orderstatus_"+cInCB7ORDSEP+".txt",cSoapMsg)
	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		//ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		MsgAlert("Erro SendSoapMsg: " + oWsdl:cError)
		Return .F. 
	Endif

	// Pega a mensagem de resposta
	////ConOut("---------------------")
	////ConOut("GetSoapResponse")
	oXML := TXMLManager():New()
	cXml	:= oWsdl:GetSoapResponse()

	cTime	+= 	cXml 

	////ConOut( cXml )

	// Pega a mensagem de resposta parseada
	////ConOut("---------------------")
	////ConOut("GetParsedResponse")	
	////ConOut( oWsdl:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	cTime	+= oWsdl:GetParsedResponse() 
	////ConOut("---------------------")

	If !oXML:Parse( cXML )
		//ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F. 
	Endif
	
	//MemoWrite("c:\edi\agwmsa09_orderstatus_response.txt",cTime)

	sfDebugXml(oXML,@aReturn,{"return","status#itemData#amount#amountPicked#state"},@cTime)

	
	
	
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		
		Aadd(xOutLoteQte,{"",0,0,0})

		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
		//	MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])

			If aReturn[iZ,iP,1] == "itemData"						// 1
				Aadd(aSB1WMS,{"",0,0,0,""})	
				aSB1WMS[Len(aSB1WMS),1]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "amount" 					// 2
				aSB1WMS[Len(aSB1WMS),2]	:= Transform(Val(aReturn[iZ,iP,3]),"@E 999,999,999.999")
			ElseIf aReturn[iZ,iP,1] == "amountPicked" 				// 3
				aSB1WMS[Len(aSB1WMS),3]	:= Transform(Val(aReturn[iZ,iP,3]),"@E 999,999,999.999")
			ElseIf aReturn[iZ,iP,1] $ "state" 					// 4
				If  aReturn[iZ,iP,3] == "0"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem	:= "000-Bruto (ainda não pode ser separado, o WMS não selecionou os estoques)"
				ElseIf aReturn[iZ,iP,3] == "300"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem 	:= "300-Modificável (pode ser separado)"
				ElseIf aReturn[iZ,iP,3] == "500"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem	:= "500-Iniciado (começou a separação)"
				ElseIf aReturn[iZ,iP,3] == "550"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem	:= "550-Pendente"
				ElseIf aReturn[iZ,iP,3] == "600"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem	:= "600-Coletado (Totalmente Separado)"
				ElseIf aReturn[iZ,iP,3] == "700"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem	:= "700-Finalizado (foi feito o expedir)"
				ElseIF aReturn[iZ,iP,3] == "800"
					aSB1WMS[Len(aSB1WMS),4]	:= aReturn[iZ,iP,3]
					cStsItem	:= "800-Cancelado"
					lIsCancel	:= .T. 
				Endif
				aSB1WMS[Len(aSB1WMS),5]	:= cStsItem
			ElseIf aReturn[iZ,iP,1] == "status" 					// 4
			
			//	Aadd(aSB1WMS,{"",0,0,0,cStsItem})	
				If  aReturn[iZ,iP,3] == "0"
					cRetStatus	:= "000-Bruto (ainda não pode ser separado, o WMS não selecionou os estoques)"
				ElseIf aReturn[iZ,iP,3] == "300"
					cRetStatus 	:= "300-Modificável (pode ser separado)"
				ElseIf aReturn[iZ,iP,3] == "500"
					cRetStatus	:= "500-Iniciado (começou a separação)"
				ElseIf aReturn[iZ,iP,3] == "550"
					cRetStatus	:= "550-Pendente"
				ElseIf aReturn[iZ,iP,3] == "600"
					cRetStatus	:= "600-Coletado (Totalmente Separado)"
				ElseIf aReturn[iZ,iP,3] == "700"
					cRetStatus	:= "700-Finalizado (foi feito o expedir)"
				ElseIF aReturn[iZ,iP,3] == "800"
					cRetStatus	:= "800-Cancelado"
					lIsCancel	:= .T. 
				Endif
				//MsgAlert(aReturn[iZ,iP,3] + "-"+cRetStatus,"aReturn: "+aReturn[iZ,iP,1])
			Endif
		Next 
		/*<return>
		<status>0</status>
		<positions>
		<itemData>000020</itemData>
		<amount>10.0</amount>
		<amountPicked>0.0</amountPicked>
		<state>0</state>
		</positions>
		<positions>
		<itemData>000019</itemData>
		<amount>5.0</amount>
		<amountPicked>0.0</amountPicked>
		<state>0</state>
		</positions>
		</return>

		*/
	Next
	//cFilAnt+cNewOrdSep+"-"+cPedFat
	
	

	DbSelectArea("CB7")
	DbSetOrder(1)
	If DbSeek(Substr(cInCB7ORDSEP,1,8))
		RecLock("CB7",.F.)
		If Substr(cRetStatus,1,3) == "000" 
			CB7->CB7_STATUS	:= "0" // "000-Bruto (ainda não pode ser separado, o WMS não selecionou os estoques)"
		ElseIf Substr(cRetStatus,1,3) == "300"
			CB7->CB7_STATUS	:= "0" // "300-Modificável (pode ser separado)"
		ElseIf Substr(cRetStatus,1,3) == "500"
			CB7->CB7_STATUS	:= "1" // "500-Iniciado (começou a separação)"
		ElseIf Substr(cRetStatus,1,3)  == "550"
			CB7->CB7_STATUS	:= "1" // "550-Pendente"
		ElseIf Substr(cRetStatus,1,3) == "600"
			CB7->CB7_STATUS	:= "2" // "600-Coletado (Totalmente Separado)"
		ElseIf Substr(cRetStatus,1,3) == "700"
			CB7->CB7_STATUS	:= "7" // "700-Finalizado (foi feito o expedir)"
		ElseIF Substr(cRetStatus,1,3)== "800"
			CB7->CB7_STATUS	:= "X" // cRetStatus	:= "800-Cancelado"
			If lIsCancel
				// Zera o retorno pois foram feitos ajustes no pedido para deixar o mesmo habilitado automaticamente 
			//	cRetStatus		:= "   "
			Endif
		Else

		Endif
		MsUnlock()

	Endif
	// CB7_STATUS
	//0=Inicio;1=Separando;2=Sep.Final;3=Embalando;4=Emb.Final;5=Gera Nota;6=Imp.nota;7=Imp.Vol;8=Embarcado;9=Embarque Finalizado



	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	////ConOut(cTime)
	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	If lExibeItens .And. Len(aSB1WMS) > 0

		DEFINE DIALOG oDlgSB1WMS TITLE "Posição da Ordem de separação "+ cInCB7ORDSEP + " Status " + cRetStatus  FROM 0,0 To 40,150 
		DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

		oPanelMeio := TPanel():New(0,0,'',oDlgSB1WMS, oDlgSB1WMS:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


		@ 001,001 LISTBOX oSB1WMS ;
		FIELDS	"" ;
		HEADER	"Produto",;			//	1 
		"Qte Solicitada",;			//	2 
		"Qte Separada",;			// 	3 
		"Status",;					//	4
		"Descrição Status";			//  5 
		SIZE 242, 110 OF oPanelMeio PIXEL
		oSB1WMS:Align := CONTROL_ALIGN_ALLCLIENT

		bLine := { ||  aSB1WMS[oSB1WMS:nAt] }

		oSB1WMS:SetArray( aSB1WMS )
		oSB1WMS:bLine := bLine

		ACTIVATE MSDIALOG oDlgSB1WMS CENTERED ON INIT ( EnchoiceBar( oDlgSB1WMS, { || oDlgSB1WMS:End() }, { ||  oDlgSB1WMS:End() },,  ) )

	Endif

Return .T. 


/*/{Protheus.doc} sfFinishOrder
// Metodo FinishOrder do WS
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Logical
@param cInCB7ORDSEP, characters, descricao
@param cRetStatus, characters, descricao
@type Static Function
/*/
Static Function sfFinishOrder(cInCB7ORDSEP,cInRetSts) 

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	// Variáveis Bloco Código
	Local	bLine
	// Variáveis Caractere
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "SparkManagerOrderBean?wsdl"
	// Variáveis Numéricas de Loops
	Local	iZ, iP
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oSB1WMS
	Local	oDlgSB1WMS
	Local	oPanelMeio	
	Local	oXml
	//Variáveis Indefinidas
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

	xRet := oWsdl:SetOperation( "finishOrder" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F. 
	Endif


	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_managerorder.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+= 	'<spar:finishOrder>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
	//cSoapMsg	+= 		'<!--Optional:-->'
	//cSoapMsg	+= 		'<clientRef>'+cClientNumber+'</clientRef>'

	cSoapMsg	+= 		'<externalNumber>'+cInCB7ORDSEP+'</externalNumber>'
	cSoapMsg	+= 	'</spar:finishOrder>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	//ConOut("---------------------")
	//ConOut("SendSoapMsg - finishOrder")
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

	cTime	+= oWsdl:GetParsedResponse() 
	//ConOut("---------------------")

	If !oXML:Parse( cXML )
		//ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F. 
	Endif
	//MemoWrite("c:\edi\agwmsa09_finish_response.txt",cTime)

	sfDebugXml(oXML,@aReturn,{"return","status#itemData#amount#amountPicked#state"},@cTime)

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)

		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
			MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])

		Next 
	Next
	
	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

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
Static Function sfDebugXml(oXML,aReturn,aTagSearch,cTextOut)

	// Variáveis Caractere
	//Local 	cTextOut	:= ""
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
		//cTextOut += "Name: " + oXML:CNAME + CRLF
		//cTextOut += "Path: " + oXML:CPATH + CRLF
		//cTextOut += "Value: " + oXML:CTEXT + CRLF
		If oXML:CNAME == aTagSearch[1]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf oXML:CNAME $ aTagSearch[2]
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		Endif
		xRet := oXML:DOMHasAtt() //Retorna verdadeiro (.T.) caso possua algum atributo. Caso contrário, falso (.F.).
		if !xRet
		//	cTextOut += "No attributes" + CRLF
		else
			If  oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
				xRet := oXML:DOMGetAttArray()
				nLen := Len( xRet )
				//cTextOut += cValToChar( nLen ) + " attributes:" + CRLF
				for nI := 1 to nLen
					//cTextOut += "Attribute " + cValToChar( nI ) + CRLF
					//cTextOut += "Name: " + xRet[nI][1] + CRLF
					//cTextOut += "Value: " + xRet[nI][2] + CRLF
					//cTextOut += ""
				next nI
			Endif
		endif
		xRet := oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
		//cTextOut += "Next node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasPrevNode()
		//cTextOut += "Previous node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasParentNode()
		//cTextOut += "Parent node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasChildNode()
		//cTextOut += "Children node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMChildCount()
		//cTextOut += "# of Children: " + cValToChar( xRet ) + CRLF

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
			//cTextOut += "Error: " + oXML:Error() + CRLF
			//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
			Return
		endif
	enddo
	//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
	
Return 
