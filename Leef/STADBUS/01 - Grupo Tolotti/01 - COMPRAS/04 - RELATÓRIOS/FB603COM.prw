#include "totvs.ch"
#Include "protheus.ch"
#Include "topconn.ch"

/*/{Protheus.doc} FB603COM
Relatorio que exibe as Familias e saldos de Ponto de Pedido.
@author Bruno Silva
@since 10/04/2017
@version 1.0
@return Nil, Nulo
/*/User Function FB603COM()
	Private cPerg := PADR("FB603COM", Len(SX1->X1_GRUPO), " ")	
	ValidPerg()
	Pergunte(cPerg,.F.)
		oReport := ReportDef()
		oReport:PrintDialog()
		
Return

/*/{Protheus.doc} ReportDef
Metodo de impressao classe TReport.
@type method
@author Bruno Silva
@since 10/04/2017
@version 1.0
@return oReport, Objeto de impressao TReport
/*/Static Function ReportDef()
	Local oReport := NIL
	Local oSection1 := NIL
	Local oSection2 := NIL
			
	oReport := TReport():New("FB603COM","Relatório Ponto de Pedido Por Família","FB603COM",{|oReport| PrintReport(oReport)},"Este relatório exibe as informações de Ponto de Pedido.")
	oReport:HideParamPage()
	//oReport:ShowParamPage()
	oReport:SetPortrait()
	//oReport:SetLandscape()     	
	oReport:SetTotalInLine(.F.)

	// Familias
	oSection1 := TRSection():New(oReport,"Familias",{"ZB0"})
	oSection1:SetTotalInLine(.F.)	
	oSection1:SetTotalText("Qtd. Total a Comprar")						
	//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)				
	TRCell():new(oSection1, "ZB0_CODIGO"	, "QRY", "Família"          ,PesqPict("ZB0","ZB0_CODIGO") ,TamSX3("ZB0_CODIGO")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():new(oSection1, "ZB0_DESCRI"	, "QRY", "Descrição Família",PesqPict("ZB0","ZB0_DESCRI") ,30,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)		 	  	 			
	TRCell():new(oSection1, "BZ_EMIN"	    , "QRY", "Qtd.Pto.Pedido"   ,PesqPict("SBZ","BZ_EMIN")    ,TamSX3("BZ_EMIN")[1]+2  ,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():new(oSection1, "BZ_ESTSEG"	    , "QRY", "Qtd.Est.Segur."   ,PesqPict("SBZ","BZ_ESTSEG")  ,TamSX3("BZ_ESTSEG")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)		
	TRCell():new(oSection1, "SLD_EST_FAM"   , "QRY", "Saldo Est.Família",PesqPict("SBZ","BZ_ESTSEG")  ,TamSX3("BZ_ESTSEG")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "QTD_SC_FAM"    , "QRY", "Qtd.Solic.Compra",PesqPict("SBZ","BZ_ESTSEG")  ,TamSX3("BZ_ESTSEG")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "QTD_PC_FAM"    , "QRY", "Qtd.Pedido Compra",PesqPict("SBZ","BZ_ESTSEG")  ,TamSX3("BZ_ESTSEG")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)		
	TRCell():new(oSection1, "SLD_COMPRAR"   , "QRY", "Qtd. SC Pto.Pedido" ,PesqPict("SBZ","BZ_ESTSEG")  ,TamSX3("BZ_ESTSEG")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)		
	TRFunction():New(oSection1:Cell("SLD_COMPRAR")     ,/* cID */,"SUM", /*oBreak*/,"Total a Comprar",PesqPict("SBZ","BZ_ESTSEG"),/*uFormula*/,.F. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/) 	
	
	//If MV_PAR03 == 1 // Exite Itens da Familia
		// Produtos
		oSection2 := TRSection():New(oReport,"Produtos",{"SB1"})
		oSection2:SetLeftMargin(2)
		oSection2:SetTotalInLine(.F.)
		
		TRCell():new(oSection2, "B1_COD"	 , "QRY", "Produto" ,PesqPict("SB1","B1_COD"),TamSX3("B1_COD")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)		
		TRCell():new(oSection2, "B1_DESC"	 , "QRY", "Descrição Produto",PesqPict("SB1","B1_DESC") ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)		
		TRCell():new(oSection2, "SLD_EST_PRD", "QRY", "Saldo Est.Produto",PesqPict("SBZ","BZ_ESTSEG")  ,TamSX3("BZ_ESTSEG")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)				
	//EndIf	
			
Return oReport

/*/{Protheus.doc} PrintReport
Metodo de impressao do TResport.
@type method
@author Bruno Silva
@since 31/03/2017
@version 1.0
@param oReport, objeto, (Descricao do parametro)
@return Nil,Nulo
/*/Static Function PrintReport(oReport)
	
	Local oSection1 := oReport:Section(1)
	Local oSection2 := Nil
	
	Local nCount := 0
	Local nSldEstFam := 0
	Local nSldEstPrd := 0		
	Local nQtdPCFam := 0
	Local nQtdSCFam := 0
	Local cFamAtu := ""
	Local lContinua

	If MV_PAR03 == 1 // Exibe Itens Familia
		oSection2 := oReport:Section(2)		
	EndIf
		
	// Arquivo de trabalho QRY
	fGeraTRB()
	
	dbSelectArea("SBZ")	
	SBZ->(dbSetOrder(1))
		
	dbSelectArea("QRY")
	QRY->(dbGoTop())
	Count to nCount
	oReport:SetMeter(nCount)
	QRY->(dbGoTop())
	 
	While ! QRY->(Eof())				
		If oReport:Cancel()
			MsgAlert("ImpressÃ£o cancelada pelo usuario.")
			Exit
		EndIf
		
		lContinua := QRY->B1_GRUPO != "0000" .Or. QRY->B1_SREVISA == "S"
		
		// SECTION 1	
		oSection1:Init()	
		//oSection1:lPrintHeader := .T.						
		oSection1:Cell("ZB0_CODIGO") :SetValue(QRY->ZB0_CODIGO)
		oSection1:Cell("ZB0_DESCRI") :SetValue(Alltrim(QRY->ZB0_DESCRI))
		
		If SBZ->(dbSeek(xFilial("SBZ") + "0000" + Alltrim(QRY->ZB0_CODIGO) + "000"))				
			oSection1:Cell("BZ_EMIN")    :SetValue(SBZ->BZ_EMIN)
			oSection1:Cell("BZ_ESTSEG")  :SetValue(SBZ->BZ_ESTSEG)
			nSldComp := fSldComp()
		Else
			oSection1:Cell("BZ_EMIN")    :SetValue(0)
			oSection1:Cell("BZ_ESTSEG")  :SetValue(0)
			nSldComp := 0
		EndIf
		
		nSldEstFam := U_GeraTot(QRY->ZB0_CODIGO,"","Fam", .F., cEmpAnt)	
		oSection1:Cell("SLD_EST_FAM")  :SetValue(nSldEstFam)
				
		nQtdSCFam := U_QntSCFam(QRY->ZB0_CODIGO)
		oSection1:Cell("QTD_SC_FAM")  :SetValue(nQtdSCFam)
		
		nQtdPCFam := U_QntPedOP(QRY->ZB0_CODIGO)
		oSection1:Cell("QTD_PC_FAM")  :SetValue(nQtdPCFam)
		
		oSection1:Cell("SLD_COMPRAR")  :SetValue(nSldComp)
		If nSldComp > 0 .and. lContinua
			oSection1:Printline()
		EndIf
			
		If MV_PAR03 == 1 .And. nSldComp > 0  .and. lContinua // Exibe Produtos da Familia			
			// SECTION 2												
			oSection2:Init()	
			//oSection2:lPrintHeader := .T.
			cFamAtu := QRY->ZB0_CODIGO
			While ! QRY->(Eof()) .And. cFamAtu == QRY->ZB0_CODIGO			
								
				oSection2:Cell("B1_COD")      :SetValue(QRY->B1_COD)
				oSection2:Cell("B1_DESC")     :SetValue(QRY->B1_DESC)
				
				// SALDO PRODUTO NA EMPRESA				
				// Funcao que retorno o saldo disponÃ­vel para todos os produtos da familia de todas as filiais DA EMPRESA
				nSldEstPrd := U_GeraTot(QRY->ZB0_CODIGO,QRY->B1_COD,"PROD", .F., cEmpAnt)	
				oSection2:Cell("SLD_EST_PRD") :SetValue(nSldEstPrd)
				
				oSection2:PrintLine()				
				oReport:IncMeter()
				QRY->(dbSkip())
			EndDo
			oSection1:Finish()
			oSection2:Finish()				
		Else
			oReport:IncMeter()
			QRY->(dbSkip())
		EndIf																				
		//oSection1:SetTotalText("Total geral")		
	EndDo
	oSection1:SetTotalText("Qtd. Total a Comprar")					
	oSection1:Finish()
		
Return

/*/{Protheus.doc} fSldComp
Gera o saldo a comprar da Familia
@type method
@author Bruno Silva
@since 31/03/2017
@version 1.0
@return nQuant,Quantidade a comprar
/*/Static Function fSldComp()
	Local nQuant := 0
	Local nQtdPonPed := SBZ->BZ_EMIN    // Quantidade Ponto de pedido		
	Local nQtdEstSeg := SBZ->BZ_ESTSEG  // Saldo do estoque de seguranca	
	Local lDivis	
	
	// Funcao que retorno o saldo disponivel para todos os produtos da familia de todas as filiais DA EMPRESA
	/*  @param cCodFam, character, Codigo da Familia
		@param cCodPro, character, Codigo do Produto
		@param cTot, character, Tipo do total Prod=Produto; Fam=Familia
		@param lFilial, Logico, Filtra filial logada
		@param _cFilAnt, character, Codigo da Emprea*/
	nSaldoFam := U_GeraTot(QRY->ZB0_CODIGO,"","Fam", .F., cEmpAnt)
	
	// Saldo de PC em aberto da familia
	nPedsFam := U_QntPedOP(QRY->ZB0_CODIGO)
	
	// Saldo de SC em aberto da familia
	nSCsFam := U_QntSCFam(QRY->ZB0_CODIGO)
	
	nQuant := (nQtdPonPed + nQtdEstSeg) - ( nSCsFam + nPedsFam + nSaldoFam )
	
	If nQuant < 0
		nQuant := 0
	Else
		nQuant += 1
		
		// quantidade deve ser divisivel pela quantidade de embalagem
		If SBZ->BZ_QE > 0
			lDivis := nQuant % SBZ->BZ_QE == 0
			While ! lDivis
				nQuant ++
				lDivis := nQuant % SBZ->BZ_QE == 0
			EndDo
		EndIf
	EndIf
Return nQuant


/*/{Protheus.doc} fGeraTRB
Funcao que cria o TRB principal, baseado nos parametros informados.
@type function
@author Bruno Silva
@since 10/04/2017
@version 1.0
@return Nil, Nulo
/*/Static Function fGeraTRB()

	Local cQry := ""
	Local _cEnt := Chr(13) + Chr(10)	
	
	If MV_PAR03 == 1 // Exibe Produtos da Familia	
		cQry := " SELECT B1_COD, B1_DESC, ZB0_CODIGO, ZB0_DESCRI, B1_GRUPO, B1_SREVISA " + _cEnt
	Else
		cQry := " SELECT ZB0_CODIGO, ZB0_DESCRI, B1_GRUPO, B1_SREVISA " + _cEnt 
	EndIf		
	cQry += " FROM "+ RetSQLName("SB1") +" SB1 " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("ZB0") +" ZB0 " + _cEnt
	cQry += " 	ON ZB0.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND ZB0.ZB0_FILIAL = '"+ xFilial("ZB0") +"' " + _cEnt
	cQry += " 	AND ZB0.ZB0_CODIGO = SB1.B1_ZCODFAM " + _cEnt		
	
	cQry += " WHERE SB1.D_E_L_E_T_ = '' " + _cEnt	
	cQry += " AND B1_FILIAL = '"+ xFilial("SB1") +"' " + _cEnt		
	cQry += " AND ZB0_CODIGO BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"' " + _cEnt //FAMILIA	
	If MV_PAR03 == 1 // Exibe Produtos da Familia	
		cQry += " ORDER BY ZB0_CODIGO, B1_COD "	
	Else
		cQry += " GROUP BY ZB0_CODIGO, ZB0_DESCRI " + _cEnt
 		cQry += " ORDER BY ZB0_CODIGO "
	EndIf	
			
	MemoWrite("C:\temp\FB603COM-QRY.txt", cQry)
						
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		QRY->(dbCloseArea())
	EndIf				
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "QRY", .T., .F.)	
					
Return


// -- Perguntas SX1
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local i
	Local _j
		
   //GRUPO  ORDEM    PERGUNTA                             SPA ENG VARIAVEL   TP   TAMANHO                   DEC  PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME    
   
	AADD (_aRegs, {cPerg, "01"  , "Família De "          , "" , "", "mv_cha", "C", TamSX3("ZB0_CODIGO")[01] ,  0,  0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","ZB0"    , ""}) 
	AADD (_aRegs, {cPerg, "02"  , "Família Até "         , "" , "", "mv_chb", "C", TamSX3("ZB0_CODIGO")[01] ,  0,  0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","ZB0"    , ""}) 		
	AADD (_aRegs, {cPerg, "03"  , "Ebixe Itens da Família?", "" , "", "mv_chc", "C", 1                      ,  0,  0,  "C", "" ,  "mv_par03",  "Sim",    "",  "",  "",  "", "Não",  "",      "",      "", "",      "",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})	
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	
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
		// FunÃ§Ã£o nao no Protheus 12
		//PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next
Return 