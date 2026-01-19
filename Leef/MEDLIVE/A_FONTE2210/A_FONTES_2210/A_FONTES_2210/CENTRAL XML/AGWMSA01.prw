#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AGWMSA01
//Chamada do Webservice - ManageItemDataWSBean
@author Marcelo Alberto Lauschner
@since 10/06/2018
@version 1.0
@return Nil 
@type User Function
/*/
User Function AGWMSA01(cInExec)

	Local	iZ
	Local	cUrl		:= "http://52.90.102.86:8080/webservice/ManageItemDataWSBean?wsdl"

	Local	oWsdl 		:= TWsdlManager():New()
	Local	aReturn		:= {}
	Local	cTime		:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	
	If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 

	oWsdl:SetAuthentication("admin" , "spk123#" )

	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet 
		MsgAlert("Erro ParseURL: " + oWsdl:cError)
		Return
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		//conout( "Erro: " + oWsdl:cError )
		Return
	Endif

	//varinfo( "", aOps )
	/*> ARRAY (    5) [...]
	[1] -> ARRAY (    2) [...]
	[1][1] -> C (    9) [deleteBom]
	[1][2] -> C (    0) []
	[2] -> ARRAY (    2) [...]
	[2][1] -> C (   14) [deleteItemData]
	[2][2] -> C (    0) []
	[3] -> ARRAY (    2) [...]
	[3][1] -> C (   14) [getItemNumbers]
	[3][2] -> C (    0) []
	[4] -> ARRAY (    2) [...]
	[4][1] -> C (    9) [updateBom]
	[4][2] -> C (    0) []
	[5] -> ARRAY (    2) [...]
	[5][1] -> C (   14) [updateItemData]
	[5][2] -> C (    0) []
	*/
	//xRet := oWsdl:SetOperation( "getItemNumbers" )
	xRet := oWsdl:SetOperation( aOps[3][1] )

	If !xRet 
		//conout( "Erro: " + oWsdl:cError )
		Return
	Endif
	//conout("---------------------")
	//conout("GetSoapMsg")
	//conout("---------------------")
	//conout( oWsdl:GetSoapMsg() )
	//<?xml version='1.0' encoding='UTF-8' standalone='no' ?><SOAP-ENV:Envelope xmlns:SOAP-ENV="http://schemas.xmlsoap.org/soap/envelope/" xmlns:SOAP-ENC="http://schemas.xmlsoap.org/soap/encoding/" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:ns1="http://manage_itemdata.ws.inventory.los.linogistix.de/"><SOAP-ENV:Body><getItemNumbers xmlns="http://manage_itemdata.ws.inventory.los.linogistix.de/" /></SOAP-ENV:Body></SOAP-ENV:Envelope>
	//conout("---------------------")

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg()
	if xRet == .F.
		//conout( "Erro: " + oWsdl:cError )
		Return
	Endif

	// Pega a mensagem de resposta
	//conout("---------------------")
	//conout("GetSoapResponse")
	//conout("---------------------")
	oXML := TXMLManager():New()
	cXml	:= oWsdl:GetSoapResponse()
	//conout( cXml )
	//<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/"><soap:Body><ns2:getItemNumbersResponse xmlns:ns2="http://manage_itemdata.ws.inventory.los.linogistix.de/"><return><clientNumber>System</clientNumber><itemNumber>14008712</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>14008715</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>14009724</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>14009725</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>14006411</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>14006413</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>10002830</itemNumber></return><return><clientNumber>System</clientNumber><itemNumber>10002841</itemNumber></return></ns2:getItemNumbersResponse></soap:Body></soap:Envelope>
	// Pega a mensagem de resposta parseada
	//conout( oWsdl:GetParsedResponse() )
	//conout("---------------------")
	
	If !oXML:Parse( cXML )
		//conout( "Errors on Parse!" )
		Return
	Endif
	sfDebugXml(oXML,@aReturn)
	
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ])
	Next
	
	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	MsgAlert(cTime) 

Return 


/*/{Protheus.doc} sfDebugXml
// Efetua o debug do XML alimentando Tags necessárias 
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@param oXML, object, Objeto XML
@param aReturn, array, Array de Retorno passada como Referência
@type Static Function
/*/
Static Function sfDebugXml(oXML,aReturn)
	Local cTextOut	:= ""
	Local nI 

	lLoop := .T. 
	while lLoop
		cTextOut += "Name: " + oXML:CNAME + CRLF
		cTextOut += "Path: " + oXML:CPATH + CRLF
		cTextOut += "Value: " + oXML:CTEXT + CRLF
		If oXML:CNAME == "itemNumber"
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
		endif

		if xRet == .F.
			cTextOut += "Error: " + oXML:Error() + CRLF
			//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
			Return
		endif
	enddo
	//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
	
Return 
