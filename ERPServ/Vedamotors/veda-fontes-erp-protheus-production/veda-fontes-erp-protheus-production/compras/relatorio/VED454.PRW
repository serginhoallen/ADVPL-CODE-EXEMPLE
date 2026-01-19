#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED454    บAutor  ณWillian Wamser Rosa    บ Data ณ  02/12/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelat๓rio de EAN14 PI-ME.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED454()
	**********************
	Local oReport
	Local cPerg	:= 'VED454'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED454',"Rel. EAN14 PI-ME",,{|oReport| PrintReport(oReport)},"Rel. EAN14 PI-ME")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Rel. EAN14 PI-ME",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()
    
    TRCell():New(oSection1,"B1_COD"	   ,"QRY","Produto"        ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"   ,"QRY","Desc. Produto"  ,/*"@E 999,999.99"*/,90,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_TIPO"   ,"QRY","Tipo"           ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD"	   ,"QRY","Qtde."          ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"EAN"	   ,"QRY","Ean"            ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SITUACAO"  ,"QRY","Situa็ใo"       ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"EAN14"	   ,"QRY","EAN14"          ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	    
    //Totalizadores
    //TRFunction():New(oSection1:Cell("QTD"),"QTD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
  
    cQuery+=" SELECT "
    cQuery+="   B1_COD, "
	cQuery+="   B1_DESC, "
	cQuery+="   B1_TIPO, "
	cQuery+="   QTD, "
	cQuery+="   EAN, "
	cQuery+="   SITUACAO, "
	cQuery+="   EAN14 "
    cQuery+=" FROM ( "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN141 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN141 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN142B = '2' THEN 'LIBERADO' "
    cQuery+="                 ELSE 'BLOQUEADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN141' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN141B <> '1' "
    cQuery+="             AND B5_EAN141 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN142 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN142 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN142B = '2' THEN 'LIBERADO' "
    cQuery+="                 ELSE 'BLOQUEADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN142' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN142B <> '1' "
    cQuery+="             AND B5_EAN142 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN143 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN143 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN143B = '2' THEN 'BLOQUEADO' "
    cQuery+="                 ELSE 'LIBERADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN143' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN143B <> '1' "
    cQuery+="             AND B5_EAN143 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN144 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN144 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN144B = '2' THEN 'BLOQUEADO' "
    cQuery+="                 ELSE 'LIBERADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN144' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN144B <> '1' "
    cQuery+="             AND B5_EAN144 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN145 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN145 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN145B = '2' THEN 'BLOQUEADO' "
    cQuery+="                 ELSE 'LIBERADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN145' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN145B <> '1' "
    cQuery+="             AND B5_EAN145 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN146 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN146 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN146B = '1' THEN 'LIBERADO' "
    cQuery+="                 ELSE 'BLOQUEADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN146' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN146B <> '1' "
    cQuery+="             AND B5_EAN146 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN147 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN147 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN147B = '2' THEN 'BLOQUEADO' "
    cQuery+="                 ELSE 'LIBERADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN147' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN147B <> '1' "
    cQuery+="             AND B5_EAN147 > 0 "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT B1.B1_COD, "
    cQuery+="             B1.B1_DESC, "
    cQuery+="             B1_TIPO, "
    cQuery+="             B5.B5_EAN148 QTD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5.B5_EAN148 <> ' ' THEN (RTRIM(B1.B1_YCODEAN) + '1') "
    cQuery+="                 ELSE ' ' "
    cQuery+="             END AS EAN, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B5_EAN148B = '2' THEN 'BLOQUEADO' "
    cQuery+="                 ELSE 'LIBERADO' "
    cQuery+="             END AS SITUACAO, "
    cQuery+="             EAN14 = 'EAN148' "
    cQuery+="         FROM "+RetSqlName("SB1")+" AS B1 "
    cQuery+="             INNER JOIN "+RetSqlName("SB5")+" AS B5 ON B1.B1_COD = B5.B5_COD "
    cQuery+="             AND B1.B1_FILIAL = B5.B5_FILIAL "
    cQuery+="         WHERE (B1.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B5.D_E_L_E_T_ <> '*') "
    cQuery+="             AND (B1.B1_FILIAL = '"+xFilial("SB1")+"') "
    cQuery+="             AND (B5.B5_FILIAL = '"+xFilial("SB5")+"') "
    cQuery+="             AND (B1.B1_TIPO IN ('PI', 'ME')) "
    cQuery+="             AND B5_EAN148B <> '1' "
    cQuery+="             AND B5_EAN148 > 0 "
    cQuery+="     ) AS TAB "
    cQuery+=" WHERE B1_COD BETWEEN '"+AllTrim(mv_par01)+"' AND '"+AllTrim(mv_par02)+"' "
    cQuery+=" ORDER BY B1_COD "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
    
    oSection1:CELL("B1_COD"):SetBlock({||QRY->B1_COD})
	oSection1:CELL("B1_DESC"):SetBlock({||QRY->B1_DESC})
    oSection1:CELL("B1_TIPO"):SetBlock({||QRY->B1_TIPO})
    oSection1:CELL("QTD"):SetBlock({||QRY->QTD})
	oSection1:CELL("EAN"):SetBlock({||QRY->EAN})
    oSection1:CELL("SITUACAO"):SetBlock({||QRY->SITUACAO})
    oSection1:CELL("EAN14"):SetBlock({||QRY->EAN14})
		       	
	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

	While QRY->(!Eof())
		//coloca os registros na tela

		If oReport:Cancel()
			Exit
		ENDIF
		oSection1:PrintLine()

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************
        
    U_XPutSx1(cPerg,"01","Produto Inicial"	                ,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Produto Final"	                ,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

Return
