#include 'totvs.ch'

Static oWSDL_03A
Static oWSDL_03B
/*/{Protheus.doc} CrtTbl03
Rotina ponte para resolver o problema de chamadas de staticcall na 33
@type function
@version   1
@author Machado
@since 15/12/22
/*/
User function CrtTbl03
   sfCreateTbl()
Return

/*/{Protheus.doc} AGWMSA03
//Função para gerar os avisos de recebimento de mercadoria no WMS Spark
@author Marcelo Alberto Lauschner
@since 24/06/2018
@version 1.0
@return Nil
@param nInOpc		, numeric	, Opção - Inclusão/Alteração/Exclusão
@param cF1CHVNFE	, characters, Chave Eletrônica
@param cKeySD1		, characters, Chave única da SD1 - Filial+Nota+Série+Fornecedor+Loja+Tipo NF+Produto+Item
@param cD1COD		, characters, Código do Produto
@param nD1QUANT		, numeric	, Quantidade
@param cD1LOTECTL	, characters, Lote do Produto recebido via XML
@param dC7DATPRF	, date		, Data Prevista de recebimento
@param dD1DTVALID	, date		, Data de Validade
@type function
/*/
User function AGWMSA03(nInOpc,cF1CHVNFE,cKeySD1,cD1COD,nD1QUANT,cD1LOTECTL,dC7DATPRF,dD1DTVALID)

	Local	aAreaOld		:= GetArea()
	Local	lIntSpark		:= GetNewPar("MVSPARKINT",.T.) 					//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
	Local	cEspNfInt		:= GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cTipNfInt		:= GetNewPar("MVSPARKTPN","N#D#B")				//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cFilExeWms		:= GetNewPar("MVSPARKFIL","01001001")  			//  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
	Local	cNumAdvice		:= ""
	Local	cInTypeNf		:= ""

	// Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
	If !lIntSpark
		Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica no parâmetro MVSPARKFI se a
	If !(cFilAnt $ cFilExeWms)
		//Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica se espécie da nota deve ser integrado ao WMS Spark ou não
	If !(Alltrim(SF1->F1_ESPECIE) $ cEspNfInt)
		Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKEPN' configurado para apenas aceitar notas de entrada de Espécie '"+cEspNfInt+"'. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica se o tipo de nota deve ser integrado ao WMS Spark ou não
	If !(Alltrim(SF1->F1_TIPO) $ cTipNfInt)
		Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKTPN' configurado para apenas aceitar notas de entrada de tipo '"+cTipNfInt+"'. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return
	Endif


	// Função que verifica se a tabela existe no Banco de Dados
	sfCreateTbl()

	// Envia Tag especicífica
	cInTypeNf	:= IIf(SF1->F1_TIPO $ "B#D","Type:Devolucao;",Iif(SF1->F1_TIPO == "N","Type:N;",""))

	// Inclusão
	If nInOpc == 3
		// Efetua a chamada do Webservice da integração e se foi integrado com sucesso atualiza a tabela no ERP de que houe a integração
		If sfUpdateAdvice(cF1CHVNFE,cKeySD1,cD1COD,nD1QUANT,cD1LOTECTL,dC7DATPRF,dD1DTVALID,@cNumAdvice,cInTypeNf)
			// Função que insere o registro na tabela de controle de Integração T_SPARK_SD199
			sfInsert(cNumAdvice)
		Endif
	ElseIf  nInOpc == 4
		// Efetua a chamada do Webservice da integração e se foi integrado com sucesso atualiza a tabela no ERP de que houe a integração
		If sfUpdateAdvice(cF1CHVNFE,cKeySD1,cD1COD,nD1QUANT,cD1LOTECTL,dC7DATPRF,dD1DTVALID,@cNumAdvice,cInTypeNf)
			// Função que insere o registro na tabela de controle de Integração T_SPARK_SD199
			sfUpdate(cNumAdvice)
		Endif

	ElseIf  nInOpc == 5
		// Efetua a chamada do Webservice da integração e se foi integrado com sucesso atualiza a tabela no ERP de que houe a integração
		If sfDeleteAdvice(cKeySD1,cF1CHVNFE)
			// Função que insere o registro na tabela de controle de Integração T_SPARK_SD199
			sfDelete()
		Endif
	Endif
