#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED374    บAutor  ณWillian Wamser Rosa    บ Data ณ  23/11/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED374()
	**********************
	Local oReport
	Local cPerg	:= 'VED374'

	fAjusteSx1(cPerg)

	If(Pergunte(cPerg,.T.))
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport
	Local oSection1

	oReport := TReport():New('VED374',"Demanda de Produto",,{|oReport| PrintReport(oReport)},"Demanda de Produto")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Demanda de Produto",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"CODIGO"	    ,"QRY","C๓digo"	   	,,30,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"GRUPO"		,"QRY","Grupo"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TIPO"		,"QRY","Tipo"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESCRI"	    ,"QRY","Descri"	   	,,100,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_01"     ,"QRY","M๊s 01"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_02"		,"QRY","M๊s 02"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_03"		,"QRY","M๊s 03"	    ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_04"		,"QRY","M๊s 04"	    ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_05"	    ,"QRY","M๊s 05"	    ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_06"	    ,"QRY","M๊s 06"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_07"	    ,"QRY","M๊s 07"	    ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_08"	    ,"QRY","M๊s 08"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_09"	    ,"QRY","M๊s 09"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_10"	    ,"QRY","M๊s 10"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_11"	    ,"QRY","M๊s 11"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MES_12"	    ,"QRY","M๊s 12"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MEDIA"	    ,"QRY","Media"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TOTAL"	    ,"QRY","Total"	   	,,15,.F.,/*{|| code-block de impressao }*/)

	//TRFunction():New(oSection1:Cell("PRODUZIR"),"PRODUZIR","SUM",,,				 	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery := ""

	cQuery+="   SELECT "
	cQuery+="         B1_COD CODIGO, "
	cQuery+="         B1_GRUPO GRUPO,"
	cQuery+="         B1_TIPO TIPO,  "
	cQuery+="         B1_DESC DESCRI,"
	cQuery+="         B3_Q01 MES_01, "
	cQuery+="         B3_Q02 MES_02, "
	cQuery+="         B3_Q03 MES_03, "
	cQuery+="         B3_Q04 MES_04, "
	cQuery+="         B3_Q05 MES_05, "
	cQuery+="         B3_Q06 MES_06, "
	cQuery+="         B3_Q07 MES_07, "
	cQuery+="         B3_Q08 MES_08, "
	cQuery+="         B3_Q09 MES_09, "
	cQuery+="         B3_Q10 MES_10, "
	cQuery+="         B3_Q11 MES_11, "
	cQuery+="         B3_Q12 MES_12, "
	cQuery+="         B3_MEDIA MEDIA, "
	cQuery+="         B3_TOTAL TOTAL "
	cQuery+="   FROM "+RetSqlName("SB1")+" B1 "
	cQuery+="       INNER JOIN "+RetSqlName("SB3")+" B3 ON B3_COD = B1_COD AND B3_FILIAL ='"+xFilial("SB3")+"' AND B3.D_E_L_E_T_  <> '*' "
	cQuery+="   WHERE  "
	cQuery+="       B1.D_E_L_E_T_ <> '*' "
	cQuery+="       AND B1_FILIAL ='"+xFilial("SB1")+"'  "
	cQuery+="       AND B1_TIPO IN ('PA','ME','PI') "
	cQuery+="       AND B1_GRUPO  BETWEEN '"+mv_par01+"' AND  '"+mv_par02+"' "
	cQuery+="       AND B1_COD  BETWEEN '"+mv_par03+"' AND  '"+mv_par04+"' "
	cQuery+="   ORDER BY B1_GRUPO "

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

		oSection1:CELL("CODIGO"):SetBlock({|| QRY->CODIGO })
		oSection1:CELL("GRUPO"):SetBlock({|| QRY->GRUPO })
		oSection1:CELL("TIPO"):SetBlock({|| QRY->TIPO })
		oSection1:CELL("DESCRI"):SetBlock({|| QRY->DESCRI })
		oSection1:CELL("MES_01"):SetBlock({|| QRY->MES_01 })
		oSection1:CELL("MES_02"):SetBlock({|| QRY->MES_02 })
		oSection1:CELL("MES_03"):SetBlock({|| QRY->MES_03 })
		oSection1:CELL("MES_04"):SetBlock({|| QRY->MES_04 })
		oSection1:CELL("MES_05"):SetBlock({|| QRY->MES_05 })
		oSection1:CELL("MES_06"):SetBlock({|| QRY->MES_06 })
		oSection1:CELL("MES_07"):SetBlock({|| QRY->MES_07 })
		oSection1:CELL("MES_08"):SetBlock({|| QRY->MES_08 })
		oSection1:CELL("MES_09"):SetBlock({|| QRY->MES_09 })
		oSection1:CELL("MES_10"):SetBlock({|| QRY->MES_10 })
		oSection1:CELL("MES_11"):SetBlock({|| QRY->MES_11 })
		oSection1:CELL("MES_12"):SetBlock({|| QRY->MES_12 })
		oSection1:CELL("MEDIA"):SetBlock({|| QRY->MEDIA })
		oSection1:CELL("TOTAL"):SetBlock({|| QRY->TOTAL })

		oSection1:PrintLine()

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Grupo Inicial "     ,"","","mv_ch1","C",4,0,1,"G","","SBM","","","mv_par01","","","","","","","","","","","","","","","","",{"Grupo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Grupo Final "       ,"","","mv_ch2","C",4,0,1,"G","","SBM","","","mv_par02","","","","","","","","","","","","","","","","",{"Grupo Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Produto Inicial "   ,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Produto Final "     ,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

Return
