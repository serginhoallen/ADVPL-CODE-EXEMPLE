#include 'totvs.ch'

/*/{Protheus.doc} AGWMSA05
//Função para consultar posição de estoque do produto no WMS Spark
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil
@param cInCodB1	, characters, Código do Produto
@type function
/*/
User function AGWMSA05(cInCodB1)

	Local	lB1Rastro	:= .F.
	Local	aAreaOld	:= GetArea()

	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+cInCodB1)

	DbSelectArea("SB5")
	DbSetOrder(1)
	DbSeek(xFilial("SB5")+cInCodB1)

	lB1Rastro	:= Rastro(cInCodB1)
	If SB5->(FieldPos("B5_XFILUNQ")) > 0
		If SB5->B5_XFILUNQ == cFilAnt .Or. Empty(SB5->B5_XFILUNQ)
			getInventoryByArticle(cInCodB1,lB1Rastro)
		Else
			MsgInfo("Produto exclusivo da filial '" + SB5->B5_XFILUNQ+ "'. Favor trocar de Filial para efetuar esta consulta!" ,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Endif
	Else
		getInventoryByArticle(cInCodB1,lB1Rastro)
	Endif

Return

/*/{Protheus.doc} getInventoryByArticle
//Função que executa o método getInventoryByArticle
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return ${return}, ${return_description}
@param cInCodB1, characters, descricao
@type function
/*/
Static Function getInventoryByArticle(cInCodB1,lB1Rastro)

	// Variáveis Array
	Local	aAreaOld		:= GetArea()
	Local	aReturn			:= {}
	Local	aOps
	Local	aSB1WMS			:= {}
	Local	aButton			:= {}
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
	Local	cUrl			:= cUrlWsSpark + "QueryInventoryBean?wsdl"
	// Variáveis Numéricas de Loops
	Local	iZ, iP
	Local 	nRetX			:= 0
	Local   nLinWms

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

	While !xRet
		//ConOut( "Erro ParserURL: " + oWsdl:cError + " cUrl:"+cUrl)
		MsgAlert("Erro ParseURL: " + oWsdl:cError )
		If nRetX > 10
			Return .F.
		Endif
		nRetX++
		Sleep(1000)
	Enddo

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

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= '<soapenv:Body>'
	cSoapMsg	+= '<ws:getInventoryByArticle>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
	cSoapMsg	+= '<!--Optional:-->'
	cSoapMsg	+= '<clientRef>'+cClientNumber+'</clientRef>'

	//(String) articleRef: número do cadastro do produto, exemplo: “14006411”;
	cSoapMsg	+= '<articleRef>'+Alltrim(cInCodB1)+'</articleRef>'

	//(boolean) consolidateLot: retornar os lotes de cada produto consolidado;
	cSoapMsg	+= '<consolidateLot>' + Iif(lB1Rastro,'false','true')+ '</consolidateLot>'

	cSoapMsg	+= '</ws:getInventoryByArticle>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	//ConOut("---------------------")
	//ConOut("SendSoapMsg - getInventoryByArticle")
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


	sfDebugXml(oXML,@aReturn,{"return","articleRef#lotRef#reserved#available#locked#advised#inStock#unit#bestBeforeEnd"})

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)


		Aadd(aSB1WMS,{"","","",0,0,0,0,0,CTOD(""),"",0,0})
		nLinWms	:= Len(aSB1WMS)
		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
			//MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])

			If aReturn[iZ,iP,1] == "advised"							// 7
				aSB1WMS[nLinWms,7]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "articleRef" 					// 1
				aSB1WMS[nLinWms,1]	:= Alltrim(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "available" 						// 6
				aSB1WMS[nLinWms,6]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "lotRef" 						// 3
				aSB1WMS[nLinWms,3]	:= Alltrim(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "reserved" 						// 5
				aSB1WMS[nLinWms,5]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "unit" 							// 2
				aSB1WMS[nLinWms,2]	:= Alltrim(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "inStock" 						// 4
				aSB1WMS[nLinWms,4]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "locked" 						// 8
				aSB1WMS[nLinWms,8]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "bestBeforeEnd"
				aSB1WMS[nLinWms,9]	:= STOD(StrTran(aReturn[iZ,iP,3],"-",""))
			Endif
		Next

	Next


	/*
		<return>
		<advised>10</advised>
		<articleRef>10002830</articleRef>
		<available>0</available>
		<clientRef>System</clientRef>
		<inStock>0</inStock>
		<locked>0</locked>
		<lotRef/>
		<reserved>0</reserved>
		<scale>0</scale>
		<unit>Pce</unit>
		</return>

	*/
	If Len(aSB1WMS) <= 0
		Aadd(aSB1WMS,{"Sem informações no WMS","","",0,0,0,0,0,0,0,0,0})
	Endif

	Aadd(aSB1WMS,{"Informações - Protheus","","",0,0,0,0,0,0,0,0,0})

	DbSelectArea("SB8")
	DbSetOrder(5) // B8_FILIAL+B8_PRODUTO+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
	If DbSeek(xFilial("SB8") + Padr(cInCodB1,Len(SB8->B8_PRODUTO))  )
		While !Eof() .And. SB8->(B8_FILIAL+B8_PRODUTO) ==xFilial("SB8") + Padr(cInCodB1,Len(SB8->B8_PRODUTO))
			If SB8->B8_SALDO > 0
				Aadd(aSB1WMS,{"","","",0,0,0,0,0,CTOD(""),"",0,0})
				aSB1WMS[Len(aSB1WMS),1]  := "(SB8) Saldo Lote"
				aSB1WMS[Len(aSB1WMS),3]  := "Lote:" + SB8->B8_LOTECTL
				aSB1WMS[Len(aSB1WMS),9]  := SB8->B8_DTVALID
				aSB1WMS[Len(aSB1WMS),10] := "(SB8) Arm:" + SB8->B8_LOCAL
				aSB1WMS[Len(aSB1WMS),11] += SB8->B8_SALDO
				aSB1WMS[Len(aSB1WMS),12] += (SB8->B8_SALDO - SB8->B8_EMPENHO)
			Endif
			SB8->(DbSkip())
		Enddo
	Endif

	DbSelectArea("SBF")
	DbSetOrder(2) // BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
	DbGotop()
	DbSeek(xFilial("SBF") + Padr(cInCodB1,Len(SBF->BF_PRODUTO)))
	While !Eof() .And. SBF->(BF_FILIAL+BF_PRODUTO) ==xFilial("SBF") + Padr(cInCodB1,Len(SBF->BF_PRODUTO))
		If SBF->BF_QUANT > 0
			Aadd(aSB1WMS,{"","","",0,0,0,0,0,CTOD(""),"",0,0})
			aSB1WMS[Len(aSB1WMS),1]  := "(SBF) Saldo Endereço"
			aSB1WMS[Len(aSB1WMS),2]  := "End:" + Alltrim(SBF->BF_LOCALIZ)
			aSB1WMS[Len(aSB1WMS),3]  := "Lote:" + SBF->BF_LOTECTL
			aSB1WMS[Len(aSB1WMS),10] := "(SBF) Arm:" + SBF->BF_LOCAL
			aSB1WMS[Len(aSB1WMS),11] := SBF->BF_QUANT
			aSB1WMS[Len(aSB1WMS),12] := (SBF->BF_QUANT - SBF->BF_EMPENHO)
		Endif
		SBF->(DbSkip())
	Enddo


	// Se não houver lote no WMS consulta direto na SB2 a posição de estoque
	DbSelectArea("SB2")
	DbSetOrder(1) // B2_FILIAL+B2_COD+B2_LOCAL
	DbGotop()
	DbSeek(xFilial("SB2") + Padr(cInCodB1,Len(SB2->B2_COD)) )
	While !Eof() .And. SB2->(B2_FILIAL+B2_COD) ==xFilial("SB2") + Padr(cInCodB1,Len(SB2->B2_COD))
		Aadd(aSB1WMS,{" ","","",0,0,0,0,0,CTOD(""),"",0,0})
		aSB1WMS[Len(aSB1WMS),10] := "(SB2) Arm:" + SB2->B2_LOCAL
		aSB1WMS[Len(aSB1WMS),11] := SB2->B2_QATU
		aSB1WMS[Len(aSB1WMS),12] := (SB2->B2_QATU - SB2->B2_RESERVA - SB2->B2_QEMP)

		dbSelectArea("SB2")

		SB2->(DbSkip())
	Enddo


	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
	//ConOut(cTime)
	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))


	DEFINE DIALOG oDlgSB1WMS TITLE "Posição WMS do Produto " + SB1->B1_COD + "-" + SB1->B1_DESC FROM 0,0 To 40,190
	DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

	oPanelMeio := TPanel():New(0,0,'',oDlgSB1WMS, oDlgSB1WMS:oFont, .T., .T.,, ,200,40,.T.,.T. )
	oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


	@ 001,001 LISTBOX oSB1WMS ;
		FIELDS	"" ;
		HEADER	"Produto  Dados",;			//	1 (String) articleRef: número do cadastro do produto, exemplo: “14006411”;
		"UM/Endereço",;				//	2 (String) unit: unidade de manipulação
		"Lote Produto",;			// 	3 (String) lotRef: nome do cadastro de lote, exemplo: “1582”;
		"Estoque",;				//	4 (BigDecimal) inStock: número de peças no estoque;
		"Reservada",;			//	5 (BigDecimal) reserved: quantidade reservada
		"Disponível",;			// 	6 (BigDecimal) available: quantidade disponível;
		"Em Avisos",;			//	7 (BigDecimal) adviced: número de peças que estão em aviso
		"Bloqueada",;			// 	8 (BigDecimal) locked: número de peças bloqueadas;
		"Validade Lote",;			//  9 (String) bestBeforeEnd: Data validade do Lote
		"Armazéns+Saldo",;			// 10 (Strin)
		"Estoque Protheus",;		// 11 Number
		"Disp. Protheus";		// 12 Number
		SIZE 242, 110 OF oPanelMeio PIXEL
	oSB1WMS:Align := CONTROL_ALIGN_ALLCLIENT

	bLine := { ||  aSB1WMS[oSB1WMS:nAt] }

	oSB1WMS:SetArray( aSB1WMS )
	oSB1WMS:bLine := bLine

	Aadd(aButton,{"RELATORIO",{|| sfMatr435()},"Kardex P/Lote","Kardex P/Lote"})

	Aadd(aButton,{"RELATORIO",{|| sfMatr910()},"K.Fisico-Financeiro","K.Fisico-Financeiro"})

	If  RetCodUsr() $ GetNewPar("MVSPARKIFD","000000") .And. RetCodUsr()  $ GetNewPar("MVSPARKSB7",RetCodUsr() )
		Aadd(aButton,{"RELATORIO",{|| MATA270()},"Inventário Protheus","Inventário Protheus"})
		Aadd(aButton,{"RELATORIO",{|| sfInvent(cInCodB1) },"Imp.Inventário WMS Unitário","Imp.Inventário WMS Unitário"})
	Endif

	ACTIVATE MSDIALOG oDlgSB1WMS CENTERED ON INIT ( EnchoiceBar( oDlgSB1WMS, { || oDlgSB1WMS:End() }, { ||  oDlgSB1WMS:End() },, aButton  ) )


	RestArea(aAreaOld)

Return .T.

/*/{Protheus.doc} sfInvent
Função que gera a importação de inventário de um produto e gera o relatório de conferência
@type function
@version
@author Marcelo Alberto Lauschner
@since 30/07/2020
@param cInCodB1, character, param_description
@return return_type, return_description
/*/
Static Function sfInvent(cInCodB1)


	Local	cPerg	:= "MTR285"

	If MsgYesNo("Deseja importar o inventário WMS ? ",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

		U_AGWMSA13(2,cInCodB1)

		// Atualiza perguntas
		U_GravaSX1(cPerg,"01",SB1->B1_COD) 	// De Produto
		U_GravaSX1(cPerg,"02",SB1->B1_COD) 	// Até Produto
		U_GravaSX1(cPerg,"03",dDataBase)	// Data Seleção
		U_GravaSX1(cPerg,"04",SB1->B1_TIPO)	// Tipo
		U_GravaSX1(cPerg,"05",SB1->B1_TIPO)	// Tipo
		U_GravaSX1(cPerg,"06","  ")			// Armazém
		U_GravaSX1(cPerg,"07","ZZ")			// Armazém
		U_GravaSX1(cPerg,"08",SB1->B1_GRUPO)// Grupo
		U_GravaSX1(cPerg,"09",SB1->B1_GRUPO)// Grupo
		U_GravaSX1(cPerg,"10",1)			// Moeda
		U_GravaSX1(cPerg,"11",1)			// Imprime Lote Sub s/Mov
		U_GravaSX1(cPerg,"12",1)			// Custo Médio
		U_GravaSX1(cPerg,"13",1)			// Endereço
		U_GravaSX1(cPerg,"14",3)			// Listar Produtos
		U_GravaSX1(cPerg,"15",1)			// Totaliza

		// Chama relatório
		MATR285()

	Endif

Return

/*/{Protheus.doc} sfCriaSb2
//Função para criar Saldo SB2
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfCriaSb2

	Local		aAreaOld	:= GetArea()

	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD)
		MsgInfo("Armazém padrão já existe!")
	Else
		If MsgYesNo("Deseja criar o armazém "+ SB1->B1_LOCPAD + " para o produto " + SB1->B1_COD + "?")
			CriaSb2(SB1->B1_COD,SB1->B1_LOCPAD)
		Endif
	Endif

	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfMatr435
// Ajusta perguntas e chama relatório de Kardex P/Lote
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfMatr435()

	Local	cPerg	:= "MR435A"

	U_GravaSX1(cPerg,"01",SB1->B1_COD) 	// De Produto
	U_GravaSX1(cPerg,"02",SB1->B1_COD) 	// Até Produto
	U_GravaSX1(cPerg,"03"," ")			// De Lote
	U_GravaSX1(cPerg,"04","ZZZZZ")		// Até Lote
	U_GravaSX1(cPerg,"05"," ")			// De Sublote
	U_GravaSX1(cPerg,"06","ZZZZZ")		// Até Sublote
	U_GravaSX1(cPerg,"07"," ")			// De Armazém
	U_GravaSX1(cPerg,"08","ZZ")			// Até Armazém
	U_GravaSX1(cPerg,"09",dDatabase-360)// De Data
	U_GravaSX1(cPerg,"10",dDatabase)	// Até Data
	U_GravaSX1(cPerg,"11",1)			// Lote Sub s/Mov
	U_GravaSX1(cPerg,"12",1)			// Lote Sub zerado
	U_GravaSX1(cPerg,"13",2)			// Qte Segunda Unidade

	MATR435()

Return


/*/{Protheus.doc} sfMatr910
// Ajusta perguntas e chama relatório de Kardex Fisico-Financeiro
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfMatr910()

	Local	cPerg	:= "MTR910"

	U_GravaSX1(cPerg,"01",SB1->B1_COD) 	// De Produto
	U_GravaSX1(cPerg,"02",SB1->B1_COD) 	// Até Produto
	U_GravaSX1(cPerg,"03"," ")			// Do Tipo
	U_GravaSX1(cPerg,"04","ZZ")			// Ate Tipo
	U_GravaSX1(cPerg,"05",dDatabase-360)// Do Periodo
	U_GravaSX1(cPerg,"06",dDatabase)	// Até Periodo
	U_GravaSX1(cPerg,"07",1)			// Lista Prod.Sem Movimento
	U_GravaSX1(cPerg,"08",SB1->B1_LOCPAD)// Qual Armazém
	U_GravaSX1(cPerg,"09","D")			// Doc/Sequencia
	U_GravaSX1(cPerg,"10",1)			// Saldo a Considerar 1-Atual 2-Fechamento
	U_GravaSX1(cPerg,"11",1)			// Qual Moeda
	U_GravaSX1(cPerg,"16",2)			// Sequencia Impressão 1-Digitação 2-Calculo
	U_GravaSX1(cPerg,"17",1)			// Lista Transferencias Endereços
	U_GravaSX1(cPerg,"18"," ")			// Do Grupo
	U_GravaSX1(cPerg,"19","ZZZZ")		// Ate Grupo

	MATR910()

Return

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
