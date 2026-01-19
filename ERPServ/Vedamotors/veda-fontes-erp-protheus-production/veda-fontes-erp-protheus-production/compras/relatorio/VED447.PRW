#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED447    บAutor  ณWillian Wamser Rosa    บ Data ณ  01/11/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelat๓rio de demandas anteriores a 12 meses.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED447()
	**********************
	Local oReport
	Local cPerg	:= 'VED447'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED447',"Rel. Demandas anteriores a 12 meses",,{|oReport| PrintReport(oReport)},"Rel. Demandas anteriores a 12 meses")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Rel. Demandas anteriores a 12 meses",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"ANO_MES"	        ,"QRY","Ano/M๊s"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PRODUTO"	    ,"QRY","Produto"            ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD"	    ,"QRY","Qtde."                  ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	
    
    //Totalizadores
    TRFunction():New(oSection1:Cell("QTD"),"QTD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
          
    cQuery+=" SELECT SUBSTRING(D3_EMISSAO, 1, 6) ANO_MES, "
    cQuery+="   D3_COD PRODUTO, "
    cQuery+="   sum( "
    cQuery+="     CASE "
    cQuery+="       WHEN D3_TM < '500' THEN D3_QUANT * -1 "
    cQuery+="       ELSE D3_QUANT "
    cQuery+="     END "
    cQuery+="   ) QTD "
    cQuery+=" FROM "+RetSqlName("SD3")+" "
    cQuery+=" WHERE D_E_L_E_T_ <> '*' "
    cQuery+="   AND D3_FILIAL = '"+xFilial("SD3")+"' "
    cQuery+="   AND D3_TIPO IN ('PI', 'PS', 'PX', 'MX', 'MZ', 'MP', 'II', 'XE') "
    cQuery+="   AND  "
    cQuery+="   D3_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="   AND D3_ESTORNO = '' "
    cQuery+="   AND D_E_L_E_T_ <> '*' "
    cQuery+="   AND D3_DOC <> 'INVENT' "
    cQuery+="   AND D3_CF NOT IN ( "
    cQuery+="     'RE3', "
    cQuery+="     'RE4', "
    cQuery+="     'RE7', "
    cQuery+="     'RE8', "
    cQuery+="     'DE3', "
    cQuery+="     'DE4', "
    cQuery+="     'DE7', "
    cQuery+="     'DE8', "
    cQuery+="     'PR0', "
    cQuery+="     'PR1' "
    cQuery+="   )  "
    cQuery+="   AND D3_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
    cQuery+=" GROUP BY SUBSTRING(D3_EMISSAO, 1, 6), "
    cQuery+="   D3_COD "
    cQuery+=" ORDER BY D3_COD, "
    cQuery+="   SUBSTRING(D3_EMISSAO, 1, 6) "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
    
	oSection1:CELL("ANO_MES"):SetBlock({||QRY->ANO_MES})
	oSection1:CELL("PRODUTO"):SetBlock({||QRY->PRODUTO})
    oSection1:CELL("QTD"):SetBlock({||QRY->QTD})
	       	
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
    
    U_XPutSx1(cPerg,"01","Dt. Inicial"	            ,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Dt. Final"  	            ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Final"},{""},{""})
    U_XPutSx1(cPerg,"03","De Produto"	                ,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto"},{""},{""})
	U_XPutSx1(cPerg,"04","At้Produto"	                ,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto"},{""},{""})

Return
