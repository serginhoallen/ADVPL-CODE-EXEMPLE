#INCLUDE 'TOPCONN.CH'
#INCLUDE 'PROTHEUS.CH'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTCMRE01 º Versão 001 ºAutor ³Dario Jr  º Data ³  17/12/21  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Documentos Fiscais não Lançados               º±±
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
USER FUNCTION GTCMRE01

Private cPerg := PADR("GTCMRE01", Len(SX1->X1_GRUPO), " ")
ValidPerg()
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

RETURN
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION ReportDef()

Local oSection1 := NIL

oReport := TReport():New("GTCMRE01","Documentos Fiscais não Lançados",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao dos Documentos Fiscais que constam no Painel XML e não constam nos Documentos de Entrada.")
oReport:HideParamPage()
//oReport:SetPortrait()
oReport:SetLandscape()     	
oReport:SetTotalInLine(.T.)
oSection1 := TRSection():New(oReport,"Docs",/*{"SB7","SB1"}*/)
oSection1:SetTotalInLine(.F.)
//oSection1:SetLineStyle()
//oSection1:SetPageBreak(.T.)
TRCell():new(oSection1, "ZA1_FILIAL"    , "QRY", 'FILIAL'           ,PesqPict('ZA1',"ZA1_FILIAL")   ,TamSX3("ZA1_FILIAL")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_DOC"       , "QRY", 'DOCUMENTO'        ,PesqPict('ZA1',"ZA1_DOC")      ,TamSX3("ZA1_DOC")[1]   ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_SERIE"     , "QRY", 'SERIE'            ,PesqPict('ZA1',"ZA1_SERIE")    ,TamSX3("ZA1_SERIE")[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "A2_NOME"       , "QRY", 'NOME'             ,PesqPict('SA2',"A2_NOME")      ,TamSX3("A2_NOME")[1]   ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_CLIFOR"    , "QRY", 'FORNECEDOR'       ,PesqPict('ZA1',"ZA1_CLIFOR")   ,TamSX3("ZA1_CLIFOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_LOJA"      , "QRY", 'LOJA'             ,PesqPict('ZA1',"ZA1_LOJA")     ,TamSX3("ZA1_LOJA")[1]  ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_DTEMIS"    , "QRY", 'EMISSAO'          ,PesqPict('ZA1',"ZA1_DTEMIS")   ,TamSX3("ZA1_DTEMIS")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_VALNF"     , "QRY", 'VALOR TOTAL'      ,PesqPict('ZA1',"ZA1_VALNF")    ,TamSX3("ZA1_VALNF")[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, "ZA1_CHVNFE"    , "QRY", 'CHV_NFE'          ,PesqPict('ZA1',"ZA1_CHVNFE")   ,TamSX3("ZA1_CHVNFE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():new(oSection1, "ZA1_FILE"      , "QRY", 'LOCAL DO ARQUIVO' ,PesqPict('ZA1',"ZA1_FILE")     ,TamSX3("ZA1_FILE")[1]  ,/*lPixel*/,/*{|| code-block de impressao }*/)

RETURN oReport
/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION PrintReport(oReport)

Local cQry := ""
Local oSection1 := oReport:Section(1)
Local _cEnt := Chr(13) + Chr(10)

cQry := "	SELECT		ZA1_FILIAL,ZA1_DOC,ZA1_SERIE,A2_NOME,ZA1_CLIFOR,ZA1_LOJA,ZA1_DTEMIS,ZA1_VALNF,ZA1_CHVNFE,ZA1_FILE    "
cQry += "	FROM		"	+	RetSqlName("ZA1")
cQry += "	LEFT JOIN	"	+	RetSqlName("SF1")
cQry += "	ON			F1_FILIAL			=	ZA1_FILIAL	"
cQry += "	AND			F1_DOC				=	ZA1_DOC "
cQry += "	AND			F1_SERIE			=	ZA1_SERIE   "
cQry += "	AND			SF1010.D_E_L_E_T_	=	''  "
cQry += "	LEFT JOIN	"	+	RetSqlName("SA2")
cQry += "	ON			A2_COD				=	ZA1_CLIFOR  "
cQry += "	AND			A2_LOJA				=	ZA1_LOJA    "
cQry += "	WHERE		ZA1_FILIAL	NOT LIKE	'%ZZ%'  "
cQry += "	AND			ZA1_FILIAL			LIKE	'"  +   SubStr(cFilAnt,1,4) +   "%'   "
cQry += "	AND			ZA1_DTEMIS  	    >=  	'"	+	DTOS(MV_PAR01)	+	"'	"
cQry += "	AND			ZA1_STATUS			<>	'999'  "
cQry += "	AND			ZA1_DOC				<>	''	"
cQry += "	AND			F1_DOC				IS	 NULL  "
IF  SubStr(cFilAnt,1,4) =   "0201"
    cQry += "	AND			ZA1_CLIFOR		<>	'93966828'  "
EndIf
cQry += "	AND			ZA1010.D_E_L_E_T_	=	''  "
cQry += "	ORDER BY	ZA1_FILIAL,ZA1_SERIE,ZA1_DOC  "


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
	oSection1:Cell( "ZA1_FILIAL"    ):SetValue(         QRY->ZA1_FILIAL   )
	oSection1:Cell( "ZA1_DOC"       ):SetValue(         QRY->ZA1_DOC      )
	oSection1:Cell( "ZA1_SERIE"     ):SetValue(         QRY->ZA1_SERIE    )
	oSection1:Cell( "A2_NOME"       ):SetValue(  ALLTRIM(QRY->A2_NOME)    )
	oSection1:Cell( "ZA1_CLIFOR"    ):SetValue(         QRY->ZA1_CLIFOR   )
	oSection1:Cell( "ZA1_LOJA"      ):SetValue(         QRY->ZA1_LOJA     )
	oSection1:Cell( "ZA1_DTEMIS"    ):SetValue(         DTOC(STOD(QRY->ZA1_DTEMIS))   )
	oSection1:Cell( "ZA1_VALNF"     ):SetValue(         QRY->ZA1_VALNF    )
	oSection1:Cell( "ZA1_CHVNFE"    ):SetValue(  ALLTRIM(QRY->ZA1_CHVNFE) )
	//oSection1:Cell( "ZA1_FILE"      ):SetValue(  ALLTRIM(QRY->ZA1_FILE)   )
    oSection1:Printline()
	QRY->(dbSkip()) 				 		 		 				
Enddo
oSection1:PrintTotal(.T.)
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
	AADD (_aRegs, {cPerg, "01"  , "A Partir da Data"   , "" , "",  "mv_ch1", "D", 8                       ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	
	_aHelp = {}
	AADD(_aHelp, {"03", {"Data de Emissão inicial   "           , "                                        ", "                                        "}})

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






