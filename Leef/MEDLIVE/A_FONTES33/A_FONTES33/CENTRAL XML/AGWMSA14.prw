#include 'protheus.ch'
#include 'parmtype.ch'
#include 'topconn.ch'


/*/{Protheus.doc} AGWMSA14
//Rotina para inclusão de Aviso de Recebimento por Produção SD3
@author Marcelo Alberto Lauschner
@since 06/02/2019
@version 1.0
@return  Nil
@param lExibeItens, logical, descricao
@param cInCodPrd, characters, descricao
@param nInQteRec, numeric, descricao
@type User Function
/*/
User function AGWMSA14(nInOpc,lExibeItens,cInNumOP,cKeySD3,cInCodPrd,nInQteRec,cD3LOTECTL,dC7DATPRF,dD3DTVALID,cInAdvice)
	
	Local	lRet			:= .T. 
	Default lExibeItens		:= .T.
	Default nInOpc			:= 3
	
	
	// Inclusão 
	If  nInOpc == 2 
		// Verifica se o Aviso pode ser excluído 
		lRet	:= sfAdviceInfo(cKeySD3)
	ElseIf nInOpc == 3 
		// Efetua a chamada do Webservice da integração e se foi integrado com sucesso atualiza a tabela no ERP de que houe a integração
		If sfUpdateAdvice(cInNumOP,cKeySD3,cInCodPrd,nInQteRec,cD3LOTECTL,@cInAdvice)	
		
			sfCreateTbl()
			// Função que insere o registro na tabela de controle de Integração T_SPARK_SD399
			sfInsert(cInAdvice)
		Endif
	ElseIf  nInOpc == 4
		// Função que insere o registro na tabela de controle de Integração T_SPARK_SD199
		sfUpdate(cInAdvice)
		
	ElseIf  nInOpc == 5 
		// Verifica se o Aviso pode ser excluído 
		If sfAdviceInfo(cKeySD3)
			// Deleta o Advice no WMS 
			lRet	:= sfDeleteAdvice(cKeySD3)	
			// Função que deleta o registro na tabela de controle de Integração T_SPARK_SD199
			// Função comentada por enquanto pois preciso do ADVICENUMBER para poder posicionar e deletar
			//sfDelete(@cInAdvice)	
		Else
			lRet	:= .F. 
		Endif 	
	Endif
	
	
Return lRet