Return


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
Static Function sfUpdateAdvice(cF1CHVNFE,cKeySD1,cD1COD,nD1QUANT,cD1LOTECTL,dC7DATPRF,dD1DTVALID,cInAdvice,cInTypeNf)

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
	Local	oXml
	Local	xRet			:= .F.
	Local 	nLoopTry		:= 0

	Default	dD1DTVALID		:= cDtValid // "2018-11-10T00:00:00"
	Default dC7DATPRF		:= cDtValid // "2018-11-10T00:00:00"
	If oWSDL_03A == Nil
		oWSDL_03A	:= TWsdlManager():New()

		If GetNewPar("MVSPARKSSL",.T.)
			oWSDL_03A:lSSLInsecure := .T.
		Endif

		oWSDL_03A:SetAuthentication(cWsUsr , cWsPsw)

		While !xRet
			xRet	:= oWSDL_03A:ParseURL(cUrl)

			If !xRet
				If nLoopTry > 30
					U_MLFWLMSG( "Erro ParserURL : " + oWSDL_03A:cError  + " : " + cUrl )
					MsgAlert("Erro ParseURL: " + oWSDL_03A:cError)
					Return .F.
				Endif
				nLoopTry++
				U_MLFWLMSG( "Tentativa "+cValToChar(nLoopTry) + " de 30.Erro: " + oWSDL_03A:cError  + " : Url " + cUrl )
				Sleep(5*1000) // Aguarda 5 segundos para tentar de novo
			Endif
		Enddo

		aOps := oWSDL_03A:ListOperations()

		If Len( aOps ) == 0
			FWLogMsg("ERROR"	,"ManageAdviceWSBean"	,'1'	   ,FunName(),,"AGWMSA03",   "Erro ListOperations: " + oWsdl:cError )
			MsgAlert("Erro ListOperations: " + oWSDL_03A:cError)
			Return .F.
		Endif
		//VarInfo( "aOps", aOps )
		//Busca aviso para chegada de mercadoria com base nas informações inseridas, se existir, atualiza as informações, caso contrário cria um novo aviso.
		xRet := oWSDL_03A:SetOperation( "updateAdvice" )

		If !xRet
			//conout( "Erro SetOperation: " + oWSDL_03A:cError )
			MsgAlert("Erro SetOperation: " + oWSDL_03A:cError)
			Return .F.
		Endif

	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_advice.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= '<soapenv:Body>'
	cSoapMsg	+= 	'<man:updateAdvice>'
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<arg0>'

	cSoapMsg	+= 			'<!--Optional:-->'
	// (String) additionalContent: conteúdo adicional a ser inserido
	cSoapMsg	+= 			'<additionalContent>'+Alltrim(cInTypeNf)+'</additionalContent>'

	// (String) adviceNumber: número do aviso. Se informado busca um existente, caso contrário cria um novo
	//cSoapMsg	+= 			'<!--Optional:-->'
	//cSoapMsg	+= 			'<adviceNumber></adviceNumber>'

	// (Date) bestBeforeEnd: validade
	If !Empty(dD1DTVALID)
		cSoapMsg	+= 			'<!--Optional:-->'
		cSoapMsg	+= 			'<bestBeforeEnd>'+ sfDTOSXml(dD1DTVALID)+'</bestBeforeEnd>'
	Endif

	// (String) clientNumber: número do cliente, exemplo: “System”
	cSoapMsg	+= 			'<clientNumber>'+cClientNumber+'</clientNumber>'

	// (Date) expectedDelivery: data de entrega esperada do produto
	If !Empty(dC7DATPRF)
		cSoapMsg	+= 			'<!--Optional:-->'
		cSoapMsg	+= 			'<expectedDelivery>'+ sfDTOSXml(dC7DATPRF)+'</expectedDelivery>'
	Endif

	// (String) externalAdviceNumber: número externo do aviso. Se informado busca um existente, caso contrário cria um novo;
		cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<externalAdviceNumber>'+Alltrim(cKeySD1)+'</externalAdviceNumber>'

	// (String) externalId: Identificador externo do aviso. Se informado busca um existente, caso contrário cria um novo
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<externalId>'+Alltrim(cF1CHVNFE)+'</externalId>'

	// (String) itemNumber: número do produto, exemplo: “14006411”
	cSoapMsg	+= 			'<itemNumber>'+Alltrim(cD1COD)+'</itemNumber>'

	// (int) lockType: bloqueio. Ex: 0, 1..
	cSoapMsg	+= 			'<lockType>'+Iif(cInTypeNf == "Type:Devolucao;", "-1", "1")+'</lockType>'

	// (String) lotNumber: número do lote. Permite ser nulo;
		If !Empty(cD1LOTECTL)
		cSoapMsg	+= 			'<!--Optional:-->'
		cSoapMsg	+= 			'<lotNumber>'+Alltrim(cD1LOTECTL)+'</lotNumber>'
	Endif

	// (String) madeToOrder: estoque especial.
	//cSoapMsg	+= 			'<!--Optional:-->'
	//cSoapMsg	+= 			'<madeToOrder></madeToOrder>'

	// (BigDecimal) notifiedAmount: quantidade informada do produto
	cSoapMsg	+= 			'<notifiedAmount>'+cValToChar(nD1QUANT)+'</notifiedAmount>'

	cSoapMsg	+= 		'</arg0>'
	cSoapMsg	+= 	'</man:updateAdvice>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	// Envia a mensagem SOAP ao servidor
	xRet := oWSDL_03A:SendSoapMsg(cSoapMsg)


	If !xRet
		//conout( "Erro SendSoapMsg: " + oWSDL_03A:cError )
		MsgAlert("Erro SendSoapMsg: " + oWSDL_03A:cError)
		Return .F.
	Endif

	oXML := TXMLManager():New()
	cXml	:= oWSDL_03A:GetSoapResponse()

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	If !oXML:Parse( cXML )
		//conout( "Erro oXmlParse: " + oWSDL_03A:cError )
		MsgAlert("Erro oXmlParse: " + oWSDL_03A:cError)
		Return .F.
	Endif

	sfDebugXml(oXML,@aReturn,"return")

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ],"aReturn")
		cInAdvice	:= aReturn[iZ]
		//return:AVIS 000016
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()

