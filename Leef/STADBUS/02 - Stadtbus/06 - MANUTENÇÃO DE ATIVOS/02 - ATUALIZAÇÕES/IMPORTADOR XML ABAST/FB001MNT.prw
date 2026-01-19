#Include "Rwmake.ch"
#Include "Protheus.ch"
#Include "TbiConn.ch"
#Include "FileIo.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB001MNT 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Importa XML para a tabela TR6
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  08/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

User Function FB001MNT()
	Local aPergs	:= {}
	Local cDiret 	:= "C:\"
	
	Private _aRet	:= {}
	Private cArqLog	:= "C:\"
	
	aAdd(aPergs,{ 6, "Pasta dos XML" , cArqLog, , ,"AllwaysTrue()",95,.T.,"",cDiret, GETF_LOCALHARD + GETF_RETDIRECTORY })
	
	If ParamBox(aPergs , "Parametros ", _aRet, , , , , , , , .F. , )
		Processa({|| fImpXMLgas(AllTrim(_aRet[1]) ) }, "Importando arquivos Abastecimento")
		
		MsgInfo("Importações finalizadas!")
	Else
		MsgInfo("Operação cancelada!")
	EndIf

Return

Static Function fImpXMLgas(cPathPad)	
	Local aDados	:= {}
	Local aFiles 	:= {}
	Local aInfo		:= {}
	Local aProd		:= {}
	Local aLog		:= {}
	Local aTR6 		:= {}
	
	Local cAviso 	:= ""
	Local cBuffer	:= ""
	Local cErro  	:= ""
	Local cFile		:= ""
	Local cLinha	:= ""
	Local cHoraEmi	:= ""
	Local cQuery 	:= ""
	Local cMotorista:= ""
	Local cEnter	:= CHR(13) + CHR(10)
	Local cDestino	:= GetMv("MV_XMLABA")
	
	Local dDataEmi
	
	Local _i		:= 0
	Local nX		:= 0
	Local nHdl
	
	Private oXml
	Private oDet
	
	dbSelectArea("TR6")
	TR6->(dbSetOrder(2))
	
	dbSelectArea("DA4")
	DA4->(dbSetOrder(1))
	
	dbSelectArea("TQH")
	TQH->(dbSetOrder(6))	
	dbSelectArea("TQF")
	TQF->(dbSetOrder(2))	
	aFiles := Directory(cPathPad + "*.XML", "D")
	
	//U_SHOWArray(aFiles)
	
	For _i := 1 to Len(aFiles)		
	
	// Abertura do XML		
		cFile := cPathPad+Alltrim(aFiles[_i,01])
		
		nHdl := fOpen(cFile,FO_READ+FO_SHARED)
		
		aAdd( aLog, " -- Abrindo arquivo: " + cFile)
		// Erro na abertura do arquivo
		If nHdl == -1
			aAdd( aLog, " **** Erro ao abrir arquivo: " + cFile + cEnter)
			LOOP
		EndIf
		
		nTamFile := fSeek(nHdl,0,FS_END)
		fSeek(nHdl,0,FS_SET)
		cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
		nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
		fClose(nHdl)

		cAviso := ""
		cErro  := ""

		oXml   := XmlParser(cBuffer,"_",@cAviso,@cErro)
		
		If oXml == nil
			cAviso := ""
			cErro  := ""
			oXml   := XmlParserFile(cBuffer,"_",@cAviso,@cErro)
		EndIf
		
		oDet := oXml:_nfeProc:_NFe:_InfNfe:_Det

		oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
		//---- Fim abertura XML
		
		// Trata data e hora 
		cDataHora := oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT 		
		dDataEmi := SubStr(cDataHora, 01, 04) + SubStr(cDataHora, 06, 02) + SubStr(cDataHora, 09, 02)		
		cHoraEmi := SubStr(cDataHora, 12, 05)
		//----
		
		// Pega os dados
		aDados := { oXml:_nfeProc:_NFe:_infNFe:_emit:_CNPJ:TEXT }  // 01- CNPJ
		
		aAdd( aDados, dDataEmi) // 02- Data
		aAdd( aDados, cHoraEmi) // 03- Hora

		cLinha := oXml:_nfeProc:_NFe:_infNFe:_infAdic:_infCpl:TEXT
		//alert("cLinha: " + cLinha)
		
		// 1- Vazio 2- Cod Motorista 3- Placa 4- Hodometro 5- Vazio
		aInfo := Separa(cLinha, "/", .T.)
		//u_ShowArray(aInfo)
		
		For nX := 1 To Len(oDet)
		
			aProd :={AllTrim( oDet[nX]:_prod:_xProd:TEXT  )} // 01- Combustível
			aAdd( aProd, Val( oDet[nX]:_prod:_qCom:TEXT   )) // 02- Qtd Litros
			aAdd( aProd, Val( oDet[nX]:_prod:_vUnCom:TEXT )) // 03- Valor Unitário
			aAdd( aProd, Val( oDet[nX]:_prod:_vProd:TEXT  )) // 04- Valor Total
			aAdd( aProd, 	  oDet[nX]:_prod:_cProd:TEXT   ) // 05- Cod Prod
			//aAdd( aProd, Val( oDet[nX]:_prod:_vDesc:TEXT  ))  // 06- ValorDesconto						
			If	"93273860" $ aDados[1]	.Or.;
				"93966828" $ aDados[1]	// Postos Internos
				aAdd( aProd, Val( oDet[nX]:_prod:_comb:_encerrante:_nBomba:TEXT   )) // 06- Nro Bomba
				aAdd( aProd, Val( oDet[nX]:_prod:_comb:_encerrante:_nTanque:TEXT  )) // 07- Nro Tanque
			Else	//	Postos Externos
				aAdd( aProd, 0	) // 06- Nro Bomba
				aAdd( aProd, 0	) // 07- Nro Tanque
			EndIF
			If(XmlChildEx ( oDet[nX]:_prod ,"_VDESC")<>Nil)
				aAdd( aProd, Val( oDet[nX]:_prod:_vDesc:TEXT  )) // 08- Desconto
			Else
				aAdd( aProd, 0) // 08- Desconto
			EndIf
			// Ajusta Valores
			//aProd[5] := cValToChar(aProd[5])
			
			//U_showARRAY(aProd)
			
			// Ja existe registro com Placa + Data + Hora
			cQuery := "SELECT * " + cEnter
			cQuery += "FROM TR6010 TR6 " + cEnter
			cQuery += "WHERE D_E_L_E_T_ <> '*' " + cEnter 
			cQuery += "  AND TR6_FILIAL = '" + xFilial("TR6") + "' " + cEnter
			cQuery += "  AND TR6_PLACA  = '" +Upper(AllTrim(aInfo[3])) + "' " + cEnter
			cQuery += "  AND TR6_DTABAS = '" + aDados[2] + "' " + cEnter
			cQuery += "  AND TR6_HRABAS = '" + aDados[3] + "' " + cEnter
			
			MemoWrite("\abastecimento\FB001MNT.txt", cQuery )
			
			aTR6 := {}
			aTR6 := U_Qry2Array(cQuery)
			
			If Empty(aTR6)    
					           // TQH_FILIAL + TQH_CODPOS + TQH_LOJA + TQH_SCODFR
				If TQH->(MsSeek( xFilial("TQH") + SubStr(aDados[1], 1, Len(aDados[1]) - 2 ) + AllTrim(aProd[5]) ) ) 

					cNum := GetSXENum("TR6", "TR6_NUMABA")
					
					cNumAnt := cValToChar(Val(cNum)-1)
					cNumAnt := PadL( cNumAnt , TamSX3( "TR6_NUMABA")[1] , "0")
					
					// Procura o motorista				
					If DA4->(MsSeek(xFilial("DA4") + AllTrim(aInfo[2]) ))
						cMotorista := DA4->DA4_CGC
					Else
						cMotorista := ""
						aAdd( aLog, " OBS: Não foi encontrado motorista com o seguinte codigo: " + aInfo[2])
					EndIf

					RecLock("TR6", .T.)
					TR6->TR6_FILIAL := xFilial("TR6")
					TR6->TR6_NUMABA := cNum
					TR6->TR6_PLACA  := Upper(AllTrim(aInfo[3]))
					TR6->TR6_CNPJ   := aDados[1]					
					
					// Alterado para o campo TQH_SCODFR - Bruno Silva TRS - 27/09/2016
					TR6->TR6_TIPCOM := fTipComb(TQH->TQH_CODCOM,TQH->TQH_SCODFR)  //TQH->TQH_CODCOM  // Tipo do Combustivel
					TR6->TR6_CPFMOT := cMotorista    	// CPF DO MOTORISTA CADASTRADO
					TR6->TR6_KMABAS := Val(aInfo[4])
					TR6->TR6_QTDCOM := aProd[2]
					TR6->TR6_VLCOMB := (aProd[4] - aProd[8]) / aProd[2] //aProd[3]
					TR6->TR6_VLTOT  := aProd[4] - aProd[8]
					TR6->TR6_DTABAS := SToD(aDados[2])
					TR6->TR6_HRABAS := aDados[3]
					TR6->TR6_NABANT := cNumAnt
					
					TR6->TR6_CONVEN := fConven(TQH->TQH_CODCOM,AllTrim(aProd[5])) //Posicione("TQM",1,xFilial("TQM") + TQH->TQH_CODCOM + TQH->TQH_SCODFR, "TQM_CONVEN"  )
					
					//Alert(aDados[1])
					If TQF->(dbSeek(xFilial("TQF") + aDados[1]))
						//alert("203: " + TQF->TQF_TIPPOS)
						//Alert(TQF->TQF_NREDUZ)
						If TQF->TQF_TIPPOS == "2"
							//alert("206")
							TR6->TR6_BOMBA	:= StrZero(aProd[6],2)
							TR6->TR6_TANQUE := StrZero(aProd[7],2)
						EndIf					
					Else
						aAdd( aLog, " **** Não foi encontrado o posto especificado. ")
						aAdd( aLog, "   ** CNPJ: " + aDados[1] )
					EndIf				
					
					TR6->TR6_POSTO  := SubStr(aDados[1], 1, 8 ) 
					TR6->TR6_LOJA   := SubStr(aDados[1], 9, Len(aDados[1]) - 10 )
					MsUnlock()
					
					ConfirmSX8()
					
					cDestino	:= GetMv("MV_XMLABA")
					If SubStr(cDestino, Len(cDestino), 1 ) <> "\"
						cDestino += "\"
					EndIf
					
					cDestino += Alltrim(aFiles[_i,01])

					If _CopyFile(cFile, cDestino)
						FErase(cFile)
					ELse
						aAdd( aLog, "   ** Falha ao copiar arquivo "+ cFile +" para a pasta "+ cDestino +".")	
					EndIf
					
					aAdd( aLog, "-- Importação realizada com sucesso")
					
				Else
					aAdd( aLog, " **** Não foi encontrado código do combustivel para o posto. ")
					aAdd( aLog, "   ** Posto | Loja: " + SubStr(aDados[1], 1, 8 ) + " | " + SubStr(aDados[1], 9, Len(aDados[1]) - 10 ))
					aAdd( aLog, "   ** Código do Combustivel no Posto: " + aProd[5])
				EndIf
					

			Else
				aAdd( aLog, " **** Ja existe abastecimento com a placa/data(S)/hora : " + aInfo[3] + "/" + aDados[2] + "/" + aDados[3]  )
			EndIf
			
		Next nX	
			
	Next _i
	
	fCriaLog(aLog)

