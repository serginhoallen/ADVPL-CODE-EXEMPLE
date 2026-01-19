#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AGWMSA13
//TODO Rotina para autodigitação do Inventário Protheus à partir do WMS
@author Marcelo Alberto Lauschner
@since 06/12/2018
@version 1.0
@return Nil
@type User function
/*/
User function AGWMSA13(nInOpc,cInCodPrd)

	Local	cPerg		:= "MTR285"
	Default	nInOpc		:= 3
	Default cInCodPrd	:= ""
	Private cLocAvaria	:= GetNewPar("MVSPARKAVR","AV") // Criar parâmetro por filial se necessário - Armazém de Faltas/Avarias
	Private	cLocAviso	:= GetNewPar("MVSPARKAVS","AV") // Criar parâmetro por filial se necessário - Armazém de Avisos - só para conciliar pré-notas

	sfCreateTbl()

	If nInOpc == 1

		If RetCodUsr()  $ GetNewPar("MVSPARKSB7",RetCodUsr() )
			If MsgYesNo("Deseja importar o inventário WMS ? ")
				Processa( {|| sfGetInventoryList()},"Efetuando importação do inventário WMS - Spark")
			Endif

			// Efetua chamado do relatório
			U_GravaSX1(cPerg,"01"," ") 			// De Produto
			U_GravaSX1(cPerg,"02","zzzzzzz") 	// Até Produto
			U_GravaSX1(cPerg,"03",dDataBase)	// Data Seleção
			U_GravaSX1(cPerg,"04","  ")			// Tipo
			U_GravaSX1(cPerg,"05","ZZZ")		// Tipo
			U_GravaSX1(cPerg,"06","  ")			// Armazém
			U_GravaSX1(cPerg,"07","ZZ")			// Armazém
			U_GravaSX1(cPerg,"08"," ")			// Grupo
			U_GravaSX1(cPerg,"09","ZZZZ")		// Grupo
			U_GravaSX1(cPerg,"10",1)			// Moeda
			U_GravaSX1(cPerg,"11",2)			// Imprime Lote Sub s/Mov
			U_GravaSX1(cPerg,"12",1)			// Custo Médio
			U_GravaSX1(cPerg,"13",1)			// Endereço
			U_GravaSX1(cPerg,"14",3)			// Listar Produtos
			//U_GravaSX1(cPerg,"15",1)			// Totaliza

			Matr285()
		Endif



	ElseIf nInOpc == 2
		sfGetByArticle(cInCodPrd)

	ElseIf nInOpc == 3
		If RetCodUsr()  $ GetNewPar("MVSPARKSB7",RetCodUsr() )
			If MsgYesNo("Deseja importar o inventário WMS ? ")
				Processa( {|| sfRodaInv()},"Efetuando importação do inventário WMS - Spark")
			ElseIf MsgYesNO("Somente chamar o relatório de inventário?")
				U_Matr285()
			Endif
		Endif

	Endif
Return

/*/{Protheus.doc} sfRodaInv
Rotina de execução do inventário baseado em filtros Parambox
@type function
@version
@author Marcelo Alberto Lauschner
@since 14/06/2020
@return return_type, return_description
/*/
Static Function sfRodaInv()

	Local	cFilSb1		:= xFilial("SB1")
	Local   aRet		:= {}
	Local	cPerg		:= "MTR285"

	If !sfParamBox(@aRet)
		Return
	Endif

	// Efetua chamado do relatório
	U_GravaSX1(cPerg,"01",aRet[3]) 		// De Produto
	U_GravaSX1(cPerg,"02",aRet[4]) 		// Até Produto
	U_GravaSX1(cPerg,"03",dDataBase)	// Data Seleção
	U_GravaSX1(cPerg,"04",aRet[5])		// Tipo
	U_GravaSX1(cPerg,"05",aRet[6])		// Tipo
	U_GravaSX1(cPerg,"06","  ")			// Armazém
	U_GravaSX1(cPerg,"07","ZZ")			// Armazém
	U_GravaSX1(cPerg,"08",aRet[1])		// Grupo
	U_GravaSX1(cPerg,"09",aRet[2])		// Grupo
	U_GravaSX1(cPerg,"10",1)			// Moeda
	U_GravaSX1(cPerg,"11",1)			// Imprime Lote Sub s/Mov
	U_GravaSX1(cPerg,"12",1)			// Custo Médio
	U_GravaSX1(cPerg,"13",2)			// Endereço
	U_GravaSX1(cPerg,"14",3)			// Listar Produtos

	DbSelectArea("SB1")
	DbSetOrder(1)
	Set Filter To B1_FILIAL == cFilSB1 .And. B1_GRUPO >= aRet[1] .And. B1_GRUPO <= aRet[2] .And. B1_COD >= aRet[3] .And. B1_COD <= aRet[4] .And. B1_TIPO >= aRet[5] .And. B1_TIPO <= aRet[6]

	ProcRegua(SB1->(RecCount()))

	DbGotop()
	While !Eof()
		IncProc("Processando produto " + SB1->B1_COD )
		DbSelectArea("SB5")
		DbSetOrder(1)
		If DbSeek(xFilial("SB5")+SB1->B1_COD)
			sfGetByArticle(SB1->B1_COD)
		Else
			// Se não existir o cadastro de complemento de produto - verifica se o item ao menos já tem registro na tabela SB2
			DbSelectArea("SB2")
			DbSetOrder(1)
			If DbSeek(xFilial("SB2")+SB1->B1_COD)
				sfGetByArticle(SB1->B1_COD)
			Endif

		Endif
		DbSelectArea("SB1")
		DbSkip()
	Enddo
	DbSelectArea("SB1")
	Set Filter To

	// Efetua chamado do relatório
	Matr285()

Return


/*/{Protheus.doc} getInventoryList
// Executa o método que retorna o inventário dos itens que tem estoque no WMS
@author Marcelo Alberto Lauschner
@since 11/02/2019
@version 1.0
@return Nil
@type function
/*/
Static Function sfGetInventoryList()

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aItemRet		:= {}
	Local	aElem			:= {}
	Local	aLin			:= {}
	// Variáveis Caractere
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time()
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "QueryInventoryBean?wsdl"
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados

	Local	cQry
	// Variáveis Numéricas de Loops
	Local	iZ, iP,iX
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	//Variáveis Indefinidas
	Local	xRet

	Private	aBlqSB1			:= {}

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

	xRet := oWsdl:SetOperation( "getInventoryList" )

	If !xRet
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F.
	Endif

	/*xRet	:= oWsdl:AddHttpHeader( "Transfer-Encoding"	, "chunked" )
	xRet	:= oWsdl:AddHttpHeader( "Cache-Control"		, "no-cache, no-store, must-revalidate")
	xRet	:= oWsdl:AddHttpHeader( "Connection"		, "keep-alive"  )
	xRet	:= oWsdl:AddHttpHeader( "Expires"			, "0" )
	xRet	:= oWsdl:AddHttpHeader( "Pragma"			, "no-cache" )
	xRet	:= oWsdl:AddHttpHeader( "Content-Type"		, "text/xml;charset=UTF-8"  )

	If !xRet
		//ConOut( "Erro AddHttpHeader: " + oWsdl:cError )
		MsgAlert("Erro AddHttpHeader: " + oWsdl:cError)
		Return .F.
	Endif
	*/


	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= 	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+=  	'<ws:getInventoryList>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<clientRef>'+Alltrim(cClientNumber)+'</clientRef>'

	cSoapMsg	+= 		'<consolidateLot>false</consolidateLot>'


	cSoapMsg	+= 	'</ws:getInventoryList>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	//ConOut("---------------------")
	//ConOut("SendSoapMsg - getFinishOrderInformation")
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

	MemoWrite("c:\edi\send_soap_getinventory.txt",cSoapMsg)

	oXML := TXMLManager():New()

	cXml	:= oWsdl:GetSoapResponse()
	//cTime	+= 	cXml
	MsgAlert(cXml,"passou aqui 1")
	////ConOut( cXml )

	// Pega a mensagem de resposta parseada
	//ConOut("---------------------")
	//ConOut("GetParsedResponse")
	////ConOut( oWsdl:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	//cTime	+= oWsdl:GetParsedResponse()


	//ConOut("---------------------")

	If !oXML:Parse( cXML )
		//ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F.
	Endif

	//MemoWrite("c:\temp\send_soap.txt",cSoapMsg + " - " + oWsdl:GetParsedResponse())

	//ShellExecute("open","c:\temp\send_soap.txt","","c:\temp\send_soap.txt",1)

	// Monta um array com a resposta parseada, considerando
	// as quebras de linha ( LF == Chr(10) )
	aElem := StrTokArr(oWsdl:GetParsedResponse(),chr(10))
	//VarInfo("aElem",aElem)


	For iX := 1 To Len(aElem)

		aLin	:= StrTokArr(aElem[iX]+":",":")
		//VarInfo("aLin",aLin)
		If aElem[iX] == '	return:'
			Aadd(aItemRet,{'articleRef','lotRef',0,0,Nil,Nil }) // Produto /  Lote / Em Aviso / Disponível / Validade / Bloqueado
		ElseIf Alltrim(aLin[1]) == 'articleRef'
			aItemRet[Len(aItemRet),1] := aLin[2]
		ElseIf Alltrim(aLin[1]) == 'advised'
			aItemRet[Len(aItemRet),3] := aLin[2]
		ElseIf Alltrim(aLin[1]) == 'available'
			aItemRet[Len(aItemRet),4] := aLin[2]
		ElseIf Alltrim(aLin[1]) == 'lotRef' .And. Len(aLin) == 2
			aItemRet[Len(aItemRet),2] := aLin[2]
		ElseIf Alltrim(aLin[1]) == 'bestBeforeEnd' .And. Len(aLin)==2
			aItemRet[Len(aItemRet),5] := STOD(StrTran(aLin[2],"-")) //2020-04-30
		ElseIf Alltrim(aLin[1]) == 'inStock'
			aItemRet[Len(aItemRet),2] := aLin[2]
		ElseIf Alltrim(aLin[1]) == 'locked'
			aItemRet[Len(aItemRet),6] := aLin[2]
		Endif
	Next
	//VarInfo("aItemRet",aItemRet)

	ProcRegua(Len(aItemRet))

	For iX := 1 To Len(aItemRet)

		IncProc("Gravando itens inventário " + cValToChar(iX) + " de " + cValToChar(Len(aItemRet)))

		DbSelectArea("SB1")
		DbSetOrder(1)
		If DbSeek(xFilial("SB1")+aItemRet[iX,1])
			If SB1->B1_TIPO $ cTpPrdInt
				sfMata270(SB1->B1_COD,aItemRet[iX,2],Val(aItemRet[iX,4]),aItemRet[iX,5]/*dDtValid*/,Val(aItemRet[iX,6])/*nQteBlq*/,Val(aItemRet[iX,3])/*nQteAviso*/)
			Endif

		Endif
	Next

	// Todos os registros que foram desbloqueados para importar o inventário serão Bloqueados novamente
	For iX := 1 To Len(aBlqSB1)
		DbSelectArea("SB1")
		DbGoto(aBlqSB1[ix])
		RecLock("SB1",.F.)
		SB1->B1_MSBLQL	:= "1"
		MsUnlock()
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()

	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.

