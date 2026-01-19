#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED411    บAutor  ณWillian Wamser Rosa    บ Data ณ  27/04/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBaseado em cima do fonte MATR845 para executar em planilha. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED411()
	**********************
	Local oReport
	Local cPerg	:= 'VED411'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1
	Local oSection2

	oReport := TReport():New('VED411',"Rastreamento de teste de produtos",,{|oReport| PrintReport(oReport)},"Rastreamento de teste de produtos")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Produtos",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

//monta op็ใo sintetico
	TRCell():New(oSection1,"Z37_NUMSER"		,"QRY","N๚m. S้rie"	   		,,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTDE"	        ,"QRY","Testes Realizados"	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C2_PRODUTO"	    ,"QRY","Produto"	   		,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"	    ,"QRY","Desc. Produto"	   	,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

	oSection2 := TRSection():New(oReport,"Testes",{"QRY2"},/*Ordem*/)

	TRCell():New(oSection2,"Z37_TESTE"			,"QRY2","Teste"	   		    	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_DATA"		    ,"QRY2","Data"	   		        ,/*"@E 999,999.99"*/,8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_HORA"		    ,"QRY2","Hora"	   		        ,/*"@E 99,999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_OP"		        ,"QRY2","OP"	   		        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_NUMSER"		    ,"QRY2","N๚m. S้rie" 	        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_FASE"		    ,"QRY2","Fase"	   		        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_APROVA"		    ,"QRY2","Aprovado"	   		    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_FALHA"		    ,"QRY2","Falha"	   		        ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z38_DESCRI"		    ,"QRY2","Desc. Falha"	   		,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE01"		    ,"QRY2","Parโm. Teste 01"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE02"		    ,"QRY2","Parโm. Teste 02"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE03"		    ,"QRY2","Parโm. Teste 03"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE04"		    ,"QRY2","Parโm. Teste 04"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE05"		    ,"QRY2","Parโm. Teste 05"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE06"		    ,"QRY2","Parโm. Teste 06"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE07"		    ,"QRY2","Parโm. Teste 07"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE08"		    ,"QRY2","Parโm. Teste 08"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE09"		    ,"QRY2","Parโm. Teste 09"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE10"		    ,"QRY2","Parโm. Teste 10"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z37_PATE11"		    ,"QRY2","Parโm. Teste 11"	   	,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)

	oSection2:SetTotalInLine(.F.)
	oSection2:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESSรO PARA A VARIAVEL oSection1
	Local oSection2 := oReport:Section(2)
	Local cQuery:=""
	Local cQuery2:=""

	cQuery+=" SELECT "
	cQuery+="  Z37_NUMSER, "
	cQuery+="  (
	cQuery+=" SELECT
	cQuery+=" 	COUNT(R_E_C_N_O_)
	cQuery+=" FROM
	cQuery+=" 	Z37010 Z372
	cQuery+=" WHERE
	cQuery+=" 	Z372.Z37_NUMSER=Z37.Z37_NUMSER
	cQuery+=" 	AND
	cQuery+=" 	D_E_L_E_T_<>'*'
	cQuery+=" 	AND
	cQuery+=" 	Z37_FILIAL='01'
	cQuery+=" ) QTDE, "
	cQuery+=" SC2.C2_PRODUTO, "
	cQuery+=" SB1.B1_DESC, "
	cQuery+=" Z37.Z37_OP "

	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z37")+" Z37 "

	cQuery+="  INNER JOIN "+RetSqlName("SC2")+" SC2 ON "
	cQuery+="  	SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN=Z37.Z37_OP AND SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_<>'*' "

	cQuery+="  INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
	cQuery+="  	SB1.B1_COD=SC2.C2_PRODUTO AND SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*' "

	cQuery+=" WHERE "
	cQuery+="  Z37.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z37_FILIAL='"+xFilial("Z37")+"' "
	cQuery+="  AND "
	cQuery+="  Z37_TESTE=1 "
	cQuery+="  AND "
	cQuery+="  SC2.C2_PRODUTO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+="  AND "
	cQuery+="  Z37_NUMSER BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQuery+="  AND "
	cQuery+="  Z37_OP BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
	cQuery+=" ORDER BY CAST(Z37_NUMSER AS INTEGER) "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	//seta os campos sinteticos

	TCSetField("QRY","Z37_NUMSER","C")
	TCSetField("QRY","QTDE","C")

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

		cQuebra := ''

		oReport:SetMeter(RecCount())

		cQuebra := ""

		cQuery2:=""
		cQuery2+=" SELECT "
		cQuery2+="  Z37.Z37_TESTE, "
		cQuery2+="  Z37.Z37_DATA, "
		cQuery2+="  Z37.Z37_HORA, "
		cQuery2+="  Z37.Z37_OP, "
		cQuery2+="  Z37_NUMSER, "
		cQuery2+="  Z37.Z37_FASE, "
		cQuery2+="  Z37.Z37_APROVA, "
		cQuery2+="  Z37.Z37_FALHA, "
		cQuery2+="  Z38.Z38_DESCRI, "
		cQuery2+="  Z37.Z37_PATE01, "
		cQuery2+="  Z37.Z37_PATE02, "
		cQuery2+="  Z37.Z37_PATE03, "
		cQuery2+="  Z37.Z37_PATE04, "
		cQuery2+="  Z37.Z37_PATE05, "
		cQuery2+="  Z37.Z37_PATE06, "
		cQuery2+="  Z37.Z37_PATE07, "
		cQuery2+="  Z37.Z37_PATE08, "
		cQuery2+="  Z37.Z37_PATE09, "
		cQuery2+="  Z37.Z37_PATE10, "
		cQuery2+="  Z37.Z37_PATE11 "

		cQuery2+=" FROM "
		cQuery2+="  "+RetSqlName("Z37")+" Z37 "

		cQuery2+="  INNER JOIN "+RetSqlName("SC2")+" SC2 ON "
		cQuery2+="  	SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN=Z37.Z37_OP AND SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_<>'*' "

		cQuery2+="  LEFT JOIN "+RetSqlName("Z38")+" Z38 ON "
		cQuery2+=" 	Z38.Z38_CODIGO=Z37.Z37_FALHA AND Z38.Z38_PRODUT=SC2.C2_PRODUTO AND Z38.Z38_FILIAL='"+xFilial("Z38")+"' AND Z38.D_E_L_E_T_<>'*' "

		cQuery2+=" WHERE "
		cQuery2+="  Z37.D_E_L_E_T_<>'*' "
		cQuery2+="  AND "
		cQuery2+="  Z37_FILIAL='"+xFilial("Z37")+"' "
		cQuery2+="  AND "
		cQuery2+="  SC2.C2_PRODUTO = '"+QRY->C2_PRODUTO+"' "
		cQuery2+="  AND "
		cQuery2+="  Z37_NUMSER = '"+QRY->Z37_NUMSER+"' "
		cQuery2+="  AND "
		cQuery2+="  Z37_OP = '"+QRY->Z37_OP+"' "
		cQuery2+=" ORDER BY CAST(Z37_DATA AS DATE) "

		If Select("QRY2") > 0
			dbSelectARea("QRY2")
			dbCloseArea()
		Endif

		cQuery2 := ChangeQuery(cQuery2)
		TCQUERY cQuery2 NEW ALIAS "QRY2"

		oSection2:Init()

		TCSetField("QRY2","Z37_TESTE","C")
		TCSetField("QRY2","Z37_DATA","D")
		TCSetField("QRY2","Z37_HORA","C")
		TCSetField("QRY2","Z37_OP","C")
		TCSetField("QRY2","Z37_NUMSER","C")
		TCSetField("QRY2","Z37_FASE","C")
		TCSetField("QRY2","Z37_APROVA","C")
		TCSetField("QRY2","Z37_FALHA","C")
		TCSetField("QRY2","Z38_DESCRI","C")
		TCSetField("QRY2","Z37_PATE01","C")
		TCSetField("QRY2","Z37_PATE02","C")
		TCSetField("QRY2","Z37_PATE03","C")
		TCSetField("QRY2","Z37_PATE04","C")
		TCSetField("QRY2","Z37_PATE05","C")
		TCSetField("QRY2","Z37_PATE06","C")
		TCSetField("QRY2","Z37_PATE07","C")
		TCSetField("QRY2","Z37_PATE08","C")
		TCSetField("QRY2","Z37_PATE09","C")
		TCSetField("QRY2","Z37_PATE10","C")
		TCSetField("QRY2","Z37_PATE11","C")

		While QRY2->(!Eof())
			//coloca os registros na tela

			If oReport:Cancel()
				Exit
			ENDIF

			oSection2:PrintLine()

			QRY2->(dbSkip())

		EndDo

		oSection2:Finish()

		QRY->(dbSkip())

	EndDo

		oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************
	U_XPutSx1(cPerg,"01","Produto Inicial"	 	 	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Final"  		    ,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
	U_XPutSx1(cPerg,"03","N๚m. S้rie Inicial"	 	,"","","mv_ch3","C",9,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"N๚m. S้rie Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","N๚m. S้rie Final"  		,"","","mv_ch4","C",9,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"N๚m. S้rie Final"},{""},{""})
	U_XPutSx1(cPerg,"05","OP Inicial"	 			,"","","mv_ch5","C",11,0,1,"G","","SC2","","","mv_par05","","","","","","","","","","","","","","","","",{"OP Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","OP Final"  				,"","","mv_ch6","C",11,0,1,"G","","SC2","","","mv_par06","","","","","","","","","","","","","","","","",{"OP Final"},{""},{""})
Return