Return 

//-- Buscan Convenio na tabela TQM
Static Function fTipComb(cCodComb,cConv)
	Local cCodCon := "4"
	Local cQry
	Local aRet := {}	
	Local nI	
	cQry := " SELECT TQM_CODCON "
	cQry += " FROM "+ RetSQLName("TQM") +" TQM "
	cQry += " WHERE TQM.D_E_L_E_T_ = '' "
	cQry += " AND TQM_FILIAL = '"+ xFilial("TQM") +"' "
	cQry += " AND TQM_CODCOM = '"+ cCodComb +"' "
	cQry += " AND TQM_CONVEN = '2' "		
	MemoWrite("C:\temp\fTipComb.txt",cQry)		
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		cCodCon := aRet[1,1]
		For nI := 1 To Len(aRet)
			If aRet[nI,1] == cConv
				cCodCon := aRet[1,1]
			EndIf	
		Next nI
	EndIf
Return cCodCon

//-- Buscan Convenio na tabela TQM
Static Function fConven(cCodComb,cConv)
		Local cConven := "2"
		Local cQry
		Local aRet := {}		
		cQry := " SELECT TQM_CONVEN "
		cQry += " FROM "+ RetSQLName("TQM") +" TQM "
		cQry += " WHERE TQM.D_E_L_E_T_ = '' "
		cQry += " AND TQM_FILIAL = '"+ xFilial("TQM") +"' "
		cQry += " AND TQM_CODCOM = '"+ cCodComb +"' "
		cQry += " AND TQM_CODCON = '"+ cConv +"' "		
		MemoWrite("C:\temp\abast\aa.txt",cQry)		
		aRet := U_Qry2Array(cQry)
		If Len(aRet) > 0
			cConven := aRet[1,1]
		EndIf
Return cConven


Static Function fCriaLog(aVet)
	Local nI
	Local cDestino	:= GetMv("MV_XMLABA")
	Local cEnter 	:= CHR(13) + CHR(10)
	Local cLog	 	:= ""
	
	cLog := "*************************************************************" + cEnter
	cLog += "          Log da Importação dos XMLs de abastecimentos       " + cEnter
	cLog += "*************************************************************" + cEnter
	cLog += "   Data: " + DToC(MsDate()) + "       Hora: " + Time()         + cEnter
	cLog += "*************************************************************" + cEnter
	cLog += " Pasta escolhida: " + _aRet[1]                                 + cEnter
	cLog += " Pasta destino: " + cDestino                                   + cEnter
	cLog += "*************************************************************" + cEnter
	
	For nI := 1 to Len(aVet)
		cLog += AllTrim( aVet[nI]) + cEnter
	Next nI
	
	MemoWrite("\abastecimento\ImortacaoXmlAbastecimentos" + DToS(MsDate()) + ".log", cLog)
Return 