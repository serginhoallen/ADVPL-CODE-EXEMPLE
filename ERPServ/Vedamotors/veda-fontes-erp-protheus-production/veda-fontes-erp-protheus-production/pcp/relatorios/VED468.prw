#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED468    บAutor  ณWillian Wamser Rosa    บ Data ณ  24/03/22 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de demandas de PA.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED468()
	**********************
	Local oReport
	Local cPerg	:= 'VED468'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED468',"Demandas de PA",,{|oReport| PrintReport(oReport)},"Demandas de PA")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Demandas de PA",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"D2_COD"	    ,"QRY","Produto"      ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	,"QRY","Descri็ใo"    ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_TIPO"	,"QRY","Tipo"         ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_UM"	    ,"QRY","UM"           ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD"	    ,"QRY","Qtde."        ,"@E 999,999.9999",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_ANO"	,"QRY","M๊s/Ano"      ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	   	
	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT "
    cQuery+="     D2_COD, "
    cQuery+="     B1_DESC, "
    cQuery+="     B1_TIPO, "
    cQuery+="     B1_UM, "
    cQuery+="     SUM(D2_QUANT) QTD, "
    cQuery+="     CAST(MONTH(D2_EMISSAO) AS VARCHAR) + '/' + CAST(YEAR(D2_EMISSAO) AS VARCHAR) MES_ANO "
    cQuery+=" FROM SD2010 D2 "
    cQuery+="     INNER JOIN SB1010 B1 ON B1_COD = D2_COD "
    cQuery+="     AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" WHERE D2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="     AND D2_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="     AND B1_GRUPO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+="     AND B1_TIPO IN ('PA', 'ME') "
    cQuery+="     AND D2.D_E_L_E_T_ <> '*' "
    cQuery+="     AND B1.D_E_L_E_T_ <> '*' "
    cQuery+="     AND D2_FILIAL = '"+xFilial("SD2")+"' "
    cQuery+=" GROUP BY D2_COD, "
    cQuery+="     B1_DESC, "
    cQuery+="     B1_TIPO, "
    cQuery+="     B1_UM, "
    cQuery+="     YEAR(D2_EMISSAO), "
    cQuery+="     MONTH(D2_EMISSAO) "
	
	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("D2_COD"):SetBlock({||QRY->D2_COD})
	oSection1:CELL("B1_DESC"):SetBlock({||QRY->B1_DESC})
	oSection1:CELL("B1_TIPO"):SetBlock({||QRY->B1_TIPO})
    oSection1:CELL("B1_UM"):SetBlock({||QRY->B1_UM})
	oSection1:CELL("QTD"):SetBlock({||QRY->QTD})
	oSection1:CELL("MES_ANO"):SetBlock({||QRY->MES_ANO})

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

    U_XPutSx1(cPerg,"01","Data Inicial"	    ,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Data Final"  	    ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})

    U_XPutSx1(cPerg,"03","Produto Inicial"	,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Produto Final"  	,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
       
    U_XPutSx1(cPerg,"05","Grupo Inicial"	,"","","mv_ch5","C",2,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Opera็ใo Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Grupo Final"  	,"","","mv_ch6","C",2,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Opera็ใo Final"},{""},{""})
    
Return
