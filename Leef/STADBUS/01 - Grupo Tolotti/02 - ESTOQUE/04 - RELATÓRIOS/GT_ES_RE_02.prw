
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'PROTHEUS.CH'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTESRE02 º Versão 001 ºAutor ³Dario Jr  º Data ³  17/12/21  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Produtos não inventariados que possuem saldo  º±±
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
USER FUNCTION GTESRE02

Private cPerg := PADR("GTESRE02", Len(SX1->X1_GRUPO), " ")
ValidPerg()
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

RETURN
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION ReportDef()

Local oSection1 := NIL

oReport := TReport():New("GTESRE02","Itens não inventariados que possuem saldo no sistema",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao dos Produtos não inventariados que possuem saldo.")
oReport:HideParamPage()
oReport:SetPortrait()
oReport:SetTotalInLine(.F.)
oSection1 := TRSection():New(oReport,"Itens",/*{"SB7","SB1"}*/)
TRCell():new(oSection1, "B7_COD"    , "QRY", 'PRODUTO'          ,PesqPict('SB7',"B7_COD")       ,TamSX3("B7_COD")[1]    ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B1_DESC"	, "QRY", 'DESCRICAO'        ,PesqPict('SB1',"B1_DESC")      ,120                    ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B2_LOCAL"	, "QRY", 'ARMAZEM'          ,PesqPict('SB2',"B2_LOCAL")     ,TamSX3("B2_LOCAL")[1]  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B1_UM"     , "QRY", '1ª_UM'            ,PesqPict('SB1',"B1_UM")        ,TamSX3("B1_UM")[1]     ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B2_QATU"   , "QRY", 'QTD_1ª_UM'        ,"@!"                           ,9                      ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B1_SEGUM"  , "QRY", '2ª_UM'            ,PesqPict('SB1',"B1_SEGUM")     ,TamSX3("B1_SEGUM")[1]  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "B2_QTSEGUM", "QRY", 'QTD_2ª_UM'        ,"@!"                           ,9                      ,/*lPixel*/,/*{|| code-block de impressao }*/)

RETURN oReport
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION PrintReport(oReport)

Local cQry := ""
Local oSection1 := oReport:Section(1)
Local _cEnt := Chr(13) + Chr(10)

cQry := "	SELECT		B2_FILIAL,B2_COD,B1_DESC,B2_LOCAL,B1_UM,B2_QATU,B1_SEGUM,B2_QTSEGUM,B2_VATU1,B2_QFIM,D1_DTDIGIT    "
cQry += "	FROM		"	+	RetSqlName("SB2")
cQry += "	INNER JOIN	"	+	RetSqlName("SB1")
cQry += "	ON			B1_COD				=	B2_COD	"
cQry += "	LEFT JOIN	"	+	RetSqlName("SB7")
cQry += "	ON			B2_FILIAL			=	B7_FILIAL   "
cQry += "	AND			B2_COD				=	B7_COD  "
cQry += "	AND			B2_LOCAL			=	B7_LOCAL    "
cQry += "	AND			B7_DATA		BETWEEN	'"	+	DTOS(MV_PAR01)	+	"' AND '"	+	DTOS(MV_PAR02)	+	"'	"
cQry += "	AND			SB7010.D_E_L_E_T_	=	''
cQry += "	LEFT JOIN	"	+	RetSqlName("SD1")
cQry += "	ON			D1_FILIAL			=	B2_FILIAL   "
cQry += "	AND			D1_COD				=	B2_COD  "
cQry += "	AND			D1_DTDIGIT			>=	B7_DATA "
cQry += "	AND			SD1010.D_E_L_E_T_	=	''  "
cQry += "	WHERE		B2_FILIAL			=	'"	+	cFilAnt	+	"'	"
cQry += "	AND			B2_QATU			    <>	0   "
cQry += "	AND			B2_LOCAL	BETWEEN	'"	+	MV_PAR03	+	"' AND '"	+	MV_PAR04	+	"'	"
cQry += "	AND			B2_COD		NOT LIKE	'MOD%'  "
cQry += "	AND			SB2010.D_E_L_E_T_	=	''	"
cQry += "	AND			B7_DATA				IS	NULL  "
cQry += "	AND			D1_DTDIGIT			IS	NULL  "
cQry += "	ORDER BY	B2_VATU1 DESC  "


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
	oSection1:Cell(	"B7_COD"		):SetValue(	QRY->B2_COD					)
	oSection1:Cell(	"B1_DESC"		):SetValue(	SubsTr(QRY->B1_DESC,1,120)	)
	oSection1:Cell(	"B2_LOCAL"		):SetValue(	QRY->B2_LOCAL				)
	oSection1:Cell(	"B1_UM"			):SetValue(	QRY->B1_UM					)
	oSection1:Cell(	"B2_QATU"		):SetValue(	"____________"				)
	oSection1:Cell(	"B1_SEGUM"		):SetValue(	QRY->B1_SEGUM				)
	oSection1:Cell(	"B2_QTSEGUM"	):SetValue(	"____________"				)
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