/*/{Protheus.doc} sfGetByArticle
Efetua a importação do inventário por Produto
@type function
@version
@author Marcelo Alberto Lauschner
@since 29/06/2020
@param cInCodPrd, character, param_description
@return return_type, return_description
/*/
Static Function sfGetByArticle(cInCodPrd)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aItemRet		:= {}
	Local	aElem			:= {}
	Local	aLin			:= {}
	// Variáveis Caractere
	Local	cXml
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time()
	Local	cSoapMsg		:= ""
	Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
	Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
	Local	cUrl			:= cUrlWsSpark + "QueryInventoryBean?wsdl"
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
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
	
	If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 

	oWsdl:SetAuthentication(cWsUsr , cWsPsw)
	//ConOut(cUrl)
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

	xRet := oWsdl:SetOperation( "getInventoryByArticle" )

	If !xRet
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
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
	cSoapMsg	+=          '<consolidateLot>'+IIf(Rastro(cInCodPrd),'false','true')+'</consolidateLot>'
	cSoapMsg	+=       '</ws:getInventoryByArticle>'
	cSoapMsg	+=    '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	//ConOut("---------------------")
	//ConOut("SendSoapMsg - getFinishOrderInformation")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	//cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		//ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
		//MsgAlert("Erro SendSoapMsg: " + oWsdl:cError)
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

	//MemoWrite("c:\temp\send_soap.txt",cSoapMsg + " - " + oWsdl:GetParsedResponse())

	//ShellExecute("open","c:\temp\send_soap.txt","","c:\temp\send_soap.txt",1)

	// Monta um array com a resposta parseada, considerando
	// as quebras de linha ( LF == Chr(10) )

	sfDebugXml(oXML,@aReturn,{"return","articleRef#lotRef#reserved#available#locked#advised#inStock#unit#bestBeforeEnd"})
	VarINfo("aReturn",aReturn)
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)


		Aadd(aItemRet,{"","","",0,0,0,0,0,CTOD(""),"",0,0})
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

	Next
	VarInfo("aItemRet",aItemRet)

	For iX := 1 To Len(aItemRet)
		DbSelectArea("SB1")
		DbSetOrder(1)
		If DbSeek(xFilial("SB1")+aItemRet[iX,1])

			If SB1->B1_TIPO $ cTpPrdInt

				sfMata270(SB1->B1_COD,aItemRet[iX,3],aItemRet[iX,4]/*nInQuant*/,aItemRet[iX,9]/*dDtValid*/,aItemRet[iX,8]/*nQteBlq*/,aItemRet[iX,7]/*nQteAviso*/)

				cAssunto 	:= "Inventário WMS-Spark x Protheus - " + Alltrim(SB1->B1_COD) + "' Empresa:" + cEmpAnt+"/" + cFilAnt + " " + Capital(SM0->M0_NOME)
				cMensagem	:= "Produto: " + SB1->B1_COD + SB1->B1_DESC + CRLF
				cMensagem	+= "Quantidade: " + cValToChar(aItemRet[iX,4]) + CRLF
				cMensagem	+= "Quantidade Disponível: " +cValToChar(aItemRet[iX,6]) + CRLF
				cMensagem	+= "Quantidade Bloqueada: " +cValToChar(aItemRet[iX,8]) + CRLF
				cMensagem	+= "Usuário:  " + cUserName + "-" + UsrFullName(__cUserId) + CRLF
				cMensagem	+= "Data/Hora: " + Dtoc( Date() ) + " as " + Time() + CRLF
				//MsgAlert(cMensagem)
				//U_WFGERAL(	"marcelo@centralxml.com.br"/*cEmail*/,cAssunto/*cTitulo*/,cMensagem/*cTexto*/,"AGWMSA13"/*cRotina*/,/*cAnexo*/)
			Endif

		Endif
	Next

	// Todos os registros que foram desbloqueados para importar o inventário serão Bloqueados novamente
	For iX := 1 To Len(aBlqSB1)
		DbSelectArea("SB1")
		DbGoto(aBlqSB1[ix])
		RecLock("SB1",.F.)
		SB1->B1_MSBLQL	:= "1"
		MsUnlock()
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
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