/*/{Protheus.doc} sfUpdateAdvice
//Função para gerar o aviso de recebimento ao gerar uma Pre-nota ou Nota Fiscal
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return logical		, Retorna .T./.F. se efetivou o Aviso 
@param cF1CHVNFE	, characters, Chave Eletrônica da NFe
@param cKeySD1		, characters, Chave única da tabela SD1 - Filial+Nota+Série+Fornecedor+Loja+Produto+Item
@param cD1COD		, characters, Código Produto
@param nD1QUANT		, numeric	, Quantidade
@param cD1LOTECTL	, characters, Lote do Produto
@param dC7DATPRF	, date		, Data Recebimento
@param dD1DTVALID	, date		, Data de Validade
@param cInAdvice	, characters, Número de Aviso, variável recebida por Referência 
@type function
/*/
Static Function sfUpdateAdvice(cD3OP,cKeySD3,cD1COD,nD1QUANT,cD1LOTECTL,cInAdvice)	

	// Variável Array
	Local	aReturn			:= {}
	Local	aOps
	// Variável Caractere
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cXml
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "ManageAdviceWSBean?wsdl"
	Local	cDtValid		:= Substr(DTOS( Date() ),1,4) + "-" + Substr(DTOS( Date() ),5,2) + "-" + Substr(DTOS( Date() ),7,2) +  "T00:00:00"
	// Variável Numérica de Loop
	Local	iZ
	// Variável Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	// Variável Indefinida
	Local	xRet
	
	Local	dD3DTVALID		//cDtValid // "2018-11-10T00:00:00"
	Local	dC7DATPRF		:= Date()

	If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 

	oWsdl:SetAuthentication(cWsUsr , cWsPsw)

	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet 
		//ConOut( "Erro ParserURL: " + oWsdl:cError )
		MsgAlert("Erro ParseURL: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		//ConOut( "Erro ListOperations: " + oWsdl:cError )
		MsgAlert("Erro ListOperations: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	//VarInfo( "aOps", aOps )
	//Busca aviso para chegada de mercadoria com base nas informações inseridas, se existir, atualiza as informações, caso contrário cria um novo aviso.
	xRet := oWsdl:SetOperation( "updateAdvice" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_advice.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= '<soapenv:Body>'
	cSoapMsg	+= 	'<man:updateAdvice>'
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<arg0>'
	
	//cSoapMsg	+= 			'<!--Optional:-->'
	// (String) additionalContent: conteúdo adicional a ser inserido
	//cSoapMsg	+= 			'<additionalContent>'+Alltrim(cF1CHVNFE)+'</additionalContent>'

	// (String) adviceNumber: número do aviso. Se informado busca um existente, caso contrário cria um novo
	//cSoapMsg	+= 			'<!--Optional:-->'
	//cSoapMsg	+= 			'<adviceNumber></adviceNumber>'

	// (Date) bestBeforeEnd: validade
	If !Empty(dD3DTVALID)
		cSoapMsg	+= 			'<!--Optional:-->'
		cSoapMsg	+= 			'<bestBeforeEnd>'+ sfDTOSXml(dD3DTVALID)+'</bestBeforeEnd>'
	Endif

	// (String) clientNumber: número do cliente, exemplo: “System”;
	cSoapMsg	+= 			'<clientNumber>'+cClientNumber+'</clientNumber>'

	// (Date) expectedDelivery: data de entrega esperada do produto;
	If !Empty(dC7DATPRF)
		cSoapMsg	+= 			'<!--Optional:-->'
		cSoapMsg	+= 			'<expectedDelivery>'+ sfDTOSXml(dC7DATPRF)+'</expectedDelivery>'
	Endif

	// (String) externalAdviceNumber: número externo do aviso. Se informado busca um existente, caso contrário cria um novo;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<externalAdviceNumber>'+Alltrim(cKeySD3)+'</externalAdviceNumber>'

	// (String) externalId: Identificador externo do aviso. Se informado busca um existente, caso contrário cria um novo
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<externalId>'+Alltrim(cD3OP)+'</externalId>'

	// (String) itemNumber: número do produto, exemplo: “14006411”;
	cSoapMsg	+= 			'<itemNumber>'+Alltrim(cD1COD)+'</itemNumber>'

	// (int) lockType: bloqueio. Ex: 0, 1..
	cSoapMsg	+= 			'<lockType>1</lockType>'

	// (String) lotNumber: número do lote. Permite ser nulo;
	If !Empty(cD1LOTECTL)
		cSoapMsg	+= 			'<!--Optional:-->'
		cSoapMsg	+= 			'<lotNumber>'+Alltrim(cD1LOTECTL)+'</lotNumber>'
	Endif

	// (String) madeToOrder: estoque especial.
	//cSoapMsg	+= 			'<!--Optional:-->'
	//cSoapMsg	+= 			'<madeToOrder></madeToOrder>'

	// (BigDecimal) notifiedAmount: quantidade informada do produto;
	cSoapMsg	+= 			'<notifiedAmount>'+cValToChar(nD1QUANT)+'</notifiedAmount>'

	cSoapMsg	+= 		'</arg0>'
	cSoapMsg	+= 	'</man:updateAdvice>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	//ConOut("---------------------")
	//ConOut("SendSoapMsg - createItemDataList")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	//cTime	+= 	cSoapMsg 

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		//ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		MsgAlert("Erro SendSoapMsg: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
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
		MsgAlert("Erro oXmlParse: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	sfDebugXml(oXML,@aReturn,"return",{})
	//sfDebugXml(oXML,aReturn,cTagSearch,aTagSearch)
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ],"aReturn")
		cInAdvice	:= aReturn[iZ]
		//return:AVIS 000016		
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgAlert(cTime) 

Return .T. 



Static Function sfAdviceInfo(cKeySD3)	

	// Variável Array
	Local	aReturn			:= {}
	Local	aOps
	// Variável Caractere
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cXml
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "ManageAdviceWSBean?wsdl"
	Local	cDtValid		:= Substr(DTOS( Date() ),1,4) + "-" + Substr(DTOS( Date() ),5,2) + "-" + Substr(DTOS( Date() ),7,2) +  "T00:00:00"
	Local	cRetInfoAdv		:= ""
	// Variável Numérica de Loop
	Local	iZ
	// Variável Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	// Variável Indefinida
	Local	xRet
	
	If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 

	oWsdl:SetAuthentication(cWsUsr , cWsPsw)

	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet 
		//ConOut( "Erro ParserURL: " + oWsdl:cError )
		MsgAlert("Erro ParseURL: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		//ConOut( "Erro ListOperations: " + oWsdl:cError )
		MsgAlert("Erro ListOperations: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	//VarInfo( "aOps", aOps )
	//Busca aviso para chegada de mercadoria com base nas informações inseridas, se existir, atualiza as informações, caso contrário cria um novo aviso.
	xRet := oWsdl:SetOperation( "adviceInfo" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif
	
	
	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_advice.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+=   '<soapenv:Header/>'
	cSoapMsg	+=   '<soapenv:Body>'
	cSoapMsg	+=      '<man:adviceInfo>'
	cSoapMsg	+=         '<!--Optional:-->'
	cSoapMsg	+=         '<arg0>'
	
	// (String) clientNumber: número do cliente, exemplo: “System”;
	cSoapMsg	+= 				'<clientNumber>'+cClientNumber+'</clientNumber>'
	
	// (String) externalAdviceNumber: número externo do aviso. Se informado busca um existente, caso contrário cria um novo;
	cSoapMsg	+= 				'<!--Optional:-->'
	cSoapMsg	+= 				'<externalAdviceNumber>'+Alltrim(cKeySD3)+'</externalAdviceNumber>'
	
	cSoapMsg	+= '         </arg0>'
	cSoapMsg	+= '      </man:adviceInfo>'
	cSoapMsg	+= '	</soapenv:Body>'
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
		MsgAlert("Erro SendSoapMsg: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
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
		MsgAlert("Erro oXmlParse: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	
	
	sfDebugXml(oXML,@aReturn,"adviceState",{})
	//sfDebugXml(oXML,aReturn,cTagSearch,aTagSearch)
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ],"aReturn")
		cRetInfoAdv	:= aReturn[iZ]
	Next
	cTime 	+= CRLF+cRetInfoAdv+CRLF
	
	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgAlert(cTime) 
	
	cRetInfoAdv	:= Alltrim(cRetInfoAdv)
	
	If cRetInfoAdv	== "RAW"
		
	ElseIf cRetInfoAdv == "PROCESSING"
		Return .F. 
	ElseIf cRetInfoAdv == "GOODS_TO_COME"
		Return .F. 
	ElseIf cRetInfoAdv == "OVERLOAD"
		Return .F. 
	ElseIf cRetInfoAdv == "FINISHED"
		Return .F. 
	Endif
	/*
	<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:adviceInfoResponse xmlns:ns2="http://manage_advice.ws.inventory.los.linogistix.de/">
         <return>
            <adviceState>FINISHED</adviceState>
            <receivedAmount>8.0000</receivedAmount>
            <notifiedAmount>8.0000</notifiedAmount>
            <positResponse>
               <itemData>V10804</itemData>
               <amount>8.0</amount>
               <lot/>
               <bestBeforeEnd/>
            </positResponse>
         </return>
      </ns2:adviceInfoResponse>
   </soap:Body>
</soap:Envelope>
	RAW, Sem vinculação a nenhuma Tarefa - OK para excluir 
	PROCESSING, Vinculado a uma tarefa 
    More amount has been advised than has come up to now. The system expects more goods to come.
    GOODS_TO_COME, - Finalizado e Recebido a menos
    Less amount has been advised than come actually. The system doesn't expect more goods to come
    OVERLOAD, - Finalizado e recebido a mais 
    The Advice is finished, i.e.all goods have come that were advised.
    FINISHED; Finalizado e recebido conforme aviso 
	*/

Return .T. 



Static Function sfDeleteAdvice(cKeySD3)	

	// Variável Array
	Local	aReturn			:= {}
	Local	aOps
	// Variável Caractere
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cXml
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "ManageAdviceWSBean?wsdl"
	Local	cDtValid		:= Substr(DTOS( Date() ),1,4) + "-" + Substr(DTOS( Date() ),5,2) + "-" + Substr(DTOS( Date() ),7,2) +  "T00:00:00"
	// Variável Numérica de Loop
	Local	iZ
	// Variável Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	// Variável Indefinida
	Local	xRet
	
	If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 
	
	oWsdl:SetAuthentication(cWsUsr , cWsPsw)

	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet 
		//ConOut( "Erro ParserURL: " + oWsdl:cError )
		MsgAlert("Erro ParseURL: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		//ConOut( "Erro ListOperations: " + oWsdl:cError )
		MsgAlert("Erro ListOperations: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	//VarInfo( "aOps", aOps )
	//Busca aviso para chegada de mercadoria com base nas informações inseridas, se existir, atualiza as informações, caso contrário cria um novo aviso.
	xRet := oWsdl:SetOperation( "deleteAdvice" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_advice.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+=   '<soapenv:Header/>'
	cSoapMsg	+=    '<soapenv:Body>'
	cSoapMsg	+=       '<man:deleteAdvice>'
	cSoapMsg	+=         '<!--Optional:-->'
	cSoapMsg	+=         '<arg0>'
	cSoapMsg	+=            '<!--Optional:-->'
	cSoapMsg	+=            '<adviceNumber></adviceNumber>'
	
	// (String) clientNumber: número do cliente, exemplo: “System”;
	cSoapMsg	+= 			  '<clientNumber>'+cClientNumber+'</clientNumber>'
	
	// (String) externalAdviceNumber: número externo do aviso. Se informado busca um existente, caso contrário cria um novo;
	cSoapMsg	+=            '<!--Optional:-->'
	cSoapMsg	+= 			  '<externalAdviceNumber>'+Alltrim(cKeySD3)+'</externalAdviceNumber>'
	
	cSoapMsg	+=            '<!--Optional:-->'
	cSoapMsg	+=            '<externalId></externalId>'
	cSoapMsg	+=         '</arg0>'
	cSoapMsg	+=      '</man:deleteAdvice>'
	cSoapMsg	+=   '</soapenv:Body>'
	cSoapMsg	+='</soapenv:Envelope>'

	
	
	

	//ConOut("---------------------")
	//ConOut("SendSoapMsg - createItemDataList")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	//cTime	+= 	cSoapMsg 

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		//ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		MsgAlert("Erro SendSoapMsg: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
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
		MsgAlert("Erro oXmlParse: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F. 
	Endif

	
	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgAlert(cTime) 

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
Static Function sfDebugXml(oXML,aReturn,cTagSearch,aTagSearch)
	
	// Variável Caractere
	Local 	cTextOut	:= ""
	// Variável Lógica
	Local	lLoop
	Local	lRet1
	Local	lRet2
	// Variável Numérica
	Local	nLen
	Local 	nI 
	Local	nLenA
	// Variavel indefinida
	Local	xRet
	Default	aTagSearch	:= {"",""}
	Default cTagSearch	:= ""
	
	lLoop := .T. 
	while lLoop
		cTextOut += "Name: " + oXML:CNAME + CRLF
		cTextOut += "Path: " + oXML:CPATH + CRLF
		cTextOut += "Value: " + oXML:CTEXT + CRLF
		If !Empty(cTagSearch) .And. oXML:CNAME == cTagSearch
			Aadd(aReturn,oXML:CTEXT)
		ElseIf Len(aTagSearch) > 0 .And. oXML:CNAME == aTagSearch[1]
			Aadd(aReturn,{oXML:CTEXT,{}}) // { oXML:CNAME,oXML:CPATH,oXML:CTEXT })
			nLenA	:= Len(aReturn)
		ElseIf Len(aTagSearch) > 0 .And. oXML:CNAME $ aTagSearch[2]
			Aadd(aReturn[nLenA,2],{ oXML:CTEXT ,{}})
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



Static Function sfCreateTbl()

	Local	cIdTbl		:= GetNewPar("MVSPARKSD3","T_SPARK_SD3_")+cEmpAnt
	Local	aDbStruc 	:= {}
	Local	aArqStruAux	:= {}
	Local 	cRDD 		:= "TOPCONN"
	Local	cIXChave	:= ""


	// Verifica se a Tabela existe no Banco de dados 
	//D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF / Produto + Armazem + Sequencial + Tipo RE/DE
	DbSelectArea("SX3")
	DbSetOrder(2)

	MsSeek("D3_FILIAL")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_COD")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_LOCAL")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_NUMSEQ")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_CF")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_QUANT")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_OP")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_NUMLOTE")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_LOCALIZ")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_LOTECTL")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_DTVALID")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("D3_EMISSAO") 
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	// adviceNumber - WMS 
	Aadd(aDbStruc,{"ADVICENUMB"	,"C"		 ,30			 ,0				})

	DbSelectArea("SIX")
	DbSetOrder(1)
	DbSeek("SD3"+"3")
	cIXChave	:= SIX->CHAVE
	cIXChave 	:= Alltrim(cIXChave) + "+ADVICENUMB"
	
	
	If !MsFile(cIdTbl,, cRDD)		
		DBCreate(cIdTbl, aDbStruc, cRDD)
		DBUseArea( .T., cRDD, cIdTbl, (cIdTbl), .F./*lShared */, .F./*lReadOnly */ )		
		DBCreateIndex(cIdTbl+"1",cIXChave,{|| &(cIXChave) })
		(cIdTbl)->(DbCloseArea())
	Else
		Use &(cIdTbl) Alias &(cIdTbl) SHARED NEW Via cRDD
		aArqStruAux := dbStruct()
		DbCloseArea()

		If CompStru(aDbStruc,aArqStruAux)
			If !TcAlter(cIdTbl,aArqStruAux,aDbStruc)
				MsgAlert('Alter table in '+cIdTbl+' is not possible! ' + TcSqlError(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				UserException('Alter table in '+cIdTbl+' is not possible!')
			Endif
		Endif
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
Static Function sfInsert(cNumAdvice)

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD3","T_SPARK_SD3_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cD1Tbl+"1")		 //acrescenta a ordem de indice para a área aberta

	If DbSeek(SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF)+cNumAdvice)

	Else
		(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->D3_FILIAL 	:= SD3->D3_FILIAL
		(cIdTbl)->D3_COD 		:= SD3->D3_COD
		(cIdTbl)->D3_LOCAL 		:= SD3->D3_LOCAL
		(cIdTbl)->D3_NUMSEQ 	:= SD3->D3_NUMSEQ
		(cIdTbl)->D3_CF 		:= SD3->D3_CF
		(cIdTbl)->D3_QUANT 		:= SD3->D3_QUANT
		(cIdTbl)->D3_OP 		:= SD3->D3_OP
		(cIdTbl)->D3_NUMLOTE	:= SD3->D3_NUMLOTE
		(cIdTbl)->D3_LOCALIZ 	:= SD3->D3_LOCALIZ
		(cIdTbl)->D3_LOTECTL 	:= SD3->D3_LOTECTL
		(cIdTbl)->D3_DTVALID 	:= SD3->D3_DTVALID
		(cIdTbl)->D3_EMISSAO 	:= SD3->D3_EMISSAO
		(cIdTbl)->ADVICENUMB	:= cNumAdvice
		DBCommit()
	Endif
	(cIdTbl)->(DbCloseArea())

Return 

/*/{Protheus.doc} sfUpdate
//Função para fazer a atualização do número do Aviso na tabela de controle de integração 
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return Nil 
@param cNumAdvice, characters, Numero do aviso que será atualizado
@type Static Function
/*/
Static Function sfUpdate(cNumAdvice)

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD3_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) 	//Força o fechamento dos indices abertos
	dbSetIndex(cD1Tbl+"1")	 		//acrescenta a ordem de indice para a área aberta

	If DbSeek(SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF)+cNumAdvice)
		RecLock((cIdTbl),.F.)  
		(cIdTbl)->D3_QUANT 		:= SD3->D3_QUANT
		(cIdTbl)->D3_OP 		:= SD3->D3_OP
		(cIdTbl)->D3_NUMLOTE	:= SD3->D3_NUMLOTE
		(cIdTbl)->D3_LOCALIZ 	:= SD3->D3_LOCALIZ
		(cIdTbl)->D3_LOTECTL 	:= SD3->D3_LOTECTL
		(cIdTbl)->D3_DTVALID 	:= SD3->D3_DTVALID
		(cIdTbl)->D3_EMISSAO 	:= SD3->D3_EMISSAO
		(cIdTbl)->ADVICENUMB	:= cNumAdvice
		(cIdTbl)->(DBCommit())
	Else
		(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->D3_FILIAL 	:= SD3->D3_FILIAL
		(cIdTbl)->D3_COD 		:= SD3->D3_COD
		(cIdTbl)->D3_LOCAL 		:= SD3->D3_LOCAL
		(cIdTbl)->D3_NUMSEQ 	:= SD3->D3_NUMSEQ
		(cIdTbl)->D3_CF 		:= SD3->D3_CF
		(cIdTbl)->D3_QUANT 		:= SD3->D3_QUANT
		(cIdTbl)->D3_OP 		:= SD3->D3_OP
		(cIdTbl)->D3_NUMLOTE	:= SD3->D3_NUMLOTE
		(cIdTbl)->D3_LOCALIZ 	:= SD3->D3_LOCALIZ
		(cIdTbl)->D3_LOTECTL 	:= SD3->D3_LOTECTL
		(cIdTbl)->D3_DTVALID 	:= SD3->D3_DTVALID
		(cIdTbl)->D3_EMISSAO 	:= SD3->D3_EMISSAO
		(cIdTbl)->ADVICENUMB	:= cNumAdvice
		DBCommit()
	Endif
	(cIdTbl)->(DbCloseArea())

Return 


/*/{Protheus.doc} sfDelete
//Função para deletar registro na tabela de controle de integração
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return Nil

@type function
/*/
Static Function sfDelete(cInAdvice)

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD3_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos   
	dbSetIndex(cD1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta
	
	While !Eof()
		cInAdvice	:= (cIdTbl)->ADVICENUMB
		RecLock((cIdTbl),.F.)  
		(cIdTbl)->(DBDelete()) 
		(cIdTbl)->(DBCommit())	
		DbSkip()
	Enddo
	(cIdTbl)->(DbCloseArea())

Return 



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

/*/{Protheus.doc} CompStru
//Função de comparação da Estrutura da tabela no Banco de Dados com o Dicionário de dados 
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return lUnlike, Logico, Se houve alteração ou não estrutura  
@param aTarget, array, Array com o dicionário de dados no Banco de Dados
@param aSource, array, Array com o dicionário de dados Novo 
@type function
/*/
Static Function CompStru(aTarget,aSource)
	
	// Variável Lógica
	Local lUnlike	:= .F.
	// Variável Numérica
	Local nI		:= 0
	Local nPos		:= 0
	Local nIntS, nIntT
	
	For nI := 1 To Len( aTarget )
		nPos := Ascan( aSource, { |x| AllTrim( x[1] ) == AllTrim( aTarget [nI][1]) } )
		If ( nPos == 0 )
			lUnlike	:= .T.
		Else
			nIntS := aSource[nPos,3]-aSource[nPos,4]
			nIntT := aTarget[ni,3]-aTarget[ni,4]
			If aSource[npos,2] != "N"
				nIntS := aSource[nPos,3]
			EndIf
			If aTarget[ni,2] != "N"
				nIntT := aTarget[ni,3]
			EndIf
			If ( aSource [nPos][2] == aTarget[nI][2] )
				If nIntT == nIntS
					If ( aSource [nPos][4] <> aTarget[nI][4] )
						lUnlike	:= .T.
					EndIf
				Else
					If ( nIntS > nIntT )

					EndIf
					lUnlike	:= .T.
				EndIf
			Else
				lUnlike	:= .T.
			EndIf
		EndIf
		If ( lUnlike )
			Exit
		EndIf
	Next
	If ( ! lUnlike )
		For nI := 1 To Len( aSource )
			nPos := Ascan( aTarget, { |x| AllTrim( x[1] ) == AllTrim( aSource [nI][1]) } )
			If ( nPos == 0 )
				lUnLike := .T.
			EndIf
		Next
	EndIf

Return( lUnlike )
