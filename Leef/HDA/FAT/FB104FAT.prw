#include 'totvs.ch'

/*/{Protheus.doc} FB104FAT
Rotina de atualizacao automatica do Vendedor 2, conforme tabela de remuneracao
por meta mensal (SZ2).
@type function
@author Bruno Silva - TRS
@since 14/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB104FAT()

	Private cPerg := PADR("FB104FAT", Len(SX1->X1_GRUPO), " ") 	
	Private cTitulo := "Atualiza Comissão Gestor"
	Private cEnt := Chr(13) + Chr(10)
	ValidPerg()
	If Pergunte(cPerg, .T., cTitulo)	
		Processa( {|| AtuComis() }, cTitulo , "Processando aguarde...", .F.)		
	EndIf
Return

Static Function AtuComis()
	Local cQry
	Local nI	
	Local cDirLog := "C:\TEMP\"
	Local cArqLog := "ATU_COMIS_" + Dtos(Date())
	Local cArqExt := ".txt"  
	Local aLog := {}
	Local cLinLog := ""
	Local nCont := 1
	Local nRecAlias
	Local nPerComis := 0	
	Local lProcess := .F.
	
	// Se ja existir um arquivo de log, altera o nome da variavel
	While File(cDirLog+cArqLog+cArqExt)
		cArqLog += "_" + cValToChar(nCont)
		nCont ++
	EndDo 

	cQry := " SELECT C5_VEND2, C6_VALOR, C6_PRODUTO,SUBSTRING(C6_PRODUTO,1,3) AS FAM_PROD, " + cEnt
	cQry += " SC6.R_E_C_N_O_ AS RECNO_SC6, SD2.R_E_C_N_O_ AS RECNO_SD2 " + cEnt
	 	 
	cQry += " FROM "+ RetSQLName("SC6") +" SC6 " + cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("SC5") +" SC5 " + cEnt
	cQry += " 	ON SC5.D_E_L_E_T_ = '' " + cEnt
	cQry += " 	AND C5_FILIAL + C5_NUM = C6_FILIAL + C6_NUM " + cEnt
	cQry += " 	AND C5_TIPO = 'N' " + cEnt
	cQry += " 	AND C5_EMISSAO BETWEEN '"+ DtoS(MV_PAR01) +"' AND '"+ DtoS(MV_PAR02) +"' " + cEnt
	cQry += " 	AND C5_VEND2 BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR04 +"' " + cEnt
	cQry += " 	AND C5_VEND2 <> '' " + cEnt

	cQry += " 	INNER JOIN "+ RetSQLName("SF4") +" SF4 " + cEnt
	cQry += " 	ON SF4.D_E_L_E_T_ = '' " + cEnt
	cQry += " 	AND F4_FILIAL = '"+ xFilial("SF4") +"' " + cEnt
	cQry += " 	AND F4_CODIGO = C6_TES " + cEnt
	cQry += " 	AND F4_DUPLIC = 'S' " + cEnt

	cQry += " 	LEFT JOIN "+ RetSQLName("SD2") +" SD2 " + cEnt
	cQry += " 	ON SD2.D_E_L_E_T_ = '' " + cEnt
	cQry += " 	AND D2_FILIAL = C6_FILIAL " + cEnt
	cQry += " 	AND D2_ITEMPV = C6_ITEM " + cEnt
	cQry += " 	AND D2_PEDIDO = C6_NUM " + cEnt

	cQry += " WHERE SC6.D_E_L_E_T_ = '' " + cEnt
	cQry += " AND C6_FILIAL = '"+ xFilial("SC6") +"' " + cEnt
	cQry += " ORDER BY C5_VEND2 " + cEnt
	
	MemoWrite("C:\TEMP\AtuComis.txt", cQry)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TRB", .F., .T.)
	
	dbSelectArea("TRB")
	TRB->(dbGoTop())
			
	Count To nRecAlias
	ProcRegua( nRecAlias )	
	
	TRB->(dbGoTop())
	
	dbSelectArea("SZ2")
	SZ2->(dbSetOrder(1))
		
	While ! TRB->(EOF())
		IncProc()
		
		nTotPeds := fTotBase(TRB->C5_VEND2,"P") // Retorna o valor total de Pedidos no periodo 		
		nTotDevs := fTotBase(TRB->C5_VEND2,"D") // Retorna o valor total de Devolucoes no periodo
		nValBase := nTotPeds - nTotDevs
		nPerComis := 0
		// Busca o percentual de comissao na Tabela SZ2
		If SZ2->(dbSeek(xFilial("SZ2") + MV_PAR05 + TRB->C5_VEND2 ))
			While ! SZ2->(EOF()) .And. xFilial("SZ2") + MV_PAR05 + TRB->C5_VEND2 == SZ2->(Z2_FILIAL + Z2_COMPET + Z2_VEND2) .and. nPerComis == 0 
				If nValBase >= SZ2->Z2_METAINI .And. nValBase <= SZ2->Z2_METAFIN .And. ; // Valor
				   MV_PAR05 ==  SZ2->Z2_COMPET	.And. ; // Competencia
				   TRB->FAM_PROD $ SZ2->Z2_LINHPRO // Linha de Produto				   
					nPerComis := SZ2->Z2_PEREM
				EndIf	
				SZ2->(dbSkip())
			EndDo					
		EndIf
		
		If nPerComis == 0 
			// Grava Log
			cLinLog := "Meta mensal nao encontrada na tabela SZ2 | Competencia: "+ MV_PAR05 +;
					  " | Vendedor: "+ TRB->C5_VEND2 +" | Linha Prod.: "+ TRB->FAM_PROD + " | Valor: "+ cValToChar(nValBase)
			aAdd(aLog, cLinLog)			           
			cLinLog := ""			
		Else
			// Atualiza o Percentual de comissao SC6
			dbSelectArea("SC6")													
			SC6->(dbGoTo(TRB->RECNO_SC6))
			If TRB->RECNO_SC6 == SC6->(RecNo())
				RecLock("SC6", .F.)
				SC6->C6_COMIS2 = nPerComis
				lProcess := .T.
				MsUnlock()
			EndIf
			
			// Atualiza o Percentual de comissao SD2
			dbSelectArea("SD2")
			SD2->(dbGoTo(TRB->RECNO_SD2))
			If TRB->RECNO_SD2 == SD2->(RecNo())
				RecLock("SD2", .F.)
				SD2->D2_COMIS2 = nPerComis
				lProcess := .T.
				MsUnlock()
			EndIf			
		EndIf
							
		TRB->(dbSkip())
	EndDo	
							
	TRB->(dbCloseArea())
	
	// Gera Log de advertencia da rotina
	fGeraLog(cDirLog+cArqLog+cArqExt,aLog)	
	
	If lProcess
		MsgInfo("Processo finalizado com sucesso!", cTitulo)
	Else
		MsgAlert( "Não foram encontradas comissões nos parâmetros informados.",cTitulo)	
	EndIf	

Return

/*/{Protheus.doc} fTotBase
Funcao auxiliar que retorna o total de pedidos de venda ou devolucoes, conforme parametro cTipo.
@type function
@author Bruno Silva - TRS
@since 14/09/2016
@version 1.0
@param cVend2, character, Codigo do vendedor2
@param cFamProd, character, Prefixo da familia do produto (3 primeiro digitos do cod produto)
@param cTipo, character, 'P' = Pedidos, 'D' Devolucoes 
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fTotBase(cVend2, cTipo )
	Local cQry
	Local nRet := 0
	If cTipo == "P"
		cQry := " SELECT SUM(C6_VALOR) TOTAL, C5_VEND2 " + cEnt
		cQry += " FROM "+ RetSQLName("SC6") +" SC6 " + cEnt
		
		cQry += " 	INNER JOIN "+ RetSQLName("SC5") +" SC5 " + cEnt
		cQry += " 	ON SC5.D_E_L_E_T_ = '' " + cEnt
		cQry += " 	AND C5_FILIAL + C5_NUM = C6_FILIAL + C6_NUM " + cEnt
		cQry += " 	AND C5_TIPO = 'N' " + cEnt	
		cQry += " 	AND C5_EMISSAO BETWEEN '"+ DtoS(MV_PAR01) +"' AND '"+ DtoS(MV_PAR02) +"' " + cEnt
		cQry += " 	AND C5_VEND2 = '"+ cVend2 +"' " + cEnt
		
		cQry += " 	INNER JOIN "+ RetSQLName("SF4") +" SF4 " + cEnt
		cQry += " 	ON SF4.D_E_L_E_T_ = '' " + cEnt
		cQry += " 	AND F4_FILIAL = '"+ xFilial("SF4") +"' " + cEnt
		cQry += " 	AND F4_CODIGO = C6_TES " + cEnt
		cQry += " 	AND F4_DUPLIC = 'S' " + cEnt
		
		cQry += " WHERE SC6.D_E_L_E_T_ = '' " + cEnt
		cQry += " AND C6_FILIAL = '"+ xFilial("SC6") +"' " + cEnt
		//cQry += " AND SUBSTRING(C6_PRODUTO,1,3) = '"+ cFamProd +"' " + cEnt
		cQry += " GROUP BY C5_VEND2 " + cEnt				
	ElseIf cTipo == "D"	
		cQry := " SELECT SUM(D1_TOTAL) AS TOTAL, D1_COD " + cEnt
		cQry += " FROM "+ RetSQLName("SD1") +" SD1 " + cEnt
	
		cQry += " 	INNER JOIN "+ RetSQLName("SD2") +" SD2 " + cEnt
		cQry += " 	ON SD2.D_E_L_E_T_ = '' " + cEnt
		cQry += " 	AND D2_FILIAL = D1_FILIAL " + cEnt
		cQry += " 	AND D2_ITEM = D1_ITEMORI " + cEnt
		cQry += "	AND D2_DOC = D1_NFORI " + cEnt
		cQry += " 	AND D2_SERIE = D1_SERIORI  " + cEnt
		
		cQry += " 	INNER JOIN "+ RetSQLName("SC5") +" SC5 " + cEnt
		cQry += " 	ON SC5.D_E_L_E_T_ = '' " + cEnt
		cQry += " 	AND C5_FILIAL = D2_FILIAL " + cEnt
		cQry += " 	AND C5_NUM = D2_PEDIDO " + cEnt
		cQry += " 	AND C5_TIPO = 'N'	 " + cEnt
		cQry += " 	AND C5_VEND2 = '"+ cVend2 +"' " + cEnt

		cQry += " WHERE SD1.D_E_L_E_T_ = '' " + cEnt
		cQry += " AND D1_FILIAL = '"+ xFilial("SD1") +"' " + cEnt
		cQry += " AND D1_TIPO = 'D' " + cEnt
		//cQry += " AND SUBSTRING(D1_COD,1,3) = '"+ cFamProd +"' " + cEnt
		cQry += " AND D1_DTDIGIT BETWEEN '"+ DtoS(MV_PAR01) +"' AND '"+ DtoS(MV_PAR02) +"' " + cEnt
		cQry += " GROUP BY D1_COD " + cEnt	
	EndIf	
	
	MemoWrite("C:\TEMP\fTotalPed_"+ cTipo +".txt", cQry)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TRBTOT", .F., .T.)
	
	dbSelectArea("TRBTOT")
	TRBTOT->(dbGoTop())
	
	If ! TRBTOT->(EOF())
		nRet := TRBTOT->TOTAL
	EndIf
	TRBTOT->(dbCloseArea())
					
