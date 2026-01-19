#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED437    บAutor  ณWillian Wamser Rosa    บ Data ณ  23/09/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelat๓rio de compras por fornecedor.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED437()
	**********************
	Local oReport
	Local cPerg	:= 'VED437'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED437',"Relat๓rio Compras p/ Fornecedor",,{|oReport| PrintReport(oReport)},"Relat๓rio Compras p/ Fornecedor")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Relat๓rio Compras p/ Fornecedor",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"D1_DOC"	        ,"QRY","Doc."             ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_SERIE"	    ,"QRY","S้rie"            ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_EMISSAO"	    ,"QRY","Dt. Emissใo"      ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_DTDIGIT"	    ,"QRY","Dt. Digitada"     ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_TIPO"	    ,"QRY","Tipo"             ,/*"@E 999,999.99"*/,08,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_FORNECE"	    ,"QRY","Fornecedor"       ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_LOJA"	    ,"QRY","Loja"             ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"A2_NOME"	    ,"QRY","Nome Fornecedor"  ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"F1_COND"	    ,"QRY","Cond. Pag."       ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"E4_DESCRI"	    ,"QRY","Desc. Cond. Pag." ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_COD"	        ,"QRY","Produto"          ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"	    ,"QRY","Desc. Produto"    ,/*"@E 999,999.99"*/,70,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_UM"	        ,"QRY","Un. Medida"       ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_CF"	        ,"QRY","C๓d. Fiscal"      ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_CLASFIS"	    ,"QRY","Sit. Tributแria"  ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_QUANT"       ,"QRY","Qtde."            ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_VUNIT"	    ,"QRY","Vlr. Unitแrio"    ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_TOTAL"	    ,"QRY","Total"            ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    
    //Totalizadores
    TRFunction():New(oSection1:Cell("D1_TOTAL"),"D1_TOTAL","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
   
    cQuery+=" SELECT "
    cQuery+="     D1_DOC, "
    cQuery+="     D1_SERIE, "
    cQuery+="     D1_EMISSAO, "
    cQuery+="     D1_DTDIGIT, "
    cQuery+="     D1_TIPO, "
    cQuery+="     D1_FORNECE, "
    cQuery+="     D1_LOJA, "
    cQuery+="     A2_NOME, "
    cQuery+="     F1_COND, "
    cQuery+="     COALESCE(E4_DESCRI, '') E4_DESCRI, "
    cQuery+="     D1_COD, "
    cQuery+="     B1_DESC, "
    cQuery+="     D1_UM, "
    cQuery+="     D1_CF, "
    cQuery+="     D1_CLASFIS, "
    cQuery+="     D1_QUANT, "
    cQuery+="     D1_VUNIT, "
    cQuery+="     D1_TOTAL "
    cQuery+=" FROM "+RetSqlName("SD1")+" D1 "
    cQuery+="     INNER JOIN "+RetSqlName("SA2")+" A2 ON A2_COD = D1_FORNECE "
    cQuery+="     AND D1_LOJA = A2_LOJA "
    cQuery+="     AND A2.D_E_L_E_T_ <> '*' "
    cQuery+="     AND A2_FILIAL = '"+xFilial("SA2")+"' "
    cQuery+="     INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = D1_COD "
    cQuery+="     AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="     AND B1.D_E_L_E_T_ <> '*' "
    cQuery+="     INNER JOIN "+RetSqlName("SF1")+" F1 ON F1_FORNECE = D1_FORNECE "
    cQuery+="     AND D1_LOJA = F1_LOJA "
    cQuery+="     AND F1_DOC = D1_DOC "
    cQuery+="     AND F1_FILIAL = '"+xFilial("SF1")+"' "
    cQuery+="     AND F1.D_E_L_E_T_ <> '*' "
    cQuery+="     LEFT OUTER JOIN "+RetSqlName("SE4")+" E4 ON E4_CODIGO = F1_COND "
    cQuery+="     AND E4_FILIAL = '"+xFilial("SE4")+"' "
    cQuery+="     AND E4.D_E_L_E_T_ <> '*' "
    cQuery+=" WHERE D1_FORNECE BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+="     AND D1_LOJA BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="     AND D1_DTDIGIT BETWEEN '"+dtos(mv_par05)+"' AND '"+dtos(mv_par06)+"' "
    cQuery+="     AND D1_COD BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
    cQuery+="     AND D1_DOC BETWEEN '"+mv_par09+"' AND '"+mv_par10+"' "
    cQuery+="     AND D1_SERIE BETWEEN '"+mv_par11+"' AND '"+mv_par12+"' "
    cQuery+="     AND D1.D_E_L_E_T_ <> '*' "
    cQuery+="     AND D1_FILIAL = '"+xFilial("SD1")+"' "
    cQuery+=" ORDER BY "
    cQuery+="     D1_DOC, "
    cQuery+="     D1_SERIE, "
    cQuery+="     D1_ITEM "
    

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	oSection1:CELL("D1_DOC"):SetBlock({||QRY->D1_DOC})
	oSection1:CELL("D1_SERIE"):SetBlock({||QRY->D1_SERIE})
    oSection1:CELL("D1_EMISSAO"):SetBlock({||DTOC(STOD(QRY->D1_EMISSAO))})
	oSection1:CELL("D1_DTDIGIT"):SetBlock({||DTOC(STOD(QRY->D1_DTDIGIT))})
	oSection1:CELL("D1_TIPO"):SetBlock({||QRY->D1_TIPO})
	oSection1:CELL("D1_FORNECE"):SetBlock({||QRY->D1_FORNECE})
	oSection1:CELL("D1_LOJA"):SetBlock({||QRY->D1_LOJA})
	oSection1:CELL("A2_NOME"):SetBlock({|| QRY->A2_NOME})
	oSection1:CELL("F1_COND"):SetBlock({|| QRY->F1_COND})
	oSection1:CELL("E4_DESCRI"):SetBlock({|| QRY->E4_DESCRI})
	oSection1:CELL("D1_COD"):SetBlock({|| QRY->D1_COD})
	oSection1:CELL("B1_DESC"):SetBlock({|| QRY->B1_DESC})
	oSection1:CELL("D1_UM"):SetBlock({|| QRY->D1_UM})
    oSection1:CELL("D1_CF"):SetBlock({|| QRY->D1_CF})
    oSection1:CELL("D1_CLASFIS"):SetBlock({||QRY->D1_CLASFIS})
    oSection1:CELL("D1_QUANT"):SetBlock({|| QRY->D1_QUANT})
    oSection1:CELL("D1_VUNIT"):SetBlock({||QRY->D1_VUNIT})
    oSection1:CELL("D1_TOTAL"):SetBlock({||QRY->D1_TOTAL})
       	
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

 
    
    U_XPutSx1(cPerg,"01","Fornecedor Inicial"	    ,"","","mv_ch1","C",6,0,1,"G","","SA2","","","mv_par01","","","","","","","","","","","","","","","","",{"Fornecedor Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Fornecedor Final"	        ,"","","mv_ch2","C",6,0,1,"G","","SA2","","","mv_par02","","","","","","","","","","","","","","","","",{"Fornecedor Final"},{""},{""})
    
    U_XPutSx1(cPerg,"03","Loja Inicial"  	        ,"","","mv_ch3","C",2,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Loja Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Loja Final"  	            ,"","","mv_ch4","C",2,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"LojaFinal"},{""},{""})
    
    U_XPutSx1(cPerg,"05","Dt. Digitada Inicial"	    ,"","","mv_ch5","D",8,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Dt. Digitada Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Dt. Digitada Final"  	    ,"","","mv_ch6","D",8,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Dt. Digitada Final"},{""},{""})
    
    U_XPutSx1(cPerg,"07","Produto Inicial"	        ,"","","mv_ch7","C",15,0,1,"G","","SB1","","","mv_par07","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"08","Produto Final"  	        ,"","","mv_ch8","C",15,0,1,"G","","SB1","","","mv_par08","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

    U_XPutSx1(cPerg,"09","Documento Inicial"	    ,"","","mv_ch9","C",9,0,1,"G","","SB1","","","mv_par09","","","","","","","","","","","","","","","","",{"Documento Inicial"},{""},{""})
    U_XPutSx1(cPerg,"10","Documento Final"  	    ,"","","mv_ch10","C",9,0,1,"G","","SB1","","","mv_par10","","","","","","","","","","","","","","","","",{"Documento Final"},{""},{""})

    U_XPutSx1(cPerg,"11","S้rie Inicial"	        ,"","","mv_ch11","C",3,0,1,"G","","SB1","","","mv_par11","","","","","","","","","","","","","","","","",{"S้rie Inicial"},{""},{""})
    U_XPutSx1(cPerg,"12","S้rie Final"  	        ,"","","mv_ch12","C",3,0,1,"G","","SB1","","","mv_par12","","","","","","","","","","","","","","","","",{"S้rie Final"},{""},{""})

Return
