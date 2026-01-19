#include 'protheus.ch'

Static oWSDL_02A
Static oWSDL_02B
Static oWSDL_02C

/*/{Protheus.doc} CrtTbl02
Rotina ponte para resolver o oproblea de chamadas de staticcall na 33
@type function
@version   1
@author leef.assis
@since 18/11/2022
/*/
User function CrtTbl02
   sfCreateTbl()
Return

/*/{Protheus.doc} AGWMSA02
//Função para Replicar os dados do ERP Protheus para integrar no WMS Spark
@author Marcelo Alberto Lauschner
@since 21/06/2018
@version 1.0
@return Nil
@type function
/*/
User function AGWMSA02(lExecAuto,lIsNewPrd)

	// Variável Array
	Local	aAreaOld		:= GetArea()
	// Variável Caractere
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cEspNfInt		:= GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cB1COD			:= ""
	Local	cB1DESC			:= ""
	Local	cB1UM			:= ""
	Local	cB1RASTRO


	Local	cB5CEME
	Local	cB1TPCONV
	// Variável Lógica
	Local	lIntSpark		:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
	Local	lExistSB5		:= .F.
	Local	oDlgSB5
	// Variável Numérica
	Local	nOpca			:= 0
	Local	nB1PESO			:= 0
	Local	nB1EMIN
	Local	nB5COMPRLC
	Local	nB5ALTURLC
	Local	nB5LARGLC
	Local	nB5VOLUMLC		:= 0
	Local	cB5ZONA			:= ""
	Local	nB1CONV			:= 0
	Local	nB1X3DECIM		:= TamSX3("D1_QUANT")[2]				//  Define o número de casas decimais para o recebimento do produto
	Private	cB1CODBAR1		:= ""
	Private cB1CODBAR2 		:= ""
	Private cB1CODBAR		:= ""
	Private cAlsProd		:= SuperGetMV("MV_ARQPROD",.F.,"SB1")
	Private lIsSBZ			:= cAlsProd == "SBZ"

	// Variáveis Private
	// Variável Lógica
	Private lExisB5Vol		:= .F.
	Default	lExecAuto		:= .F.
	Default	lIsNewPrd		:= .F.
	//MsgAlert(sb1->b1_cod,"AGWMSA02")
	// Não executa a validação se por acaso a chamada vier de um lançamento de nota de CTE
	If Type("CESPECIE") == "C" .And. !(Alltrim(CESPECIE) $ cEspNfInt)
		If !lExecAuto
			Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKEPN' configurado para apenas aceitar Espécie de Notas '" +cEspNfInt+"'. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		Endif
		RestArea(aAreaOld)
		Return
	Endif
	// Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
	If !lIntSpark
		If !lExecAuto
			Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		Endif
		RestArea(aAreaOld)
		Return
	Endif

	// Verifica se o Produto deve ser integrado ao WMS Spark ou não
	If !(Alltrim(SB1->B1_TIPO) $ cTpPrdInt)
		If !lExecAuto
			Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKTPI' configurado para apenas aceitar Tipos de Produto '"+cTpPrdInt+"', no produto consta '" + SB1->B1_TIPO + "'. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		Endif
		RestArea(aAreaOld)
		Return
	Endif

	If lIsSBZ
		DbSelectArea("SBZ")
		DbSetOrder(1)//BZ_FILIAL+BZ_COD
		DbSeek(xFilial("SBZ")+SB1->B1_COD)
	Endif

	// Só ativar quando mudar algo no dicionário da tabela
	sfCreateTbl()

	// Atribui valores para as variáveis
	DbSelectArea("SB1")
	cB1COD		:= SB1->B1_COD
	cB1DESC		:= SB1->B1_DESC
	cB1UM		:= SB1->B1_UM
	nB1PESO		:= SB1->B1_PESO
	nB1EMIN		:= SB1->B1_EMIN
	cB1CODBAR	:= SB1->B1_CODBAR
	cB1RASTRO	:= SB1->B1_RASTRO
	nB1CONV		:= 1 // SB1->B1_CONV
	cB1TPCONV	:= SB1->B1_TIPCONV

	If SB1->(FieldPos("B1_CODGTIN")) <> 0 .And. !Empty(SB1->B1_CODGTIN)
		cB1CODBAR1	:= SB1->B1_CODGTIN
	Endif

	DbSelectArea("SLK")
	DbSetOrder(2) // LK_FILIAL+LK_CODIGO+LK_CODBAR
	DbSeek(xFilial("SLK")+SB1->B1_COD)
	While !Eof() .And. SLK->(LK_FILIAL+LK_CODIGO) == xFilial("SLK")+SB1->B1_COD
		If Empty(cB1CODBAR) .And. Len(Alltrim(SLK->LK_CODBAR)) == 13 // Somente se for Ean13
			cB1CODBAR	:= SLK->LK_CODBAR
		ElseIf Empty(cB1CODBAR1)
			cB1CODBAR1	:= SLK->LK_CODBAR
		Else
			cB1CODBAR2	:= SLK->LK_CODBAR
		Endif
		DbSelectArea("SLK")
		DbSkip()
	EndDo

	// Verifico os códigos cadastrados na Filial 01 - Pois é a filial antiga - SEDE
	cFilSLK	:= Padr("01",Len(xFilial("SLK")))

	DbSelectArea("SLK")
	DbSetOrder(2) // LK_FILIAL+LK_CODIGO+LK_CODBAR
	DbSeek(cFilSLK+SB1->B1_COD)
	While !Eof() .And. SLK->(LK_FILIAL+LK_CODIGO) == cFilSLK+SB1->B1_COD
		If Empty(cB1CODBAR) .And. Len(Alltrim(SLK->LK_CODBAR)) == 13 // Somente se for Ean13
			cB1CODBAR	:= SLK->LK_CODBAR
		ElseIf Empty(cB1CODBAR1)
			cB1CODBAR1	:= SLK->LK_CODBAR
		ElseIf Empty(cB1CODBAR2)
			cB1CODBAR2	:= SLK->LK_CODBAR
		Endif
		DbSelectArea("SLK")
		DbSkip()
	EndDo



	// Verifica se existe o cadastro de Complemento de Produto para obter os dados
	DbSelectArea("SB5")
	DbSetOrder(1)
	If DbSeek(xFilial("SB5")+cB1COD)
		lExistSB5	:= .T.
		cB5CEME		:= SB5->B5_CEME
		nB5COMPRLC	:= SB5->B5_COMPRLC
		nB5ALTURLC	:= SB5->B5_ALTURLC
		nB5LARGLC	:= SB5->B5_LARGLC
		If SB5->(FieldPos("B5_VOLUMLC")) <> 0
			nB5VOLUMLC	:= SB5->B5_VOLUMLC
			lExisB5Vol	:= .T.

		Endif
	Else
		cB5CEME		:= Padr(cB1DESC,Len(SB5->B5_CEME))
		nB5COMPRLC	:= 0
		nB5ALTURLC	:= 0
		nB5LARGLC	:= 0
		If SB5->(FieldPos("B5_VOLUMLC")) <> 0
			nB5VOLUMLC	:= 0
			lExisB5Vol	:= .T.
		Endif

	Endif

	DbSelectArea("DC4")
	DbSetOrder(1)
	DC4->(DbSeek(xFilial("DC4")+SB5->B5_CODZON))
	If DC4->(Found())
		cB5ZONA     := DC4->DC4_DESZONA
	Endif

	If !lExecAuto .And. GetNewPar("MVSPARKIFC",.T.) .And. RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
		// Monta interface para revisar os dados de Logistica
		DEFINE MSDIALOG oDlgSB5 FROM 001,001 TO 210,530  Of oMainWnd TITLE OemToAnsi("Dados Complementares para Integração WMS Spark - " + GetNewPar("MVSPARKCLI","System")	 )  PIXEL

		@ 001, 002 TO 085, 265 OF oDlgSB5  PIXEL

		@ 011, 009 SAY OemToAnsi(RetTitle("B5_CEME",30))  SIZE 154, 7 OF oDlgSB5 PIXEL
		@ 010, 068 MSGET cB5CEME Picture PesqPict("SB5","B5_CEME")  SIZE 154, 10 Of oDlgSB5 Hasbutton PIXEL

		@ 025, 009 SAY OemToAnsi(RetTitle("B5_COMPRLC",30))  SIZE 54, 7 OF oDlgSB5 PIXEL
		@ 024, 068 MSGET nB5COMPRLC Picture PesqPict("SB5","B5_COMPRLC")  SIZE 54, 10 Of oDlgSB5 Hasbutton PIXEL

		@ 039, 009 SAY OemToAnsi(RetTitle("B5_ALTURLC",30))  SIZE 54, 7 OF oDlgSB5 PIXEL
		@ 038, 068 MSGET nB5ALTURLC Picture PesqPict("SB5","B5_ALTURLC")  SIZE 54, 10 Of oDlgSB5 Hasbutton PIXEL

		@ 053, 009 SAY OemToAnsi(RetTitle("B5_LARGLC",30))  SIZE 54, 7 OF oDlgSB5 PIXEL
		@ 052, 068 MSGET nB5LARGLC Picture PesqPict("SB5","B5_LARGLC")  SIZE 54, 10 Of oDlgSB5 Hasbutton PIXEL

		If lExisB5Vol
			@ 067, 009 SAY OemToAnsi(RetTitle("B5_VOLUMLC",30))  SIZE 54, 7 OF oDlgSB5 PIXEL
			@ 066, 068 MSGET nB5VOLUMLC Picture PesqPict("SB5","B5_VOLUMLC")  SIZE 54, 10 Of oDlgSB5 Hasbutton PIXEL
		Endif

		DEFINE SBUTTON FROM 090, 71 TYPE 1 ENABLE ACTION (nOpca := 1 ,oDlgSB5:End()) OF oDlgSB5
		DEFINE SBUTTON FROM 090, 99 TYPE 2 ENABLE ACTION (oDlgSB5:End()) OF oDlgSB5

		Activate MsDialog oDlgSB5 Centered
	Else
		nOpca	:= 1
	Endif

	If nOpca == 1

		DbSelectArea("SB5")
		DbSetOrder(1)
		If DbSeek(xFilial("SB5")+cB1COD)
			RecLock("SB5",.F.)
		Else
			RecLock("SB5",.T.)
			SB5->B5_FILIAL	:= xFilial("SB5")
			SB5->B5_COD		:= cB1COD
		Endif
		SB5->B5_CEME	:= cB5CEME
		SB5->B5_COMPRLC	:= nB5COMPRLC
		SB5->B5_ALTURLC	:= nB5ALTURLC
		SB5->B5_LARGLC	:= nB5LARGLC

		If lExisB5Vol
			SB5->B5_VOLUMLC	:= nB5VOLUMLC
		Endif
		SB5->(MsUnlock())

		lIsNewPrd	:= sfUpdate()

		// Grava os dados no WMS Spark
		//If sfCreateItemDataList(cB1COD,cB1DESC,cB1UM,nB1PESO,cB1RASTRO,nB1EMIN,cB1CODBAR,cB1CODBAR1,cB5CEME,nB5COMPRLC,nB5ALTURLC,nB5LARGLC,nB5VOLUMLC,nB1X3DECIM)
		If sfupdateItemData(cB1COD,cB1DESC,cB1UM,nB1PESO,cB1RASTRO,nB1EMIN,cB1CODBAR,cB1CODBAR1,cB5CEME,nB5COMPRLC,nB5ALTURLC,nB5LARGLC,nB5VOLUMLC,nB1X3DECIM,lIsNewPrd,cB5ZONA)
			// Função que atualiza os dados na tabela auxiliar de controle de Integração

			// 09/02/2019 - Só será enviada a informação de Códigos DUN e conversão quando for produto novo, pois a gestão de código irá ocorrer no WMS
			If lIsNewPrd
				If !Empty(cB1CODBAR) .And. !("SEM GTIN" $ UPPER(cB1CODBAR)) .And. !("." $ cB1CODBAR) .And. !("SEM GTIN" $ UPPER(cB1CODBAR))
					If cB1TPCONV == "M"
						//sfupdateDUNItemData(cB1COD,cB1CODBAR,1)
						sfcreateEANItemData(cB1COD,cB1CODBAR,1)
					ElseIf cB1TPCONV == "D"
						//sfupdateDUNItemData(cB1COD,cB1CODBAR,nB1CONV)
						sfcreateEANItemData(cB1COD,cB1CODBAR,nB1CONV)
					Endif
				Endif

				If !Empty(cB1CODBAR1) .And. Alltrim(cB1CODBAR1) <> Alltrim(cB1CODBAR) .And. !("SEM GTIN" $ UPPER(cB1CODBAR1)) .And. !("." $ cB1CODBAR1)
					If cB1TPCONV == "M"
						//sfupdateDUNItemData(cB1COD,cB1CODBAR1,1)
						sfcreateEANItemData(cB1COD,cB1CODBAR1,1)
					ElseIf cB1TPCONV == "D"
						//sfupdateDUNItemData(cB1COD,cB1CODBAR1,nB1CONV)
						sfcreateEANItemData(cB1COD,cB1CODBAR1,nB1CONV)
					Endif
				Endif

				If !Empty(cB1CODBAR2) .And. Alltrim(cB1CODBAR2) <> Alltrim(cB1CODBAR) .And. !("SEM GTIN" $ UPPER(cB1CODBAR2)) .And. !("." $ cB1CODBAR2)
					If cB1TPCONV == "M"
						//sfupdateDUNItemData(cB1COD,cB1CODBAR2,1)
						sfcreateEANItemData(cB1COD,cB1CODBAR2,1)
					ElseIf cB1TPCONV == "D"
						//sfupdateDUNItemData(cB1COD,cB1CODBAR2,nB1CONV)
						sfcreateEANItemData(cB1COD,cB1CODBAR2,nB1CONV)
					Endif
				Endif

			Endif
		Else // Se o item não foi gravado com sucesso no WMS - Deleta o registro como integrado
			sfDelete()
		Endif

	Endif


	RestArea(aAreaOld)