Return nRet


/*/{Protheus.doc} fGeraLog
Gera log texto com as advertencias do processo.
@type function
@author Bruno Silva - TRS
@since 14/09/2016
@version 1.0
@param ${param}, ${param_type}, ${param_descr}
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fGeraLog(cCamLog,aLog)
	Local lGrava := .F.
	Local nI
	Local cLines := ""
	// Cabeçalho do LOG
	cLines := "==========================================================================================" + cEnt
	cLines += "LOG de advertencias | Rotina: "+ cTitulo  + cEnt
	cLines += "------------------------------------------------------------------------------------------" + cEnt		
	cLines += "Data/Hora: "+ DTOC(Date()) +" "+ Time() + cEnt
	cLines += "------------------------------------------------------------------------------------------" + cEnt

	For nI := 1 To Len(aLog)		
		cLines += " - "+ aLog[nI] + cEnt
		lGrava := .T.
	Next
	//Encerra Arquivo
	cLines += "==========================================================================================" + cEnt
	
	If lGrava		
		MemoWrite(cCamLog,cLines)
		If File(cCamLog)
			MsgAlert("Houveram advertências na rotina, verifique o arquivo de log gerado no diretório: " + cCamLog + ".", cTitulo)
		EndIf	
	EndIf

Return


/*/{Protheus.doc} ValidPerg
Função auxiliar para tratamento de perguntas com cópia de SX1.
@type function
@author Bruno Silva - TRS
@since 14/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local i
	Local _j
	
    //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
    AADD (_aRegs, {cPerg, "01"  , "Emissao de "            , "" , "",  "mv_ch1", "D", 8                        ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
    AADD (_aRegs, {cPerg, "02"  , "Emissao ate "           , "" , "",  "mv_ch2", "D", 8                        ,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
    AADD (_aRegs, {cPerg, "03"  , "Vendedor de "           , "" , "",  "mv_ch3", "C", Len(CriaVar("A3_COD"))   ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SA3"    , ""})
    AADD (_aRegs, {cPerg, "04"  , "Vendedor ate "          , "" , "",  "mv_ch4", "C", Len(CriaVar("A3_COD"))   ,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SA3"    , ""})         	
    AADD (_aRegs, {cPerg, "05"  , "Competência Meta Mensal ", "" , "",  "mv_ch5", "C", Len(CriaVar("Z2_COMPET")),  0,    0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Selecione a data de emissao inicial.    ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Selecione a data de emissao final.      ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Selecione o vendedor inicial.           ", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Selecione o vendedor final.             ", "                                        ", "                                        "}})
	AADD(_aHelp, {"05", {"Selecione o Periodo da Meta Mensal.     ", "Formato DD/AAAA                         ", "                                        "}})
	

	SX1->(DbSetOrder(1))

	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return