/*/{Protheus.doc} sfMata270
Função para gerar via ExecAuto a digitação do Inventário do Produto/Armazém/Lote
@type function
@version 
@author Marcelo Alberto Lauschner
@since 02/08/2020
@param cInProd, character, param_description
@param cInLote, character, param_description
@param nInQuant, numeric, param_description
@param dDtValid, date, param_description
@param nQteBlq, numeric, param_description
@param nQteAviso, numeric, param_description
@return return_type, return_description
/*/
Static Function sfMata270(cInProd,cInLote,nInQuant,dDtValid,nQteBlq,nQteAviso)


	Local 	aAuto 		:= {}
	Local	cB7Contage	:= "001"
	Local	lUsaRastro	:= .F.
	Local	lUsaEndere	:= .F.
	Local	lVldRastro	:= .F.
	Local	cB7Doc		:= ""
	Local	lFilUnq		:= SB5->(FieldPos("B5_XFILUNQ")) > 0
	Local	cArmPad		:= ""
	Private	lIsHomol	:= .F.
	Private 	lMsErroAuto := .F.
	Private 	lMsHelpAuto	:= .F.
	Default	dDtValid	:= dDataBase+180
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	If DbSeek(xFilial("SB1")+cInProd)  .And. !Empty(cInProd)
		// Verifica se registro está bloqueado, para desbloquear e posteriormente bloquear
		If !RegistroOk("SB1",.F.)
			DbSelectArea("SB1")
			RecLock("SB1",.F.)
			SB1->B1_MSBLQL	:= "2"
			MsUnlock()
			Aadd(aBlqSB1,SB1->(Recno()))
		Endif

		DbSelectArea("SB5")
		DbSetOrder(1)
		If DbSeek(xFilial("SB5")+cInProd)

		Else
			lFilUnq	:= .F. // Se não existir o registro na SB5 - importa o item mesmo assim
		Endif

		// Verifica se o Produto pertence à filial que está executando a importação inventário
		If ( IIf(lFilUnq,SB5->B5_XFILUNQ == cFilAnt .Or. Empty(SB5->B5_XFILUNQ), .T. )) //MsgYesNo("Deseja rodar o Inventário mesmo assim?")))

			cArmPad	:= SB1->B1_LOCPAD

			// Se o produto não foi criado Estoque SB2 nesta filial não processa
			DbSelectArea("SB2")
			DbSetOrder(1)
			If DbSeek(xFilial("SB2")+SB1->B1_COD+cArmPad)

			Else
				Return
			Endif

			lUsaRastro	:= Rastro(SB1->B1_COD)
			lUsaEndere	:= Localiza(SB1->B1_COD)

			If lUsaEndere
				// Restaurar quando for rodar efetivamente
				sfCriaSBE(cInProd,cArmPad)
			Endif


			If lUsaRastro
				lVldRastro	:= .T.
			Else
				lVldRastro	:= .F.
			Endif

			If lUsaEndere
				// Restaurar quando for rodar efetivamente
				sfTransf(SB1->B1_COD,cArmPad)
			Endif

			DbSelectArea("SB7")
			DbSetOrder(1) // B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOCALIZ+B7_NUMSERI+B7_LOTECTL+B7_NUMLOTE+B7_CONTAGE
			If DbSeek(xFilial("SB7")+DTOS(dDatabase)+SB1->B1_COD+cArmPad+Padr("WMS-SPARK",Len(SB7->B7_LOCALIZ)) + Padr(" ",Len(SB7->B7_NUMSERI))+Padr(IIf(lVldRastro,cInLote," "),Len(SB7->B7_LOTECTL))+Padr(" ",Len(SB7->B7_NUMLOTE))+cB7Contage )
				While .T.
					If SB7->(DbSeek(xFilial("SB7")+DTOS(dDatabase)+SB1->B1_COD+cArmPad+Padr("WMS-SPARK",Len(SB7->B7_LOCALIZ)) + Padr(" ",Len(SB7->B7_NUMSERI))+Padr(IIf(lVldRastro,cInLote," "),Len(SB7->B7_LOTECTL))+Padr(" ",Len(SB7->B7_NUMLOTE))+cB7Contage ))
						cB7Contage := Soma1(cB7Contage)
					Else
						Exit
					Endif
					SB7->(DbSkip())
				Enddo
			Endif
			cB7Doc		:= GetSxeNum("SB7","B7_DOC")

			aAuto 		:= {}
			Aadd(aAuto, {"B7_FILIAL" 	, xFilial("SB7")					, NIL})
			Aadd(aAuto, {"B7_LOCAL" 	, cArmPad		 					, NIL})
			Aadd(aAuto, {"B7_TIPO" 		, SB1->B1_TIPO						, NIL})
			Aadd(aAuto, {"B7_DOC" 		, cB7Doc							, NIL})
			Aadd(aAuto, {"B7_QUANT" 	, nInQuant 							, NIL})
			Aadd(aAuto, {"B7_DATA" 		, dDataBase		 					, NIL})
			Aadd(aAuto, {"B7_COD" 		, SB1->B1_COD 						, NIL})
			If lUsaRastro
				Aadd(aAuto, {"B7_LOTECTL" 	, Padr(cInLote,Len(SB7->B7_LOTECTL)), NIL})
				Aadd(aAuto, {"B7_DTVALID" 	, dDtValid							, NIL})
			Endif
			If lUsaEndere
				Aadd(aAuto, {"B7_LOCALIZ" 	, "WMS-SPARK"				 		, NIL})
				Aadd(aAuto, {"B7_NUMSERI" 	, Space(Len(SB7->B7_NUMSERI)) 		, NIL})
			Endif
			Aadd(aAuto, {"B7_ORIGEM" 	, "MATA270" 						, NIL})
			Aadd(aAuto, {"B7_STATUS" 	, "1" 								, NIL})
			Aadd(aAuto, {"INDEX" 		, 1 								, NIL})
			If GetMv("MV_CONTINV")
				//	Aadd(aAuto, {"B7_CONTAGE" 	, cB7Contage						, NIL})
				//	Aadd(aAuto, {"B7_ESCOLHA" 	, "S" 								, NIL})
			Endif

			lMsErroAuto := .F.

			MsExecAuto({|a,b,c| MATA270(a,b,c)}, aAuto, .T., 3)

			If lMsErroAuto
				//MostraErro()
				MemoWrite("c:\edi\"+Alltrim(SB1->B1_COD)+"-"+Alltrim(cInLote)+".txt",SB1->B1_COD + "|" + cVAlToChar(nInQuant) + " | " + cInLote)
			Else
				If lIsHomol
					MsgInfo("Incluido Produto " + SB1->B1_COD + "B7_CONTAGE " + SB7->B7_CONTAGE + " -> quantidade " + Alltrim(Str(SB7->B7_QUANT)))
				Endif
				//ConOut("Incluido B7_CONTAGE " + SB7->B7_CONTAGE + " -> quantidade " + Alltrim(Str(SB7->B7_QUANT)))
			Endif
			If ( __lSx8 )
				ConfirmSX8()
			EndIf


			lMsErroAuto := .F.
			lMsHelpAuto	:= .F.

			If nQteBlq > 0 .And. !Empty(cLocAvaria) .And. cLocAvaria <> cArmPad

				If lUsaEndere
					sfCriaSBE(cInProd,cLocAvaria)
				Endif
				cB7Contage	:= "001"
				// Cria produto armazém
				CriaSB2(cInProd,cLocAvaria)

				DbSelectArea("SB2")
				DbSetOrder(1)
				If DbSeek(xFilial("SB2")+SB1->B1_COD + cLocAvaria)


					// Segunda parte do inventário para itens Bloqueados / Avaria
					DbSelectArea("SB7")
					DbSetOrder(1) // B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOCALIZ+B7_NUMSERI+B7_LOTECTL+B7_NUMLOTE+B7_CONTAGE
					If DbSeek(xFilial("SB7")+DTOS(dDatabase)+SB1->B1_COD+cLocAvaria+Padr("WMS-SPARK",Len(SB7->B7_LOCALIZ)) + Padr(" ",Len(SB7->B7_NUMSERI))+Padr(IIf(lVldRastro,cInLote," "),Len(SB7->B7_LOTECTL))+Padr(" ",Len(SB7->B7_NUMLOTE))+cB7Contage )
						While .T.
							If SB7->(DbSeek(xFilial("SB7")+DTOS(dDatabase)+SB1->B1_COD+cLocAvaria+Padr("WMS-SPARK",Len(SB7->B7_LOCALIZ)) + Padr(" ",Len(SB7->B7_NUMSERI))+Padr(IIf(lVldRastro,cInLote," "),Len(SB7->B7_LOTECTL))+Padr(" ",Len(SB7->B7_NUMLOTE))+cB7Contage ))
								cB7Contage := Soma1(cB7Contage)
							Else
								Exit
							Endif
							SB7->(DbSkip())
						Enddo
					Endif
					cB7Doc		:= GetSxeNum("SB7","B7_DOC")
					aAuto 		:= {}

					Aadd(aAuto, {"B7_FILIAL" 	, xFilial("SB7")					, NIL})
					Aadd(aAuto, {"B7_LOCAL" 	, cLocAvaria 						, NIL})
					Aadd(aAuto, {"B7_TIPO" 		, SB1->B1_TIPO						, NIL})
					Aadd(aAuto, {"B7_DOC" 		, cB7Doc							, NIL})
					Aadd(aAuto, {"B7_QUANT" 	, nQteBlq							, NIL})
					Aadd(aAuto, {"B7_DATA" 		, dDataBase		 					, NIL})
					Aadd(aAuto, {"B7_COD" 		, SB1->B1_COD 						, NIL})
					If lUsaRastro
						Aadd(aAuto, {"B7_LOTECTL" 	, Padr(cInLote,Len(SB7->B7_LOTECTL)), NIL})
						Aadd(aAuto, {"B7_DTVALID" 	, dDtValid							, NIL})
					Endif
					If lUsaEndere
						Aadd(aAuto, {"B7_LOCALIZ" 	, "WMS-SPARK"						, NIL})
						Aadd(aAuto, {"B7_NUMSERI" 	, Space(Len(SB7->B7_NUMSERI)) 		, NIL})
					Endif
					Aadd(aAuto, {"B7_ORIGEM" 	, "MATA270" 						, NIL})
					Aadd(aAuto, {"B7_STATUS" 	, "1" 								, NIL})
					Aadd(aAuto, {"INDEX" 		, 1 								, NIL})
					If GetMv("MV_CONTINV")
						//Aadd(aAuto, {"B7_CONTAGE" 	, cB7Contage						, NIL})
						//Aadd(aAuto, {"B7_ESCOLHA" 	, "S" 								, NIL})
					Endif

					lMsErroAuto := .F.

					MsExecAuto({|a,b,c| MATA270(a,b,c)}, aAuto, .T., 3)

					If lMsErroAuto
						MemoWrite("c:\edi\"+Alltrim(SB1->B1_COD)+"-"+Alltrim(cInLote)+".txt",SB1->B1_COD + "|" + cVAlToChar(nQteBlq) + " | " + cInLote)
						//MostraErro()
					Else
						If lIsHomol
							MsgInfo("Incluido Produto " + SB1->B1_COD + "B7_CONTAGE " + SB7->B7_CONTAGE + " -> quantidade " + Alltrim(Str(SB7->B7_QUANT)))
						Endif
						//ConOut("Incluido B7_CONTAGE " + SB7->B7_CONTAGE + " -> quantidade " + Alltrim(Str(SB7->B7_QUANT)))
					Endif
					If ( __lSx8 )
						ConfirmSX8()
					EndIf

				Endif
			Endif


			If nQteAviso > 0 .And. !Empty(cLocAviso)

				If lUsaEndere
					sfCriaSBE(cInProd,cLocAviso)
				Endif
				cB7Contage	:= "001"
				// Cria produto armazém
				CriaSB2(cInProd,cLocAviso)

				DbSelectArea("SB2")
				DbSetOrder(1)
				If DbSeek(xFilial("SB2")+SB1->B1_COD + cLocAviso)


					// Terceira parte do inventário para itens em Aviso
					DbSelectArea("SB7")
					DbSetOrder(1) // B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOCALIZ+B7_NUMSERI+B7_LOTECTL+B7_NUMLOTE+B7_CONTAGE
					If DbSeek(xFilial("SB7")+DTOS(dDatabase)+SB1->B1_COD+cLocAviso+Padr("WMS-SPARK",Len(SB7->B7_LOCALIZ)) + Padr(" ",Len(SB7->B7_NUMSERI))+Padr(IIf(lVldRastro,cInLote," "),Len(SB7->B7_LOTECTL))+Padr(" ",Len(SB7->B7_NUMLOTE))+cB7Contage )
						While .T.
							If SB7->(DbSeek(xFilial("SB7")+DTOS(dDatabase)+SB1->B1_COD+cLocAviso+Padr("WMS-SPARK",Len(SB7->B7_LOCALIZ)) + Padr(" ",Len(SB7->B7_NUMSERI))+Padr(IIf(lVldRastro,cInLote," "),Len(SB7->B7_LOTECTL))+Padr(" ",Len(SB7->B7_NUMLOTE))+cB7Contage ))
								cB7Contage := Soma1(cB7Contage)
							Else
								Exit
							Endif
							SB7->(DbSkip())
						Enddo
					Endif
					cB7Doc		:= GetSxeNum("SB7","B7_DOC")
					aAuto 		:= {}

					Aadd(aAuto, {"B7_FILIAL" 	, xFilial("SB7")					, NIL})
					Aadd(aAuto, {"B7_LOCAL" 	, cLocAviso 						, NIL})
					Aadd(aAuto, {"B7_TIPO" 		, SB1->B1_TIPO						, NIL})
					Aadd(aAuto, {"B7_DOC" 		, cB7Doc							, NIL})
					Aadd(aAuto, {"B7_QUANT" 	, nQteAviso							, NIL})
					Aadd(aAuto, {"B7_DATA" 		, dDataBase		 					, NIL})
					Aadd(aAuto, {"B7_COD" 		, SB1->B1_COD 						, NIL})
					If lUsaRastro
						Aadd(aAuto, {"B7_LOTECTL" 	, Padr(cInLote,Len(SB7->B7_LOTECTL)), NIL})
						Aadd(aAuto, {"B7_DTVALID" 	, dDtValid							, NIL})
					Endif
					If lUsaEndere
						Aadd(aAuto, {"B7_LOCALIZ" 	, "WMS-SPARK"						, NIL})
						Aadd(aAuto, {"B7_NUMSERI" 	, Space(Len(SB7->B7_NUMSERI)) 		, NIL})
					Endif
					Aadd(aAuto, {"B7_ORIGEM" 	, "MATA270" 						, NIL})
					Aadd(aAuto, {"B7_STATUS" 	, "1" 								, NIL})
					Aadd(aAuto, {"INDEX" 		, 1 								, NIL})
					If GetMv("MV_CONTINV")
						//Aadd(aAuto, {"B7_CONTAGE" 	, cB7Contage						, NIL})
						//Aadd(aAuto, {"B7_ESCOLHA" 	, "S" 								, NIL})
					Endif

					lMsErroAuto := .F.

					MsExecAuto({|a,b,c| MATA270(a,b,c)}, aAuto, .T., 3)

					If lMsErroAuto
						//MostraErro()
						MemoWrite("c:\edi\"+Alltrim(SB1->B1_COD)+"-"+Alltrim(cInLote)+".txt",SB1->B1_COD + "|" + cVAlToChar(nQteAviso) + " | " + cInLote)
					Else
						If lIsHomol
							MsgInfo("Incluido Produto " + SB1->B1_COD + "B7_CONTAGE " + SB7->B7_CONTAGE + " -> quantidade " + Alltrim(Str(SB7->B7_QUANT)))
						Endif
						//ConOut("Incluido B7_CONTAGE " + SB7->B7_CONTAGE + " -> quantidade " + Alltrim(Str(SB7->B7_QUANT)))
					Endif
					If ( __lSx8 )
						ConfirmSX8()
					EndIf

				Endif
			Endif
		Endif
	Endif

	If __lSx8
		ConfirmSx8()
	EndIf

Return


/*/{Protheus.doc} sfCriaSBE
// Verifica se existe o endereço no Armazém
@author Marcelo Alberto Lauschner
@since 09/02/2019
@version 1.0
@return Logical
@param cInProd, characters, descricao
@param cLocPad, characters, descricao
@type function
/*/
Static Function sfCriaSBE(cInProd,cLocPad)

	Local		aAreaOld	:= GetArea()
	Local		cLocalizPd	:= "WMS-SPARK"
	Local		cDescEnd	:= ""
	Local		lRet		:= .T.
	Local		aVetor		:= {}
	Private 	lMsErroAuto := .F.
	Private 	lMsHelpAuto	:= .F.

	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+cInProd+cLocPad)

	Else
		// Cria saldo inicial
		CriaSB2(cInProd,cLocPad)
	Endif

	DbSelectArea("SBE")
	DbSetOrder(1)
	If DbSeek(xFilial("SBE")+cLocPad+cLocalizPd)

	Else
		cDescEnd	:= "WMS SPARK - GERAL"

		aVetor := 	{;
			{"BE_FILIAL" 	,xFilial("SBE") 		,Nil},;		// Filial
			{"BE_LOCAL"  	,cLocPad				,Nil},;		// Armazém
			{"BE_LOCALIZ"	,cLocalizPd				,NIL},;		// Endereço
			{"BE_DESCRIC"	,Padr(cDescEnd,TamSX3("BE_DESCRIC")[1])				,NIL},;		// Descrição
			{"BE_CAPACID"	,9999999				,NIL},;		// Capacidade - Quantidade informado + 20% de segurança para evitar erros
			{"BE_PRIOR"		,"ZZZ"					,NIL},;		// Prioridade
			{"BE_ALTURLC"	,99999					,NIL},;		// Altura
			{"BE_LARGLC"	,99999					,NIL},;		// Largura
			{"BE_COMPRLC"	,99999					,NIL},; 	// Comprimento
			{"BE_PERDA"		,0						,NIL},;		// Indice Perda
			{"BE_DATGER" 	,dDatabase				,Nil},;		// Data da Geração
			{"BE_STATUS"	,"1"					,NIL} }		// Status 1-Desocupado 2-Ocupado

		MSExecAuto({|x,y| MATA015(x,y)},aVetor, 3)

		If lMsErroAuto
			lRet	:= .F.
			MsgAlert("Erro na geração do endereço " + cLocalizPd ,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			MostraErro()
		EndIf

	Endif


	RestArea(aAreaOld)

Return lRet


/*/{Protheus.doc} sfTransf
//Efetua a transferência do produto para o endereço Genérico
@author Marcelo Alberto Lauschner
@since 09/02/2019
@version 1.0
@return Nil
@param cCodProd, characters, descricao
@type function
/*/
Static Function sfTransf(cCodProd,cInArmz)

	Local		aDadSBF		:= {}
	Local		aDadSB2		:= {}
	Local		aDadEmp		:= {}
	Local		aAreaOld	:= GetArea()
	Local		iX ,iZ
	Local		cNDoc
	Local		aItem
	Local		aAuto
	Local		cMsgErro	:= ""
	Local		nOpcAuto	:= 3
	PRIVATE 	lMsHelpAuto := .T.
	PRIVATE 	lMsErroAuto := .F.

	sfCriaSBE(cCodProd,cInArmz)

	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+cCodProd)

	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+cCodProd+cInArmz)

		Aadd(aDadSB2,{SB2->(Recno()),SB2->B2_QATU,SB2->B2_QTSEGUM,SB2->B2_QEMP,SB2->B2_QEMP2,SB2->B2_RESERVA,SB2->B2_RESERV2 })

	Endif

	DbSelectArea("SBF")
	DbSetOrder(2) // BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
	DbGotop()
	DbSeek(xFilial("SBF")+cCodProd+cInArmz )

	While !Eof() .And. SBF->(BF_FILIAL+BF_PRODUTO+BF_LOCAL) ==  xFilial("SBF") + cCodProd + cInArmz
		If SBF->BF_QUANT > 0 .And. Alltrim(SBF->BF_LOCALIZ) <> "WMS-SPARK"
			//MsgAlert("Tranferir " + SBF->BF_LOCALIZ + " Produto " + SBF->BF_PRODUTO)

			// Grava a quantidade que será transferida
			sfUpdate()

			Aadd(aDadSBF,{SBF->BF_PRODUTO,SBF->BF_LOCAL,SBF->BF_LOCALIZ,SBF->BF_NUMSERI,SBF->BF_LOTECTL,SBF->BF_NUMLOTE,SBF->BF_QUANT,SBF->BF_QTSEGUM,SBF->BF_EMPENHO,SBF->BF_EMPEN2,SBF->BF_PRIOR,SBF->BF_ESTFIS})

			RecLock("SBF",.F.)
			SBF->BF_QTSEGUM		:= 0
			SBF->BF_EMPENHO		:= 0
			SBF->BF_EMPEN2		:= 0
			SBF->BF_ESTFIS		:= ""
			MsUnlock()

			DbSelectArea("SB2")
			DbSetOrder(1)
			dbSeek(xFilial("SB2")+SBF->BF_PRODUTO+SBF->BF_LOCAL)
			RecLock("SB2",.F.)
			SB2->B2_QATU	:= 9000000//Iif(SB2->B2_QATU < 0 ,SB2->B2_QATU * -1 , SB2->B2_QATU) +  SBF->BF_QUANT
			SB2->B2_QTSEGUM	:= 0
			SB2->B2_QEMP	:= 0
			SB2->B2_QEMP2	:= 0
			SB2->B2_RESERVA	:= 0
			SB2->B2_RESERV2	:= 0
			MsUnlock()


		Endif
		DbSelectArea("SBF")
		SBF->(DbSkip())
	Enddo

	For iX 	:= 1 To Len(aDadSBF)


		lMsHelpAuto := .F.
		lMsErroAuto := .F.


		cNDoc	:= GetSXENum("SD3","D3_DOC")
		//Cabecalho a Incluir
		aAuto 	:= {}
		aItem	:= {}
		Aadd(aAuto,{cNDoc,dDataBase}	) 	//Cabecalho
		//
		/*O Campos necessarios sao:
		Titulo     Campo      Tipo Tamanho Decimal
		---------- ---------- ---- ------- -------
		Prod.Orig. D3_COD      C        15       0
		Desc.Orig. D3_DESCRI   C        30       0
		UM Orig.   D3_UM       C         2       0
		Armazem Or D3_LOCAL    C         2       0
		Endereco O D3_LOCALIZ  C        15       0
		Prod.Desti D3_COD      C        15       0
		Desc.Desti D3_DESCRI   C        30       0
		UM Destino D3_UM       C         2       0
		Armazem De D3_LOCAL    C         2       0
		Endereco D D3_LOCALIZ  C        15       0
		Numero Ser D3_NUMSERI  C        20       0
		Lote       D3_LOTECTL  C        10       0
		Sub-Lote   D3_NUMLOTE  C         6       0
		Validade   D3_DTVALID  D         8       0
		Potencia   D3_POTENCI  N         6       2
		Quantidade D3_QUANT    N        12       3
		Qt 2aUM    D3_QTSEGUM  N        12       2
		Estornado  D3_ESTORNO  C         1       0
		Sequencia  D3_NUMSEQ   C         6       0
		Lote Desti D3_LOTECTL  C        10       0
		Validade D D3_DTVALID  D         8       0
		Item Grade D3_ITEMGRD  C         3       0
		Observação D3_OBSERVA  C        30       0*/
		//				1               2             3               4               5               6				  7		        8				9 				10				11				12
		//Aadd(aDadSBF,{SBF->BF_PRODUTO,SBF->BF_LOCAL,SBF->BF_LOCALIZ,SBF->BF_NUMSERI,SBF->BF_LOTECTL,SBF->BF_NUMLOTE,SBF->BF_QUANT,SBF->BF_QTSEGUM,SBF->BF_EMPENHO,SBF->BF_EMPEN2,SBF->BF_PRIOR,SBF->BF_ESTFIS})
		//Itens a Incluir
		Aadd(aItem,aDadSBF[iX,1]						) 	//D3_COD 		(Origem)
		Aadd(aItem,Padr(SB1->B1_DESC,30)				)  	//D3_DESCRI 	(Origem)
		Aadd(aItem,SB1->B1_UM							) 	//D3_UM  		(Origem)
		Aadd(aItem,aDadSBF[iX,2]						) 	//D3_LOCAL  	(Origem)
		Aadd(aItem,aDadSBF[iX,3]						)   //D3_LOCALIZ    (Origem)
		Aadd(aItem,aDadSBF[iX,1]						) 	//D3_COD  		(Destino)
		Aadd(aItem,Padr(SB1->B1_DESC,30)				)  	//D3_DESCRI    	(Destino)
		Aadd(aItem,SB1->B1_UM							)   //D3_UM  		(Destino)
		Aadd(aItem,aDadSBF[iX,2]						)   //D3_LOCAL  	(Destino)
		Aadd(aItem,"WMS-SPARK"							)   //D3_LOCALIZ    (Destino)
		Aadd(aItem,aDadSBF[iX,4]						)   //D3_NUMSERI
		Aadd(aItem,aDadSBF[iX,5]						)   //D3_LOTECTL	(Origem)
		Aadd(aItem,aDadSBF[iX,6]						)   //D3_NUMLOTE
		Aadd(aItem,CriaVar("D3_DTVALID")				)   //D3_DTVALID
		Aadd(aItem,0									) 	//D3_POTENCI
		Aadd(aItem,aDadSBF[iX,7]						)   //D3_QUANT
		Aadd(aItem,aDadSBF[iX,8]						)   //D3_QTSEGUM
		Aadd(aItem,""									)   //D3_ESTORNO
		Aadd(aItem,CriaVar("D3_NUMSEQ")					)   //D3_NUMSEQ
		Aadd(aItem,aDadSBF[iX,5]						)   //D3_LOTECTL	(Destino)
		Aadd(aItem,CriaVar("D3_DTVALID")				)   //D3_DTVALID	(Destino)
		If GetMv("MV_INTWMS")
			Aadd(aItem,CriaVar("D3_SERVIC")				)	//D3_SERVIC  	Cod.Servic
		Endif
		Aadd(aItem,CriaVar("D3_ITEMGRD")				)	//D3_ITEMGRD 	Item Grade
		If GetMv("MV_INTWMS")
			Aadd(aItem,CriaVar("D3_IDDCF")				)	//D3_IDDCF  	Id DCF
		Endif
		Aadd(aitem,Padr("TRANSF.DE " + Alltrim(aDadSBF[iX,3]) + " P/" + Alltrim("WMS-SPARK"),TamSX3("D3_OBSERVA")[1])		)	//D3_OBSERVA

		aadd(aAuto,aItem)

		Begin Transaction // Teste de Inclusao
			MSExecAuto({|x,y| mata261(x,y)},aAuto,nOpcAuto)
		End Transaction

		If !lMsErroAuto
			//ConOut("Incluido com sucesso! " + cNDoc)
			If lIsHomol
				MsgInfo("Transferência com sucesso! Número Doc: " +cNDoc)
			Endif
			// Se a transferencia deu certo, atualizo o empenho no endereço
			DbSelectArea("SBF")
			DbSetOrder(2) // BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
			If DbSeek(xFilial("SBF")+aDadSBF[iX,1]+aDadSBF[iX,2]+aDadSBF[iX,5]+aDadSBF[iX,6]+aDadSBF[iX,11]+Padr("WMS-SPARK",Len(SBF->BF_LOCALIZ))+aDadSBF[iX,4])
				RecLock("SBF",.F.)
				SBF->BF_QTSEGUM		+= aDadSBF[iX,8]
				SBF->BF_EMPENHO		+= aDadSBF[iX,9]
				SBF->BF_EMPEN2		+= aDadSBF[iX,10]
				MsUnlock()
			Endif

		Else
			MsgAlert("Erro na transferência de endereço  " + aDadSBF[iX,3] + " Produto "+aDadSBF[iX,1] + " Armazém " + aDadSBF[iX,2] + " Quantidade " + cValToChar(aDadSBF[iX,7]) ,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

			// Se deu errado eu restauro a quantidade de empenho do endereço
			DbSelectArea("SBF")
			DbSetOrder(2) // BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
			If DbSeek(xFilial("SBF")+aDadSBF[iX,1]+aDadSBF[iX,2]+aDadSBF[iX,5]+aDadSBF[iX,6]+aDadSBF[iX,11]+aDadSBF[iX,3]+aDadSBF[iX,4])
				RecLock("SBF",.F.)
				SBF->BF_QTSEGUM		:= aDadSBF[iX,8]
				SBF->BF_EMPENHO		:= aDadSBF[iX,9]
				SBF->BF_EMPEN2		:= aDadSBF[iX,10]
				SBF->BF_ESTFIS		:= aDadSBF[iX,12]
				MsUnlock()
			Endif

			//MostraErro()
		EndIf

		// Restauro os dados
		For iZ := 1 To Len(aDadSB2)

			//Aadd(aDadSB2,{SB2->(Recno()),SB2->B2_QATU,SB2->B2_QTSEGUM,SB2->B2_QEMP,SB2->B2_QEMP2,SB2->B2_RESERVA,SB2->B2_RESERV2 })
			DbSelectArea("SB2")
			DbGoto(aDadSB2[iZ,1])
			RecLock("SB2",.F.)
			SB2->B2_QATU	:= aDadSB2[iZ,2]
			SB2->B2_QTSEGUM	:= aDadSB2[iZ,3]
			SB2->B2_QEMP	:= aDadSB2[iZ,4]
			SB2->B2_QEMP2	:= aDadSB2[iZ,5]
			SB2->B2_RESERVA	:= aDadSB2[iZ,6]
			SB2->B2_RESERV2	:= aDadSB2[iZ,7]
			MsUnlock()
		Next
		If __lSx8
			ConfirmSx8()
		EndIf
		//ConOut("Fim  : "+Time())
	Next
Return


Static Function sfCreateTbl()

	// Variável Array
	Local	aDbStruc 	:= {}
	Local	aArqStruAux	:= {}
	// Variável Caractere
	Local	cB1Tbl		:= GetNewPar("MVSPARKSBF","T_SPARK_SBF_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIXChave	:= ""
	//BF_FILIAL+BF_LOCAL+BF_LOCALIZ+BF_PRODUTO+BF_NUMSERI+BF_LOTECTL+BF_NUMLOTE

	DbSelectArea("SX3")
	DbSetOrder(2)

	MsSeek("BF_FILIAL")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_LOCAL")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_LOCALIZ")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_PRODUTO")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_NUMSERI")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_LOTECTL")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_NUMLOTE")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_QUANT")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_QTSEGUM")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	MsSeek("BF_ESTFIS")
	Aadd(aDbStruc,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	DbSelectArea("SIX")
	DbSetOrder(1)
	DbSeek("SBF"+"1")
	cIXChave	:= SIX->CHAVE

	// Verifica se a Tabela existe no Banco de dados

	If !MsFile(cB1Tbl,, cRDD)
		//TCDelFile(cIdTbl)
		DBCreate(cB1Tbl, aDbStruc, cRDD)
		DBUseArea( .T., cRDD, cB1Tbl, (cB1Tbl), .F./*lShared */, .F./*lReadOnly */ )
		DBCreateIndex(cB1Tbl+"1",cIXChave,{|| &(cIXChave) })
		(cB1Tbl)->(DbCloseArea())
	Else
		Use &(cB1Tbl) Alias &(cB1Tbl) SHARED NEW Via cRDD
		aArqStruAux := dbStruct()
		DbCloseArea()

		If CompStru(aDbStruc,aArqStruAux)
			If !TcAlter(cB1Tbl,aArqStruAux,aDbStruc)
				MsgAlert('Alter table in '+cB1Tbl+' is not possible! ' + TcSqlError(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				UserException('Alter table in '+cB1Tbl+' is not possible!')
			Endif
		Endif
	Endif

Return


/*/{Protheus.doc} sfUpdate
// Função para efetuar o Update na tabela de integração
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return Nil

@type function
/*/
Static Function sfUpdate()

	// Variável Caractere
	Local	cB1Tbl		:= GetNewPar("MVSPARKSBF","T_SPARK_SBF_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro

	DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )

	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos

	dbSetIndex(cB1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta

	If DbSeek(SBF->(BF_FILIAL+BF_LOCAL+BF_LOCALIZ+BF_PRODUTO+BF_NUMSERI+BF_LOTECTL+BF_NUMLOTE))
		RecLock((cIdTbl),.F.)
		//(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->BF_FILIAL 		:= SBF->BF_FILIAL
		(cIdTbl)->BF_LOCAL		 	:= SBF->BF_LOCAL
		(cIdTbl)->BF_LOCALIZ 		:= SBF->BF_LOCALIZ
		(cIdTbl)->BF_PRODUTO		:= SBF->BF_PRODUTO
		(cIdTbl)->BF_NUMSERI		:= SBF->BF_NUMSERI
		(cIdTbl)->BF_LOTECTL		:= SBF->BF_LOTECTL
		(cIdTbl)->BF_NUMLOTE	 	:= SBF->BF_NUMLOTE
		(cIdTbl)->BF_QUANT 			:= SBF->BF_QUANT
		(cIdTbl)->BF_QTSEGUM 		:= SBF->BF_QTSEGUM
		(cIdTbl)->BF_ESTFIS 		:= SBF->BF_ESTFIS
		(cIdTbl)->(MsUnlock())
		//(cIdTbl)->(DBCommit())
	Else
		(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->BF_FILIAL 		:= SBF->BF_FILIAL
		(cIdTbl)->BF_LOCAL		 	:= SBF->BF_LOCAL
		(cIdTbl)->BF_LOCALIZ 		:= SBF->BF_LOCALIZ
		(cIdTbl)->BF_PRODUTO		:= SBF->BF_PRODUTO
		(cIdTbl)->BF_NUMSERI		:= SBF->BF_NUMSERI
		(cIdTbl)->BF_LOTECTL		:= SBF->BF_LOTECTL
		(cIdTbl)->BF_NUMLOTE	 	:= SBF->BF_NUMLOTE
		(cIdTbl)->BF_QUANT 			:= SBF->BF_QUANT
		(cIdTbl)->BF_QTSEGUM 		:= SBF->BF_QTSEGUM
		(cIdTbl)->BF_ESTFIS 		:= SBF->BF_ESTFIS
		(cIdTbl)->(DBCommit())
	Endif
	(cIdTbl)->(DbCloseArea())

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




/*/{Protheus.doc} sfParamBox
Tela de parâmetros para filtrar produtos que serão importados no inventário
@type function
@version
@author Marcelo Alberto Lauschner
@since 14/06/2020
@param aRet, array, param_description
@return return_type, return_description
/*/
Static Function sfParamBox(aRet)

	Local aParamBox := {}


	aAdd(aParamBox,{1,"Grupo Inicial"		,Space(TamSX3("B1_GRUPO")[1])		,"@!","",X3F3("B1_GRUPO")	,"",30,.F.})     	  	 //[01]
	aAdd(aParamBox,{1,"Grupo Final"			,Space(TamSX3("B1_GRUPO")[1])		,"@!","",X3F3("B1_GRUPO")	,"",30,.T.})     	  	 //[02]
	aAdd(aParamBox,{1,"Produto Inicial"		,Space(TamSX3("B1_COD")[1])			,"@!","",X3F3("C6_PRODUTO")	,"",80,.F.})     	  	 //[03]
	aAdd(aParamBox,{1,"Produto Final"		,Space(TamSX3("B1_COD")[1])			,"@!","",X3F3("C6_PRODUTO")	,"",80,.T.})     	  	 //[04]
	aAdd(aParamBox,{1,"Tipo Inicial"		,Space(TamSX3("B1_TIPO")[1])		,"@!","",X3F3("B1_TIPO")	,"",50,.F.})     	  	 //[05]
	aAdd(aParamBox,{1,"Tipo Final"			,Space(TamSX3("B1_tIPO")[1])		,"@!","",X3F3("B1_TIPO")	,"",50,.T.})     	  	 //[06]
	
	If !ParamBox(aParamBox,"Filtro de Produtos a serem considerados na importação Inventário WMS - Spark",@aRet,,,,,,,,.t.,.t.)
		Return .f.
	EndIf

Return .T.



Static Function sfExistWMS(cInFilial,cInCod)

	// Variável Caractere
	Local	cB1Tbl		:= GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro
	Local   lREt 		:= .F.

	DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )

	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos

	dbSetIndex(cB1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta

	If DbSeek(cInFilial+cInCod)
		lREt	:= .T.
	Endif
	(cIdTbl)->(DbCloseArea())

Return lREt
