#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED416    บAutor  ณWillian Wamser Rosa    บ Data ณ  10/06/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrela๓tio que mostra a as OP's com empenho e jแ encerradas.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED416()
	**********************
	Local oReport
	Local cPerg	:= 'VED416'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED416',"Op Encerrada c/ Empenho",,{|oReport| PrintReport(oReport)},"Op Encerrada c/ Empenho")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Op Encerrada c/ Empenho",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"D4_OP"		    ,"QRY","OP"	   		        ,,30,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C2_EMISSAO"	    ,"QRY","Dt. Emissใo"	    ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C2_DATRF"	    ,"QRY","Dt. Encerrada"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D4_COD"	        ,"QRY","Produto"	   	    ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D4_QTDEORI"	    ,"QRY","Qtd. Empenhada"	   	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D4_QUANT"	    ,"QRY","Sld. Qtd. Empenhado","@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    	    
    //Totalizadores
    TRFunction():New(oSection1:Cell("D4_QTDEORI"),"D4_QTDEORI","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("D4_QUANT"),"D4_QUANT","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
	
    cQuery+=" SELECT D4_OP, "
    cQuery+=" 	C2_EMISSAO, "
    cQuery+=" 	C2_DATRF, "
    cQuery+=" 	D4_COD, "
    cQuery+=" 	D4_QTDEORI, "
    cQuery+=" 	D4_QUANT "
    cQuery+=" FROM ( "
    cQuery+=" 		SELECT C2_DATRF, "
    cQuery+=" 			D4_OP, "
    cQuery+=" 			D4_COD, "
    cQuery+=" 			D4_QTDEORI, "
    cQuery+=" 			D4_QUANT, "
    cQuery+=" 			C2_EMISSAO "
    cQuery+=" 		FROM "+RetSqlName("SD4")+" D4 "
    cQuery+=" 			INNER JOIN "+RetSqlName("SC2")+" C2 ON C2_NUM + C2_ITEM + C2_SEQUEN = D4_OP "
    cQuery+=" 			AND D4.D_E_L_E_T_ <> '*' "
    cQuery+=" 			AND D4_QUANT > 0 "
    cQuery+=" 		WHERE C2.D_E_L_E_T_ <> '*' "
    cQuery+=" 			AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+=" 			AND D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery+=" 	) AS TAB2 "
    cQuery+=" WHERE C2_DATRF <> ' ' "
    cQuery+=" 	AND D4_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+=" ORDER BY D4_OP "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
	    
    oSection1:CELL("D4_OP"):SetBlock({|| QRY->D4_OP })
    oSection1:CELL("C2_EMISSAO"):SetBlock({||DTOC(STOD(QRY->C2_EMISSAO)) })
    oSection1:CELL("C2_DATRF"):SetBlock({|| DTOC(STOD(QRY->C2_DATRF))})
    oSection1:CELL("D4_COD"):SetBlock({|| QRY->D4_COD  })
    oSection1:CELL("D4_QTDEORI"):SetBlock({|| QRY->D4_QTDEORI})
    oSection1:CELL("D4_QUANT"):SetBlock({|| QRY->D4_QUANT})
    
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
	U_XPutSx1(cPerg,"01","Produto Inicial"	 	 	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Final"  		    ,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
	/*U_XPutSx1(cPerg,"03","Dt. Emissใo Inicial"	 	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Dt. Emissใo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Dt. Emissใo Final"  		,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Dt. Emissใo Final"},{""},{""})*/
Return
