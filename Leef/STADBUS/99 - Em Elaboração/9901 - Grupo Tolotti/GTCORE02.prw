#Include "protheus.ch"
#Include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTCORE02     º Autor ³ Bruno Silva        º Data ³  06/05/19º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Relatorio NF x Pedidos X Solicitacoes - Com Complementos.   º±± 
±±º       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Stadtbus                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


/*/{Protheus.doc} GTCORE02
Impressão de relatório que relaciona os itens de NF de entrada, Pedidos de Compra
e Solicitação de Compra.
@author TOTVSRS - Bruno Silva
@since 19/05/2016
@version 1.0
@table SD1,SF4,SC1,SC8,SC7,SCR,SX1
/*/
User Function GTCORE02()

Private cPerg := PADR("FB602COM", Len(SX1->X1_GRUPO), " ")

ValidPerg()

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return



Static Function ReportDef()

	Local oSection1 := NIL
	
	oReport := TReport():New("GTCORE02","NF x Pedidos x Solicitacoes",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das NF x Pedidos x Solicitacoes.")
		
	oReport:HideParamPage()
	//oReport:SetPortrait()
	oReport:SetLandscape()     	
	oReport:SetTotalInLine(.F.)
	
	oSection1 := TRSection():New(oReport,"Itens",/*{"SBG","SB1"}*/)
	oSection1:SetTotalInLine(.F.)	
	
	//oSection1:SetLineStyle()
	
	//oSection1:SetPageBreak(.T.)
	
	TRCell():new(oSection1, "D1_FILIAL"	, "QRY", 'Filial'	  ,PesqPict('SD1',"D1_FILIAL")     ,TamSX3("D1_FILIAL")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "D1_TES"	, "QRY", 'TES'	      ,PesqPict('SD1',"D1_TES")        ,TamSX3("D1_TES")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "F4_FINALID", "QRY", 'Texto'      ,PesqPict('SF4',"F4_FINALID")      ,35,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "F4_ESTOQUE", "QRY", 'Est'	      ,PesqPict('SF4',"F4_ESTOQUE")    ,3, /*lPixel*/ , /*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "D1_DOC"	, "QRY", 'Nro NF'	  ,PesqPict('SD1',"D1_DOC")        ,TamSX3("D1_DOC")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)			
	TRCell():new(oSection1, "D1_SERIE"	, "QRY", 'Serie'	  ,PesqPict('SD1',"D1_SERIE")      ,TamSX3("D1_SERIE")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_FORNECE", "QRY", 'Fornec.'	  ,PesqPict('SD1',"D1_FORNECE")    ,TamSX3("D1_FORNECE")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_LOJA"	, "QRY", 'Loja'	      ,PesqPict('SD1',"D1_LOJA")       ,TamSX3("D1_LOJA")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "C1_NUM"    , "QRY", 'Num. SC'	  ,PesqPict('SC1',"C1_NUM")	       ,TamSX3("C1_NUM")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "C1_ITEM"   , "QRY", 'Item SC'	  ,PesqPict('SC1',"C1_ITEM")	   ,TamSX3("C1_ITEM")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "C1_EMISSAO", "QRY", 'Emissão SC' ,PesqPict('SC1',"C1_EMISSAO")	   ,TamSX3("C1_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "C1_NOMAPRO", "QRY", 'Nome Aprov.SC',PesqPict('SC1',"C1_NOMAPRO")  ,TamSX3("C1_NOMAPRO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "C1_SDAPROV", "QRY", 'Dt.Aprov.SC'  ,PesqPict('SC1',"C1_SDAPROV")  ,11                       ,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "C8_EMISSAO", "QRY", 'Emis.Cot.'  ,PesqPict('SC8',"C8_EMISSAO")    ,TamSX3("C8_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	TRCell():new(oSection1, "D1_PEDIDO"	, "QRY", 'Nro Ped'    ,PesqPict('SD1',"D1_PEDIDO")     ,TamSX3("D1_PEDIDO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_ITEMPC"	, "QRY", 'Item Ped'	  ,PesqPict('SD1',"D1_ITEMPC")     ,TamSX3("D1_ITEMPC")[1]+4,/*lPixel*/,/*{|| code-block de impressao }*/)
		
	TRCell():new(oSection1, "C7_EMISSAO", "QRY", 'Data Ped'   ,PesqPict('SC7',"C7_EMISSAO")	   ,TamSX3("C7_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "CR_DATALIB", "QRY", 'Liber.Ped'  ,PesqPict('SCR',"CR_DATALIB")	   ,TamSX3("CR_DATALIB")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)	
	
	TRCell():new(oSection1, "CR_USERLIB", "QRY", 'Ult.Aprovador',PesqPict('SCR',"CR_USERLIB"),20,/*lPixel*/,/*{|| code-block de impressao }*/)
 	
	TRCell():new(oSection1, "D1_EMISSAO", "QRY", 'Emissão NF' ,PesqPict('SD1',"D1_EMISSAO")	   ,TamSX3("D1_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_DTDIGIT", "QRY", 'Dt.Inc. NF' ,PesqPict('SD1',"D1_DTDIGIT")	   ,TamSX3("D1_DTDIGIT")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)

	//	Complementos Inseridos no relatório

	TRCell():new(oSection1, "D1_EMISSAO", "QRY", 'Emissão NF' ,PesqPict('SD1',"D1_EMISSAO")	   ,TamSX3("D1_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_DTDIGIT", "QRY", 'Dt.Inc. NF' ,PesqPict('SD1',"D1_DTDIGIT")	   ,TamSX3("D1_DTDIGIT")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)

	TRCell():new(oSection1, "D1_EMISSAO", "QRY", 'Emissão NF' ,PesqPict('SD1',"D1_EMISSAO")	   ,TamSX3("D1_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_DTDIGIT", "QRY", 'Dt.Inc. NF' ,PesqPict('SD1',"D1_DTDIGIT")	   ,TamSX3("D1_DTDIGIT")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)

	TRCell():new(oSection1, "D1_EMISSAO", "QRY", 'Emissão NF' ,PesqPict('SD1',"D1_EMISSAO")	   ,TamSX3("D1_EMISSAO")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1, "D1_DTDIGIT", "QRY", 'Dt.Inc. NF' ,PesqPict('SD1',"D1_DTDIGIT")	   ,TamSX3("D1_DTDIGIT")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)

		
Return oReport




Static Function PrintReport(oReport)

	Local cQry := ""
	Local oSection1 := oReport:Section(1)
	Local _cEnt := Chr(13) + Chr(10)						
			
	cQry := " SELECT D1_FILIAL, D1_DOC, D1_TES , F4_FINALID, F4_ESTOQUE, D1_SERIE, D1_FORNECE,D1_LOJA,D1_PEDIDO,D1_ITEMPC, C7_EMISSAO, C8_EMISSAO, " + _cEnt
 	cQry += "	(SELECT MAX(CR_DATALIB) " + _cEnt
 	cQry += "	FROM "+ RetSQLName("SCR")+" SCR " + _cEnt
 	cQry += "	WHERE SCR.D_E_L_E_T_ = '' " + _cEnt
 	cQry += "	AND CR_FILIAL = D1_FILIAL " + _cEnt
 	cQry += "	AND CR_NUM = C7_NUM) AS CR_DATALIB, " + _cEnt 
 	
 	cQry += "	(SELECT TOP 1(CR_USERLIB) " + _cEnt 
	cQry += "	FROM "+ RetSQLName("SCR")+" SCR " + _cEnt
	cQry += "	WHERE SCR.D_E_L_E_T_ = ''  " + _cEnt
	cQry += "	AND CR_FILIAL = D1_FILIAL  " + _cEnt
	cQry += "	AND CR_NUM = C7_NUM " + _cEnt
	cQry += "	AND CR_USERLIB <> '' " + _cEnt
	cQry += "	ORDER BY CR_NIVEL DESC " + _cEnt
	cQry += "	) AS CR_USERLIB, " + _cEnt
 	
	cQry += " D1_EMISSAO, D1_DTDIGIT, C1_NUM, C1_ITEM, C1_EMISSAO,C1_NOMAPRO, C1_SDAPROV " + _cEnt 
	
	cQry += " FROM "+ RetSQLName("SD1")+" SD1 " + _cEnt
	
	cQry += " INNER JOIN "+ RetSQLName("SF4")+" SF4 ON " + _cEnt
	cQry += " SF4.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND F4_FILIAL = SUBSTRING(D1_FILIAL,1,2) "/* '"+	//Alterado por Dario Jr em 11/10/2016. Texto antigo:// xFilial("SF4") +"' " */ + _cEnt	
	cQry += " AND F4_CODIGO BETWEEN '"+ MV_PAR05 +"' AND '"+ MV_PAR06 +"' " + _cEnt 	
	cQry += " AND F4_CODIGO = D1_TES " + _cEnt
	
	cQry += " LEFT JOIN "+ RetSQLName("SC7")+" SC7 ON " + _cEnt
	cQry += " SC7.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND D1_FILIAL = C7_FILIAL " + _cEnt
	cQry += " AND D1_PEDIDO + D1_ITEMPC = C7_NUM + C7_ITEM " + _cEnt 
	
	cQry += " LEFT JOIN "+ RetSQLName("SC1")+" SC1 ON " + _cEnt
	cQry += " SC1.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND D1_FILIAL = C1_FILIAL "  + _cEnt
	cQry += " AND C7_NUMSC + C7_ITEMSC = C1_NUM + C1_ITEM " + _cEnt 
	
	cQry += " LEFT JOIN "+ RetSQLName("SC8")+" SC8 ON " + _cEnt
	cQry += " SC8.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND C8_FILIAL = D1_FILIAL "  + _cEnt
	cQry += " AND C8_NUMPED + C8_ITEMPED = C7_NUM + C7_ITEM " + _cEnt 
	
	cQry += " WHERE SD1.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND D1_FILIAL BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"' " + _cEnt 
	cQry += " AND D1_DTDIGIT BETWEEN '"+ DtoS(MV_PAR03) +"' AND '"+ DtoS(MV_PAR04) +"' " + _cEnt 
	
	cQry += " ORDER BY D1_FILIAL, D1_DOC, D1_SERIE, D1_PEDIDO,D1_ITEMPC "
	
	MemoWrite("C:\temp\FB602COM.txt", cQry)

	//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
	If Select("QRY") <> 0
		DbSelectArea("QRY")
		QRY->(dbCloseArea())
	EndIf
	
	TCQUERY cQry NEW ALIAS "QRY"	
	
	dbSelectArea("QRY")
	QRY->(dbGoTop())	
	Count to nCount
	oReport:SetMeter(nCount)	
	QRY->(dbGoTop())	

	//Irei percorrer todos os meus registros
	While ! QRY->(Eof())
		
		If oReport:Cancel()
			MsgAlert("Impressão cancelada pelo usuário.")
			Exit
		EndIf
		
		oSection1:Init()
		oReport:IncMeter()
		IncProc("Imprimindo "+ Alltrim(QRY->(D1_DOC + D1_SERIE)))
				
		oSection1:Cell("D1_FILIAL"):SetValue(QRY->D1_FILIAL)
		oSection1:Cell("D1_TES"):SetValue(QRY->D1_TES)
		oSection1:Cell("F4_FINALID"):SetValue(QRY->F4_FINALID)
		oSection1:Cell("F4_ESTOQUE"):SetValue(QRY->F4_ESTOQUE)
		oSection1:Cell("D1_DOC"):SetValue(QRY->D1_DOC)				
		oSection1:Cell("D1_SERIE"):SetValue(QRY->D1_SERIE)
		oSection1:Cell("D1_FORNECE"):SetValue(QRY->D1_FORNECE)
		oSection1:Cell("D1_LOJA"):SetValue(QRY->D1_LOJA)	
		
		oSection1:Cell("C1_NUM"):SetValue(QRY->C1_NUM)
		oSection1:Cell("C1_ITEM"):SetValue(QRY->C1_ITEM)
		oSection1:Cell("C1_EMISSAO"):SetValue(STOD(QRY->C1_EMISSAO))		
		oSection1:Cell("C1_NOMAPRO"):SetValue(QRY->C1_NOMAPRO) // Nome Aprovador SC	
		oSection1:Cell("C1_SDAPROV"):SetValue(STOD(QRY->C1_SDAPROV)) // Data Aprov SC								
				
		oSection1:Cell("C8_EMISSAO"):SetValue(STOD(QRY->C8_EMISSAO))
			
		oSection1:Cell("D1_PEDIDO"):SetValue(QRY->D1_PEDIDO)	
		oSection1:Cell("D1_ITEMPC"):SetValue(QRY->D1_ITEMPC)
		
		oSection1:Cell("CR_USERLIB"):SetValue(Alltrim(UsrRetName(QRY->CR_USERLIB)))
						
		oSection1:Cell("CR_DATALIB"):SetValue(STOD(QRY->CR_DATALIB))	
		oSection1:Cell("C7_EMISSAO"):SetValue(STOD(QRY->C7_EMISSAO))		
		oSection1:Cell("D1_EMISSAO"):SetValue(STOD(QRY->D1_EMISSAO))
		oSection1:Cell("D1_DTDIGIT"):SetValue(STOD(QRY->D1_DTDIGIT))
									
		oSection1:Printline()
			
 		QRY->(dbSkip()) 				 		 		 				
	Enddo
	oSection1:Finish()

Return


// -- Perguntas SX1
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Filial de "         , "" , "",  "mv_ch1", "C", 6                       ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SC2"    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Filial ate "        , "" , "",  "mv_ch2", "C", 6                       ,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SC2"    , ""})				
	AADD (_aRegs, {cPerg, "03"  , "Data Digit. de "    , "" , "",  "mv_ch3", "D", 8                       ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "04"  , "Data Digit. até "   , "" , "",  "mv_ch4", "D", 8                       ,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "05"  , "Tes de "            , "" , "",  "mv_ch5", "C", 3                       ,  0,    0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SF4"    , ""})
	AADD (_aRegs, {cPerg, "06"  , "Tes até "           , "" , "",  "mv_ch6", "C", 3                       ,  0,    0,  "G", ""  , "mv_par06",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SF4"    , ""})		
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Informe a filial inicial.               ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Informe a filial final.                 ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Informe a data de digitacao inicial.    ", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Informe a data de digitacao final.      ", "                                        ", "                                        "}})
	AADD(_aHelp, {"05", {"Informe a TES inicial.                  ", "                                        ", "                                        "}})
	AADD(_aHelp, {"06", {"Informe a TES final.                    ", "                                        ", "                                        "}})	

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