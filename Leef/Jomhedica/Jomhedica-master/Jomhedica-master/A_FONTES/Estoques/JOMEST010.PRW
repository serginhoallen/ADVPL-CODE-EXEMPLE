#Include "protheus.ch"

User Function JOMEST010

	Local oDlg     as Object

	Local aDadosSOAP as array // contem a contagem acumulada do inventário
	Local cArmazem as String
	Local cLote    as String
	Local cProduto as String
	Local cDoc     as string
	Local cIdSPK   as string
	Local cRotinas as string

	Local dDtValid as date
	Local dEmissao as date

	Local nQuant   as numeric
	Local nOpca    as Numeric
	Local i1,n2    as numeric

	Local lRastro  as logical

	aDadosSOAP := {}
	Pergunte("JOMEST010",.F.)

	DEFINE MSDIALOG oDlg FROM  96,4 TO 355,625 TITLE OemToAnsi("Integração Inventário - SPARK/PROTHEUS ") PIXEL	//"Acerto do Invent rio"
	@ 18, 9 TO 99, 300 LABEL "" OF oDlg  PIXEL
	@ 29, 15 Say OemToAnsi("Esta rotina irá gerar ajustes de inventário baseado ") SIZE 275, 10 OF oDlg PIXEL	//"Este programa ir  gerar movimenta‡”es de ajuste para corrigir o saldo do estoque."
	@ 38, 15 Say OemToAnsi("na contagem realizada pelo sistema SPARK,") SIZE 275, 10 OF oDlg PIXEL	//"Estas movimenta‡”es ser„o baseadas nas contagens realizadas e cadastradas na Rotina Invent rio."
	@ 48, 15 Say OemToAnsi("para posteriomente efetuar o ajuste na execução do ajuste de inventário.") SIZE 275, 10 OF oDlg PIXEL	//"O programa dever  gerar uma Requisi‡„o ou uma Devolu‡„o autom tica, dependendo da diferen‡a encontrada."
	@ 78, 15 Say OemToAnsi("")      SIZE 275, 10 OF oDlg PIXEL	// STR0008 "Se o almoxarifado inventariado for o almoxarifado do CQ, sera considerada como quantidade em estoque "
	@ 88, 15 Say OemToAnsi("")      SIZE 100, 10 OF oDlg PIXEL	// STR0009 "a quantidade rejeitada."

	DEFINE SBUTTON FROM 108,209 TYPE 5 ACTION Pergunte("JOMEST010",.T.)  ENABLE OF oDlg
	DEFINE SBUTTON FROM 108,238 TYPE 1 ACTION (nOpca:=1,oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 108,267 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	//DEFINE SBUTTON FROM 108,180 TYPE 15 ACTION ProcLogView() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg

	if nOpca == 1

		/*DBSelectArea("SB1")

		DBSetOrdeR(1)
		DBGotop()

		While !eof()
			FWMsgRun( , {|| sfGetByArticle(SB1->B1_COD,@aDadosSOAP)},"Integração Inventário",;
				"Lendo Contagem do WMS: " +LEFT(SB1->B1_DESC,10) )

			DBSkip()
		End*/

		FWMsgRun( , {|| sfGetInvAmtList(@aDadosSOAP)},"Integração Inventário","Lendo Contagem do WMS..." )
		Processa({|| GravaSB7(aDadosSOAP)},"Integração Inventário","Gravando Inventário...")

	endif

Return

Static Function GravaSB7(aDadosSOAP)
local n2
local i1

	ProcRegua(len(aDadosSOAP))

	//Processa inventario de acordo com informacoes acumuladas do array
	For i1 :=  1 to Len(aDadosSOAP)

		cArmazem := "01" //aDadosSOAP[i1,13]
		cLote    := aDadosSOAP[i1,3]
		cProduto := aDadosSOAP[i1,1]
		dEmissao :=  if(empty(MV_PAR03),ddatabase,MV_PAR03)
		cDoc     := GetSxeNum("SB7","B7_DOC")

		dDtValid :=  aDadosSOAP[i1,9]
		nQuant   := aDadosSOAP[i1,6]  //disponível

		lRastro  := Rastro(cProduto)
		lLocaliz := Localiza(cProduto)
		cRotina  := "JOMEST010"

		aInventario := {}
		aadd(aInventario, {"B7_COD", cProduto 	, nil})
		aadd(aInventario, {"B7_LOCAL", cArmazem	, nil}) //RetCampo("B7_LOCAL",oXMLRets:_LIST:_LOCATION:TEXT)
		aadd(aInventario, {"B7_QUANT", nQuant	, nil})
		aadd(aInventario, {"B7_DOC", cDoc		, nil})
		aadd(aInventario, {"B7_DATA",dEmissao 	, nil})
		if lRastro
			aadd(aInventario, {"B7_LOTECTL", cLote	, nil})
			aadd(aInventario, {"B7_DTVALID",dDtValid, nil})
		endif
		aadd(aInventario, {"INDEX",1 	, nil})

		DBSelectArea("SB1")
		DBSetOrder(1)
		DBSeek( xFilial("SB1")+ cProduto )

		DBSelectArea("SB7")
		DBSetOrder(1) // B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOCALIZ+B7_NUMSERI+B7_LOTECTL+B7_NUMLOTE+B7_CONTAGE
		If MSSeek(xFilial("SB7")+DTOS(dEmissao)+cProduto+cArmazem+Padr("",Tamsx3("B7_LOCALIZ")[1]) +;
				Padr(" ",TamSX3("B7_NUMSERI")[1])+Padr(IIf(lRastro,cLote," "),TamSX3("B7_LOTECTL")[1])+;
				Padr(" ",TamSX3("B7_NUMLOTE")[1]) )

			If SB7->B7_STATUS <> "2"
				Reclock("SB7",.F.)
				SB7->B7_QUANT := nQuant
				MSUnlock()
			Endif

			Conout(" Chave ALTERACAO: " + DTOS(dEmissao) + cProduto + cArmazem + cDoc + cLote + "\n")
			nOperacao := 4 //alterar
			Loop // despreza alteracao
		Else
			Conout(" Chave INCLUSAO: " + DTOS(dEmissao) + cProduto + cArmazem + cDoc + cLote + "\n")
			nOperacao := 3 //incluir
		Endif

		lMsErroAuto :=  .f.

		if nQuant > 0
			MSExecAuto({|x,y,z| mata270(x,y,z)},aInventario,.F.,nOperacao)
		endif

		if lMsErroAuto
			aLog := GetAutoGRLog()
			cFault := ""
			for n2:= 1 to Len(aLog)
				conout(aLog[n2])
				cFault += aLog[n2]
			Next
//			StaticCall(WSXSPARK,U_GravaZX3,"SB7","4",cFault,xFilial("SB7")+aInventario[1,2]+ aInventario[2,2]+dtos(aInventario[5,2]),cRotina)  // revisar chave
			U_GravaZX3("SB7","4",cFault,xFilial("SB7")+aInventario[1,2]+ aInventario[2,2]+dtos(aInventario[5,2]),cRotina)  // revisar chave
		else
//			StaticCall(WSXSPARK,GravaZX3,"SB7","6","Execução Realizada com sucesso.",xFilial("SB7")+aInventario[1,2]+ aInventario[2,2]+dtos(aInventario[5,2]),cRotina)  // revisar chave
			U_GravaZX3("SB7","6","Execução Realizada com sucesso.",xFilial("SB7")+aInventario[1,2]+ aInventario[2,2]+dtos(aInventario[5,2]),cRotina)  // revisar chave

		endif
		IncProc()
	Next

Return


/*/{Protheus.doc} sfGetByArticle
Efetua a importação do inventário por Produto
@type function
@version
@author Carlos Galimberti
@since 29/06/2020
@param cInCodPrd, character, param_description
@return return_type, return_description
/*/
Static Function sfGetByArticle(cInCodPrd,aItemRet)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aElem			:= {}
	Local	aLin			:= {}
	// Variáveis Caractere bla bla bla
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time()
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MV_SPKClie","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MV_USPARK","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS

	Local	cWsPsw			:= GetNewPar("MV_PSWSPAR","spk123#")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MV_URLSPAR","http://172.16.10.7:8080")	// Criar o parâmetro se necessário para alterações de hospedagem

	Local	cUrl			:= cUrlWsSpark + "/webservice/QueryInventoryBean?wsdl"
	Local	cTpPrdInt		:= ""//GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cMensagem		:= ""
	Local	cAssunto		:= ""
	Local	cQry
	// Variáveis Numéricas de Loops
	Local	iZ, iP,iX
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	//Variáveis Indefinidas
	Local	xRet

	Private	aBlqSB1			:= {}

	oWsdl:lSSLInsecure 	   := .T.   // assis 310322 1534 
	oWsdl:SetAuthentication(cWsUsr , cWsPsw)
	ConOUt(cUrl)
	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet
		Conout( "Erro ParserURL: " + oWsdl:cError )
		MsgAlert("Erro ParseURL: " + oWsdl:cError)
		Return .F.
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		ConOut( "Erro ListOperations: " + oWsdl:cError )
		MsgAlert("Erro ListOperations: " + oWsdl:cError)
		Return .F.
	Endif

	//VarInfo( "aOps", aOps )

	xRet := oWsdl:SetOperation( "getInventoryByArticle" )

	If !xRet
		Conout( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F.
	Endif


	/* Solicitação

<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">
   <soapenv:Header/>
   <soapenv:Body>
      <ws:getInventoryByArticle>
         <!--Optional:-->
         <clientRef>autopel</clientRef>
         <!--Optional:-->
         <articleRef>V2385</articleRef>
         <consolidateLot>true</consolidateLot>
      </ws:getInventoryByArticle>
   </soapenv:Body>
</soapenv:Envelope>
	*/

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">'
	cSoapMsg	+=    '<soapenv:Header/>'
	cSoapMsg	+=    '<soapenv:Body>'
	cSoapMsg	+=       '<ws:getInventoryByArticle>'
	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
		cSoapMsg	+= 		    '<!--Optional:-->'
	cSoapMsg	+= 		    '<clientRef>'+cClientNumber+'</clientRef>'

	// (String) articleRef: código do produto
	cSoapMsg	+=          '<!--Optional:-->'
	cSoapMsg	+=          '<articleRef>'+Alltrim(cInCodPrd)+'</articleRef>'
	cSoapMsg	+=          '<consolidateLot>'+IIf(!Rastro(cInCodPrd),'false','true')+'</consolidateLot>'
	cSoapMsg	+=       '</ws:getInventoryByArticle>'
	cSoapMsg	+=    '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	ConOut("---------------------")
	ConOut("SendSoapMsg - getFinishOrderInformation")
	Conout(cSoapMsg)
	ConOut("---------------------")
	//cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		//MsgAlert("Erro SendSoapMsg: " + oWsdl:cError)
		Return .F.
	Endif

	// Pega a mensagem de resposta
	ConOut("---------------------")
	ConOut("GetSoapResponse")
	oXML := TXMLManager():New()
	cXml	:= oWsdl:GetSoapResponse()

	//cTime	+= 	cXml

	Conout( cXml )

	// Pega a mensagem de resposta parseada
	ConOut("---------------------")
	ConOut("GetParsedResponse")
	ConOut( oWsdl:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	cTime	+= oWsdl:GetParsedResponse()
	ConOut("---------------------")

	If !oXML:Parse( cXML )
		ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F.
	Endif

	//MemoWrite("c:\temp\send_soap.txt",cSoapMsg + " - " + oWsdl:GetParsedResponse())

	//ShellExecute("open","c:\temp\send_soap.txt","","c:\temp\send_soap.txt",1)

	// Monta um array com a resposta parseada, considerando
	// as quebras de linha ( LF == Chr(10) )

	sfDebugXml(oXML,@aReturn,{"return","articleRef#lotRef#reserved#available#locked#advised#inStock#unit#bestBeforeEnd"})
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)


		Aadd(aItemRet,{"","","",0,0,0,0,0,CTOD(""),"",0,0,""})
		nLinWms	:= Len(aItemRet)
		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
			//MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])
			// Produto /  Lote / Em Aviso / Disponível / Validade / Bloqueado
			If aReturn[iZ,iP,1] == "advised"							// 7
				aItemRet[nLinWms,7]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "articleRef" 					// 1
				aItemRet[nLinWms,1]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "available" 						// 6
				aItemRet[nLinWms,6]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "lotRef" 						// 3
				aItemRet[nLinWms,3]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "reserved" 						// 5
				aItemRet[nLinWms,5]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "unit" 							// 2
				aItemRet[nLinWms,2]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "inStock" 						// 4
				aItemRet[nLinWms,4]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "locked" 						// 8
				aItemRet[nLinWms,8]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "bestBeforeEnd"
				aItemRet[nLinWms,9]	:= STOD(StrTran(aReturn[iZ,iP,3],"-",""))
			Endif
		Next
		aItemRet[nLinWMS,13] := SB1->B1_LOCPAD

	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.

/*/{Protheus.doc} sfGetInvAmtList
Efetua a importação do inventário por Montante de list 
@type function
@version
@author Carlos Galimberti
@since 29/06/2020
@param cInCodPrd, character, param_description
@return return_type, return_description
/*/
Static Function sfGetInvAmtList(aItemRet)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aElem			:= {}
	Local	aLin			:= {}
	// Variáveis Caractere bla bla bla
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time()
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MV_SPKClie","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MV_USPARK","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS

	Local	cWsPsw			:= GetNewPar("MV_PSWSPAR","spk123#")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MV_URLSPAR","http://172.16.10.7:8080")	// Criar o parâmetro se necessário para alterações de hospedagem

	Local	cUrl			:= cUrlWsSpark + "/webservice/QueryInventoryBean?wsdl"
	Local	cTpPrdInt		:= ""//GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cMensagem		:= ""
	Local	cAssunto		:= ""
	Local	cQry
	// Variáveis Numéricas de Loops
	Local	iZ, iP,iX
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	//Variáveis Indefinidas
	Local	xRet

	Private	aBlqSB1			:= {}

	oWsdl:lSSLInsecure 	   := .T.   // assis 310322 1534 
	oWsdl:SetAuthentication(cWsUsr , cWsPsw)
	ConOUt(cUrl)
	xRet	:= oWsdl:ParseURL(cUrl)

	If !xRet
		Conout( "Erro ParserURL: " + oWsdl:cError )
		MsgAlert("Erro ParseURL: " + oWsdl:cError)
		Return .F.
	Endif

	aOps := oWsdl:ListOperations()

	If Len( aOps ) == 0
		ConOut( "Erro ListOperations: " + oWsdl:cError )
		MsgAlert("Erro ListOperations: " + oWsdl:cError)
		Return .F.
	Endif

	//VarInfo( "aOps", aOps )

	xRet := oWsdl:SetOperation( "getInventoryAmountList" )

	If !xRet
		Conout( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F.
	Endif


	/* Solicitação

<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">
   <soapenv:Header/>
   <soapenv:Body>
      <ws:getInventoryByArticle>
         <!--Optional:-->
         <clientRef>autopel</clientRef>
         <!--Optional:-->
         <articleRef>V2385</articleRef>
         <consolidateLot>true</consolidateLot>
      </ws:getInventoryByArticle>
   </soapenv:Body>
</soapenv:Envelope>
	*/

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">'
	cSoapMsg	+=    '<soapenv:Header/>'
	cSoapMsg	+=    '<soapenv:Body>'
	cSoapMsg	+=       '<ws:getInventoryAmountList>'
	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
		cSoapMsg	+= 		    '<!--Optional:-->'
	cSoapMsg	+= 		    '<clientRef>'+cClientNumber+'</clientRef>'
	// (String) articleRef: código do produto
	cSoapMsg	+=          '<!--Optional:-->'
	cSoapMsg	+=          '<consolidateLot>false</consolidateLot>'
	cSoapMsg	+=          ' <withAmountOnly>true</withAmountOnly>'
	cSoapMsg	+=       '</ws:getInventoryAmountList>'
	cSoapMsg	+=    '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	ConOut("---------------------")
	ConOut("SendSoapMsg - getFinishOrderInformation")
	Conout(cSoapMsg)
	ConOut("---------------------")
	//cTime	+= 	cSoapMsg
	ConOut(cTime)

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		//MsgAlert("Erro SendSoapMsg: " + oWsdl:cError)
		Return .F.
	Endif

	// Pega a mensagem de resposta
	ConOut("---------------------")
	ConOut("GetSoapResponse")
	oXML := TXMLManager():New()
	cXml	:= oWsdl:GetSoapResponse()

	//cTime	+= 	cXml

	Conout( cXml )

	// Pega a mensagem de resposta parseada
	ConOut("---------------------")
	ConOut("GetParsedResponse")
	ConOut( oWsdl:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	cTime	+= oWsdl:GetParsedResponse()
	ConOut("---------------------")

	If !oXML:Parse( cXML )
		ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F.
	Endif

	//MemoWrite("c:\temp\send_soap.txt",cSoapMsg + " - " + oWsdl:GetParsedResponse())

	//ShellExecute("open","c:\temp\send_soap.txt","","c:\temp\send_soap.txt",1)

	// Monta um array com a resposta parseada, considerando
	// as quebras de linha ( LF == Chr(10) )

	sfDebugXml(oXML,@aReturn,{"return","articleRef#lotRef#reserved#available#locked#advised#inStock#unit#bestBeforeEnd"})
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)


		Aadd(aItemRet,{"","","",0,0,0,0,0,CTOD(""),"",0,0,""})
		nLinWms	:= Len(aItemRet)
		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
			//MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])
			// Produto /  Lote / Em Aviso / Disponível / Validade / Bloqueado
			If aReturn[iZ,iP,1] == "advised"							// 7
				aItemRet[nLinWms,7]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "articleRef" 					// 1
				aItemRet[nLinWms,1]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "available" 						// 6
				aItemRet[nLinWms,6]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "lotRef" 						// 3
				aItemRet[nLinWms,3]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "reserved" 						// 5
				aItemRet[nLinWms,5]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "unit" 							// 2
				aItemRet[nLinWms,2]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "inStock" 						// 4
				aItemRet[nLinWms,4]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "locked" 						// 8
				aItemRet[nLinWms,8]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "bestBeforeEnd"
				aItemRet[nLinWms,9]	:= STOD(StrTran(aReturn[iZ,iP,3],"-",""))
			Endif
		Next
		aItemRet[nLinWMS,13] := SB1->B1_LOCPAD

	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	ConOut(cTime)

	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.

/*/{Protheus.doc} sfDebugXml
//Faz o parse do XML para obter os valores de retorno
@author Carlos Galimberti
@since 01/10/2020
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
			//cTextOut += "No attributes" + CRLF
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



/*<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:getInventoryListResponse xmlns:ns2="http://ws.inventory.los.linogistix.de/">
         <return>
            <articleRef>MP0009</articleRef>
            <advised>0</advised>
            <available>4348.0000</available>
            <clientRef>autopel</clientRef>
            <inStock>4348.0000</inStock>
            <locked>0.0000</locked>
            <picked>0</picked>
            <reserved>0.0000</reserved>
            <scale>4</scale>
            <unit>KG</unit>
            <lotRef/>
         </return>
         <return>
      </ns2:getInventoryListResponse>
   </soap:Body>
</soap:Envelope>



<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:getInventoryByArticleResponse xmlns:ns2="http://ws.inventory.los.linogistix.de/">
         <return>
            <articleRef>V2385</articleRef>
            <advised>0</advised>
            <available>0</available>
            <clientRef>autopel</clientRef>
            <inStock>0</inStock>
            <locked>0</locked>
            <picked>0</picked>
            <reserved>0</reserved>
            <scale>4</scale>
            <lotRef/>
         </return>
      </ns2:getInventoryByArticleResponse>
   </soap:Body>
</soap:Envelope>
*/
