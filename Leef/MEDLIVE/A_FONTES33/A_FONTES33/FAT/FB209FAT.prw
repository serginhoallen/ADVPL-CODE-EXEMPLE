#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include "FileIo.ch"
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB209FAT
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Gera EDI de SellOut Nestle, arquivo .txt
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 13/10/2015                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|Programador| Data   | Motivo da Alteracao                         
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|Nicolas V.C|10/11/15| Geração do Segundo EDI (Indirect Customer)
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------

/* Criado campo na SA1 que deve ser preenchido nos clientes
	A1_MMOTCAN
*/

User Function FB209FAT()
	Local aPergs	:= {}
	Local cCodDistr	:= AllTrim(GetMv("MV_EDICODF")) // "0003854442"
	Local lCancel 	:= .T.
	Local cDiret	:= "C:\"
	
	Private aRet 	:= {}
	Private cArqLog	:= "C:\"
	Private cFileEDI
	Private cFileIndCust
	
	
	// Monta Parambox
	aAdd(aPergs,{ 1, "Data de " 				  , dDataBase  , PesqPict("SD1", "D1_DTDIGIT"), "", "", "", 50, .T. })
	aAdd(aPergs,{ 1, "Data até" 				  , dDataBase  , PesqPict("SD1", "D1_DTDIGIT"), "", "", "", 50, .T. })
	aAdd(aPergs,{ 1, "Codigo SAP do Distribuidor" , cCodDistr  , "@!" 						  , "", "", "", 60, .T. })
	
	aAdd(aPergs,{ 6, "Local do arquivo"           ,cArqLog  , , ,"AllwaysTrue()",95,.T.,"" ,cDiret, GETF_LOCALHARD + GETF_RETDIRECTORY })
	
	If ParamBox(aPergs , "Parametros ", aRet, , , , , , , , .F. , )
		Processa({|| _fGeraEDI()},"Aguarde..." ,"Gerando EDI")
		lCancel := .F.
	EndIf
	
	If !lCancel
		MsgInfo("EDI gerado com sucesso.")
	EndIf
Return

