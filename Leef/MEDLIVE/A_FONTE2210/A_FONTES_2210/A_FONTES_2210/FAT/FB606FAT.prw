#Include 'Protheus.ch'
#Include "topconn.ch"

/*
Relatorio de Faturamento por Fabricante
Autor: Alisson R. Teles 
Data: 18/08/15
*/

User Function FB606FAT()

	Local lRet   := .T.
	// -- adicionado por Alisson R. Teles
	Private _cPerg	   := PADR("FB606FAT", Len(SX1->X1_GRUPO), " ")
	Private _lAnalitico:= .T.
		
	IF lRet
		
		ValidPerg()
		Pergunte(_cPerg,.F.)
		
		oReport := ReportDef()
		oReport:PrintDialog()
	Endif

Return


Static Function ReportDef()

	Local cDesc1    := "Este relatrio tem por objetivo imprimir o Faturamento por Fabricante"
	Local cDesc2    := "Faturamento por Fabricante"
	Local cDesc3    := ""
	Local oReport
	Local oCabec
	Local oItens

	oReport := TReport():New("FB606FAT",cDesc2, _cPerg ,{|oReport| ReportPrt(oReport)},cDesc1)
	oReport:SetLandscape()     				// Define a orientacao de pagina do relatorio como retrato.
	oReport:DisableOrientation()			// Desabilita a altera~ao da Orienta~ao
	oReport:oPage:nPaperSize := DMPAPER_A4  // Define o Tamanho da Pagina
	oReport:HideParamPage()   				// Desabilita a impressao da pagina de parametros.
	oReport:nFontBody	:= 7  				// Define o tamanho da fonte.
	oReport:SetEdit(.F.)					// Define que o RElatorio nao pode ser Personalizado
	oReport:SetTotalinLine(.F.)
	
	
	// Fabricante
	oFabric := TRSection():New(oReport, "Fabricante", /*{"SA1"}*/, /*aOrdem*/ /*{}*/, .F., .F.)
	oFabric:SetHeaderBreak(.T.)
	oFabric:SetPageBreak(.T.)
	oFabric:SetLineStyle()

	
	TRCell():New(oFabric,	"B1_MCODF"	,"SB1",					,,60/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oFabric,	"B1_MFABR"	,"SB1", 				,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

	//oBreak1:= TRBreak():New(oFabric,{|| oFabric:Cell("B1_MCODF"):uPrint},Nil,.F.)
	//oBreak1:SetHeaderBreak(.T.)
	
	
	// Segmento
	oSegmen := TRSection():New(oFabric, "Segmento", /*{"SA1"}*/, /*aOrdem*/ /*{}*/, .F., .F.)
	oSegmen:SetHeaderBreak(.T.)
	oSegmen:SetPageBreak(.F.)
	oSegmen:SetLineStyle()

	TRCell():New(oSegmen,	"A1_SATIV2"	,"SA1",'Segmento',,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oSegmen,	"X5_DESCRI" ,"SX5",'Segmento',,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

	//oBreak2 := TRBreak():New(oSegmen,{|| oSegmen:Cell("A1_SATIV2"):uPrint},Nil,.F.)
	//oBreak2:SetHeaderBreak(.T.)
	

	// Cliente 
	oClient := TRSection():New(oSegmen, "Cliente", /*{"SA1"}*/, /*aOrdem*/ /*{}*/, .F., .F.)
	oClient:SetPageBreak(.F.)
	oClient:SetHeaderBreak(.T.)
	oClient:SetLineStyle()

	TRCell():New(oClient,	"D2_CLIENTE","SD2",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oClient,	"D2_LOJA" 	,"SD2",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oClient,	"A1_NOME" 	,"SA1",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oClient,	"A1_MUN" 	,"SA1",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oClient,	"A1_EST" 	,"SA1",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oClient,	"A1_CGC" 	,"SA1",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

	//oBreak3 := TRBreak():New(oClient,{|| oClient:Cell("D2_CLIENTE"):uPrint},Nil,.F.)
	//oBreak3:SetHeaderBreak(.T.)
	
	// Produto
	oProdut := TRSection():New(oClient, "Produto", /*{"SA1"}*/, /*aOrdem*/ /*{}*/, .F., .F.)
	oProdut:SetPageBreak(.F.)
	oProdut:SetHeaderBreak(.T.)

	TRCell():New(oProdut,	"D2_DOC"	,"SD2",'NF'				,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"D2_COD"	,"SD2",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"B1_CODFAB"	,"SB1",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,.T.)
	TRCell():New(oProdut,	"B1_DESC" 	,"SB1",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,.T.)
	TRCell():New(oProdut,	"C5_VEND1" 	,"SC5",					,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"A4_NOME" 	,"SA4",'Vendedor 1' 	,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"C5_VEND2" 	,"SC5",	   			    ,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"A3_NOME" 	,"SA3",'Vendedor 2'		,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"D2_PRCVEN" ,"SD2",					,,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"D2_QUANT" 	,"SD2",					,,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"D2_TOTAL" 	,"SD2",					,,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	TRCell():New(oProdut,	"D2_EMISSAO" 	,"SD2",				,,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
	
	//oBreak4 := TRBreak():New(oProdut,{|| oProdut:Cell("D2_DOC"):uPrint },Nil,.F.)
	//oBreak4:SetHeaderBreak(.T.)
	
Return(oReport)


Static Function ReportPrt(oReport)
	Local oFabric	:= oReport:Section(1)
	Local oSegmen	:= oReport:Section(1):Section(1)
	Local oClient	:= oReport:Section(1):Section(1):Section(1)
	Local oProdut	:= oReport:Section(1):Section(1):Section(1):Section(1)
	Local cQuebra	:= ""
	Local nItem		:= 0
	Local nLin		:= 0
	Local nScan		:= 0
	Local nPesoIni	:= 0
	Local lFirst	:= .T.
	Private _lZebrado	:= .F.

	_lAnalitico := mv_par07 == 1	
	
	
	// -- seta quebras
	oBreak1:= TRBreak():New(oFabric,{|| oFabric:Cell("B1_MCODF"):uPrint},'Total por Fabricante (Quantidade/Valor)',.F.)
	oBreak1:SetHeaderBreak(.T.)
	
	// -- valida apresentacao analitica e sintetica
	if ! _lAnalitico
		oFabric:SetPageBreak(.F.)
		
		//TRCell():New(oFabric,	"D2_QUANT" 	,"SD2",					,,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
		//TRCell():New(oFabric,	"D2_TOTAL" 	,"SD2",					,,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
		
		//oFabric:Cell("D2_QUANT"):SetBlock( 	{|| TRB->D2_QUANT } )
		//oFabric:Cell("D2_QUANT"):SetHeaderSize(.T.)
		//oFabric:Cell("D2_TOTAL"):SetBlock( 	{|| TRB->D2_TOTAL } )
		//oFabric:Cell("D2_TOTAL"):SetHeaderSize(.T.)
	
		// -- esconde as sessoes para apresentacao sintetica
		oSegmen:Hide()
		oClient:Hide()
		oProdut:Hide()
		
		// --- seta funcoes para totalizadores
		// -- total por fabricante
		TRFunction():New(oProdut:Cell('D2_QUANT' ),'Quantidade',"SUM",oBreak1,,/*Picture*/,/*uFormula*/,.F.,.T.,.F.,oFabric)
		TRFunction():New(oProdut:Cell('D2_TOTAL' ),'Total Faturado',"SUM",oBreak1,,/*Picture*/,/*uFormula*/,.F.,.T.,.F.,oFabric)
	else
		// --- seta funcoes para totalizadores
		// -- total por fabricante
		TRFunction():New(oProdut:Cell('D2_QUANT' ),NIL,"SUM",oBreak1,,/*Picture*/,/*uFormula*/,.F.,.T.,.F.,oFabric)
		TRFunction():New(oProdut:Cell('D2_TOTAL' ),NIL,"SUM",oBreak1,,/*Picture*/,/*uFormula*/,.F.,.T.,.F.,oFabric)
	
		oBreak2 := TRBreak():New(oSegmen,{|| oSegmen:Cell("A1_SATIV2"):uPrint},'Total por Segmento',.F.)
		oBreak2:SetHeaderBreak(.T.)
		
		oBreak3 := TRBreak():New(oClient,{|| oClient:Cell("D2_CLIENTE"):uPrint},'Total por Cliente',.F.)
		oBreak3:SetHeaderBreak(.T.)
		
		// -- total por segmento
		TRFunction():New(oProdut:Cell('D2_QUANT' ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.F.,.F.,oSegmen)
		TRFunction():New(oProdut:Cell('D2_TOTAL' ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.F.,.F.,oSegmen)
	
		// -- total por cliente 
		TRFunction():New(oProdut:Cell('D2_QUANT' ),NIL,"SUM",oBreak3,,/*Picture*/,/*uFormula*/,.F.,.F.,.F.,oClient)
		TRFunction():New(oProdut:Cell('D2_TOTAL' ),NIL,"SUM",oBreak3,,/*Picture*/,/*uFormula*/,.F.,.F.,.F.,oClient)
		
		// -- seta blocos para retorno das celulas 
		oFabric:Cell("B1_MCODF"):SetBlock( 	{|| alltrim(TRB->B1_MCODF) + '-' + TRB->B1_MFABR} )
		oFabric:Cell("B1_MFABR"):Hide():setCellBreak()
	endif
	
	
	
	
	
	
	//oSegmen:Cell("A1_SATIV2"):SetBlock( {|| 'TRB->A1_SATIV2' + ' - ' + 'TRB->X5_DESCRI'} )
	oSegmen:Cell("A1_SATIV2"):SetBlock( {|| TRB->A1_SATIV2 } )
	oSegmen:Cell("A1_SATIV2"):Disable()
	oSegmen:Cell("X5_DESCRI"):SetBlock( {||  alltrim(TRB->A1_SATIV2) + '-' + allTrim(TRB->X5_DESCRI) } )
	
	oClient:Cell("D2_CLIENTE"):SetBlock({|| TRB->D2_CLIENTE } )
	oClient:Cell("D2_LOJA"):SetBlock( 	{|| TRB->D2_LOJA } )
	oClient:Cell("D2_LOJA"):setCellBreak()
	oClient:Cell("A1_NOME"):SetBlock( 	{|| TRB->A1_NOME } )
	oClient:Cell("A1_NOME"):setCellBreak()
	oClient:Cell("A1_CGC"):SetBlock( 	{|| TRB->A1_CGC } )
	oClient:Cell("A1_MUN"):SetBlock( 	{|| TRB->A1_MUN } )
	oClient:Cell("A1_EST"):SetBlock( 	{|| TRB->A1_EST } )
	oClient:Cell("A1_EST"):setCellBreak()
	
	oProdut:Cell("D2_DOC"):SetBlock( 	{|| TRB->D2_DOC } )
	oProdut:Cell("D2_COD"):SetBlock( 	{|| TRB->D2_COD } )
	oProdut:Cell("B1_CODFAB"):SetBlock( 	{|| TRB->B1_CODFAB } )
	
	
	oProdut:Cell("B1_DESC"):SetBlock( 	{|| TRB->B1_DESC } )
	oProdut:Cell("C5_VEND1"):SetBlock( 	{|| TRB->C5_VEND1 } )
	oProdut:Cell("C5_VEND1"):Disable()
	oProdut:Cell("A4_NOME"):SetBlock( 	{|| TRB->A3_NOME1 } )
	oProdut:Cell("C5_VEND2"):SetBlock( 	{|| TRB->C5_VEND2 } )
	oProdut:Cell("C5_VEND2"):Disable()
	oProdut:Cell("A3_NOME"):SetBlock( 	{|| TRB->A3_NOME2 } )
	oProdut:Cell("D2_PRCVEN"):SetBlock( {|| TRB->D2_PRCVEN } )
	oProdut:Cell("D2_PRCVEN"):SetHeaderSize(.T.)
	oProdut:Cell("D2_QUANT"):SetBlock( 	{|| TRB->D2_QUANT } )
	oProdut:Cell("D2_QUANT"):SetHeaderSize(.T.)
	oProdut:Cell("D2_TOTAL"):SetBlock( 	{|| TRB->D2_TOTAL } )
	oProdut:Cell("D2_TOTAL"):SetHeaderSize(.T.)
	oProdut:Cell("D2_EMISSAO"):SetBlock( 	{|| TRB->D2_EMISSAO } )


	MakeSqlExpr(oReport:uParam)

	oFabric:BeginQuery()

	BeginSql Alias "TRB"
	
		column D2_EMISSAO as Date

		SELECT 	B1_MCODF, B1_MFABR, B1_TIPO, D2_CLIENTE, D2_LOJA, A1_NOME, A1_CGC, A1_MUN, A1_EST, D2_COD,B1_CODFAB, B1_DESC, D2_DOC,
				C5_VEND1, SA31.A3_NOME AS A3_NOME1, C5_VEND2, SA32.A3_NOME AS A3_NOME2, D2_PRCVEN, D2_QUANT, D2_TOTAL, C5_MDCONTR, C5_MDNUMED,
				C5_IDBION, C6_PEDCLI, A1_SATIV2 , X5_DESCRI, D2_EMISSAO
		FROM %table:SD2% SD2 
			INNER JOIN %table:SC6% SC6 ON C6_FILIAL = D2_FILIAL AND C6_NUM = D2_PEDIDO AND C6_ITEM = D2_ITEMPV
			INNER JOIN %table:SC5% SC5 ON C5_FILIAL = C6_FILIAL AND C5_NUM = C6_NUM
			INNER JOIN %table:SB1% SB1 ON B1_FILIAL = D2_FILIAL AND B1_COD = C6_PRODUTO
			INNER JOIN %table:SA1% SA1 ON A1_FILIAL = %xfilial:SA1% AND A1_COD = D2_CLIENTE AND A1_LOJA = D2_LOJA
			INNER JOIN %table:SF4% SF4 ON F4_FILIAL = %xfilial:SF4% AND F4_CODIGO = D2_TES
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = %xfilial:SX5% AND X5_TABELA = 'T3' AND X5_CHAVE = A1_SATIV2
			 LEFT JOIN %table:SA3% SA31 ON SA31.A3_FILIAL = %xfilial:SA3% AND SA31.%notDel% AND SA31.A3_COD = C5_VEND1
			 LEFT JOIN %table:SA3% SA32 ON SA32.A3_FILIAL = %xfilial:SA3% AND SA32.%notDel% AND SA32.A3_COD = C5_VEND2
		
		WHERE SD2.%notDel% AND SC5.%notDel% AND SC6.%notDel% AND SB1.%notDel% AND SA1.%notDel% AND SB1.%notDel% AND SF4.%notDel%
		AND D2_EMISSAO BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
		AND B1_MCODF BETWEEN   %Exp:mv_par03% AND %Exp:mv_par04%
		AND A1_SATIV2 BETWEEN  %Exp:mv_par05% AND %Exp:mv_par06%
		AND F4_DUPLIC = 'S'

		ORDER BY B1_MCODF, A1_SATIV2, D2_CLIENTE, D2_EMISSAO, D2_DOC, D2_COD

	EndSql

	oFabric:EndQuery()
	
	oSegmen:SetParentQuery()
	oClient:SetParentQuery()
	oProdut:SetParentQuery()

	oSegmen:SetParentFilter( { |cParam1| TRB->B1_MCODF  == cParam1 } 	, { || TRB->B1_MCODF })
	oClient:SetParentFilter( { |cParam2| TRB->A1_SATIV2  == cParam2 } 	, { || TRB->A1_SATIV2 })
	oProdut:SetParentFilter( { |cParam3| TRB->(D2_CLIENTE + D2_LOJA)      == cParam3 } 	, { || TRB->(D2_CLIENTE + D2_LOJA) })
	
	// -- reproduz relatorio em tela
	oFabric:Print()

Return 

/*

?
Programa  VALIDPERG  Autor  Alisson R Teles      Data   14/04/13  
?
Descrio                                                             
                                                                      
                                                                      
?
Retorno                                                               
?
Parametros                                                            
                                                                      
?
   DATA    Programador   Manutencao efetuada                         
?
                                                                     
?

*/
Static Function VALIDPERG()
	Local aArea  := GetArea()
	Local aRegs  := {}
	Local aHelps := {}
	Local i      := 0
	Local j      := 0

	aRegs = {}
//                 GRUPO  ORDEM PERGUNT           		PERSPA 					PERENG 					VARIAVL  TIPO  TAM 				  	  DEC 	PRESEL 		GSC  VALID          	VAR01      		 	DEF01         DEFSPA1		 DEFENG1 	CNT01 	VAR02 				DEF02        		DEFSPA2 		DEFENG2 	CNT02 	VAR03 		DEF03    	DEFSPA3 			DEFENG3 CNT03 	VAR04 		DEF04 			DEFSPA4 	DEFENG4 	CNT04 	VAR05 		DEF05 		DEFSPA5 		DEFENG5 CNT05 	F3     GRPSXG
	AADD (aRegs, {_cPerg, "01","Periodo de  ?		", "Periodo de  ?		", "Periodo de  ?		",	"mv_ch1", "D", 8,  0,  	0,		"G", 	"", 		"mv_par01",		 			"",				"",     		"",		"",		"",					"",					"",     		"",	     "",		"",   		"",      		"",     		"", 	"",		"",   		"",				"",				"",		"",		"",			"",   		"",     		 "",	"",""   , "S"})                                                           
	AADD (aRegs, {_cPerg, "02","Periodo ate ?       ", "Periodo ate ?       ", "Periodo ate ?       ",  "mv_ch2", "D", 8,  0,  	0,		"G",	"", 		"mv_par02", 				"",				"",     		"",		"",		"",					"",					"",     		"",	     "",		"",   		"",      		"",     		"", 	"",		"",   		"",				"",				"",		"",		"",			"",   		"",     		 "",	"",""   , "S"})                                                            
	AADD (aRegs, {_cPerg, "03","Fabricante de  ?    ", "Fabricante de  ?    ", "Fabricante de  ?    ",	"mv_ch3", "C", TAMSX3('A2_COD')[1],	0,		0,		"G",	"",			"mv_par03",		        	"",				"",				"",     "",		"",					"",					"",     		"",	     "",		"",   		"",      		"",     		"", 	"",		"",   		"",				"",				"",		"",		"",			"",   		"",     		 "",	"","SA2"	   , "S"})                                                               
	AADD (aRegs, {_cPerg, "04","Fabricante at ?    ", "Fabricante at ?    ", "Fabricante at ?    ",  "mv_ch4", "C", TAMSX3('A2_COD')[1],	0,	 	0,		"G",	"",			"mv_par04", 		    	"", 			"",             "",		"",		"",					"",             	"",				"",      "",		"",	        "", 			"",             "",     "",		"",			"",             "",             "",     "",     "",         "",         "",              "",	"","SA2"	   , "S"})                                                               
	AADD (aRegs, {_cPerg, "05","Segmento de  ?      ","Segmento de ?        ", "Segmento de ?       ",  "mv_ch5", "C", TAMSX3('A1_SATIV2 ')[1],	0,		0,		"G",	"",			"mv_par05",   		    	"", 			"",             "",		"",		"",					"",             	"",				"",      "",		"",	        "", 			"",             "",     "",		"",			"",             "",             "",     "",     "",         "",         "",              "",	"","T3"	       , "S"})                                                               
	AADD (aRegs, {_cPerg, "06","Segmento at ?      ","Segmento at ?       ", "Segmento at ?      ",  "mv_ch6", "C", TAMSX3('A1_SATIV2 ')[1],	0,		0,		"G",	"",			"mv_par06",		        	"", 			"",             "",		"",		"",					"",             	"",				"",      "",		"",	        "", 			"",             "",     "",		"",			"",             "",             "",     "",     "",         "",         "",              "",	"","T3"	       , "S"})                                                                                                                              
	AADD (aRegs, {_cPerg, "07", "Analtico / Sinttico    ?", "",    "",    "mv_chc", "N", 01, 0,  0,     "C", "",             "mv_par07", "Analitico",  "",     "",     "",   "",   "Sintetico", "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",    ""})
	DbSelectArea ("SX1")
	DbSetOrder (1)
	For i := 1 to Len (aRegs)
		If ! DbSeek (_cPerg + aRegs [i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
			If j <= Len (aRegs [i]) .and. left (fieldname (j), 6) != "X1_CNT" .and. fieldname (j) != "X1_PRESEL"
				FieldPut(j, aRegs [i, j])
			Endif
		Next
		MsUnlock()
	Next

// Deleta do SX1 as perguntas que nao constam em aRegs
	DbSeek (_cPerg, .T.)
	Do While !Eof() .And. x1_grupo == _cPerg
		If Ascan(aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			Reclock("SX1", .F.)
			Dbdelete()
			Msunlock()
		Endif
		Dbskip()
	enddo

// Gera helps das perguntas
	For i := 1 to Len(aHelps)
		PutSX1Help ("P." + alltrim(_cPerg) + aHelps [i, 1] + ".", aHelps [i, 2], {}, {})
	Next

	Restarea(aArea)
Return