Return .T.


/*/{Protheus.doc} sfDeleteAdvice
//Função para Deletar o Aviso de Recebimento
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return logical		, Retorna .T./.F. se o aviso foi excluído
@param cKeySD1		, characters	, Chave da SD1 para efetuar a exclusão
@type function
/*/
Static Function sfDeleteAdvice(cKeySD1,cF1Chave)

	Local	aReturn			:= {}
	Local	cSoapMsg		:= ""
	Local	aOps
	Local	xRet			:= .F.
	Local 	nLoopTry		:= 0
	Local	oXml
	Local	cXml

	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "ManageAdviceWSBean?wsdl"

	If oWSDL_03B == Nil
		oWSDL_03B	:= TWsdlManager():New()

		If GetNewPar("MVSPARKSSL",.T.)
			oWSDL_03B:lSSLInsecure := .T.
		Endif

		oWSDL_03B:SetAuthentication(cWsUsr , cWsPsw)

		While !xRet
			xRet	:= oWSDL_03B:ParseURL(cUrl)

			If !xRet
				If nLoopTry > 20
					U_MLFWLMSG( "Erro ParserURL : " + oWSDL_03B:cError  + " : " + cUrl )
					MsgAlert("Erro ParseURL: " + oWSDL_03B:cError)
					Return .F.
				Endif
				nLoopTry++
				U_MLFWLMSG( "Tentativa "+cValToChar(nLoopTry) + " de 20.Erro: " + oWSDL_03B:cError  + " : Url " + cUrl )
				Sleep(5*1000) // Aguarda 5 segundos para tentar de novo
			Endif
		Enddo

		aOps := oWSDL_03B:ListOperations()

		If Len( aOps ) == 0
			//conout( "Erro ListOperations: " + oWSDL_03B:cError )
			MsgAlert("Erro ListOperations: " + oWSDL_03B:cError)
			Return .F.
		Endif
		//VarInfo( "aOps", aOps )
		//Busca aviso para chegada de mercadoria com base nas informações inseridas, se existir, atualiza as informações, caso contrário cria um novo aviso.
		xRet := oWSDL_03B:SetOperation( "deleteAdvice" )

		If !xRet
			//conout( "Erro SetOperation: " + oWSDL_03B:cError )
			MsgAlert("Erro SetOperation: " + oWSDL_03B:cError)
			Return .F.
		Endif

	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_advice.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= '<soapenv:Body>'
	cSoapMsg	+= 	'<man:deleteAdvice>'
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<arg0>'
	cSoapMsg	+= 			'<!--Optional:-->'

	// (String) adviceNumber: número do aviso
	cSoapMsg	+= 			'<adviceNumber></adviceNumber>'

	// (String) clientNumber: número do cliente, exemplo: “System”;
		cSoapMsg	+= 			'<clientNumber>'+cClientNumber+'</clientNumber>'


	// (String) externalAdviceNumber: número externo do aviso. Se informado busca um existente, caso contrário cria um novo;
		cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<externalAdviceNumber>'+Alltrim(cKeySD1)+'</externalAdviceNumber>'


	// (String) externalId: Identificador externo do aviso. Se informado busca um existente, caso contrário cria um novo
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<externalId>'+Alltrim(cF1Chave)+'</externalId>'
	cSoapMsg	+= 		'</arg0>'
	cSoapMsg	+= 	'</man:deleteAdvice>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	// Envia a mensagem SOAP ao servidor
	xRet := oWSDL_03B:SendSoapMsg(cSoapMsg)


	If !xRet
		//conout( "Erro SendSoapMsg: " + oWSDL_03B:cError )
		MsgAlert("Erro SendSoapMsg: " + oWSDL_03B:cError)
		Return .F.
	Endif

	oXML := TXMLManager():New()
	cXml	:= oWSDL_03B:GetSoapResponse()


	If !oXML:Parse( cXML )
		//conout( "Erro oXmlParse: " + oWSDL_03B:cError )
		MsgAlert("Erro oXmlParse: " + oWSDL_03B:cError)
		Return .F.
	Endif

	sfDebugXml(oXML,@aReturn,"return")

	// Exibe os retornos
	//For iZ := 1 To Len(aReturn)
	//	MsgAlert(aReturn[iZ],"aReturn")
	//Next

	//cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//MsgAlert(cTime)

