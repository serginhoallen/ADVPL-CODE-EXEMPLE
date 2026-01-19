#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED417    บAutor  ณWillian Wamser Rosa    บ Data ณ  11/06/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrela๓tio que mostra a as OP's com empenho e jแ encerradas.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED417()
	**********************
	Local oReport
	Local cPerg	:= 'VED417'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED417',"Demanda de PA/Componente",,{|oReport| PrintReport(oReport)},"Demanda de PA/Componente")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Demanda de PA/Componente",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"COD_PA"		    ,"QRY","Produto PA"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESC_PA"	    ,"QRY","Desc. PA"	    ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TIPO_PA"	    ,"QRY","Tipo PA"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"SALDO_PA"	    ,"QRY","Saldo PA"	   	,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MEDIA_PA"	    ,"QRY","M้dia PA"	   	,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_COMP"	    ,"QRY","Produto Comp."  ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_COMP"	    ,"QRY","Desc. Comp."    ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TIPO_COMP"	    ,"QRY","Tipo Comp."     ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_COMP"	    ,"QRY","Saldo Comp."    ,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MEDIA_COMP"	    ,"QRY","M้dia Comp."    ,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    	    
    //Totalizadores
    //TRFunction():New(oSection1:Cell("D4_QTDEORI"),"D4_QTDEORI","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    //TRFunction():New(oSection1:Cell("D4_QUANT"),"D4_QUANT","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT "
    cQuery+="   COD_PAI COD_PA, "
    cQuery+=" 	DESC_PAI DESC_PA, "
    cQuery+=" 	B1COMP.B1_TIPO TIPO_PA, "
    cQuery+=" 	SB2PAI.B2_QATU SALDO_PA, "
    cQuery+=" 	SB3PAI.B3_MEDIA MEDIA_PA, "
    cQuery+=" 	COD_COMP, "
    cQuery+=" 	DESC_COMP, "
    cQuery+=" 	B1COMP.B1_TIPO TIPO_COMP, "
    cQuery+=" 	SB2COMP.B2_QATU SALDO_COMP, "
    cQuery+=" 	SB3COMP.B3_MEDIA MEDIA_COMP "
    cQuery+=" FROM V_BI_PI2 "
    cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" B1PAI ON B1PAI.B1_COD = COD_PAI "
    cQuery+=" 	AND B1PAI.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	AND B1PAI.D_E_L_E_T_<>'*' "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SB2")+" SB2PAI ON SB2PAI.B2_COD = B1PAI.B1_COD "
    cQuery+=" 	AND SB2PAI.B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+=" 	AND SB2PAI.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND B1PAI.B1_LOCPAD = SB2PAI.B2_LOCAL "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SB3")+" SB3PAI ON SB3PAI.B3_COD = B1PAI.B1_COD "
    cQuery+=" 	AND SB3PAI.B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+=" 	AND SB3PAI.D_E_L_E_T_<>'*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" B1COMP ON B1COMP.B1_COD = COD_COMP "
    cQuery+=" 	AND B1COMP.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	AND B1COMP.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND B1COMP.B1_TIPO IN ('PA', 'PI', 'PS') "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SB2")+" SB2COMP ON SB2COMP.B2_COD = B1COMP.B1_COD "
    cQuery+=" 	AND SB2COMP.B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+=" 	AND SB2COMP.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND B1COMP.B1_LOCPAD = SB2COMP.B2_LOCAL "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SB3")+" SB3COMP ON SB3COMP.B3_COD = B1COMP.B1_COD "
    cQuery+=" 	AND SB3COMP.B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+=" 	AND SB3COMP.D_E_L_E_T_<>'*' "
    cQuery+=" WHERE COD_COMP NOT LIKE 'MOD%' "
    cQuery+=" 	AND COD_PAI BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "//PARAMETRO PA
    cQuery+=" 	AND COD_COMP BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "//PARAMETRO COMPONENTE
    cQuery+=" 	AND B1PAI.B1_GRUPO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "//PARAMETRO GRUPO PA
    cQuery+=" 	AND B1COMP.B1_GRUPO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "//PARAMETRO GRUPO COMP
    cQuery+=" ORDER BY COD_PA,COD_COMP "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("COD_PA"):SetBlock({|| QRY->COD_PA })
    oSection1:CELL("DESC_PA"):SetBlock({||QRY->DESC_PA})
    oSection1:CELL("TIPO_PA"):SetBlock({||QRY->TIPO_PA})
    oSection1:CELL("SALDO_PA"):SetBlock({|| QRY->SALDO_PA})
    oSection1:CELL("MEDIA_PA"):SetBlock({|| QRY->MEDIA_PA})
    oSection1:CELL("COD_COMP"):SetBlock({|| QRY->COD_COMP})
    oSection1:CELL("DESC_COMP"):SetBlock({|| QRY->DESC_COMP})
    oSection1:CELL("TIPO_COMP"):SetBlock({|| QRY->TIPO_COMP})
    oSection1:CELL("SALDO_COMP"):SetBlock({|| QRY->SALDO_COMP})
    oSection1:CELL("MEDIA_COMP"):SetBlock({|| QRY->MEDIA_COMP})
    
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

	U_XPutSx1(cPerg,"01","Produto PA Inicial"	 	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto PA Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Pa Final"  		,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto PA Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Produto Comp. Inicial"	,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto Comp. Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Produto Comp. Inicial"  	,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto Comp. Final"},{""},{""})
    
    U_XPutSx1(cPerg,"05","Grupo PA Inicial"	 	 	,"","","mv_ch5","C",4,0,1,"G","","SBM","","","mv_par05","","","","","","","","","","","","","","","","",{"Grupo PA Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Grupo Pa Final"  		    ,"","","mv_ch6","C",4,0,1,"G","","SBM","","","mv_par06","","","","","","","","","","","","","","","","",{"Grupo PA Final"},{""},{""})
	U_XPutSx1(cPerg,"07","Grupo Comp. Inicial"	 	,"","","mv_ch7","C",4,0,1,"G","","SBM","","","mv_par07","","","","","","","","","","","","","","","","",{"Grupo Comp. Inicial"},{""},{""})
	U_XPutSx1(cPerg,"08","Grupo Comp. Inicial"  	,"","","mv_ch8","C",4,0,1,"G","","SBM","","","mv_par08","","","","","","","","","","","","","","","","",{"Grupo Comp. Final"},{""},{""})
Return
