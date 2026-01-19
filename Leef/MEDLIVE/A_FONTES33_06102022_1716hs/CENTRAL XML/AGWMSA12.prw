#include 'protheus.ch'
#include 'topconn.ch'


/*/{Protheus.doc} AGWMSA12
//Função para pegar os dados da Ordem de Separação no WMS Spark e ajustar o pedido de venda no ERP
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@param cCB7ORDSEP, characters, descricao
@param cC9PEDIDO, characters, descricao
@type User Function
/*/
User Function AGWMSA12(cCB7ORDSEP,cC9PEDIDO,lNoFat,lAjustVol)

	Default 	cCB7ORDSEP	:= "05008076-059805"
	Default		cC9PEDIDO	:= "059805"
	Default		lNoFat		:= .F.
	Default 	lAjustVol	:= .F.

	If !lAjustVol
		getFinishOrderInformation(cCB7ORDSEP,cC9PEDIDO,lNoFat)
	Endif

	// Efetua chamada de volumes
	getDetailedFinishedOrderInfo(cCB7ORDSEP,cC9PEDIDO,lNoFat)

Return

/*/{Protheus.doc} getFinishOrderInformation
// Executa método que busca os dados do WMS para ajustar o pedido no ERP
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@param cCB7ORDSEP, characters, descricao
@param cC9PEDIDO, characters, descricao
@type Static Function
/*/
Static Function getFinishOrderInformation(cCB7ORDSEP,cC9PEDIDO,lNoFat)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aItemRet		:= {}
	Local	aSB1WMS			:= {}
	// Variáveis Bloco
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
	Local	cPrdNo			:= ""
	Local	cC6VDObs		:= ""
	Local 	cStsRet			:= ""
	Local	cArmIntSpk		:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local   cStatus 		:= ""
	// Veriáveis Lógicas
	Local	lExibDiv		:=  RetCodUsr() $ GetNewPar("MVSPARKDC9","000000")
	Local  	lExistDiv		:= .F.
	// Variáveis Numéricas de Loops
	Local	iZ, iP, iW, iX ,iK
	Local	nPos
	// Variáveis Numéricas
	Local	nVlrCred		:= 0
	Local 	nQtdNew			:= 0
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	Local	oDlgSB1WMS
	Local	oPanelMeio
	Local	oSB1WMS

	// Variáveis para controled de ajuste de estoque
	Local		nQteBlq	:= 0
	Local		nQteLib	:= 0
	Local		nVlrCred	:= 0
	Local 		aLib	 	:= {.T.,.T.,.F.,.F.}
	Local		lExecLib	:= .F.


	//Variáveis Indefinidas
	Local	xRet
	Private	cLoteWMS		:= ""
	Private	nQteLibera		:= 0
	Private nQtePicked		:= 0
	Private nQteAmount		:= 0
	Private aLoteXQtd		:= {}
	Private nVolumes		:= 0
	Private cOrdSepC9 		:= Substr(cCB7ORDSEP,Len(cFilAnt)+1,6)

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

	xRet := oWsdl:SetOperation( "getFinishOrderInformation" )

	If !xRet
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F.
	Endif


	/* Solicitação

	<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_managerorder.ws.inventory.los.linogistix.de/">
	<soapenv:Header/>
	<soapenv:Body>
	<spar:getFinishOrderInformation>
	<!--Optional:-->
	<clientRef>Agrosul</clientRef>
	<!--Optional:-->
	<externalNumber>10101010</externalNumber>
	</spar:getFinishOrderInformation>
	</soapenv:Body>
	</soapenv:Envelope>
	*/

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_managerorder.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= 	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+=  	'<spar:getFinishOrderInformation>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<clientRef>'+cClientNumber+'</clientRef>'

	//(String) externalNumber:
	cSoapMsg	+= 		'<externalNumber>'+Alltrim(cCB7ORDSEP)+'</externalNumber>'


	cSoapMsg	+= 	'</spar:getFinishOrderInformation>'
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

	sfDebugXml(oXML,@aReturn,{"return","destino#number#state#qtdVolumes#totalPeso","listUnit","label#location#peso","positions","itemData#amount#amountPicked#lot#additionalContent","assets","asset"})

	//VarInfo("aReturn",aReturn)
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//	MsgAlert(aReturn[iZ],"aReturn")
		aItemRet		:= {"",0,0,"","","",""}	// "itemData#amount#amountPicked#lot#assets#additionalContent"

		For iP := 1 To Len(aReturn[iZ])
			// Sendo Array refaz loop
			If ValType(aReturn[iZ,iP]) == "A"

				For iW := 1 To Len(aReturn[iZ,iP])-2
					//
					If Valtype(aReturn[iZ,iP,iW]) == "C"

						//MsgAlert(aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW] + " " + ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
						If aReturn[iZ,iP,iW] == "itemData"
							aItemRet[1] 	:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "amount"
							//MsgAlert(aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW])
							aItemRet[2] 	+= Val(aReturn[iZ,iP,iW+2])
							nQteAmount		+= Val(aReturn[iZ,iP,iW+2])
						ElseIf aReturn[iZ,iP,iW] == "amountPicked"
							//MsgAlert(aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW])
							aItemRet[3] 	+= Val(aReturn[iZ,iP,iW+2])
							nQtePicked		+= Val(aReturn[iZ,iP,iW+2])
						ElseIf aReturn[iZ,iP,iW] == "lot"
							//MsgAlert(aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW])
							aItemRet[4] 	:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "assets"
							//MsgAlert("Produto:" + aItemRet[1] + " " + aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW])
							aItemRet[5] 	:= StrTran(StrTran(aReturn[iZ,iP,iW+2],Chr(13)," "),Chr(10),"") + ";"
							// Grava o Número de Volumes
						ElseIf aReturn[iZ,iP,iW] == "additionalContent"
							//MsgAlert(aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW])
							aItemRet[6] 	:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "state"
							cStsRet			:= 	aReturn[iZ,iP,iW+2]
							aItemRet[7]		:=  cStsRet
						ElseIf aReturn[iZ,iP,iW] == "qtdVolumes"
							nVolumes	:= 	Val(aReturn[iZ,iP,iW+2])
							//MsgAlert(cC9PEDIDO,"C9PEDIDO")
							DbSelectArea("SC5")
							DbSetOrder(1)
							If DbSeek(xFilial("SC5")+cC9PEDIDO)
								RecLock("SC5",.F.)
								SC5->C5_VOLUME1		:= Val(aReturn[iZ,iP,iW+2])
								SC5->C5_ESPECI1		:= "VOLUME"
								MsUnlock()
							Endif
							// Grava o Peso Liquido e Bruto para geração da NOta
						ElseIf aReturn[iZ,iP,iW] == "totalPeso"
							// Peso mantém leitura do que é calculado no Protheus -
							DbSelectArea("SC5")
							DbSetOrder(1)
							If DbSeek(xFilial("SC5")+cC9PEDIDO)
								RecLock("SC5",.F.)
								SC5->C5_PESOL		:= Val(aReturn[iZ,iP,iW+2])
								SC5->C5_PBRUTO		:= Val(aReturn[iZ,iP,iW+2])
								MsUnlock()
							Endif
							/*
							cQry := ""
							cQry += "SELECT SUM(C9_QTDLIB*B1_PESO) PESOLIQ ,SUM(C9_QTDLIB*B1_PESBRU) PESOBRUTO "
							cQry += "  FROM " + RetSqlName("SC9") + " SC9, " + RetSqlName("SB1") + " SB1 "
							cQry += " WHERE SB1.D_E_L_E_T_ = ' ' "
							cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
							cQry += "   AND B1_COD = C9_PRODUTO "
							cQry += "   AND B1_FILIAL = '"+xFilial("SB1") + "' "
							cQry += "   AND SC9.D_E_L_E_T_ = ' ' "
							cQry += "   AND C9_BLCRED = '  ' "
							cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")
							If !lNoFat
								cQry += "   AND C9_NFISCAL = '      ' "
								cQry += "   AND C9_SERIENF = '   ' "
							Endif
							cQry += "   AND C9_ORDSEP = '" + Substr(cCB7ORDSEP,3,6)+ "' "
							cQry += "   AND C9_PEDIDO = '" + cC9PEDIDO+ "'"
							cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
							cQry += " GROUP BY C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP "
							cQry += " ORDER BY C9_PEDIDO "

							TCQUERY cQry NEW ALIAS "QRPA"
							If !Eof()
								DbSelectArea("SC5")
								DbSetOrder(1)
								If DbSeek(xFilial("SC5")+cC9PEDIDO)
									If SC5->C5_PESOL <> QRPA->PESOLIQ  .Or. SC5->C5_PBRUTO <> QRPA->PESOBRUTO
										MsgAlert("Ajustei peso líquido de " + cValToChar(SC5->C5_PESOL)  + " para " + cValToChar(QRPA->PESOLIQ) + " / Peso Bruto de " + cValToChar(SC5->C5_PBRUTO) +  " para " + cValToChar(QRPA->PESOBRUTO))
										RecLock("SC5",.F.)
										SC5->C5_PESOL		:= QRPA->PESOLIQ
										SC5->C5_PBRUTO		:= QRPA->PESOBRUTO
										MsUnlock()
									Endif
								Endif
							Endif
							QRPA->(DbCloseArea())
							*/
						Endif

					Endif
				Next



			ElseIf ValType(aReturn[iZ,iP]) == "C"
				// Validando return
				//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP] ) //+ " " + ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				If aReturn[iZ,iP] == "return"
					//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP])
				Endif
				// Validando o listUnit
				If aReturn[iZ,iP] == "listUnit"
					//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP])
				Endif
				// Validando positions
				If aReturn[iZ,iP] == "positions"
					//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP])
				Endif
			Endif
		Next

		VarInfo("aItemRet",aItemRet)


		If (lNoFat .Or. IsInCallStack("MATA460A") .Or. IsInCallStack("MATA460B") .Or. IsInCallStack("U_M460MARK") .Or. IsInCallStack("U_AGWMSA10"));
				.And. !Empty(aItemRet[1]) .And. !Empty(aItemRet[4])

			nPos	:= aScan(aLoteXQtd,{|x|  x[1]+x[2] == aItemRet[6]+aItemRet[1] })
			// Se for o mesmo ID de item Origem + Produto
			If nPos > 0

				nPos1	:= aScan(aLoteXQtd[nPos][3],{|x|  x[1] == aItemRet[4] })
				If nPos1 > 0
					aLoteXQtd[nPos][3][nPos1][2]	+= aItemRet[2]
					aLoteXQtd[nPos][3][nPos1][3]	+= aItemRet[3]
				Else
					Aadd(aLoteXQtd[nPos][3],{aItemRet[4],; 	// 3,1-Lote
						aItemRet[2],;						// 3,2-Qtd Aviso
						aItemRet[3]})						// 3,3-Qtd Separada
				Endif
				aLoteXQtd[nPos][4]	+= aItemRet[3]
			Else
				// Produto / Lote / Qtd Aviso / Qte Separada / Chave SC9 ( C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO)
				//Aadd(aLoteXQtd,{aItemRet[1],aItemRet[4],aItemRet[2],aItemRet[3],aItemRet[6]})

				Aadd(aLoteXQtd,{aItemRet[6],; 		// 1-Chave SC9 ( C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO)
					aItemRet[1],;					// 2-Produto
					{{aItemRet[4],;					// 3,1-Lote
					aItemRet[2],;					// 3,2-Qtd Aviso
					aItemRet[3]}},;					// 3,3-Qtd Separada
					aItemRet[3],;					// 4-Qte Separada - Totalizada por produto
					aItemRet[7]})					// 5-Código retorno do Item
			Endif

			Aadd(aSB1WMS,aItemRet)

		ElseIf (lNoFat .Or. IsInCallStack("MATA460A") .Or. IsInCallStack("MATA460B") .Or. IsInCallStack("U_M460MARK") .Or. IsInCallStack("U_AGWMSA10"));
				.And. !Empty(aItemRet[1]) .And. Empty(aItemRet[3])

			// Produto / Lote / Qtd Aviso / Qte Separada / Chave SC9 ( C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO)
			//	Aadd(aLoteXQtd,{aItemRet[1],aItemRet[4],aItemRet[2],aItemRet[3],aItemRet[6]})
			Aadd(aSB1WMS,aItemRet)
		Endif

	Next

	VarInfo("aLoteXQtd",aLoteXQtd)

	If cStsRet $ "700" .And. !lNoFat

		For iX := 1 To Len(aLoteXQtd)

			cQry := ""
			cQry += "SELECT C9.R_E_C_N_O_ SC9RECNO,C9_FILIAL,C9_PEDIDO,C9_ITEM,C9_SEQUEN,C9_PRODUTO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_LOTECTL,C9_QTDLIB,C9_LOCAL "
			cQry += "  FROM " + RetSqlName("SC9") + " C9 "
			cQry += " WHERE C9.D_E_L_E_T_ <> '*' "
			cQry += "   AND C9_NFISCAL = '         ' "
			cQry += "   AND C9_SERIENF = '   ' "
			cQry += "   AND SUBSTRING(C9_BLINF,1,3) NOT IN('AJ-','AB-','AL-','OK-') "
			cQry += "   AND ((C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO) = '" + aLoteXQtd[ix,1] + "' OR "
			cQry += "        (C9_ITEM+'|'+C9_SEQUEN+'|') = '" + aLoteXQtd[ix,1] + "')"
			cQry += "   AND C9_ORDSEP = '" + Substr(cCB7ORDSEP,Len(cFilAnt)+1,6) + "'"
			cQry += "   AND C9_PEDIDO = '" + cC9PEDIDO + "'"
			cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
			cQry += " ORDER BY C9_ITEM,C9_SEQUEN "

			TCQUERY cQry NEW ALIAS "QRT"

			While !Eof()

				DbSelectArea("SC9")
				DbGoto(QRT->SC9RECNO)
				RecLock("SC9",.F.)
				SC9->C9_BLINF 	:= "OK-Encontrou WMS"
				SC9->(MsUnlock())

				DbSelectArea("SC5")
				DbSetOrder(1)
				DbSeek(xFilial("SC5")+QRT->C9_PEDIDO)
				cLiberOk := SC5->C5_LIBEROK


				DbSelectArea("SC6")
				DbSetOrder(1)
				DbSeek(xFilial("SC6")+QRT->C9_PEDIDO+QRT->C9_ITEM)

				// Se o lote já estiver preenchido na SC9 e o Lote for diferente do que voltou do WMS
				// Ou se houve mais de 1 lote retornado do WMS
				// Ou se o lote estiver em branco na SC9
				If (!Empty(SC9->C9_LOTECTL) .And. Alltrim(SC9->C9_LOTECTL)  <> Alltrim(aLoteXQtd[ix,3,1,1])) .Or. ;
						Len(aLoteXQtd[iX,3]) > 1 .Or. ;
						Empty(SC9->C9_LOTECTL) .Or. ;
						aLoteXQtd[iX,4] <> SC9->C9_QTDLIB

					Begin Transaction

						nVlrCred 	:= 0
						nQtdNew 	:= aLoteXQtd[iX,4] 		// Quantidade total do item separada no WMS
						nQtdAnt  	:= SC9->C9_QTDLIB - nQtdNew

						Aadd(aSB1WMS,{" ------ ",0,0,"","",""})
						Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,0,"","Estornou item/lote "+SC9->C9_LOTECTL,""})

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Estorna a liberacao atual                                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SC9->(A460Estorna(/*lMata410*/,/*lAtuEmp*/,@nVlrCred))

						Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,0,"","Qtde Lotes  "+ cValToChar(Len(aLoteXQtd[iX,3])),"" })

						If Len(aLoteXQtd[iX,3]) > 0
							// Inicia Loop pelos Lotes retornados do WMS
							For iK := 1 To Len(aLoteXQtd[iX,3])

								If nQtdNew > 0
									DbSelectArea("SB8")
									DbSetOrder(3)//B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
									If DbSeek(xFilial("SB8")+ QRT->C9_PRODUTO + QRT->C9_LOCAL + Padr(aLoteXQtd[ix,3,Ik,1],Len(SB8->B8_LOTECTL)))

										If (SB8->B8_SALDO - SB8->B8_EMPENHO - SB8->B8_QACLASS)  < Min(aLoteXQtd[ix,3,Ik,3],nQtdNew)

											sfCriaSD3(QRT->C9_PRODUTO/*cInCod*/,QRT->C9_LOCAL/*cInArm*/,SB8->B8_LOTECTL/*cInLotCtl*/,aLoteXQtd[ix,3,Ik,3]/*nInQte*/,cC9PEDIDO/*cInped*/)

											// Soma o Saldo necessário para liberar
											//DbSelectArea("SB8")
											//RecLock("SB8",.F.)
											//SB8->B8_SALDO 	+= IIf((SB8->B8_SALDO - SB8->B8_EMPENHO) < 0 ,(SB8->B8_SALDO - SB8->B8_EMPENHO)*-1,0) + Min(aLoteXQtd[ix,3,Ik,3],nQtdNew)
											//SB8->(MsUnlock())
											Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,Min(aLoteXQtd[ix,3,Ik,3],nQtdNew),"","Forçado Saldo Lote "+ cValToChar(SB8->B8_SALDO),"" })

										Endif
									Else
										//lExibDiv	:= .T.
										//MsgAlert("Produto '" + SC9->C9_PRODUTO + "' Qte Separada " + cValToChar(aLoteXQtd[ix,3,Ik,3]) + " não encontrou o lote '" + aLoteXQtd[ix,3,Ik,1] + "' no Protheus.")
										Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,aLoteXQtd[ix,3,Ik,3],"","Não encontrou o lote "+aLoteXQtd[ix,3,Ik,1] ,""})
										sfCriaSD3(QRT->C9_PRODUTO/*cInCod*/,QRT->C9_LOCAL/*cInArm*/,Padr(aLoteXQtd[ix,3,Ik,1],Len(SB8->B8_LOTECTL))/*cInLotCtl*/,aLoteXQtd[ix,3,Ik,3]/*nInQte*/,cC9PEDIDO/*cInPed*/)

										/*RecLock("SB8",.T.)
										SB8->B8_FILIAL		:= xFilial("SB8")
										SB8->B8_PRODUTO		:= SC9->C9_PRODUTO
										SB8->B8_LOCAL		:= QRT->C9_LOCAL
										SB8->B8_LOTECTL		:= aLoteXQtd[ix,3,Ik,1]
										SB8->B8_NUMLOTE		:= ""
										SB8->B8_DFABRIC		:= dDataBase-60 // Força uma data fictícia de FAbricação
										SB8->B8_DTVALID		:= dDataBase+30 //
										SB8->B8_SALDO		:= Min(aLoteXQtd[ix,3,Ik,3],nQtdNew)
										SB8->(MsUnlock())*/
									Endif

									Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,Min(aLoteXQtd[ix,3,Ik,3],nQtdNew),"","Libera Lote "+ aLoteXQtd[ix,3,Ik,1],"" })


									DbSelectArea("SBF")
									DbSetOrder(2)//BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
									If DbSeek(xFilial("SBF")+QRT->C9_PRODUTO + QRT->C9_LOCAL + Padr(aLoteXQtd[ix,3,Ik,1],Len(SB8->B8_LOTECTL)) + Padr(" ",Len(SB8->B8_NUMLOTE))+"ZZZ"+"WMS-SPARK      ")
										//RecLock("SBF",.F.)
										//SBF->BF_QUANT 	+= IIf((SBF->BF_QUANT - SBF->BF_EMPENHO) < 0 ,(SBF->BF_QUANT - SBF->BF_EMPENHO)*-1,0) + Min(aLoteXQtd[ix,3,Ik,3],nQtdNew)
										//SBF->(MsUnlock())
										If (SBF->BF_QUANT - SBF->BF_EMPENHO) < aLoteXQtd[ix,3,Ik,3]
											sfCriaSD3(QRT->C9_PRODUTO/*cInCod*/,QRT->C9_LOCAL/*cInArm*/,Padr(aLoteXQtd[ix,3,Ik,1],Len(SB8->B8_LOTECTL))/*cInLotCtl*/,aLoteXQtd[ix,3,Ik,3]/*nInQte*/,cC9PEDIDO/*cInPed*/)

											Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,Min(aLoteXQtd[ix,3,Ik,3],nQtdNew),"","Forçado Saldo "+  cValToChar(SBF->BF_QUANT) + " Endereço:"+SBF->BF_LOCALIZ ,""})
										Endif 
									Else
										//lExibDiv	:= .T.
										//MsgAlert("Produto '" + SC9->C9_PRODUTO + "' Qte Separada " + cValToChar(aLoteXQtd[ix,3,Ik,3]) + " não encontrou o lote/Endereço '" + aLoteXQtd[ix,3,Ik,1] + "/WMS-SPARK' no Protheus.")
										Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,aLoteXQtd[ix,3,Ik,3],"","Não encontrou o endereço/lote "+aLoteXQtd[ix,3,Ik,1] + "/WMS-SPARK",""})

										sfCriaSD3(QRT->C9_PRODUTO/*cInCod*/,QRT->C9_LOCAL/*cInArm*/,Padr(aLoteXQtd[ix,3,Ik,1],Len(SB8->B8_LOTECTL))/*cInLotCtl*/,aLoteXQtd[ix,3,Ik,3]/*nInQte*/,cC9PEDIDO/*cInPed*/)


										/*RecLock("SBF",.T.)
										SBF->BF_FILIAL		:= xFilial("SBF")
										SBF->BF_PRODUTO		:= QRT->C9_PRODUTO
										SBF->BF_LOCAL		:= QRT->C9_LOCAL
										SBF->BF_LOTECTL		:= SB8->B8_LOTECTL
										SBF->BF_NUMLOTE		:= SB8->B8_NUMLOTE
										SBF->BF_PRIOR		:= "ZZZ"
										SBF->BF_LOCALIZ		:= "WMS-SPARK"
										SBF->BF_NUMSERI		:= ""
										SBF->BF_QUANT		:= Min(aLoteXQtd[ix,3,Ik,3],nQtdNew)
										SBF->(MsUnlock())
										*/
									Endif
									RecLock("SC6",.F.)
									SC6->C6_LOTECTL 	:= 	SB8->B8_LOTECTL //aSaldos[nX][1]
									SC6->C6_NUMLOTE 	:= 	SB8->B8_NUMLOTE	//aSaldos[nX][2]
									SC6->C6_NUMOSFA     :=  "AGWMSA12_513"
									//-- Grava o endereco somente quando NAO ha integracao com o wms
									//If	!(IntDL(SC6->C6_PRODUTO) //.And. !Empty(SC6->C6_SERVIC))
									SC6->C6_LOCALIZ 	:= 	SBF->BF_LOCALIZ	//aSaldos[nX][3]
									//EndIf
									SC6->C6_NUMSERI 	:= "" //aSaldos[nX][4]
									SC6->C6_DTVALID 	:= SB8->B8_DTVALID	//aSaldos[nX][7]
									SC6->C6_POTENCI 	:= 0 //aSaldos[nX][6]
									SC6->C6_BLOQUEI 	:= " " // Forca liberação de regra
									SC6->C6_BLQ			:= ""
									//SC6->C6_QTDEMP		:= 0
									//SC6->C6_QTDEMP2		:= 0
									SC6->(MsUnlock())
									//MaLibDoFat(nRegSC6,nQtdaLib,lCredito,lEstoque,lAvCred,lAvEst,lLibPar,lTrfLocal,aEmpenho,bBlock,aEmpPronto,lTrocaLot,lGeraDCF,nVlrCred,nQtdalib2)
									nQtdLib	:= MaLibDoFat(SC6->(RecNo()),aLoteXQtd[ix,3,Ik,3],.T./*lCredito*/,.T./*lEstoque*/,.F./*lAvCred*/,.F./*lAvEst*/,.F./*lLibPar*/,.F./*lTrfLocal*/,/*aEmpenho*/,{|| SC9->C9_ORDSEP := cOrdSepC9 ,SC9->C9_BLINF	:= "AJ-Ajuste 1-Nova Liberacao",SC9->C9_BLWMS := "03"}/*bBlock*/,/*aEmpPronto*/,/*lTrocaLot*/,/*lOkExpedicao*/,@nVlrCred,/*nQtdalib2*/)

									Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,nQtdLib,"","Liberação MaLibDoFat ",""})

									If nQtdLib <= 0
										nQtdLib	:= MaLibDoFat(SC6->(RecNo()),Min(aLoteXQtd[ix,3,Ik,3],nQtdNew),.T./*lCredito*/,.F./*lEstoque*/,.F./*lAvCred*/,.F./*lAvEst*/,.F./*lLibPar*/,.F./*lTrfLocal*/,/*aEmpenho*/,{|| SC9->C9_ORDSEP := cOrdSepC9 ,SC9->C9_BLINF	:= "AJ-Ajuste 2-Nova Liberacao",SC9->C9_BLWMS := "03"}/*bBlock*/,/*aEmpPronto*/,/*lTrocaLot*/,/*lOkExpedicao*/,@nVlrCred,/*nQtdalib2*/)
									Endif
									nQtdNew -= aLoteXQtd[ix,3,Ik,3]
									RecLock("SC6",.F.)
									SC6->C6_LOTECTL := ''//aSaldos[nX][1]
									SC6->C6_NUMLOTE := ''//aSaldos[nX][2]
									SC6->C6_LOCALIZ := ''//aSaldos[nX][3]
									SC6->C6_NUMSERI := ''//aSaldos[nX][4]
									SC6->C6_DTVALID := Ctod('')//aSaldos[nX][7]
									SC6->C6_POTENCI := 0//aSaldos[nX][6]
									SC6->(MsUnlock())
									//lExibDiv	:= .T.

								EndIf
							Next iK
						Else
							MaLibDoFat(SC6->(RecNo()),nQtdNew,.T./*lCredito*/,.F./*lEstoque*/,.F./*lAvCred*/,.F./*lAvEst*/,.F./*lLibPar*/,.F./*lTrfLocal*/,/*aEmpenho*/,{|| SC9->C9_BLINF	:= "AB-2-Blq Sem Inf.WMS"}/*bBlock*/,/*aEmpPronto*/,/*lTrocaLot*/,/*lOkExpedicao*/,@nVlrCred,/*nQtdalib2*/)
						EndIf
						// Quantidade que não foi separada ficará bloqueada
						If nQtdAnt > 0
							MaLibDoFat(SC6->(RecNo()),nQtdAnt,.T./*lCredito*/,.F./*lEstoque*/,.F./*lAvCred*/,.F./*lAvEst*/,.F./*lLibPar*/,.F./*lTrfLocal*/,/*aEmpenho*/,{|| SC9->C9_BLINF	:= "AL-3-Qte a Menos WMS"},/*aEmpPronto*/,/*lTrocaLot*/,/*lOkExpedicao*/,@nVlrCred,/*nQtdalib2*/)
						EndIf
						SC6->(MaLiberOk({QRT->C9_PEDIDO},.F.))

					End Transaction

					MsUnLockAll()

				Endif
				DbSelectArea("QRT")
				DbSkip()
			Enddo
			QRT->(DbCloseArea())
		Next
	Endif

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()

	cQry := ""
	cQry += "SELECT C9.R_E_C_N_O_ SC9RECNO,C9_FILIAL,C9_PEDIDO,C9_ITEM,C9_SEQUEN,C9_PRODUTO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_LOTECTL,C9_QTDLIB,C9_LOCAL "
	cQry += "  FROM " + RetSqlName("SC9") + " C9 "
	cQry += " WHERE C9.D_E_L_E_T_ <> '*' "
	cQry += "   AND C9_NFISCAL = '         ' "
	cQry += "   AND C9_SERIENF = '   ' "
	cQry += "   AND C9_BLCRED = '  ' "
	cQry += "   AND C9_BLEST = '  ' "
	cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")
	cQry += "   AND SUBSTRING(C9_BLINF,1,3) NOT IN('AJ-','AB-','AL-','OK-') "
	cQry += "   AND C9_ORDSEP = '" + Substr(cCB7ORDSEP,Len(cFilAnt)+1,6) + "'"
	cQry += "   AND C9_PEDIDO = '" + cC9PEDIDO + "'"
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
	cQry += " ORDER BY C9_ITEM,C9_SEQUEN "

	TCQUERY cQry NEW ALIAS "QRT"

	While !Eof()

		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+QRT->C9_PEDIDO)

		DbSelectARea("SC9")
		DbGoto(QRT->SC9RECNO)

		nQtdAnt	:= SC9->C9_QTDLIB

		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial("SC6")+QRT->C9_PEDIDO+QRT->C9_ITEM)

		Begin Transaction
			nVlrCred	:= 0
			SC9->(A460Estorna(/*lMata410*/,/*lAtuEmp*/,@nVlrCred))
			MaLibDoFat(SC6->(RecNo()),@nQtdAnt,.T.,.F.,.F.,.F.,.F.,.F.,/*aEmpenho*/,{|| SC9->C9_BLINF	:= "AL-4-Qte Zerada WMS"},/*aEmpPronto*/,/*lTrocaLot*/,/*lOkExpedicao*/,@nVlrCred,/*nQtdalib2*/)

			Aadd(aSB1WMS,{ QRT->C9_PRODUTO,0,nQtdAnt,"","Qtde Bloqueada por não estar no WMS","" })

			SC6->(MaLiberOk({QRT->C9_PEDIDO},.F.))
		End Transaction


		QRT->(DbSkip())
	Enddo
	QRT->(DbCloseArea())

	Aadd(aSB1WMS,{" ------ ",0,0,"","",""})

	Aadd(aSB1WMS,{"Totais WMS ",nQteAmount,nQtePicked,"","",""})

	// Monto vetor de conferência
	DbSelectArea("SC9")
	DbSetOrder(1)
	DbGotop()
	DbSeek(xFilial("SC9")+cC9PEDIDO)
	While !Eof() .And. SC9->C9_FILIAL+SC9->C9_PEDIDO == xFilial("SC9")+cC9PEDIDO

		If Empty(SC9->C9_BLCRED) .And. Empty(SC9->C9_BLEST) .And. SC9->C9_LOCAL $ cArmIntSpk
			If SC9->C9_ORDSEP == Substr(cCB7ORDSEP,Len(cFilAnt)+1,6)
				nQteLibera	+= SC9->C9_QTDLIB
			Endif
		Endif
		cStatus	:= Padr("",20)
		Do Case

			Case Empty(SC9->C9_BLEST) .AND. Empty(SC9->C9_BLCRED) .AND.;
					SC9->C9_BLWMS $ '  ,03,05,06,07' .AND.;
					Iif(SC9->((FieldPos('C9_BLTMS') > 0)),Empty(SC9->C9_BLTMS),.T.)

				cStatus := PadR("Liberado",20)

			Case SC9->C9_BLCRED == '10' .AND. SC9->C9_BLEST == '10'

				cStatus := PadR("Faturado",20)

			Case !Empty(SC9->C9_BLCRED) .AND. SC9->C9_BLCRED <> '10'

				cStatus := PadR("Blq. de Credito",20)

			Case !Empty(SC9->C9_BLEST) .AND. SC9->C9_BLEST<>'10'

				cStatus := PadR("Blq. de Estoque",20)

			Case !SC9->C9_BLWMS$'  ,03,05,06,07'

				cStatus := PadR("Blq. de WMS",20)

			Case !(Iif(SC9->((FieldPos('C9_BLTMS') > 0)),Empty(SC9->C9_BLTMS),.T.))

				cStatus := PadR("Blq. de TMS",20)

		EndCase


		Aadd(aSB1WMS,{	SC9->C9_ITEM + "|" + SC9->C9_SEQUEN + " " + SC9->C9_PRODUTO ,;
			SC9->C9_QTDLIB,;
			IIf(Empty(SC9->C9_BLCRED) .And. Empty(SC9->C9_BLEST) .And. SC9->C9_LOCAL $ cArmIntSpk,SC9->C9_QTDLIB,0),;
			SC9->C9_LOTECTL,;
			cStatus + " Ord.Sep:"  + SC9->C9_ORDSEP + " Carga:" + SC9->C9_CARGA + " Arm:" +SC9->C9_LOCAL + " Reserva: " + SC9->C9_RESERVA + " Num.Nota: " + SC9->C9_NFISCAL,;
			SC9->(C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO)  })

		SC9->(DbSkip())
	Enddo

	Aadd(aSB1WMS,{"",0,0,"","",""})

	Aadd(aSB1WMS,{"Totais Protheus ",nQteAmount,nQteLibera,"",Iif(nQtePicked==nQteLibera,"","Divergência Qte Separada WMS X Qte Liberada Protheus "),""})

	If lExibDiv .Or. (( nQtePicked <> nQteAmount .Or. lExistDiv .Or. nQteLibera <> nQteAmount )  .And. nQtePicked<>nQteLibera )

		//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		DEFINE DIALOG oDlgSB1WMS TITLE "Posição da Ordem de separação "+ cCB7ORDSEP + " Pedido: " +cC9PEDIDO  + " Volumes:" + cValToChar(nVolumes) FROM 0,0 To 40,150
		oDlgSB1WMS:lMaximized 	:= .T.

		DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

		oPanelMeio := TPanel():New(0,0,'',oDlgSB1WMS, oDlgSB1WMS:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


		@ 001,001 LISTBOX oSB1WMS ; //"itemData#amount#amountPicked#lot"
			FIELDS HEADER	"Produto",;			//	1
			"Qte Solicitada",;			//	2
			"Qte Separada",;			// 	3
			"Lote",;					//	4
			"Alertas",;					//	5
			"Observações"; 				//  6
			SIZE 242, 110 OF oPanelMeio PIXEL
		oSB1WMS:Align := CONTROL_ALIGN_ALLCLIENT

		bLine := { ||  aSB1WMS[oSB1WMS:nAt] }

		oSB1WMS:SetArray( aSB1WMS )
		oSB1WMS:bLine := bLine

		ACTIVATE MSDIALOG oDlgSB1WMS CENTERED ON INIT ( EnchoiceBar( oDlgSB1WMS, { || oDlgSB1WMS:End() }, { ||  oDlgSB1WMS:End() },,  ) )

	Endif

Return .T.


/*/{Protheus.doc} getDetailedFinishedOrderInfo
Função para pegar os dados dos unitizadores gerados no WMS
@type function
@version
@author Marcelo Alberto Lauschner
@since 30/07/2020
@param cCB7ORDSEP, character, param_description
@param cC9PEDIDO, character, param_description
@param lNoFat, logical, param_description
@return return_type, return_description
/*/
Static Function getDetailedFinishedOrderInfo(cCB7ORDSEP,cC9PEDIDO,lNoFat)

	// Variáveis Array
	Local	aReturn			:= {}
	Local	aOps
	Local	aItemRet		:= {}
	Local	aSB1WMS			:= {}
	// Variáveis Bloco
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
	Local	cPrdNo			:= ""
	Local	cC6VDObs		:= ""
	Local 	cNumUnitLoad	:= ""
	Local 	cZPDCodigo		:= ""
	Local 	cshipment		:= ""
	Local	cArmIntSpk		:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	// Veriáveis Lógicas
	Local	lExibDiv		:=  RetCodUsr() $ GetNewPar("MVSPARKDC9","002511")
	Local 	lAjusta			:= .F.
	// Variáveis Numéricas de Loops
	Local	iZ, iP, iW, iX ,iK
	Local	nPos
	// Variáveis Numéricas
	Local	nVlrCred		:= 0
	// Variáveis Objeto
	Local	oWsdl 			:= TWsdlManager():New()
	Local	oXml
	Local	oDlgSB1WMS
	Local	oPanelMeio
	Local	oSB1WMS

	// Variáveis para controled de ajuste de estoque
	Local		nQteBlq	:= 0
	Local		nQteLib	:= 0
	Local		nVlrCred	:= 0
	Local 		aLib	 	:= {.T.,.T.,.F.,.F.}
	Local		lExecLib	:= .F.


	//Variáveis Indefinidas
	Local	xRet
	Private	cLoteWMS		:= ""
	Private	nQteLibera		:= 0
	Private nQtePicked		:= 0
	Private nQteAmount		:= 0
	Private aLoteXQtd		:= {}
	Private nVolumes		:= 0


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

	xRet := oWsdl:SetOperation( "getDetailedFinishedOrderInfo" )

	If !xRet
		//ConOut( "Erro SetOperation: " + oWsdl:cError )
		MsgAlert("Erro SetOperation: " + oWsdl:cError)
		Return .F.
	Endif


	/* Solicitação

<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_managerorder.ws.inventory.los.linogistix.de/">
   <soapenv:Header/>
   <soapenv:Body>
      <spar:getDetailedFinishedOrderInfo>
         <!--Optional:-->
         <clientRef>CastrillonCB</clientRef>
         <!--Optional:-->
         <searchKey>03009031000002-007495</searchKey>
      </spar:getDetailedFinishedOrderInfo>
   </soapenv:Body>
</soapenv:Envelope>
	*/

	cSoapMsg	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_managerorder.ws.inventory.los.linogistix.de/">'
	cSoapMsg	+= 	'<soapenv:Header/>'
	cSoapMsg	+= 	'<soapenv:Body>'
	cSoapMsg	+=  	'<spar:getDetailedFinishedOrderInfo>'

	//(String) clientRef: número do cadastro do cliente, exemplo: “System”;
	cSoapMsg	+= 		'<!--Optional:-->'
	cSoapMsg	+= 		'<clientRef>'+cClientNumber+'</clientRef>'

	//(String) externalNumber:
	cSoapMsg	+= 		'<searchKey>'+Alltrim(cCB7ORDSEP)+'</searchKey>'


	cSoapMsg	+= 	'</spar:getDetailedFinishedOrderInfo>'
	cSoapMsg	+= '</soapenv:Body>'
	cSoapMsg	+= '</soapenv:Envelope>'


	//ConOut("---------------------")
	//ConOut("SendSoapMsg - getDetailedFinishedOrderInfo")
	//ConOut(cSoapMsg)
	//ConOut("---------------------")
	cTime	+= 	cSoapMsg

	// Envia a mensagem SOAP ao servidor
	xRet := oWsdl:SendSoapMsg(cSoapMsg)


	If !xRet
		MemoWrite("c:\edi\agwmsa12_ERRO_getdetalhe_"+cCB7ORDSEP+".txt",cTime)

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
	//MemoWrite("c:\edi\agwmsa12_getdetalhe_"+cCB7ORDSEP+".txt",cTime)

	If !oXML:Parse( cXML )
		MemoWrite("c:\edi\agwmsa12_ERRO_getdetalhe_"+cCB7ORDSEP+".txt",cTime)
		//ConOut( "Erro oXmlParse: " + oWsdl:cError )
		MsgAlert("Erro oXmlParse: " + oWsdl:cError)
		Return .F.
	Endif
	//sfDebugXml(oXML,@aReturn,{"return","destino#number#state#qtdVolumes#totalPeso","listUnit","label#location#peso","positions","itemData#amount#amountPicked#lot","assets","asset"})

	sfDebugXml(oXML,@aReturn,{"return","externalNumber#shipment","positions","unitLoad#weight#state","stocks","itemData#amount#lot#lock"})

	/*
	//MsgAlert("Name: " + oXML:CNAME + CRLF + "Path: " + oXML:CPATH + CRLF + "Value: " + oXML:CTEXT + CRLF)
		If oXML:CNAME == aTagSearch[1]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf oXML:CNAME $ aTagSearch[2]
			Aadd(aReturn[1],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		ElseIf Len(aTagSearch) >= 3 .And. oXML:CNAME == aTagSearch[3]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })

	return:
externalNumber:03009031000002-007495
shipment:DIA
	positions:
unitLoad:CDA000004263
weight:25.22
state:700
	stocks:
itemData:056357
amount:1.0
lot:
lock:100


	*/
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		//				externalNumber/shipment/unitLoad/weight /state	/itemData	/amount	/lot
		Aadd(aItemRet,{	cCB7ORDSEP,cshipment,cNumUnitLoad	,0		,""		,""			,0		,""})

		For iP := 1 To Len(aReturn[iZ])
			// Sendo Array refaz loop
			If ValType(aReturn[iZ,iP]) == "A"

				For iW := 1 To Len(aReturn[iZ,iP])-2
					//
					If Valtype(aReturn[iZ,iP,iW]) == "C"

						//MsgAlert(aReturn[iZ,iP,iW+2],aReturn[iZ,iP,iW] + " " + ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

						If aReturn[iZ,iP,iW] == "shipment"
							aItemRet[iZ,2] 		:= aReturn[iZ,iP,iW+2]
							cshipment			:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "unitLoad"
							aItemRet[iZ,3] 		:= aReturn[iZ,iP,iW+2]
							cNumUnitLoad		:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "weight"
							aItemRet[iZ,4] 		:= aReturn[iZ,iP,iW+2]
							//	nQteAmount		+= Val(aReturn[iZ,iP,iW+2])
						ElseIf aReturn[iZ,iP,iW] == "state"
							aItemRet[iZ,5] 	:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "itemData"
							aItemRet[iZ,6]		:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "amount"
							aItemRet[iZ,7]		:= aReturn[iZ,iP,iW+2]
						ElseIf aReturn[iZ,iP,iW] == "lot"
							aItemRet[iZ,8]		:= aReturn[iZ,iP,iW+2]
						Endif
					Endif
				Next

			ElseIf ValType(aReturn[iZ,iP]) == "C"
				//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP] ) //+ " " + ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				If aReturn[iZ,iP] == "itemData"
					//	aItemRet[Len(aItemRet),1]	:= aReturn[iZ,iP+2]
					//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP])
				Endif
				If aReturn[iZ,iP] == "amount"
					//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP])
				Endif
				If aReturn[iZ,iP] == "lot"
					//MsgAlert(aReturn[iZ,iP+2],aReturn[iZ,iP])
				Endif

			Endif
		Next

	Next

	cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()


	If lExibDiv
		//MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		DEFINE DIALOG oDlgSB1WMS TITLE "Posição da Ordem de separação "+ cCB7ORDSEP + " Pedido Venda " + cC9PEDIDO FROM 0,0 To 40,150
		DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

		oPanelMeio := TPanel():New(0,0,'',oDlgSB1WMS, oDlgSB1WMS:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


		@ 001,001 LISTBOX oSB1WMS ; //unitLoad/weight /state	/itemData	/amount	/lot
			FIELDS HEADER	;
			"Ordem Separação",;		// 1
			"Embarque",;			// 2
			"Unitizador",;			// 3
			"Weight",;				// 4
			"Status",;				// 5
			"Produto",;				// 6
			"Quantidade",;			// 7
			"Lote";					// 8
			SIZE 242, 110 OF oPanelMeio PIXEL
		oSB1WMS:Align := CONTROL_ALIGN_ALLCLIENT

		bLine := { ||  aItemRet[oSB1WMS:nAt] }

		oSB1WMS:SetArray( aItemRet )
		oSB1WMS:bLine := bLine

		ACTIVATE MSDIALOG oDlgSB1WMS CENTERED ON INIT ( EnchoiceBar( oDlgSB1WMS, { || lAjusta	:= .T.,oDlgSB1WMS:End() }, { ||  oDlgSB1WMS:End() },,  ) )
	Else
		lAjusta	:= .T.
	Endif

	If lAjusta

		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+cC9PEDIDO)

	Endif

Return .T.


Static Function sfCriaSD3(cInCod,cInArm,cInLotCtl,nInQte,cInPed)

	Local	aAreaOld	:= GetArea()
	Local	nOpcao 		:= 3
	Local	cLog		:= ""
	Local	cTMD		:= "499"
	Local 	cCFD		:= "DE0"
	Local 	nAjust		:= 0
	Local 	aSD3Mov		:= {}

	Private lMsHelpAuto := .T. // se .t. direciona as mensagens de help para o arq. de log
	Private lMsErroAuto := .F. //necessario a criacao, pois sera //atualizado quando houver


	dbSelectArea("SB2")
	dbSetOrder(1)
	If DbSeek(xFilial("SB2")+cInCod+cInArm)
		nAjust	:= nInQte * SB2->B2_CM1

		dbSelectArea("SB1")
		dbSetOrder(1)
		If DbSeek(xFilial("SB1")+cInCod)

			aSD3Mov := { {"D3_TM" , cTMD           ,   Nil},;
				{"D3_COD"    , SB1->B1_COD     ,   Nil},;
				{"D3_UM"     , SB1->B1_UM      ,   Nil},;
				{"D3_QUANT"  , nInQte		   ,   Nil},;
				{"D3_LOCAL"  , cInArm	       ,   Nil},;
				{"D3_GRUPO"  , SB1->B1_GRUPO   ,   Nil},;
				{"D3_CF"     , cCFD            ,   NIL},;
				{"D3_EMISSAO", dDatabase       ,   NIL},;
				{"D3_TIPO"   , SB1->B1_TIPO    ,   NIL},;
				{"D3_OBSERVA", "AGWMSA12-Ped:"+cInPed , NIL}}
			//{"D3_CUSTO1" , nAjust          ,   Nil},;
				
			If Rastro(SB1->B1_COD)
				Aadd(aSD3Mov,{"D3_LOTECTL"    , cInLotCtl    ,   Nil})
			Endif

			Begin Transaction
				MSExecAuto({|x,y,z| MATA240(x,y,z)},aSD3Mov,,nOpcao)
				If lMsErroAuto
					DisarmTransaction()
				EndIf
			End Transaction
			If lMsErroAuto
				//Se estiver em uma aplicao normal e ocorrer alguma incosistencia nos parametros passados,mostrar na tela o log informando qual coluna teve a incosistencia.
				Mostraerro()
			Else 
				sfEnder(SD3->D3_NUMSEQ/*cInNumSeq*/,cInArm/*cInLoc*/,SB1->B1_COD /*cInCodPrd*/,dDatabase/*dInData*/)
			EndIf

		EndIf
	Endif

	if !Empty(cLog)
		Alert(cLog)
	Endif
	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfEnder
Função para verificar se deverá fazer o endereçamento do produto
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param cInNumSeq, character, param_description
@param cInLoc, character, param_description
@param cInCodPrd, character, param_description
@param dInData, date, param_description
@return return_type, return_description
/*/
Static Function sfEnder(cInNumSeq,cInLoc,cInCodPrd,dInData)

	Local		aAreaOld	:= GetArea()
	Local		cQry		:= ""
	Local 		aCabSDA    	:= {}
	Local 		aItSDB    	:= {}
	Local 		_aItensSDB 	:= {}
	Local		cLocalizPd	:= "WMS-SPARK"
	Local		lRet		:= .T.

	Private		lMsErroAuto := .F.
	Private 	lMsHelpAuto	:= .F.

	// Verifica se tem o Endereço cadastrado
	DbSelectArea("SBE")
	DbSetOrder(1)
	If DbSeek(xFilial("SBE")+cInLoc+cLocalizPd)

	Else
		MsgAlert("Não foi encontrado endereço padrão para o armazém "+ cInLoc + " Endereço " + cLocalizPd)
		Return
	Endif


	//Cabeçalho com a informação do item e NumSeq que sera endereçado.
	//DA_FILIAL+DA_PRODUTO+DA_LOCAL+DA_NUMSEQ+DA_DOC+DA_SERIE+DA_CLIFOR+DA_LOJA
	cQry := "SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ,DA_LOTECTL,DA_QTSEGUM"
	cQry += "  FROM " + RetSqlName("SDA") + " DA "
	cQry += " WHERE D_E_L_E_T_ =' ' "
	cQry += "   AND DA_SALDO > 0 "
	cQry += "   AND DA_FILIAL = '" + xFilial("SDA") + "'"
	cQry += "   AND DA_NUMSEQ = '" + cInNumSeq+ "'"
	cQry += "   AND DA_LOCAL = '" + cInLoc + "'"
	cQry += "   AND DA_PRODUTO = '" + cInCodPrd +  "'"

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QSDA",.T.,.F.)

	While !Eof()

		//If MsgYesNo("Deseja fazer o endereçamento automático para o endereço 'WMS-SPARK'? ",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		aCabSDA := {;
			{"DA_PRODUTO" ,QSDA->DA_PRODUTO	,Nil},;
			{"DA_NUMSEQ"  ,QSDA->DA_NUMSEQ	,Nil}}

		//Dados do item que será endereçado
		aItSDB := {	;
			{"DB_ITEM"	  	,"0001"				,Nil},;
			{"DB_ESTORNO"  	," "	      		,Nil},;
			{"DB_LOTECTL"	,QSDA->DA_LOTECTL	,Nil},;
			{"DB_LOCAL"  	,cInLoc		   		,Nil},;
			{"DB_LOCALIZ"  	,cLocalizPd		   	,Nil},;
			{"DB_DATA"	   	,dInData			,Nil},;
			{"DB_QUANT"  	,QSDA->DA_SALDO     ,Nil}}

		Aadd(_aItensSDB,aitSDB)
		lMsErroAuto := .F.
		//Executa o endereçamento do item
		Begin Transaction
			MATA265( aCabSDA, _aItensSDB, 3)
		End Transaction

		_aItensSDB	:= {}

		If lMsErroAuto
			lRet	:= .F.
			DisarmTransaction()
			MostraErro()
		Endif
		//Endif
		DbSelectArea("QSDA")
		DbSkip()
	Enddo
	QSDA->(DbCloseArea())

	RestArea(aAreaOld)

Return lRet



/* Retorno

<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
<soap:Body>
<ns2:getFinishOrderInformationResponse xmlns:ns2="http://spark_managerorder.ws.inventory.los.linogistix.de/">
<return>
<listUnit>
<label>POA000001672</label>
<location>DS01AG</location>
<peso>0.0</peso>
</listUnit>
<listUnit>
<label>POA000001673</label>
<location>DS01AG</location>
<peso>0.0</peso>
</listUnit>
<destino>DS01AG</destino>
<number>ORDER 000104</number>
<state>600</state>
<positions>
<itemData>000001</itemData>
<amount>5.0</amount>
<amountPicked>2.0</amountPicked>
<lot>123456</lot>
</positions>
<positions>
<itemData>000001</itemData>
<amount>3.0</amount>
<amountPicked>3.0</amountPicked>
<lot>123456</lot>
</positions>
<qtdVolumes>2</qtdVolumes>
<totalPeso>0.0</totalPeso>
</return>
</ns2:getFinishOrderInformationResponse>
</soap:Body>
</soap:Envelope>
*/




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

	aReturn	:= {}

	lLoop := .T.
	while lLoop
		//cTextOut += "Name: " + oXML:CNAME + CRLF
		//cTextOut += "Path: " + oXML:CPATH + CRLF
		//cTextOut += "Value: " + oXML:CTEXT + CRLF
		//MsgAlert("Name: " + oXML:CNAME + CRLF + "Path: " + oXML:CPATH + CRLF + "Value: " + oXML:CTEXT + CRLF)
		If oXML:CNAME == aTagSearch[1]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf oXML:CNAME $ aTagSearch[2]
			Aadd(aReturn[1],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		ElseIf Len(aTagSearch) >= 3 .And. oXML:CNAME == aTagSearch[3]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf Len(aTagSearch) >= 4 .And. oXML:CNAME $ aTagSearch[4]
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		ElseIf Len(aTagSearch) >= 5 .And. oXML:CNAME == aTagSearch[5]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf Len(aTagSearch) >= 6 .And. oXML:CNAME $ aTagSearch[6]
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		ElseIf Len(aTagSearch) >= 7 .And.  oXML:CNAME == aTagSearch[7] // assets
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf Len(aTagSearch) >= 8 .And. oXML:CNAME $ aTagSearch[8] // asset
			Aadd(aReturn[Len(aReturn)][Len(aReturn[Len(aReturn)])],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		Endif
		xRet := oXML:DOMHasAtt() //Retorna verdadeiro (.T.) caso possua algum atributo. Caso contrário, falso (.F.).
		if !xRet
			//cTextOut += "No attributes" + CRLF
		else
			If  oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
				xRet := oXML:DOMGetAttArray()
				nLen := Len( xRet )
				cTextOut += cValToChar( nLen ) + " attributes:" + CRLF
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

/*

aReturn -> ARRAY (    5) [...]
aReturn[1] -> ARRAY (    8) [...]
aReturn[1][1] -> C (    6) [return]
aReturn[1][2] -> C (   69) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return]
aReturn[1][3] -> C (   21) [POA000001672DS01AG0.0]
aReturn[1][4] -> ARRAY (    3) [...]
aReturn[1][4][1] -> C (    7) [destino]
aReturn[1][4][2] -> C (   77) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/destino]
aReturn[1][4][3] -> C (    6) [DS01AG]
aReturn[1][5] -> ARRAY (    3) [...]
aReturn[1][5][1] -> C (    6) [number]
aReturn[1][5][2] -> C (   76) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/number]
aReturn[1][5][3] -> C (   12) [ORDER 000104]
aReturn[1][6] -> ARRAY (    3) [...]
aReturn[1][6][1] -> C (    5) [state]
aReturn[1][6][2] -> C (   75) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/state]
aReturn[1][6][3] -> C (    3) [600]
aReturn[1][7] -> ARRAY (    3) [...]
aReturn[1][7][1] -> C (   10) [qtdVolumes]
aReturn[1][7][2] -> C (   80) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/qtdVolumes]
aReturn[1][7][3] -> C (    1) [2]
aReturn[1][8] -> ARRAY (    3) [...]
aReturn[1][8][1] -> C (    9) [totalPeso]
aReturn[1][8][2] -> C (   79) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/totalPeso]
aReturn[1][8][3] -> C (    3) [0.0]
aReturn[2] -> ARRAY (    6) [...]
aReturn[2][1] -> C (    8) [listUnit]
aReturn[2][2] -> C (   81) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[1]]
aReturn[2][3] -> C (   12) [POA000001672]
aReturn[2][4] -> ARRAY (    3) [...]
aReturn[2][4][1] -> C (    5) [label]
aReturn[2][4][2] -> C (   87) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[1]/label]
aReturn[2][4][3] -> C (   12) [POA000001672]
aReturn[2][5] -> ARRAY (    3) [...]
aReturn[2][5][1] -> C (    8) [location]
aReturn[2][5][2] -> C (   90) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[1]/location]
aReturn[2][5][3] -> C (    6) [DS01AG]
aReturn[2][6] -> ARRAY (    3) [...]
aReturn[2][6][1] -> C (    4) [peso]
aReturn[2][6][2] -> C (   86) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[1]/peso]
aReturn[2][6][3] -> C (    3) [0.0]
aReturn[3] -> ARRAY (    6) [...]
aReturn[3][1] -> C (    8) [listUnit]
aReturn[3][2] -> C (   81) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[2]]
aReturn[3][3] -> C (   12) [POA000001673]
aReturn[3][4] -> ARRAY (    3) [...]
aReturn[3][4][1] -> C (    5) [label]
aReturn[3][4][2] -> C (   87) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[2]/label]
aReturn[3][4][3] -> C (   12) [POA000001673]
aReturn[3][5] -> ARRAY (    3) [...]
aReturn[3][5][1] -> C (    8) [location]
aReturn[3][5][2] -> C (   90) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[2]/location]
aReturn[3][5][3] -> C (    6) [DS01AG]
aReturn[3][6] -> ARRAY (    3) [...]
aReturn[3][6][1] -> C (    4) [peso]
aReturn[3][6][2] -> C (   86) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/listUnit[2]/peso]
aReturn[3][6][3] -> C (    3) [0.0]
aReturn[4] -> ARRAY (    7) [...]
aReturn[4][1] -> C (    9) [positions]
aReturn[4][2] -> C (   82) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[1]]
aReturn[4][3] -> C (    6) [000001]
aReturn[4][4] -> ARRAY (    3) [...]
aReturn[4][4][1] -> C (    8) [itemData]
aReturn[4][4][2] -> C (   91) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[1]/itemData]
aReturn[4][4][3] -> C (    6) [000001]
aReturn[4][5] -> ARRAY (    3) [...]
aReturn[4][5][1] -> C (    6) [amount]
aReturn[4][5][2] -> C (   89) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[1]/amount]
aReturn[4][5][3] -> C (    3) [5.0]
aReturn[4][6] -> ARRAY (    3) [...]
aReturn[4][6][1] -> C (   12) [amountPicked]
aReturn[4][6][2] -> C (   95) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[1]/amountPicked]
aReturn[4][6][3] -> C (    3) [2.0]
aReturn[4][7] -> ARRAY (    3) [...]
aReturn[4][7][1] -> C (    3) [lot]
aReturn[4][7][2] -> C (   86) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[1]/lot]
aReturn[4][7][3] -> C (    6) [123456]
aReturn[5] -> ARRAY (    7) [...]
aReturn[5][1] -> C (    9) [positions]
aReturn[5][2] -> C (   82) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[2]]
aReturn[5][3] -> C (    6) [000001]
aReturn[5][4] -> ARRAY (    3) [...]
aReturn[5][4][1] -> C (    8) [itemData]
aReturn[5][4][2] -> C (   91) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[2]/itemData]
aReturn[5][4][3] -> C (    6) [000001]
aReturn[5][5] -> ARRAY (    3) [...]
aReturn[5][5][1] -> C (    6) [amount]
aReturn[5][5][2] -> C (   89) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[2]/amount]
aReturn[5][5][3] -> C (    3) [3.0]
aReturn[5][6] -> ARRAY (    3) [...]
aReturn[5][6][1] -> C (   12) [amountPicked]
aReturn[5][6][2] -> C (   95) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[2]/amountPicked]
aReturn[5][6][3] -> C (    3) [3.0]
aReturn[5][7] -> ARRAY (    3) [...]
aReturn[5][7][1] -> C (    3) [lot]
aReturn[5][7][2] -> C (   86) [/soap:Envelope/soap:Body/ns2:getFinishOrderInformationResponse/return/positions[2]/lot]
aReturn[5][7][3] -> C (    6) [123456]
*/