Return .T.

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



/*/{Protheus.doc} sfCreateTbl
//Função que verifica se a tabela auxiliar de controle da integração existe no Banco de dados e a cria se necessário
@author Marcelo Alberto Lauschner
@since 24/06/2018
@version 1.0
@return  Nil

@type function
/*/
Static Function sfCreateTbl()

	Local	cIdTbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local	aDbStruc 	:= {}
	Local	aArqStruAux	:= {}
	Local 	cRDD 		:= "TOPCONN"
	Local	cIXChave	:= ""
	Local 	aCpoSX3
	Local 	nPos

	aCpoSX3:= FwSX3Util():GetAllFields('SD1')

	// Verifica se a Tabela existe no Banco de dados
	//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_FILIAL'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_DOC'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_SERIE'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_FORNECE'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_LOJA'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_COD'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_ITEM'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_QUANT'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_QTDCONF'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_LOTECTL'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_DTVALID'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'D1_DTDIGIT'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})


	aCpoSX3:= FwSX3Util():GetAllFields('SF1')
	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'F1_CHVNFE'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	// adviceNumber - WMS
	Aadd(aDbStruc,{"ADVICENUMB"	,"C"		 ,30			 ,0				})

	// adviceNumber - WMS
	Aadd(aDbStruc,{"FINISHED"	,"C"		 ,30			 ,0				})

	DbSelectArea("SIX")
	DbSetOrder(1)
	DbSeek("SD1"+"1")
	cIXChave	:= SIX->CHAVE

	// Verifica se a Tabela existe no Banco de dados
	/*If __cUserId == "000000"
		If MsgYesNo("Limpar tabela " + cIdTbl)
			TCDelFile(cIdTbl)
		Endif
	Endif	
	*/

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

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cD1Tbl+"1")		 //acrescenta a ordem de indice para a área aberta

	If DbSeek(SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM))

	Else
		(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->D1_FILIAL 	:= SD1->D1_FILIAL
		(cIdTbl)->D1_DOC 		:= SD1->D1_DOC
		(cIdTbl)->D1_SERIE 		:= SD1->D1_SERIE
		(cIdTbl)->D1_FORNECE 	:= SD1->D1_FORNECE
		(cIdTbl)->D1_LOJA 		:= SD1->D1_LOJA
		(cIdTbl)->D1_COD 		:= SD1->D1_COD
		(cIdTbl)->D1_ITEM 		:= SD1->D1_ITEM
		(cIdTbl)->D1_QUANT 		:= SD1->D1_QUANT
		(cIdTbl)->D1_QTDCONF 	:= 0
		(cIdTbl)->D1_LOTECTL 	:= SD1->D1_LOTECTL
		(cIdTbl)->D1_DTVALID 	:= SD1->D1_DTVALID
		(cIdTbl)->D1_DTDIGIT 	:= SD1->D1_DTDIGIT
		(cIdTbl)->F1_CHVNFE 	:= SF1->F1_CHVNFE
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

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cD1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta

	If DbSeek(SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM))
		RecLock((cIdTbl),.F.)
		(cIdTbl)->D1_QUANT 		:= SD1->D1_QUANT
		(cIdTbl)->D1_QTDCONF 	:= 0
		(cIdTbl)->D1_LOTECTL 	:= SD1->D1_LOTECTL
		(cIdTbl)->D1_DTVALID 	:= SD1->D1_DTVALID
		(cIdTbl)->D1_DTDIGIT 	:= SD1->D1_DTDIGIT
		(cIdTbl)->F1_CHVNFE 	:= SF1->F1_CHVNFE
		(cIdTbl)->ADVICENUMB	:= cNumAdvice
		(cIdTbl)->(DBCommit())
	Else
		(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->D1_FILIAL 	:= SD1->D1_FILIAL
		(cIdTbl)->D1_DOC 		:= SD1->D1_DOC
		(cIdTbl)->D1_SERIE 		:= SD1->D1_SERIE
		(cIdTbl)->D1_FORNECE 	:= SD1->D1_FORNECE
		(cIdTbl)->D1_LOJA 		:= SD1->D1_LOJA
		(cIdTbl)->D1_COD 		:= SD1->D1_COD
		(cIdTbl)->D1_ITEM 		:= SD1->D1_ITEM
		(cIdTbl)->D1_QUANT 		:= SD1->D1_QUANT
		(cIdTbl)->D1_QTDCONF 	:= 0
		(cIdTbl)->D1_LOTECTL 	:= SD1->D1_LOTECTL
		(cIdTbl)->D1_DTVALID 	:= SD1->D1_DTVALID
		(cIdTbl)->D1_DTDIGIT 	:= SD1->D1_DTDIGIT
		(cIdTbl)->F1_CHVNFE 	:= SF1->F1_CHVNFE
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
Static Function sfDelete()

	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro

	DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cD1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta
	If DbSeek(SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM))
		RecLock((cIdTbl),.F.)
		(cIdTbl)->(DBDelete())
		(cIdTbl)->(DBCommit())
	Endif
	(cIdTbl)->(DbCloseArea())

Return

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
		//cTextOut += "Name: " + oXML:CNAME + CRLF
		//cTextOut += "Path: " + oXML:CPATH + CRLF
		//cTextOut += "Value: " + oXML:CTEXT + CRLF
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
				//cTextOut += "Error not possible, once it came from a parent" + CRLF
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
