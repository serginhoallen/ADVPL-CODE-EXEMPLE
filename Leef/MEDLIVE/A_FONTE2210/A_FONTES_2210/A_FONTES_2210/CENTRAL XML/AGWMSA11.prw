#include 'protheus.ch'
#include 'topconn.ch'
Static oWSDL_11A

/*/{Protheus.doc} AGWMSA11
//Efetua a atualização da Chave Eletrônica no Spark referente a Ordem de Separação
@author Marcelo Alberto Lauschner	
@since 13/08/2018
@version 1.0
@return Nil
@param cInSerie	, characters, Série da Nota Fiscal
@param cInDoc	, characters, Número da Nota Fiscal
@param cF2CHVNFE, characters, Chave Eletrônica da Nota Fiscal
@type function
/*/

User function AGWMSA11(cInSerie,cInDoc,cF2CHVNFE,cInPedido,lSetEnv,cInEmpAnt,cInFilAnt,lSendForce)

	Default		lSetEnv		:= .F.
	Default		lSendForce	:= .F.

	If lSetEnv
		RpcSetType(3)
		RpcSetEnv(cInEmpAnt,cInFilAnt)

		Sleep(10*1000) // Abertura de tabelas

		SetFunName("AGWMSA11") //+cInEmpAnt+"_"+cInFilAnt+"_"+cInSerie+cInDoc)

		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSeek(xFilial("SF2"+cInDoc+cInSerie))

		sfExec(cInSerie,cInDoc,cF2CHVNFE,cInPedido,lSendForce)

		//SetFunName("AGWMSA11"+cInEmpAnt+"_"+cInFilAnt+"_"+cInSerie+cInDoc)
		//Sleep(20000)
	Else
		sfExec(cInSerie,cInDoc,cF2CHVNFE,cInPedido,lSendForce)
	Endif

Return

Static Function sfExec(cInSerie,cInDoc,cF2CHVNFE,cInPedido,lSendForce)

	Local	aAreaOld		:= GetArea()
	Local	aAreaSF2		:= SF2->(GetArea())
	Local	aAReaSA1		:= SA1->(GetArea())

	Local	lIntSpark		:= GetNewPar("MVSPARKINT",.T.) 					//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
	Local	cEspNfInt		:= GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cTipNfInt		:= GetNewPar("MVSPARKTPN","N#D#B")				//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cFilExeWms		:= GetNewPar("MVSPARKFIL","01001001")  			//  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
	Default	cInPedido		:= ""

	// Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
	If !lIntSpark
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica no parâmetro MVSPARKFI se a
	If !(cFilAnt $ cFilExeWms)
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica se espécie da nota deve ser integrado ao WMS Spark ou não
	If !(Alltrim(SF2->F2_ESPECIE) $ cEspNfInt)
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica se o tipo de nota deve ser integrado ao WMS Spark ou não
	If !(Alltrim(SF2->F2_TIPO) $ cTipNfInt)
		RestArea(aAreaOld)
		Return
	Endif

	If SF2->F2_EMISSAO+5 >= dDataBase
		DbSelectArea("SF2")
		RecLock("SF2",.F.)
		SF2->F2_OK		:= "WSPK"
		MsUnlock()
	Endif

	If SF2->F2_TIPO $ "D#B"
		DbSelectArea("SA2")
		DbSetOrder(1)
		DbSeek(xFilial("SA2")+SF2->F2_CLIENTE+SF2->F2_LOJA)
	Else
		// Se o cliente
		If SF2->(FieldPos("F2_CLIENT"))<>0 .And. !Empty(SF2->F2_CLIENT+SF2->F2_LOJENT) .And. SF2->F2_CLIENT+SF2->F2_LOJENT<>SF2->F2_CLIENTE+SF2->F2_LOJA
			dbSelectArea("SA1")
			dbSetOrder(1)
			DbSeek(xFilial("SA1")+SF2->F2_CLIENT+SF2->F2_LOJENT)
		Else
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
		Endif
	Endif

	sfEtqOutr(cInSerie,cInDoc,cF2CHVNFE,lSendForce,cInPedido)

	RestArea(aAreaSF2)
	RestArea(aAreaSA1)
	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfEtqOutr
// 
@author Marcelo Alberto Lauschner
@since 09/02/2019
@version 1.0
@return Nil
@param cInSerie, characters, descricao
@param cInDoc, characters, descricao
@param cF2CHVNFE, characters, descricao
@type Static Function
/*/
Static Function sfEtqOutr(cInSerie,cInDoc,cF2CHVNFE,lSendForce,cInPedido)

	Local		cQry
	Local		cDadosEtiq		:= ""

	/*
	TRANSP: nome transportadora; 
	CONSUMIDOR: nome do consumidor; 
	END: endereço do Consumidor; 
	CID: Cidade do Consumidor; 
	CEP: Cep do Consumidor;       
	e aqui no final pode colocar uma descrição ou conteudo adicional da ordem, não necessita tag somente o dado).
	*/
	cQry := ""
	cQry += "SELECT C9_ORDSEP,C9_PEDIDO "
	cQry += "  FROM " + RetSqlName("SC9") + " C9  "
	cQry += " WHERE C9.D_E_L_E_T_ <> '*' "
	cQry += "   AND C9_ORDSEP <> ' ' "
	cQry += "   AND C9_NFISCAL = '" + cInDoc + "' "
	cQry += "   AND C9_SERIENF = '" + cInSerie + "'"
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
	If !Empty(cInPedido)
		cQry += "   AND C9_PEDIDO = '" + cInPedido + "' "
	Endif
	cQry += " GROUP BY C9_ORDSEP,C9_PEDIDO "
	cQry += " ORDER BY C9_ORDSEP "
	//MsgInfo(cQry)
	TCQUERY cQry NEW ALIAS "QRP"

	While !Eof()

		// Posiciona apenas uma vez na Tabela para evitar excesso de select

		DbSelectArea("SA4")
		DbSetOrder(1)
		DbSeek(xFilial("SA4")+SF2->F2_TRANSP)

		If !Empty(SF2->F2_TRANSP)
			cDadosEtiq	+= "TRANSP: " + Alltrim(sfNoAcento(A4_NREDUZ))
		Endif

		If SF2->F2_TIPO $ "D#B"


			If !Empty(cDadosEtiq)
				cDadosEtiq += ";"
			Endif
			cDadosEtiq	+= "CONSUMIDOR:" + Alltrim(sfNoAcento(SA2->A2_NOME))
			cDadosEtiq 	+= ";END:" + Alltrim(sfNoAcento(SA2->A2_END)) + " " + Alltrim(sfNoAcento(SA2->A2_COMPLEM)) + "-" + Alltrim(sfNoAcento(SA2->A2_BAIRRO))
			cDadosEtiq	+= ";CID:" + Alltrim(NoAcento(SA2->A2_MUN)) + "-" + SA2->A2_EST
			cDadosEtiq	+= ";CEP:" + SA2->A2_CEP
			cDadosEtiq	+= ";"
		Else


			If !Empty(cDadosEtiq)
				cDadosEtiq += ";"
			Endif
			cDadosEtiq	+= "CONSUMIDOR:" + Alltrim(sfNoAcento(SA1->A1_NREDUZ))
			cDadosEtiq 	+= ";END:" + Alltrim(sfNoAcento(SA1->A1_END)) + " " + Alltrim(sfNoAcento(SA1->A1_COMPLEM)) + "-" + Alltrim(sfNoAcento(SA1->A1_BAIRRO))
			cDadosEtiq	+= ";CID:" + Alltrim(sfNoAcento(SA1->A1_MUN)) + "-" + SA1->A1_EST
			cDadosEtiq	+= ";CEP:" + SA1->A1_CEP
			cDadosEtiq	+= ";"

		Endif
		//MsgInfo("Vai gravar insertkey " + (cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO) + " " + cF2CHVNFE + " " + cDadosEtiq)
		DbSelectArea("CB7")
		DbSetOrder(1) // CB7_FILIAL+CB7_ORDSEP
		DbSeek(xFilial("CB7")+QRP->C9_ORDSEP)
		IncProc("Processando ordem separação " + QRP->C9_ORDSEP)
		If Empty(CB7->CB7_NOTA) .Or. lSendForce
			// Grava os dados da chave eletronica para expedição
			//	insertKeyInvoiceInCurtomerOrder((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),cF2CHVNFE,cDadosEtiq)
		Endif
		DbSelectArea("CB7")
		DbSetOrder(1) // CB7_FILIAL+CB7_ORDSEP
		If DbSeek(xFilial("CB7")+QRP->C9_ORDSEP)
			RecLock("CB7",.F.)
			CB7->CB7_NOTA	:= cInDoc
			CB7->CB7_SERIE	:= cInSerie
			MsUnlock()
		Endif

		// Grava os dados da chave eletronica para expedição
		insertKeyInvoiceInCurtomerOrder((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),cF2CHVNFE,cDadosEtiq)

		DbSelectArea("QRP")
		QRP->(DbSkip())
	Enddo
	QRP->(DbCloseArea())

Return


