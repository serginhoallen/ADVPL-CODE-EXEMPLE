#include 'protheus.ch'
#include 'parmtype.ch'
#include 'topconn.ch'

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
	
	Local	aAreaOld		:= GetArea()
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
	Local	aReturn			:= {}
	Local	aOps
	Local	aElem
	Local	aLin
	// Variáveis Caractere
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() 
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS 
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "SparkOrderkBean?wsdl"
	// Variáveis Numéricas de Loops
	Local	iZ, iP, iX 
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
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

	xRet := oWsdl:SetOperation( "insertKeyInvoiceInCurtomerOrder" )

	If !xRet 
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F. 
	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_createorderfull.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= 	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+=  	'<spar:insertKeyInvoiceInCurtomerOrder>'	

	// (String) username: usuário, exemplo: “admin”;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<username>'+cWsUsr+'</username>'

	// (String) password: senha, exemplo: “admin”;
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<password>'+cWsPsw+'</password>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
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


	//ConOut("---------------------")
	//ConOut("SendSoapMsg - insertKeyInvoiceInCurtomerOrder")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	cTime	+= 	cSoapMsg 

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
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F. 
	Endif

	aElem := StrTokArr(oWsdl:GetParsedResponse(),chr(10))

	VarInfo("aElem",aElem)

	For iX := 1 To Len(aElem)
		aLin	:= StrTokArr(aElem[iX]+":",":")
		//VarInfo("aLin",aLin)
		If aElem[iX] == '	return:' .And. aLin[2] == "true"
			cTime	+= CRLF+CRLF+"ORDEM DE SEPARAÇÃO ATUALIZADA COM SUCESSO!"+CRLF+CRLF
		Endif
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T. 




User Function AGWMST11()
	Local	cChv	:= "35190206698091000590550010002137351009384855"
	Local	cPedOrd	:= "052133"

	RpcSetEnv("01","0101","spark","spark#77","FAT"/*cEnvMod*/,/*cFunName*/,{"SX2","SM0","SF2","SD2"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,.T./*lOpenSX*/)


	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xfilial("SF2")+"556159   "+"1  ")
	
	DbSelectArea("SC9")
	DbSetOrder(6)//C9_FILIAL+C9_SERIENF+C9_NFISCAL+C9_CARGA+C9_SEQCAR
	DbSeek(xfilial("SC9")+"1  "+"556159   ")

	U_AGWMSA11(SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_CHVNFE,SC9->C9_PEDIDO)
	//StartJob("U_AGWMSA11",GetEnvServer(),.F./*lWait*/,SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_CHVNFE,cPedOrd/*pedido*/ ,.T./*lSetEnv*/,cEmpAnt,cFilAnt)

	//U_AGWMSA12()
	
Return 


Static Function sfNoAcento(cString)

Return sfAjust(cString,.F./*lOutJson*/)

Static Function sfOld()
	Local 		cChar  		:= ""
	Local 		nX     		:= 0
	Local 		nY     		:= 0
	Local 		cVogal 		:= "aeiouAEIOU"
	Local 		cAgudo 		:= "áéíóú"+"ÁÉÍÓÚ"
	Local 		cCircu 		:= "âêîôû"+"ÂÊÎÔÛ"
	Local 		cTrema 		:= "äëïöü"+"ÄËÏÖÜ"
	Local 		cCrase 		:= "àèìòù"+"ÀÈÌÒÙ"
	Local 		cTio   		:= "ãõÃÕ"
	Local 		cCecid 		:= "çÇ"
	Local		cOutros		:= "ºªº"+Chr(186)+Chr(127)
	Local 		cCrlf	 	:= Chr(13)
	Local 		cRet		:= Chr(10)
	Local 		cBuffer		:= cString
	Local		cOut		:= ""

	For nX:= 1 To Len(cString)
		cChar := SubStr(cString, nX, 1)
		IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase+cCrlf +cRet
			nY:= At(cChar,cAgudo)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCircu)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTrema)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCrase)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTio)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr("aoAO",nY,1))
			EndIf
			nY:= At(cChar,cCecid)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr("cC",nY,1))
			EndIf
			nY:= At(cChar,cCrlf)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,"")
			EndIf
			nY:= At(cChar,cRet)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,"")
			EndIf
			nY:= At(cChar,cOutros)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar," ")
			EndIf		
		Endif

	Next
	// Remove de forma forçada o caractere 
	cOut	:= EncodeUtf8(cString)
	If cOut <> Nil 
		cBuffer := cOut
	Else
		cBuffer	:= StrTran(cBuffer,"Nº","N ")
		cBuffer	:= StrTran(cBuffer,"&",".")

		cBuffer := StrTran( cString, CRLF, " " )

		For nX:=1 To Len(cBuffer)
			cChar:=SubStr(cBuffer, nX, 1)
			If (Asc(cChar) <= 32 .Or. Asc(cChar) > 123) .and. !cChar $ '|'
				cBuffer:=StrTran(cBuffer,cChar,".")
			Endif
		Next nX
	Endif
Return cBuffer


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

	////ConOut("+------------------------------------+")
	////ConOut(cOut)
	If lOutJson
		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,2])
		Next nO
	Else
		//cOut	:= DecodeUTF8(cOut)
		////ConOut(cOut)

		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,3])
		Next nO

		cOut	:= Alltrim(Upper(cOut))
	Endif
	////ConOut(cInChar)
	////ConOut(cOut)
	////ConOut("+++------------------------------------+")

Return cOut