Static Function _fGeraEDI
	Local cEnter	:= CHR(13) + CHR(10)
	Local cLinha	:= ""
	Local cLinha2	:= ""
	Local cMotivo	:= ""
	Local cTipo		:= ""
	Local cPath		:= GetTempPath()
	Local cValor	:= ""
	Local cQuery	:= ""
	
	
	Local cQuantidade:= ""
	Local cCodCliAnt:= ""
	Local cEndereco := ""
	Local cCondPag	:= ""
	Local cGrupo	:= ""
	Local cCodCliRec:= ""
	
	Local cCFOParq	:= ""
	Local cCodProd	:= ""
	
	Local lGrava	:= .T.
	
	Local cCfopCM	:= GetMV("MV_CFOPCM")
	Local cCfopCO	:= GetMV("MV_CFOPCO")
	Local cCfopDT	:= GetMV("MV_CFOPDT")
	Local cCfopTR	:= GetMV("MV_CFOPTR")
	Local cCfopVR	:= GetMV("MV_CFOPVR")
	Local cCfopVE	:= GetMV("MV_CFOPVE")
	
	Local oArqIndCust
	
	If 	(Select('TRB')) > 0
		TRB->(dbCloseArea())
	EndIf
	
	If !File("c:\temp")
 		MKDIR("c:\temp")
 	EndIf
	
	cQuery := " SELECT SF2.F2_DOC, SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_EMISSAO, SF2.F2_VALBRUT,  SF2.F2_COND,  " + cEnter
	cQuery += "        SD2.D2_CF, SD2.D2_QUANT, SD2.D2_DESCON, " + cEnter
	cQuery += "        SB1.B1_COD, SB1.B1_FABRIC, SB1.B1_MCODF, SB1.B1_EDICONV, SB1.B1_CODFAB, " + cEnter
	cQuery += "        SA1.A1_COD, 'P'+SA1.A1_PESSOA A1_PESSOA, SA1.A1_CEP, SA1.A1_CGC, SA1.A1_COD, SA1.A1_COMPLEM, SA1.A1_END, SA1.A1_EST, SA1.A1_LOJA, SA1.A1_MMOTCAN, SA1.A1_MUN, SA1.A1_NREDUZ, SA1.A1_PRICOM, SA1.A1_MMOTCAN, SA1.A1_SATIV1, SA1.A1_SEGNEST " + cEnter
	cQuery += " FROM " + RetSqlName("SF2") + " SF2 " + cEnter
	cQuery += " INNER JOIN " + RetSqlName("SD2") + " SD2 ON (SD2.D2_DOC=SF2.F2_DOC AND 	SD2.D2_SERIE=SF2.F2_SERIE AND SD2.D2_CLIENTE=SF2.F2_CLIENTE AND SD2.D2_LOJA=SF2.F2_LOJA)" + cEnter
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (SB1.B1_COD = SD2.D2_COD) " + cEnter
	cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD=SF2.F2_CLIENTE AND SA1.A1_LOJA=SF2.F2_LOJA) " + cEnter
	cQuery += " WHERE SF2.F2_EMISSAO BETWEEN " + DToS(aRet[1])  + " AND " + DToS(aRet[2]) + cEnter
	cQuery += " AND SF2.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += " AND SD2.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += " AND SA1.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += " AND SB1.B1_MCODF  = " + "'" + 	  "00268"    + "' " + cEnter
	cQuery += " AND SF2.F2_FILIAL = " + "'" + xFilial("SF2") + "' " + cEnter
	cQuery += " AND SD2.D2_FILIAL = " + "'" + xFilial("SD2") + "' " + cEnter
	cQuery += " AND SB1.B1_FILIAL = " + "'" + xFilial("SB1") + "' " + cEnter
	cQuery += " AND SA1.A1_FILIAL = " + "'" + xFilial("SA1") + "' " + cEnter
	
	MemoWrite("C:\temp\FB209FAT.txt", cQuery)
	
	TCQUERY cQuery ALIAS "TRB" NEW
	
	ProcRegua(TRB->(RecCount()))

	cFileEDI := AllTrim(aRet[4]) + "SellOut_" + DToS(aRet[1]) + "_" + DToS(aRet[2]) + ".txt"
	
	cFileIndCust := AllTrim(aRet[4]) + "IndirectCustomer_" + DToS(aRet[1]) + "_" + DToS(aRet[2]) + ".txt"
	
	// Gera arquivos
	oArqEDI  	:= FCreate(cFileEDI)
	oArqIndCust := FCreate(cFileIndCust)
	
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	
	dbSelectArea("SE4")
	SE4->(dbSetOrder(1))
	
	dbSelectArea("SX5")
	SX5->(dbSetOrder(1))
	
	While TRB->(!EOF())
		lGrava := .T.
		
		IncProc(1)
	
		cCodCliRec := PADL(TRB->A1_COD			, 8, "0") 					// Ajusta cod. Cli a esquerda
		cCodCliRec := PADR(AllTrim(cCodCliRec)  , 8, "0") + TRB->A1_LOJA	// Ajusta cod. Cli a direita  + Loja
		
		//-------------------------------------------------------------------------------------------------------------------------------------------------------
		// Primeiro EDI - SellOut
		//-------------------------------------------------------------------------------------------------------------------------------------------------------
		
		cTipo:= "  "
		
		cValBrut := PADL( cValToChar(TRB->F2_VALBRUT * 100),8, "0" )
		
		cMotivo	:= "V"
		
		If AllTrim(TRB->D2_CF) $ cCfopCM
			cTipo := "CM"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopCO
			cTipo := "CO"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopDT
			cTipo := "DT"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopTR
			cTipo := "TR"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopVR
			cTipo := "VR"
		Else
			If ! AllTrim(TRB->D2_CF) $ cCFOParq
				cCFOParq += AllTrim(TRB->D2_CF) + "; "
			EndIf
			
			lGrava := .F.
		EndIf
		
		If AllTrim(TRB->D2_CF) $ cCfopVE
			cMotivo	:= "V"
		Else 	
			cMotivo	:= "R"
		EndIf

		
		cQuantidade := cValToChar(TRB->D2_QUANT)
		
		If At(".", cQuantidade) > 0
			cQuantidade := SubStr(cQuantidade,1,Len(cQuantidade)-3)
		EndIf		
		
		cQuantidade := PADL(cQuantidade, 5, "0")
		
		cCodProd := Space(3) + TRB->B1_CODFAB		
		//cCodProd :=	PADL(TRB->B1_CODFAB	  , 18, "0")
		//cCodProd :=	PADR(AllTrim(cCodProd), 18, "0")
		
		cLinha := aRet[3] + chr(9) 									// 00- CÓDIGO SAP DO DISTRIBUIDOR
		cLinha += cCodCliRec + chr(9)									// 01- CÓDIGO DO CLIENTE RECEBEDOR 
		cLinha += cCodCliRec + chr(9)									// 02- CÓDIGO DO CLIENTE EMISSOR 
		//cLinha += PADL("3869288" , 10, "0") + chr(9)					// 02- CÓDIGO DO CLIENTE EMISSOR
		cLinha += "00" + chr(9) 										// 03- GRUPO DE PREÇOS
		cLinha += cTipo + chr(9)							 			// 04- TIPO DE DOCUMENTO 
		cLinha += "00000" + chr(9)						 				// 05- AGENTE DE VENDAS
		cLinha += PADL(TRB->F2_DOC,14, "0") + chr(9) 	 				// 06- NÚMERO DO DOCUMENTO NF-e
		cLinha += TRB->F2_EMISSAO + chr(9) 			 				// 07- DATA DO DOCUMENTO 
		cLinha += cCodProd + chr(9) 								 	// 08- CÓDIGO DO PRODUTO 
		cLinha += cQuantidade + chr(9) 								// 09- QUANTIDADE DE UNIDADE DE MEDIDA DE VENDAS
		cLinha += "CT" + chr(9) 										// 10- UNIDADE DE MEDIDAS
		cLinha += cValBrut + chr(9) 									// 11- VENDA BRUTA TOTAL 
		cLinha += cValBrut + chr(9) 									// 12- PREÇO DE LISTA
		cLinha += "00000000" + chr(9) 									// 13- VALOR GRP
		cLinha += "00000000" + chr(9) 									// 14- VALOR TTS
		cLinha += "000" + chr(9) 										// 15- NUMERAÇÃO DE LINHA 
		cLinha += cMotivo + chr(9) 									// 16- MOTIVO
		cLinha += "2" + chr(9) 										// 17- FLAG DDE PROCEDIMENTO 
		cLinha += "0000000000" + chr(9) 								// 18- CODIGO DO CLIENTE FORNECEDOR 
		cLinha += "BRN506" + chr(9)									// 19- ÁREA DE VENDAS
		
		cLinha += cEnter
		
		// Grava conteudo no arquivo
		If lGrava
			FWrite(oArqEDI, cLinha)
		EndIf
		
		//-------------------------------------------------------------------------------------------------------------------------------------------------------
		// Segundo EDI - Indirect Customers
		//-------------------------------------------------------------------------------------------------------------------------------------------------------
		If cCodCliAnt <> (TRB->F2_CLIENTE + TRB->F2_LOJA)
		
			cCodCliAnt := TRB->F2_CLIENTE + TRB->F2_LOJA
			
			// Cria string com endereço + complemento (se existir)
			If !Empty(TRB->A1_COMPLEM)
		
				If Len(AllTrim(TRB->A1_END)) > 40 
					cEndereco := SubStr(AllTrim(TRB->A1_END), 1,40)
				Else
					cEndereco := AllTrim(TRB->A1_END)
				EndIf
				
				cEndereco += Space(1) + SubStr(TRB->A1_COMPLEM,1, 49-Len(cEndereco))
			Else
				If !Empty(TRB->A1_COMPLEM) 
					cEndereco := SubStr(TRB->A1_END, 1, 50)
				Else 
					cEndereco := Space(50)
				EndIf
			EndIf
			
			cDesconto := cValToChar(TRB->D2_DESCON * 100)	
			cDesconto := SubStr(cDesconto,1,Len(cDesconto)-2)
			cDesconto := PADL(cDesconto, 5, "0")
			
			If !Empty(TRB->A1_PRICOM)
				cPriCom := "V"
			Else
				cPriCom := "I"
			EndIf
			
			If SE4->(MsSeek(xFilial("SE4") + TRB->F2_COND ))
				
				If	AllTrim(SE4->E4_DESCRI) == "07 DIAS"
					cCondPag := "07D"
				ElseIf AllTrim(SE4->E4_DESCRI) == "15 DIAS"
					cCondPag := "15D"
				ElseIf AllTrim(SE4->E4_DESCRI) == "30 DIAS"
					cCondPag := "30D"
				ElseIf AllTrim(SE4->E4_DESCRI) == "60 DIAS"
					cCondPag := "60D"
				ElseIf AllTrim(SE4->E4_DESCRI) == "90 DIAS"
					cCondPag := "90D"
				ElseIf AllTrim(SE4->E4_DESCRI) == "A VISTA"
					cCondPag := "COD"
				ElseIf AllTrim(SE4->E4_DESCRI) == "ADTO"
					cCondPag := "CIA"
				Else 
					cCondPag := "CND"
				EndIf
				
			EndIf
			
			cGrupo := RTRIM(TRB->A1_SEGNEST)
			
			cLinha2 := aRet[3] + chr(9) 									// 00- CÓDIGO SAP DO DISTRIBUIDOR 
			cLinha2 += cCodCliRec + chr(9)									// 01- CÓDIGO DO CLIENTE RECEBEDOR 
			cLinha2 += TRB->A1_CGC + chr(9)									// 02- CPF/CNPJ
			cLinha2 += SubStr(TRB->A1_NREDUZ ,1,70) + chr(9)				// 03- NOME DO CLIENTE
			cLinha2 += cEndereco   + chr(9)									// 04- ENDEREÇO DO CLIENTE
			cLinha2 += TRB->A1_CEP + chr(9)									// 05- CEP
			cLinha2 += SubStr(TRB->A1_MUN, 1, 35 ) + chr(9)			    	// 06- MUNICIPIO
			cLinha2 += TRB->A1_EST + chr(9)									// 07- ESTADO
			cLinha2 += Space(06)   + chr(9)									// 08- CÓDIGO DE LOCALIZAÇÃO DO CLIENTE
			cLinha2 += "BR" 	   + chr(9)									// 09- PAÍS DO CLIENTE
			
			cLinha2 += Space(35)  + chr(9)									// 10- DENOMICAÇÃO COMERCIAL
			cLinha2 += "20991231" + chr(9)									// 11- DATA ABERTURA CLIENTE
			cLinha2 += "BRN506"   + chr(9)									// 12- AREA DE VENDAS
			cLinha2 += "S" + chr(9)											// 13- ESPECIFICAÇÃO DE ENTREGA		
			cLinha2 += "S" + chr(9)											// 14- ESPECIFICAÇÃO DE FATURAMENTO
			cLinha2 += aRet[3] 	 + chr(9)									// 15- CÓDIGO DO CLIENTE EMISSOR		
			cLinha2 += TRB->A1_PESSOA 		 + chr(9)						// 16- TIPO DO CLIENTE
			cLinha2 += cGrupo    + chr(9)									// 17- SEGMENTO
			cLinha2 += "991231"  + chr(9)									// 18- DATA DE ALTERAÇÃO DO GRUPO 
			cLinha2 += Space(10) + chr(9)									// 19- CÓDIGO ANTERIOR DO CLIENTE

			cLinha2 += Space(10) + chr(9)									// 20- CÓDIGO SUCESSOR DO CLIENTE 
			cLinha2 += Space(1)  + chr(9)									// 21- MARCA ANTERIOR 
			cLinha2 += Space(1)  + chr(9)									// 22- MARCA SUCESSORA
			cLinha2 += "999999" 	+ chr(9)								// 23- STORE TYPE (Outlet Classification)
			cLinha2 += "X"			+ chr(9)								// 24- UTILIZAÇÂO DA CONSERVADORA
			cLinha2 += "991231"     + chr(9)								// 25- DATA DA AQUISIÇÃO DA CONSERVADORA
			cLinha2 += "00" + chr(9)										// 26- STATUS DO CLIENTE 
			cLinha2 += TRB->A1_MMOTCAN + chr(9)								// 27- MOTIVO DO CANCELAMENTO DO CLIENTE 
			cLinha2 += "991231"		+ chr(9)								// 28- DATA DO CANCELAMENTO DO CLIENTE
			cLinha2 += cPriCom + chr(9)										// 29- FLAG CRIAR / ATUALIZAR
			
			cLinha2 += "0" + chr(9)											// 30- CÓDIGO NÍVEL LEMBRANÇA
			cLinha2 += Space(30) + chr(9)									// 31- E-MAIL DO CLIENTE 
			cLinha2 += "2" + chr(9)											// 32- TIPO DO CLIENTE 
			cLinha2 += "BRN5060000" + chr(9)								// 33- CÓDIGO HIERARQUIA L6
			cLinha2 += "BRN5060000" + chr(9)								// 34- CÓDIGO DO TERRITÓRIO
			cLinha2 += "9999999 "+ chr(9)									// 35- LIMITE DE CRÉDITO 
			cLinha2 += cCondPag  + chr(9)  							   		// 36- PRAZO DE CRÉDITO 
			cLinha2 += Space(50) + chr(9)									// 37- CONTATO DO CLIENTE 
			cLinha2 += Space(20) + chr(9)									// 38- TELEFONE DO CLIENTE 
			cLinha2 += Space(20) + chr(9)									// 39- FAX DO CLIENTE 
			
			cLinha2 += Space(50) + chr(9)									// 40- ENDEREÇO DO CLIENTE 2
			cLinha2 += Space(50) + chr(9)									// 41- ENDEREÇO DO CLIENTE 3
			cLinha2 += Space(50) + chr(9)									// 42- ENDEREÇO DO CLIENTE 4
			cLinha2 += Space(50) + chr(9)									// 43- ENDEREÇO DO CLIENTE 5
			cLinha2 += cDesconto + chr(9)									// 44- DESCONTO À VISTA 
			cLinha2 += Space(15) + chr(9)									// 45- CÓDIGO DO VENDEDOR 
			cLinha2 += Space(30) + chr(9)									// 46- NOME DO VENDEDOR 
			cLinha2 += Space(15) + chr(9)									// 47- CÓDIGO DA ROTA DE VENDA 
			cLinha2 += Space(30) + chr(9)									// 48- DESCRIÇÃO DA ROTA DE VENDA
			cLinha2 += Space(20) + chr(9)									// 49- OUTROS DETALHES 1 
			
			cLinha2 += Space(20) + chr(9)									// 50- OUTROS DETALHES 2
			cLinha2 += Space(20) + chr(9)									// 51- OUTROS DETALHES 3
			cLinha2 += Space(20) + chr(9)									// 52- OUTROS DETALHES 4
			cLinha2 += Space(50) + chr(9)									// 53- OUTROS DETALHES 5
			cLinha2 += "UNK       " + chr(9)								// 54- GRUPO RESPONSAVEL PELO PONTO DE CONTATO 
			
			cLinha2 += cEnter
			
			FWrite(oArqIndCust, cLinha2)
			
		EndIf
		
		TRB->(dbSkip())
		
	EndDo
	
	//Fecha Arquivo
	FClose(oArqEDI)
	FClose(oArqIndCust)
	
	MemoWrite("C:\Temp\CFOPnaoExistentes.txt", cCFOParq )
	
	TRB->(dbCloseArea())
Return 