Return


Static Function sfupdateDUNItemData(cB1COD,cInB1CODBAR,nB1CONV)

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
	Local	cUrl			:= cUrlWsSpark + "SparkDUNItemDataWSBean?wsdl"
	// Variável Objeto
	Local	oXml
	// Variável Numérica de Loops
	Local	iZ
	Local	xRet			:= .F.
	Local 	nLoopTry		:= 0


	If oWSDL_02A == Nil
		oWSDL_02A := TWsdlManager():New()
		// Variável Default
		If GetNewPar("MVSPARKSSL",.T.)
			oWSDL_02A:lSSLInsecure := .T.
		Endif

		oWSDL_02A:SetAuthentication(cWsUsr , cWsPsw)

		While !xRet
			xRet	:= oWsdl_02A:ParseURL(cUrl)

			If !xRet
				If nLoopTry > 20
					U_MLFWLMSG( "Erro ParserURL : " + oWsdl_02A:cError  + " : " + cUrl )
					MsgAlert("Erro ParseURL: " + oWsdl_02A:cError)
					Return .F.
				Endif
				nLoopTry++
				U_MLFWLMSG( "Tentativa "+cValToChar(nLoopTry) + " de 20.Erro: " + oWsdl_02A:cError  + " : Url " + cUrl )
				Sleep(5*1000) // Aguarda 5 segundos para tentar de novo
			Endif
		Enddo

		aOps := oWSDL_02A:ListOperations()

		If Len( aOps ) == 0
			FWLogMsg("ERROR"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02","Erro ListOperations: " + oWSDL_02A:cError )
			MsgAlert("Erro ListOperations: " + oWSDL_02A:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Return .F.
		Endif
		xRet := oWSDL_02A:SetOperation( "updateDUNItemData" )

		If !xRet
			//FWLogMsg(<cSeverity >, [ cTransactionId ] , <cGroup >, <cCategory >, <cStep >, <cMsgId >, <cMessage >, <nMensure >, <nElapseTime >, <aMessage >)-> NIL
			FWLogMsg("ERROR"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SetOperation: " + oWSDL_02A:cError)
			MsgAlert("Erro SetOperation: " + oWSDL_02A:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Return .F.
		Endif


	Endif
	//VarInfo( "aOps", aOps )



	cSoapMsg	+= '	<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_createdun.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '   <soapenv:Header/>'
	cSoapMsg	+= '   <soapenv:Body>'
	cSoapMsg	+= '      <spar:updateDUNItemData>'

	// (String) username: usuário, exemplo: “admin”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<username>'+cWsUsr+'</username>'

	// (String) password: senha, exemplo: “admin”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<password>'+cWsPsw+'</password>'

	// (String) clientRef: número de cadastro do cliente, exemplo: “System”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<clientRef>'+cClientNumber+'</clientRef>'

	// (String) itemRef: número do produto, exemplo: “14006411”
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<itemRef>' + Alltrim(cB1COD) + '</itemRef>'

	// (String) eancod: código EAN que será cadastrado como DUN
	cSoapMsg	+= '         <!--Optional:-->'
	cSoapMsg	+= '         <eanCode>' + Alltrim(cInB1CODBAR) + '</eanCode>'

	// (Number) qtd: Quantidade de conversão do DUN
	cSoapMsg	+= '         <qtd>' + cValToChar(nB1CONV) + '</qtd>'

	cSoapMsg	+= '      </spar:updateDUNItemData>'
	cSoapMsg	+= '   </soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	FWLogMsg("INFO"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "SendSoapMsg - updateDUNItemData: " + cSoapMsg)

	cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWSDL_02A:SendSoapMsg(cSoapMsg)

	If !xRet
		FWLogMsg("ERROR"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SendSoapMsg: " + oWSDL_02A:cError )
		cTime += "Erro SendSoapMsg: " + oWSDL_02A:cError
		//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

		//MakeDir("c:\temp\") // Cria diretório se necessário
		//MemoWrite("c:\temp\send_soap_ean_"+Alltrim(cB1COD) + "_" + Alltrim(cInB1CODBAR)+".txt",cSoapMsg)

		//ShellExecute("open","c:\temp\send_soap"+Alltrim(cB1COD)+".txt","","c:\temp\send_soap"+Alltrim(cB1COD)+".txt",1)

		FWLogMsg("ERROR"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SetOperation: " + oWSDL_02A:cError)
		MsgAlert("Erro SendSoapMsg: " + oWSDL_02A:cError + " - cSoapMsg: " + cSoapMsg,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif

	// Pega a mensagem de resposta
	oXML := TXMLManager():New()
	cXml	:= oWSDL_02A:GetSoapResponse()
	cTime	+= 	cXml

	// Pega a mensagem de resposta parseada
	//FWLogMsg("ERROR"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02",oWSDL_02A:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
	cTime	+= oWSDL_02A:GetParsedResponse()

	If !oXML:Parse( cXML )
		FWLogMsg("ERROR"	,"SparkDUNItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02","Erro oXmlParse: " + oWSDL_02A:cError )
		MsgAlert("Erro oXmlParse: " + oWSDL_02A:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif

	sfDebugXml(oXML,@aReturn,"return")

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ],"aReturn")
		If aReturn[iZ] == "true"
			cTime	+= CRLF+CRLF+" CÓDIGO DUN ATUALIZADO COM SUCESSO!"+CRLF+CRLF
		Endif
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()

	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.


Static Function sfupdateItemData(cB1COD,cB1DESC,cB1UM,nB1PESO,cB1RASTRO,nB1EMIN,cInB1CODBAR,cInB1CODBAR1,cB5CEME,nB5COMPRLC,nB5ALTURLC,nB5LARGLC,nB5VOLUMLC,nB1X3DECIM,lIsNewPrd,cB5ZONA)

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
	Local	cUrl			:= cUrlWsSpark + "ManageItemDataWSBean?wsdl"
	// Variável Objeto
	Local	oXml
	// Variável Numérica de Loops
	Local	iZ
	// Variável Indefinida
	Local	xRet
	// Variável Default
	Default	cB1RASTRO		:= "L"		// Controla Lote
	Default	nB1EMIN			:= 0		// Estoque Mínimo
	Default	cInB1CODBAR		:= ""		// Código Barra Ean13
	Default	cInB1CODBAR1		:= ""		// Código Barra Ean13
	Default cB5CEME			:= cB1DESC	// Descrição completa do Produto
	Default	nB5COMPRLC		:= 0		// Comprimento
	Default nB5ALTURLC		:= 0		// Altura
	Default nB5LARGLC		:= 0		// Largura
	Default nB5VOLUMLC		:= 0   		// Volume - Cubagem
	Default nB1X3DECIM		:= 0		// Decimal da quantidade do Produto
	Default cB5ZONA		    := "" 		 // Zona de armazenagem

	If oWSDL_02B == Nil
		oWSDL_02B	:= TWsdlManager():New()
		If GetNewPar("MVSPARKSSL",.T.)
			oWSDL_02B:lSSLInsecure := .T.
		Endif

		oWSDL_02B:SetAuthentication(cWsUsr , cWsPsw)

		xRet	:= oWSDL_02B:ParseURL(cUrl)

		If !xRet
			FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro ParserURL: " + oWSDL_02B:cError )
			MsgAlert("Erro ParseURL: " + oWSDL_02B:cError)
			Return .F.
		Endif

		aOps := oWSDL_02B:ListOperations()

		If Len( aOps ) == 0
			FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02",  "Erro ListOperations: " + oWSDL_02B:cError )
			MsgAlert("Erro ListOperations: " + oWSDL_02B:cError)
			Return .F.
		Endif
		//VarInfo( "aOps", aOps )

		xRet := oWSDL_02B:SetOperation( "updateItemData" )

		If !xRet
			FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SetOperation: " + oWSDL_02B:cError )
			MsgAlert("Erro SetOperation: " + oWSDL_02B:cError)
			Return .F.
		Endif

	Endif

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:man="http://manage_itemdata.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '<soapenv:Header/>'
	cSoapMsg	+= '<soapenv:Body>'
	cSoapMsg	+= 		'<man:updateItemData>'
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<arg0>'
	//(String) clientNumber: número de cadastro do cliente, exemplo: “System”
	cSoapMsg	+= 			'<clientNumber>'+cClientNumber+'</clientNumber>'

	//(String) name: nome do produto
	cSoapMsg	+= 			'<name>'+Alltrim(sfNoAcento(cB1DESC))+'</name>'

	//(String) number: codigo do produto
	cSoapMsg	+= 			'<number>'+Alltrim(cB1COD)+'</number>'

	//(String) description: descrição do produto
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<description>'+Alltrim(sfNoAcento(cB5CEME))+'</description>'

	//(int) safetyStock: estoque de segurança(mínimo);  28/07/2020 -  (0) para todos os produtos [para não dar problema no abastecimento]
	cSoapMsg	+= 			'<safetyStock>'+cValToChar(0)+'</safetyStock>'

	//(boolean) lotMandatory: lote obrigatório; L=Lote;S=SubLote;N=Não
	cSoapMsg	+= 			'<lotMandatory>'+ IIf(cB1RASTRO $"L#S","true","false")+'</lotMandatory>'


	//(boolean) adviceMandatory: aviso obrigatório
	cSoapMsg	+= 			'<adviceMandatory>true</adviceMandatory>'

	//serialNorecordType: capturar número de série no processo ou não. SerialNoNumberType.NO_RECORD, = Não capturar
	//SerialNoNumberType.GOODS_OUT_RECORD = Capturar somente na saida.
	//SerialNoNumberType.ALWAYS_RECORD = Sempre capturar
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<serialNoRecordType>GOODS_OUT_RECORD</serialNoRecordType>'


	//(String) handlingUnit: unidade de manipulação, exemplo: “pcs”, “g”
	cSoapMsg	+= 			'<handlingUnit>'+Alltrim(cB1UM)+'</handlingUnit>'

	//(int) scale: número de casas decimais do produto;   padrão é 0.
	cSoapMsg	+= 			'<scale>'+cValToChar(nB1X3DECIM)+'</scale>'


	// 09/02/2019 - Só será enviado informação de código EAN para o WMS quando for Cadastro novo, pois a gestão irá ocorrer pelo WMS
	If lIsNewPrd
		//(array de String) eanCodes: códigos EAN do produto
		cSoapMsg	+= 			'<!--Zero or more repetitions:-->'
		cSoapMsg	+= 			'<eanCodes></eanCodes>'
		cSoapMsg	+= 			'<!--Zero or more repetitions:-->'
		cSoapMsg	+= 			'<eanCodes>'+Alltrim(cInB1CODBAR)+'</eanCodes>'
		If !Empty(cInB1CODBAR1) .And. cInB1CODBAR1 <> cInB1CODBAR
			cSoapMsg	+= 			'<eanCodes>'+Alltrim(cInB1CODBAR1)+'</eanCodes>'
		Endif
	Endif

	//(String) zone: zona do produto; este pode deixar pra nós, passa vazio
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<zone>'+Alltrim(cB5ZONA)+'</zone>'

	//(int) heigth: altura do produto
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<height>'+cValToChar(nB5ALTURLC)+'</height>'

	//(int) width: largura do produto
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<width>'+cValToChar(nB5LARGLC)+'</width>'

	//(int) depth: profundidade do produto
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<depth>'+cValToChar(nB5COMPRLC)+'</depth>'

	//(double) weight: peso do produto
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<weight>'+cValToChar(nB1PESO)+'</weight>'

	//(double) volume: volume do produto
	cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<volume>'+cValToChar(nB5VOLUMLC)+'</volume>'

	cSoapMsg	+= 		'</arg0>'
	cSoapMsg	+= 		'</man:updateItemData>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'

	cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWSDL_02B:SendSoapMsg(cSoapMsg)



	If !xRet
		FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SendSoapMsg: " + oWSDL_02B:cError )
		cTime += "Erro SendSoapMsg: " + oWSDL_02B:cError
		//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

		//MakeDir("c:\temp\") // Cria diretório se necessário
		//MemoWrite("c:\temp\send_soap"+Alltrim(cB1COD)+".txt",cSoapMsg)

		//ShellExecute("open","c:\temp\send_soap"+Alltrim(cB1COD)+".txt","","c:\temp\send_soap"+Alltrim(cB1COD)+".txt",1)

		Return .F.
	Endif

	// Pega a mensagem de resposta
	oXML := TXMLManager():New()
	cXml	:= oWSDL_02B:GetSoapResponse()

	cTime	+= 	cXml

	//FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02",  oWSDL_02B:GetParsedResponse() )

	//MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	cTime	+= oWSDL_02B:GetParsedResponse()

	If !oXML:Parse( cXML )
		FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro oXmlParse: " + oWSDL_02B:cError )
		cTime += "Erro oXmlParse: " + oWSDL_02B:cError
		MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif

	sfDebugXml(oXML,@aReturn,"return")

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ],"aReturn")
		If aReturn[iZ] == "Successfully update items"
			cTime	+= CRLF+CRLF+"PRODUTO ATUALIZADO COM SUCESSO!"+CRLF+CRLF
		Endif
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()

	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.


/*/{Protheus.doc} sfcreateEANItemData
Função para criar os códigos de barras
@type function
@version 
@author Marcelo Alberto Lauschner
@since 26/07/2020
@param cB1COD, character, param_description
@param cInB1CODBAR, character, param_description
@param nB1CONV, numeric, param_description
@return return_type, return_description
/*/
Static Function sfcreateEANItemData(cB1COD,cInB1CODBAR,nB1CONV)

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
	Local	cUrl			:= cUrlWsSpark + "SparkEANItemDataWSBean?wsdl"
	// Variável Objeto
	Local	oXml
	// Variável Numérica de Loops
	Local	iZ

	// Variável Indefinida
	Local	xRet
	// Variável Default

	If oWSDL_02C == Nil
		oWSDL_02C 	:= TWsdlManager():New()

		If GetNewPar("MVSPARKSSL",.T.)
			oWSDL_02C:lSSLInsecure := .T.
		Endif

		oWSDL_02C:SetAuthentication(cWsUsr , cWsPsw)

		xRet	:= oWSDL_02C:ParseURL(cUrl)

		If !xRet
			FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro ParserURL: " + oWSDL_02C:cError )
			MsgAlert("Erro ParseURL: " + oWSDL_02C:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Return .F.
		Endif

		aOps := oWSDL_02C:ListOperations()

		If Len( aOps ) == 0
			FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro ListOperations: " + oWSDL_02C:cError )
			MsgAlert("Erro ListOperations: " + oWSDL_02C:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Return .F.
		Endif

		//VarInfo( "aOps", aOps )
	Endif
	xRet := oWSDL_02C:SetOperation( "createEANItemData" )

	If !xRet
		FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SetOperation: " + oWSDL_02C:cError )
		MsgAlert("Erro SetOperation: " + oWSDL_02C:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif


	cSoapMsg	+= '	<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_add_ean_item_data.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= '	<soapenv:Header/>'
	cSoapMsg	+= '	<soapenv:Body>'
	cSoapMsg	+= '	  <spar:createEANItemData>'

	// (String) username: usuário, exemplo: “admin”;
		cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<username>'+cWsUsr+'</username>'

	// (String) password: senha, exemplo: “admin”;
		cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<password>'+cWsPsw+'</password>'

	// (String) clientRef: número de cadastro do cliente, exemplo: “System”;
		cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<clientRef>'+cClientNumber+'</clientRef>'

	// (String) itemRef: número do produto, exemplo: “14006411”;
		cSoapMsg	+= 			'<!--Optional:-->'
	cSoapMsg	+= 			'<itemRef>' + Alltrim(cB1COD) + '</itemRef>'

	// (String) eancod: código EAN que será cadastrado como DUN
	cSoapMsg	+= '         <!--Optional:-->'
	cSoapMsg	+= '         <eanCode>' + Alltrim(cInB1CODBAR) + '</eanCode>'


	cSoapMsg	+= '         <index>0</index>' // Sempre mandar Zero

	// (Number) qtd: Quantidade
	cSoapMsg	+= '         <qtd>' + cValToChar(nB1CONV) + '</qtd>'

	cSoapMsg	+= '  </spar:createEANItemData>'
	cSoapMsg	+= ' </soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'



	cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWSDL_02C:SendSoapMsg(cSoapMsg)

	If !xRet
		FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02", "Erro SendSoapMsg: " + oWSDL_02C:cError )
		cTime += "Erro SendSoapMsg: " + oWSDL_02C:cError
		//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

		//MakeDir("c:\temp\") // Cria diretório se necessário
		//MemoWrite("c:\temp\send_soap_ean_"+Alltrim(cB1COD) + "_" + Alltrim(cInB1CODBAR)+".txt",cSoapMsg)

		//ShellExecute("open","c:\temp\send_soap"+Alltrim(cB1COD)+".txt","","c:\temp\send_soap"+Alltrim(cB1COD)+".txt",1)

		//MsgAlert("Erro SendSoapMsg: " + oWSDL_02C:cError + " - cSoapMsg: " + cSoapMsg,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif

	oXML := TXMLManager():New()
	cXml	:= oWSDL_02C:GetSoapResponse()

	cTime	+= 	cXml

	// Pega a mensagem de resposta parseada
	//FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02",  oWSDL_02C:GetParsedResponse() )

	//MsgInfo(oWSDL_02C:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

	cTime	+= oWSDL_02C:GetParsedResponse()

	If !oXML:Parse( cXML )
		FWLogMsg("ERROR"	,"ManageItemDataWSBean"	,'1'	   ,FunName(),,"AGWMSA02",  "Erro oXmlParse: " + oWSDL_02C:cError )
		MsgAlert("Erro oXmlParse: " + oWSDL_02C:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif

	sfDebugXml(oXML,@aReturn,"return")

	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//MsgAlert(aReturn[iZ],"aReturn")
		If aReturn[iZ] == "true"
			cTime	+= CRLF+CRLF+" CÓDIGO DUN ATUALIZADO COM SUCESSO!"+CRLF+CRLF
		Endif
	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()

	//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.


/*/{Protheus.doc} sfCreateTbl
//Função para Criar a tabela de controle de Integração
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return Nil

@type function
/*/
Static Function sfCreateTbl()

	// Variável Array
	Local	aDbStruc 	:= {}
	Local	aArqStruAux	:= {}
	// Variável Caractere
	Local	cB1Tbl		:= GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIXChave	:= ""
	Local 	aCpoSX3
	Local 	nPos

	//B1_FILIAL+B1_COD
	aCpoSX3:= FwSX3Util():GetAllFields('SB1')

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_FILIAL'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})


	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_COD'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_DESC'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_UM'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_PESO'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_RASTRO'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_EMIN'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B1_CODBAR'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	aCpoSX3:= FwSX3Util():GetAllFields('SB5')

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B5_CEME'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B5_COMPRLC'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B5_ALTURLC'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B5_LARGLC'})
	Aadd(aDbStruc,{;
		GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
		GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	nPos := aScan(aCpoSX3, {|x| AllTrim(x) == 'B5_VOLUMLC'})
	If nPos > 0
		Aadd(aDbStruc,{;
			GetSx3Cache(aCpoSX3[nPos], 'X3_CAMPO'),;
			GetSx3Cache(aCpoSX3[nPos], 'X3_TIPO'),;
			GetSx3Cache(aCpoSX3[nPos], 'X3_TAMANHO'),;
			GetSx3Cache(aCpoSX3[nPos], 'X3_DECIMAL')})

	Endif

	DbSelectArea("SIX")
	DbSetOrder(1)
	DbSeek("SB1"+"1")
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

	Local	lRet		:= .F.
	// Variável Caractere
	Local	cB1Tbl		:= GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro

	DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )

	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos

	dbSetIndex(cB1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta

	If DbSeek(IIf(lIsSBZ,SBZ->BZ_FILIAL,SB1->B1_FILIAL)+SB1->B1_COD)
		RecLock((cIdTbl),.F.)
		//(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->B1_DESC 		:= SB1->B1_DESC
		(cIdTbl)->B1_UM		 	:= SB1->B1_UM
		(cIdTbl)->B1_PESO 		:= SB1->B1_PESO
		(cIdTbl)->B1_RASTRO		:= SB1->B1_RASTRO
		(cIdTbl)->B1_EMIN		:= SB1->B1_EMIN
		(cIdTbl)->B1_CODBAR		:= IIf(!Empty(cB1CODBAR),cB1CODBAR,IIf(!Empty(cB1CODBAR1),cB1CODBAR1,cB1CODBAR2))
		(cIdTbl)->B5_CEME	 	:= SB5->B5_CEME
		(cIdTbl)->B5_COMPRLC 	:= SB5->B5_COMPRLC
		(cIdTbl)->B5_ALTURLC 	:= SB5->B5_ALTURLC
		(cIdTbl)->B5_LARGLC 	:= SB5->B5_LARGLC
		If lExisB5Vol
			(cIdTbl)->B5_VOLUMLC 	:= SB5->B5_VOLUMLC
		Endif
		(cIdTbl)->(MsUnlock())
		//(cIdTbl)->(DBCommit())
		lRet	:= .F.
	Else
		lRet	:= .T.
		(cIdTbl)->(DBAppend( .F. ))
		(cIdTbl)->B1_FILIAL 	:= Iif(lIsSBZ,SBZ->BZ_FILIAL,SB1->B1_FILIAL)
		(cIdTbl)->B1_COD 		:= SB1->B1_COD
		(cIdTbl)->B1_DESC 		:= SB1->B1_DESC
		(cIdTbl)->B1_UM		 	:= SB1->B1_UM
		(cIdTbl)->B1_PESO 		:= SB1->B1_PESO
		(cIdTbl)->B1_RASTRO		:= SB1->B1_RASTRO
		(cIdTbl)->B1_EMIN		:= SB1->B1_EMIN
		(cIdTbl)->B1_CODBAR		:= IIf(!Empty(cB1CODBAR),cB1CODBAR,IIf(!Empty(cB1CODBAR1),cB1CODBAR1,cB1CODBAR2))
		(cIdTbl)->B5_CEME	 	:= SB5->B5_CEME
		(cIdTbl)->B5_COMPRLC 	:= SB5->B5_COMPRLC
		(cIdTbl)->B5_ALTURLC 	:= SB5->B5_ALTURLC
		(cIdTbl)->B5_LARGLC 	:= SB5->B5_LARGLC
		If lExisB5Vol
			(cIdTbl)->B5_VOLUMLC 	:= SB5->B5_VOLUMLC
		Endif
		(cIdTbl)->(DBCommit())
	Endif
	(cIdTbl)->(DbCloseArea())

Return lRet


/*/{Protheus.doc} sfDelete
//Função para deletar registro na tabela de Integração
@author Marcelo Alberto Lauschner
@since 07/07/2018
@version 1.0
@return Nil

@type function
/*/
Static Function sfDelete()

	// Variável Caractere
	Local	cB1Tbl		:= GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro

	DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cB1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta
	If DbSeek(SB1->(B1_FILIAL+B1_COD))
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
@return ${return}, ${return_description}
@param oXML		, object	, Objeto XML que será debugado
@param aReturn	, array		, Array que será populada com os valores dos retornos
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
	Local 	nI
	Local	nLen
	// Variável Indefinida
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
		endif

		if xRet == .F.
			cTextOut += "Error: " + oXML:Error() + CRLF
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

	//ConOut("+------------------------------------+")
	//ConOut(cOut)
	If lOutJson
		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,2])
		Next nO
	Else
		//cOut	:= DecodeUTF8(cOut)
		//ConOut(cOut)

		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,3])
		Next nO

		cOut	:= Alltrim(Upper(cOut))
	Endif
	//ConOut(cInChar)
	//ConOut(cOut)
	//ConOut("+++------------------------------------+")

Return cOut
