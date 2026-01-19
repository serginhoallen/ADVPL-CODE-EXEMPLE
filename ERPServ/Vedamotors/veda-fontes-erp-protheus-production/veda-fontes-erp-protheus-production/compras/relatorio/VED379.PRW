#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED379    บAutor  ณWillian Wamser Rosa    บ Data ณ  11/12/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED379()
	**********************
	Local oReport
	Local cPerg	:= 'VED379'

	fAjusteSx1(cPerg)

	If(Pergunte(cPerg,.T.))
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport
	Local oSection1

	oReport := TReport():New('VED379',"Cubagem por caixa",,{|oReport| PrintReport(oReport)},"Cubagem por caixa")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Cubagem por caixa",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()
    
    TRCell():New(oSection1,"Z06_PRODCX"	    ,"QRY","Prod. Caixa"	   		 ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD"	        ,"QRY","Qtde."	   		         ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B5_COMPR"		,"QRY","Comprimento"	   		 ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B5_ESPESS"		,"QRY","Espessura"	   	        ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B5_LARG"	    ,"QRY","Largura"	   	        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"CUBAGEM_CAIXA"  ,"QRY","Cubagem"	   	        ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"BRUTO"		    ,"QRY","Peso Bruto"	   	        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"LIQUIDO"		,"QRY","Peso Lํquido"	        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)

	TRFunction():New(oSection1:Cell("CUBAGEM_CAIXA"),"CUBAGEM_CAIXA","SUM",,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("BRUTO"),"BRUTO","SUM",,,				 	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("LIQUIDO"),"LIQUIDO","SUM",,,				"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery := ""

	cQuery+=" SELECT Z06_PRODCX, "
	cQuery+="     COUNT (Z06_PRODCX) QTD, "
	cQuery+="     (B5_COMPR / 1000) B5_COMPR, "
	cQuery+="     (B5_ESPESS / 1000) B5_ESPESS, "
	cQuery+="     (B5_LARG / 1000) B5_LARG, "
	cQuery+="     ROUND( "
	cQuery+="         ((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000)), "
	cQuery+="         4 "
	cQuery+="     ) AS CUBAGEM_CAIXA, "
	cQuery+="     ROUND( "
	cQuery+="         COUNT(Z06_PRODCX) *((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000)), "
	cQuery+="         4 "
	cQuery+="     ) AS CUBAGEM, "
	cQuery+="     ROUND(SUM(BRUTO), 4) BRUTO, "
	cQuery+="     ROUND(SUM(LIQUIDO), 4) LIQUIDO "
	cQuery+=" FROM ( "
	cQuery+="         SELECT Z06_PEDIDO, "
	cQuery+="             Z06_CAIXA, "
	cQuery+="             Z06_PRODCX, "
	cQuery+="             Z06_PESOB BRUTO, "
	cQuery+="             Z06_PESOL LIQUIDO "
	cQuery+="         FROM "+RetSqlName("Z06")+" "
	cQuery+="         WHERE Z06_PEDIDO = '"+mv_par01+"' "
	cQuery+="         GROUP BY Z06_PEDIDO, "
	cQuery+="             Z06_CAIXA, "
	cQuery+="             Z06_PRODCX, "
	cQuery+="             Z06_PESOB, "
	cQuery+="             Z06_PESOL "
	cQuery+="     ) AS TAB "
	cQuery+="     INNER JOIN "+RetSqlName("SB5")+" ON B5_COD = Z06_PRODCX "
	cQuery+="     AND D_E_L_E_T_<>'*' "
	cQuery+="     AND B5_FILIAL = '"+xFilial("SB5")+"' "
	cQuery+=" GROUP BY Z06_PRODCX, "
	cQuery+="     B5_COMPR, "
	cQuery+="     B5_ESPESS, "
	cQuery+="     B5_LARG "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

	While QRY->(!Eof())
		//coloca os registros na tela

		If oReport:Cancel()
			Exit
		EndIf

                /*
                QTD
                B5_COMPR
                B5_ESPESS
                B5_LARG
                CUBAGEM_CAIXA
                BRUTO
                LIQUIDO
                */

        oSection1:CELL("Z06_PRODCX"):SetBlock({|| QRY->Z06_PRODCX })
		oSection1:CELL("QTD"):SetBlock({|| QRY->QTD })
		oSection1:CELL("B5_COMPR"):SetBlock({|| QRY->B5_COMPR })
		oSection1:CELL("B5_ESPESS"):SetBlock({|| QRY->B5_ESPESS })
		oSection1:CELL("B5_LARG"):SetBlock({|| QRY->B5_LARG })
		oSection1:CELL("CUBAGEM_CAIXA"):SetBlock({|| QRY->CUBAGEM_CAIXA })
		oSection1:CELL("BRUTO"):SetBlock({|| QRY->BRUTO })
		oSection1:CELL("LIQUIDO"):SetBlock({|| QRY->LIQUIDO })

		oSection1:PrintLine()

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Pedido"	    ,"","","mv_ch1","C",6,0,1,"G","","SC5","","","mv_par01","","","","","","","","","","","","","","","","",{"Pedido"},{""},{""})

	/*U_XPutSx1(cPerg,"01","Dt. Declarada Inicial","","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Declarada Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Declarada Final"  ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Declarada Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Documento Inicial"	,"","","mv_ch3","C",9,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Documento Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Documento Final"  	,"","","mv_ch4","C",9,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Documento Final"},{""},{""})*/
    /*U_XPutSx1(cPerg,"05","Pedido Inicial"	    ,"","","mv_ch5","C",6,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Pedido Final"  	    ,"","","mv_ch6","C",6,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Produto Inicial"	    ,"","","mv_ch7","C",15,0,1,"G","","SB1","","","mv_par07","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"08","Produto Final"  	    ,"","","mv_ch8","C",15,0,1,"G","","SB1","","","mv_par08","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})*/

Return