/*/{Protheus.doc} insertKeyInvoiceInCurtomerOrder
//Função que executa o Webservice de atualização da Chave Eletrônica
@author Marcelo Alberto Lauschner
@since 13/08/2018
@version 1.0
@return Nil
@param cCB7ORDSEP	, characters, Número da Ordem de Separação
@param cF2CHVNFE	, characters, Número da Chave Eletrônica
@type function
/*/
Static Function insertKeyInvoiceInCurtomerOrder(cCB7ORDSEP,cF2CHVNFE,cDadosEtiq)

	// Variáveis Array
	Local	aOps
	Local	aElem
	Local	aLin
	// Variáveis Caractere
	Local	cXml
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "SparkOrderkBean?wsdl"
	// Variáveis Numéricas de Loops
	Local	iX
	// Variáveis Objeto
	Local	oXml

	Local	xRet			:= .F.
	Local 	nLoopTry		:= 0

	If oWSDL_11A == Nil
		oWSDL_11A := TWsdlManager():New()

		If GetNewPar("MVSPARKSSL",.T.)
			oWSDL_11A:lSSLInsecure := .T.
		Endif

		oWSDL_11A:SetAuthentication(cWsUsr , cWsPsw)

		While !xRet
			xRet	:= oWSDL_11A:ParseURL(cUrl)

			If !xRet
				If nLoopTry > 20
					U_MLFWLMSG( "Erro ParserURL : " + oWSDL_11A:cError  + " : " + cUrl )
					MsgAlert("Erro ParseURL: " + oWSDL_11A:cError)
					Return .F.
				Endif
				nLoopTry++
				U_MLFWLMSG( "Tentativa "+cValToChar(nLoopTry) + " de 20.Erro: " + oWSDL_11A:cError  + " : Url " + cUrl )
				Sleep(5*1000) // Aguarda 5 segundos para tentar de novo
			Endif
		Enddo


		aOps := oWSDL_11A:ListOperations()

		If Len( aOps ) == 0
			//conout( "Erro ListOperations: " + oWSDL_11A:cError )
			MsgAlert("Erro ListOperations: " + oWSDL_11A:cError)
			Return .F.
		Endif

		//VarInfo( "aOps", aOps )

		xRet := oWSDL_11A:SetOperation( "insertKeyInvoiceInCurtomerOrder" )

		If !xRet
			//conout( "Erro SetOperation: " + oWSDL_11A:cError )
			MsgAlert("Erro SetOperation: " + oWSDL_11A:cError)
			Return .F.
		Endif

	Endif


	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_createorderfull.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= 	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+=  	'<spar:insertKeyInvoiceInCurtomerOrder>'

	// (String) username: usuário, exemplo: “admin”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<username>'+cWsUsr+'</username>'

	// (String) password: senha, exemplo: “admin”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<password>'+cWsPsw+'</password>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<clientRef>'+cClientNumber+'</clientRef>'

	//(String) externalNumber:
	cSoapMsg	+= 		'<externalNumber>'+Alltrim(cCB7ORDSEP)+'</externalNumber>'


	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<keyInvoice>'+Alltrim(cF2CHVNFE)+'</keyInvoice>'

	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<addContent>'+Alltrim(cDadosEtiq)+'</addContent>'


	cSoapMsg	+= '</spar:insertKeyInvoiceInCurtomerOrder>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	// Envia a mensagem SOAP ao servidor
	xRet := oWSDL_11A:SendSoapMsg(cSoapMsg)


	If !xRet
		//conout( "Erro SendSoapMsg: " + oWSDL_11A:cError )
		MsgAlert("Erro SendSoapMsg: " + oWSDL_11A:cError)
		Return .F.
	Endif

	oXML := TXMLManager():New()

	cXml	:= oWSDL_11A:GetSoapResponse()

	If !oXML:Parse( cXML )
		//conout( "Erro oXmlParse: " + oWSDL_11A:cError )
		MsgAlert("Erro oXmlParse: " + oWSDL_11A:cError)
		Return .F.
	Endif

	aElem := StrTokArr(oWSDL_11A:GetParsedResponse(),chr(10))

	For iX := 1 To Len(aElem)
		aLin	:= StrTokArr(aElem[iX]+":",":")
		//VarInfo("aLin",aLin)
		If aElem[iX] == '	return:' .And. aLin[2] == "true"
			//	cTime	+= CRLF+CRLF+"ORDEM DE SEPARAÇÃO ATUALIZADA COM SUCESSO!"+CRLF+CRLF
		Endif
	Next

Return .T.


Static Function sfNoAcento(cString)

Return sfAjust(cString,.F./*lOutJson*/)


