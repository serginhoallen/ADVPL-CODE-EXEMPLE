#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED422    บAutor  ณWillian Wamser Rosa    บ Data ณ  01/07/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de concentra็ใo em partes por milhใo (PPM)        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED422()
	**********************
	Local oReport
	Local cPerg	:= 'VED422'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED422',"PPM Acumulado",,{|oReport| PrintReport(oReport)},"PPM Acumulado")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"PPM Acumulado",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()
	
    TRCell():New(oSection1,"ANO"	            ,"QRY","Ano"              ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MES"	            ,"QRY","M๊s"              ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD"	            ,"QRY","Quantidade"       ,"@E 999,999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_PERDA"	        ,"QRY","Qtde. Perda"      ,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VALOR_PERDA_TOTAL"	,"QRY","Vlr. Tot. Perda"  ,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"STD_PROD"	        ,"QRY","Standard"         ,"@E 999,999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    	    
    //Totalizadores
    TRFunction():New(oSection1:Cell("QTD"),"QTD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("QTD_PERDA"),"QTD_PERDA","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VALOR_PERDA_TOTAL"),"VALOR_PERDA_TOTAL","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("STD_PROD"),"STD_PROD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT YEAR(D3_EMISSAO) ANO, "
    cQuery+="        MONTH(D3_EMISSAO) MES, "
    cQuery+="      ROUND(SUM(D3_QUANT),2) QTD , "
    cQuery+="        ISNULL( (SELECT ROUND(SUM(QTD_PERDA),2) FROM V_BI_PPM_OPERACAO WHERE MONTH(D3_EMISSAO)=MONTH(REPLACE(DATA_PROD,'-','')) AND  YEAR(D3_EMISSAO)=YEAR(DATA_PROD)),0) QTD_PERDA, "
    cQuery+="        ISNULL( (SELECT ROUND(SUM(VALOR_PERDA_TOTAL),2) FROM V_BI_PPM_OPERACAO WHERE MONTH(D3_EMISSAO)=MONTH(REPLACE(DATA_PROD,'-','')) AND  YEAR(D3_EMISSAO)=YEAR(DATA_PROD)),0) VALOR_PERDA_TOTAL, "
    cQuery+="        ROUND (SUM(STD),2) STD_PROD "
    cQuery+="          FROM ( "
    cQuery+=" SELECT "
    cQuery+="        D3_OP, "
    cQuery+="           D3_COD, "
    cQuery+="                ISNULL( (SELECT ROUND(SUM(VALOR_PERDA_TOTAL),2) FROM V_BI_PPM_OPERACAO WHERE MONTH(D3_EMISSAO)=MONTH(REPLACE(DATA_PROD,'-','')) AND  YEAR(D3_EMISSAO)=YEAR(DATA_PROD)),0) "
    cQuery+="                D3_TIPO, "
    cQuery+="           D3_UM, "
    cQuery+="           CASE WHEN D3_UM ='ML' THEN D3_QUANT*1000 ELSE D3_QUANT END AS D3_QUANT, "
    cQuery+="           D3_GRUPO, "
    cQuery+="           D3_EMISSAO, "
    cQuery+="           D3_QUANT* ISNULL ((SELECT DA1_PRCVEN FROM DA1010 WHERE D_E_L_E_T_ <> '*' AND DA1_FILIAL ='"+xFilial("DA1")+"' AND DA1_CODTAB = 'STD' AND DA1_CODPRO = D3_COD),0) STD "
    cQuery+=" FROM SD3010 D3  "
    cQuery+=" WHERE D3.D_E_L_E_T_ <> '*'  "
    cQuery+=" AND D3.D3_FILIAL ='"+xFilial("SD3")+"' "
    cQuery+=" AND D3_TM ='010' "
    cQuery+=" AND D3_TIPO IN ('PI') "
    cQuery+=" AND D3_ESTORNO = ' ' "
    cQuery+=" UNION ALL  "
    cQuery+=" SELECT  "
    cQuery+="        D3_OP, "
    cQuery+="           D3_COD, "
    cQuery+="                D3_TIPO, "
    cQuery+="           D3_UM, "
    cQuery+="           CASE WHEN D3_UM ='ML' THEN D3_QUANT*1000 ELSE D3_QUANT END AS D3_QUANT, "
    cQuery+="           D3_GRUPO, "
    cQuery+="           D3_EMISSAO, "
    cQuery+="                 D3_QUANT* ISNULL ((SELECT DA1_PRCVEN FROM DA1010 WHERE D_E_L_E_T_ <> '*' AND DA1_FILIAL ='"+xFilial("DA1")+"' AND DA1_CODTAB = 'STD' AND DA1_CODPRO = D3_COD),0) STD "
    cQuery+=" FROM SD3010 D3  "
    cQuery+=" WHERE D3.D_E_L_E_T_ <> '*'  "
    cQuery+=" AND D3.D3_FILIAL ='"+xFilial("SD3")+"' "
    cQuery+=" AND D3_TM ='010' "
    cQuery+=" AND D3_TIPO IN ('PI','PA') "
    cQuery+=" AND D3_ESTORNO = ' ' "
    cQuery+=" AND D3_GRUPO BETWEEN 'I001' AND 'I999' "
    cQuery+=" )AS TAB  "
    cQuery+=" WHERE  "
    cQuery+="   D3_EMISSAO BETWEEN '"+DtoS(mv_par01)+"' AND '"+DtoS(mv_par02)+"' "
    cQuery+="   AND D3_COD  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+=" AND D3_GRUPO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+="   GROUP BY YEAR(D3_EMISSAO) , "
    cQuery+="        MONTH(D3_EMISSAO)  "
    cQuery+="           ORDER BY YEAR(D3_EMISSAO),MONTH(D3_EMISSAO)   "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

    //cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("ANO"):SetBlock({||cValToChar(QRY->ANO) })
    oSection1:CELL("MES"):SetBlock({||cValToChar(QRY->MES)})
    oSection1:CELL("QTD"):SetBlock({||QRY->QTD})
    oSection1:CELL("QTD_PERDA"):SetBlock({|| (QRY->QTD_PERDA)})
    oSection1:CELL("VALOR_PERDA_TOTAL"):SetBlock({|| QRY->VALOR_PERDA_TOTAL})
    oSection1:CELL("STD_PROD"):SetBlock({|| QRY->STD_PROD})
    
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
    
    U_XPutSx1(cPerg,"01","Data Inicial"	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final"  		,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
    
	U_XPutSx1(cPerg,"03","Produto Inicial"	,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Produto Final"  	,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
    
    U_XPutSx1(cPerg,"05","Grupo Inicial"	,"","","mv_ch5","C",4,0,1,"G","","SBM","","","mv_par05","","","","","","","","","","","","","","","","",{"Grupo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Grupo Final"  	,"","","mv_ch6","C",4,0,1,"G","","SBM","","","mv_par06","","","","","","","","","","","","","","","","",{"Grupo Final"},{""},{""})
    
Return
