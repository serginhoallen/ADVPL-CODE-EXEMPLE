#INCLUDE 'TOPCONN.CH'
#INCLUDE 'PROTHEUS.CH'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTESRE01 º Versão 001 ºAutor ³Dario Jr  º Data ³  04/12/21  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Registros duplicados no Inventario            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºObs:      ³ 													 		  º±±
±±º          ³ 				                      						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³   /  /  ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION GTESRE01

Private cPerg := PADR("GTESRE01", Len(SX1->X1_GRUPO), " ")
ValidPerg()
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

RETURN
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION ReportDef()

Local oSection1 := NIL

oReport := TReport():New("GTESRE01","Itens duplicados no Inventario",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao dos itens que tiveram lançamento duplicado no inventário.")
oReport:HideParamPage()
oReport:SetPortrait()
//oReport:SetLandscape()     	
oReport:SetTotalInLine(.F.)
oSection1 := TRSection():New(oReport,"Itens",/*{"SB7","SB1"}*/)
//oSection1:SetTotalInLine(.F.)
//oSection1:SetLineStyle()
//oSection1:SetPageBreak(.T.)
TRCell():new(oSection1, "B7_COD"    , "QRY", 'PRODUTO'      ,PesqPict('SB7',"B7_COD")       ,TamSX3("B7_COD")[1]    ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B1_DESC"	, "QRY", 'DESCRICAO'    ,PesqPict('SB1',"B1_DESC")      ,TamSX3("B1_DESC")[1]   ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B7_DOC"    , "QRY", 'DOCUMENTO'    ,PesqPict('SB7',"B7_DOC")       ,TamSX3("B7_DOC")[1]    ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B7_DATA"   , "QRY", 'DATA'         ,PesqPict('SB7',"B7_DATA")      ,TamSX3("B7_DATA")[1]   ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B7_QUANT"	, "QRY", 'QTD.INV.'     ,PesqPict('SB7',"B7_QUANT")     ,TamSX3("B7_QUANT")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)			

RETURN oReport
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION PrintReport(oReport)

Local cQry := ""
Local oSection1 := oReport:Section(1)
Local _cEnt := Chr(13) + Chr(10)

cQry := "	SELECT		B7_COD,B1_DESC,B7_DOC,B7_DATA,B7_QUANT	"
cQry += "	FROM		"	+	RetSqlName("SB7")
cQry += "	INNER JOIN	"	+	RetSqlName("SB1")
cQry += "	ON			B1_COD				=	B7_COD	"
cQry += "	WHERE		B7_FILIAL			=	'"	+	cFilAnt	+	"'	"
cQry += "	AND			B7_DATA		BETWEEN	'"	+	DTOS(MV_PAR01)	+	"' AND '"	+	DTOS(MV_PAR02)	+	"'	"
cQry += "	AND			B7_LOCAL	BETWEEN	'"	+	MV_PAR03	+	"' AND '"	+	MV_PAR04	+	"'	"
cQry += "	AND			B7_STATUS			=	'1'	"
cQry += "	AND			SB7010.D_E_L_E_T_	=	''	"
cQry += "	AND			B7_COD					IN	(	SELECT		DISTINCT B7_COD	"
cQry += "												FROM		"	+	RetSqlName("SB7")	"
cQry += "												WHERE		B7_FILIAL			=	'"	+	cFilAnt	+	"'	"
cQry += "												AND			B7_DATA		BETWEEN	'"	+	DTOS(MV_PAR01)	+	"' AND '"	+	DTOS(MV_PAR02)	+	"'	"
cQry += "												AND			B7_LOCAL	BETWEEN	'"	+	MV_PAR03	+	"' AND '"	+	MV_PAR04	+	"'	"
cQry += "												AND			B7_STATUS		=	'1'	"
cQry += "												AND			D_E_L_E_T_		=	''	"
cQry += "												GROUP BY	B7_COD	"
cQry += "												HAVING		COUNT(B7_COD)	>	1	)"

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

While ! QRY->(Eof())
	If oReport:Cancel()
		MsgAlert("Impressão cancelada pelo usuário.")
		Exit
	EndIf
	oSection1:Init()
	oReport:IncMeter()
	IncProc("")
	oSection1:Cell(	"B7_COD"	):SetValue(	QRY->B7_COD					)
	oSection1:Cell(	"B1_DESC"	):SetValue(	SubStr(QRY->B1_DESC,1,40)	)
	oSection1:Cell(	"B7_DOC"	):SetValue(	QRY->B7_DOC					)
	oSection1:Cell(	"B7_DATA"	):SetValue(	QRY->B7_DATA				)
	oSection1:Cell(	"B7_QUANT"	):SetValue(	QRY->B7_QUANT				)
	oSection1:Printline()
	QRY->(dbSkip()) 				 		 		 				
Enddo
oSection1:Finish()

RETURN
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
// -- Perguntas SX1
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Da Data Invent."    , "" , "",  "mv_ch1", "D", 8                       ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Até a Data Invent." , "" , "",  "mv_ch2", "D", 8                       ,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "03"  , "Do Armazem "        , "" , "",  "mv_ch3", "C", 2                       ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","NNR"    , ""})
	AADD (_aRegs, {cPerg, "04"  , "Até o Armnazem "    , "" , "",  "mv_ch4", "C", 2                       ,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","NNR"    , ""})		
	
	_aHelp = {}
	AADD(_aHelp, {"03", {"Informe a data do Inventário inicial.   ", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Informe a data do Inventário final.     ", "                                        ", "                                        "}})
	AADD(_aHelp, {"05", {"Informe o Armazém inicial.              ", "                                        ", "                                        "}})
	AADD(_aHelp, {"06", {"Informe o Armazém final.                ", "                                        ", "                                        "}})	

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
/////////////////////////////////////////////////////////////////////////////////////