/*/{Protheus.doc} sfAjust
//Função para ajustar caracteres ao modelo Json
@author Marcelo Alberto Lauschner
@since 25/06/2018
@version 1.0
@return ${return}, ${return_description}
@param cInChar, characters, descricao
@param lOutJson, logical, descricao
@type function
/*/
Static Function sfAjust(cInChar,lOutJson)

	Local	cOut		:= cInChar
	Local	aOut		:= {}
	Local	nO
	Default lOutJson	:= .F.
	Aadd(aOut,{"á","\u00e1","a"})
	Aadd(aOut,{"à","\u00e0","a"})
	Aadd(aOut,{"â","\u00e2","a"})
	Aadd(aOut,{"ã","\u00e3","a"})
	Aadd(aOut,{"ä","\u00e4","a"})
	Aadd(aOut,{"Á","\u00c1","a"})
	Aadd(aOut,{"À","\u00c0","a"})
	Aadd(aOut,{"Â","\u00c2","a"})
	Aadd(aOut,{"Ã","\u00c3","a"})
	Aadd(aOut,{"Ä","\u00c4","a"})
	Aadd(aOut,{"é","\u00e9","e"})
	Aadd(aOut,{"è","\u00e8","e"})
	Aadd(aOut,{"ê","\u00ea","e"})
	Aadd(aOut,{"ê","\u00ea","e"})
	Aadd(aOut,{"É","\u00c9","e"})
	Aadd(aOut,{"È","\u00c8","e"})
	Aadd(aOut,{"Ê","\u00ca","e"})
	Aadd(aOut,{"Ë","\u00cb","e"})
	Aadd(aOut,{"í","\u00ed","i"})
	Aadd(aOut,{"ì","\u00ec","i"})
	Aadd(aOut,{"î","\u00ee","i"})
	Aadd(aOut,{"ï","\u00ef","i"})
	Aadd(aOut,{"Í","\u00cd","i"})
	Aadd(aOut,{"Ì","\u00cc","i"})
	Aadd(aOut,{"Î","\u00ce","i"})
	Aadd(aOut,{"Ï","\u00cf","i"})
	Aadd(aOut,{"ó","\u00f3","o"})
	Aadd(aOut,{"ò","\u00f2","o"})
	Aadd(aOut,{"ô","\u00f4","o"})
	Aadd(aOut,{"õ","\u00f5","o"})
	Aadd(aOut,{"ö","\u00f6","o"})
	Aadd(aOut,{"Ó","\u00d3","o"})
	Aadd(aOut,{"Ò","\u00d2","o"})
	Aadd(aOut,{"Ô","\u00d4","o"})
	Aadd(aOut,{"Õ","\u00d5","o"})
	Aadd(aOut,{"Ö","\u00d6","o"})
	Aadd(aOut,{"ú","\u00fa","u"})
	Aadd(aOut,{"ù","\u00f9","u"})
	Aadd(aOut,{"û","\u00fb","u"})
	Aadd(aOut,{"ü","\u00fc","u"})
	Aadd(aOut,{"Ú","\u00da","u"})
	Aadd(aOut,{"Ù","\u00d9","u"})
	Aadd(aOut,{"Û","\u00db","u"})
	Aadd(aOut,{"ç","\u00e7","c"})
	Aadd(aOut,{"Ç","\u00c7","c"})
	Aadd(aOut,{"ñ","\u00f1","n"})
	Aadd(aOut,{"Ñ","\u00d1","n"})
	Aadd(aOut,{"®","\u00d1","r"})
	Aadd(aOut,{"°","\u00d1"," "})
	Aadd(aOut,{"ª","\u00d1"," "})
	Aadd(aOut,{Chr(186),"\u00d1"," "})
	Aadd(aOut,{"´","\u00b4"," "})
	Aadd(aOut,{Chr(13),"\u0013"," "})
	Aadd(aOut,{Chr(10),"\u0010"," "})
	Aadd(aOut,{"/","\u0010","-"})

	Aadd(aOut,{"&","\u0026"," ","&amp;"})
	Aadd(aOut,{"<","\u0010"," ","&lt;"})
	Aadd(aOut,{">","\u0010"," ","&gt;"})
	Aadd(aOut,{'"',"\u0010"," ","&quot;"})
	Aadd(aOut,{"'","\u0027"," ","&#39;"})
	Aadd(aOut,{"Ø","\u00d8"," "," "})
	Aadd(aOut,{"½","\u00d8"," "," "})
	Aadd(aOut,{Chr(150),"\u00d1"," "})

	////conout("+------------------------------------+")
	////conout(cOut)
	If lOutJson
		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,2])
		Next nO
	Else
		//cOut	:= DecodeUTF8(cOut)
		////conout(cOut)

		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,3])
		Next nO

		cOut	:= Alltrim(Upper(cOut))
	Endif
	////conout(cInChar)
	////conout(cOut)
	////conout("+++------------------------------------+")

Return cOut
