#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} STLJRE01
Movimento de Passagens 
@author Stadtbus
@since 22/03/2017
@version 1.0
@table SX1,SZ7,SD1,SF4,SCR,SC7,SC8,SC1
/*/User Function STLJRE01()

Private cPerg := PADR("STLJRE01", Len(SX1->X1_GRUPO), " ")

ValidPerg()

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return



Static Function ReportDef()

	Local oSection1 := NIL
	
	oReport := TReport():New("STLJRE01","Movimentos de Passagens",cPerg,{|oReport| PrintReport(oReport)},"Relatório do movimento de passagens do transporte intermunicipal")
		
	oReport:HideParamPage()
	//oReport:SetPortrait()
	oReport:SetLandscape()     	
	oReport:SetTotalInLine(.F.)
	
	oSection1 := TRSection():New(oReport,"Itens",/*{"SBG","SB1"}*/)
	oSection1:SetTotalInLine(.F.)	
	
	//oSection1:SetLineStyle()
	
	//oSection1:SetPageBreak(.T.)
	
	TRCell():new(oSection1,"Z7_DATA"	,"QRY",'Data'		,PesqPict('SZ7',"Z7_DATA"   ),TamSX3("Z7_DATA"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_SERIE"	,"QRY",'Serie'		,PesqPict('SZ7',"Z7_SERIE"  ),TamSX3("Z7_SERIE"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_INI"		,"QRY",'N.Inicial'	,PesqPict('SZ7',"Z7_INI"    ),TamSX3("Z7_FIM"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_FIN"		,"QRY",'N.Final'	,PesqPict('SZ7',"Z7_FIN"    ),TamSX3("Z7_FIN"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)			
	TRCell():new(oSection1,"Z7_CARRO"	,"QRY",'Carro'		,PesqPict('SZ7',"Z7_CARRO"  ),TamSX3("Z7_CARRO"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_QUANT"	,"QRY",'Quant.'		,PesqPict('SZ7',"Z7_QUANT"  ),TamSX3("Z7_QUANT"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_LINHA"	,"QRY",'Linha'		,PesqPict('SZ7',"Z7_LINHA"  ),TamSX3("Z7_LINHA"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_SENTIDO"	,"QRY",'Sent'		,PesqPict('SZ7',"Z7_SENTIDO"),TamSX3("Z7_SENTIDO"	)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_HORA"	,"QRY",'Hora'		,PesqPict('SZ7',"Z7_HORA"	),TamSX3("Z7_HORA"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_SIT"		,"QRY",'Sit'		,PesqPict('SZ7',"Z7_SIT"	),TamSX3("Z7_SIT"		)[1],/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_TPMOV"	,"QRY",'Emis.Cot.'	,PesqPict('SZ7',"Z7_TPMOV"	),TamSX3("Z7_TPMOV"		)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_TARIFA"	,"QRY",'Tarifa'		,PesqPict('SZ7',"Z7_TARIFA"	),TamSX3("Z7_TARIFA"	)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_SEGURO"	,"QRY",'Seguro'		,PesqPict('SZ7',"Z7_SEGURO"	),TamSX3("Z7_SEGURO"	)[1]+4,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_PEDAGIO"	,"QRY",'Pedagio'	,PesqPict('SZ7',"Z7_PEDAGIO"),TamSX3("Z7_PEDAGIO"	)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_TAXA"	,"QRY",'Taxa'		,PesqPict('SZ7',"Z7_TAXA"	),TamSX3("Z7_TAXA"		)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_TOTAL"	,"QRY",'Vale Transp',PesqPict('SZ7',"Z7_TOTAL"	),TamSX3("Z7_TOTAL"		)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)	
	TRCell():new(oSection1,"Z7_TOTAL"	,"QRY",'Susepe'		,PesqPict('SZ7',"Z7_TOTAL"	),TamSX3("Z7_TOTAL"		)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_TOTAL"	,"QRY",'Daer'		,PesqPict('SZ7',"Z7_TOTAL"	),TamSX3("Z7_TOTAL"		)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_NDOCPG"	,"QRY",'Documento'	,PesqPict('SZ7',"Z7_NDOCPG"	),TamSX3("Z7_NDOCPG"	)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():new(oSection1,"Z7_DESC"	,"QRY",'Desconto'	,PesqPict('SZ7',"Z7_DESC"	),TamSX3("Z7_DESC"		)[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
	
Return oReport




Static Function PrintReport(oReport)

	Local cQry := ""
	Local oSection1 := oReport:Section(1)
	Local _cEnt := Chr(13) + Chr(10)						
	
	//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
	If Select("QRY") > 0
		DbSelectArea('QRY')
		DBCloseArea()
	EndIf
	
	cQry := " SELECT D1_FILIAL, D1_DOC, D1_TES , F4_FINALID, D1_SERIE, D1_FORNECE,D1_LOJA,D1_PEDIDO,D1_ITEMPC, C7_EMISSAO, C8_EMISSAO, " + _cEnt
 	cQry += "	(SELECT MAX(CR_DATALIB) " + _cEnt
 	cQry += "	FROM "+ RetSQLName("SCR")+" SCR " + _cEnt
 	cQry += "	WHERE SCR.D_E_L_E_T_ = '' " + _cEnt
 	cQry += "	AND CR_FILIAL = D1_FILIAL " + _cEnt
 	cQry += "	AND CR_NUM = C7_NUM) AS CR_DATALIB, " + _cEnt 
	cQry += " D1_EMISSAO, D1_DTDIGIT, C1_NUM, C1_ITEM, C1_EMISSAO " + _cEnt 
	
	cQry += " FROM "+ RetSQLName("SD1")+" SD1 " + _cEnt
	
	cQry += " INNER JOIN "+ RetSQLName("SF4")+" SF4 ON " + _cEnt
	cQry += " SF4.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND F4_FILIAL = '"+ xFilial("SF4") +"' " + _cEnt	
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
		oSection1:Cell("D1_DOC"):SetValue(QRY->D1_DOC)				
		oSection1:Cell("D1_SERIE"):SetValue(QRY->D1_SERIE)
		oSection1:Cell("D1_FORNECE"):SetValue(QRY->D1_FORNECE)
		oSection1:Cell("D1_LOJA"):SetValue(QRY->D1_LOJA)	
		
		oSection1:Cell("C1_NUM"):SetValue(QRY->C1_NUM)
		oSection1:Cell("C1_ITEM"):SetValue(QRY->C1_ITEM)
		oSection1:Cell("C1_EMISSAO"):SetValue(STOD(QRY->C1_EMISSAO))
				
		oSection1:Cell("C8_EMISSAO"):SetValue(STOD(QRY->C8_EMISSAO))
			
		oSection1:Cell("D1_PEDIDO"):SetValue(QRY->D1_PEDIDO)	
		oSection1:Cell("D1_ITEMPC"):SetValue(QRY->D1_ITEMPC)		
		oSection1:Cell("C7_EMISSAO"):SetValue(STOD(QRY->C7_EMISSAO))
		oSection1:Cell("CR_DATALIB"):SetValue(STOD(QRY->CR_DATALIB))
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