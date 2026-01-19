#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED414    บAutor  ณWillian Wamser Rosa    บ Data ณ  28/04/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrela๓tio que mostra a quantidade demandada do projeto x     บฑฑ
ฑฑบ          ณa quantidade vendida por m๊s e ano.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED414()
	**********************
	Local oReport
	Local cPerg	:= 'VED414'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED414',"Demanda x Venda",,{|oReport| PrintReport(oReport)},"Demanda x Venda")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Demanda x Venda",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"Z20_PRODUT"		,"QRY","Produto"	   		,,30,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"	    ,"QRY","Prod. Descri็ใo"	,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_QUANT"	    ,"QRY","Qtde. Vendida"	   		,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B2_QATU"	    ,"QRY","Qtde. Saldo"	   	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z15_DEMAND"	    ,"QRY","Qtde. Demanda"	   	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MES"	        ,"QRY","M๊s"	   	,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ANO"	        ,"QRY","Ano"	   	,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
	
    cQuery+=" SELECT "
    cQuery+=" 	Z20_PRODUT, "
    cQuery+=" 	B1_DESC, "
    cQuery+=" 	SUM(D2_QUANT)D2_QUANT, "
    cQuery+=" 	B2_QATU, "
    cQuery+=" 	Z15_DEMAND, "
    cQuery+=" 	MES, "
    cQuery+=" 	ANO "
    
    cQuery+=" FROM "
    
    cQuery+=" ( "
    cQuery+=" 	SELECT "
    cQuery+=" 		Z20.Z20_PRODUT, "
    cQuery+=" 		B1.B1_DESC, "
    cQuery+=" 		(D2.D2_QUANT) D2_QUANT, "
    cQuery+=" 		(B2.B2_QATU) B2_QATU, "
    cQuery+=" 		(Z15.Z15_DEMAND)Z15_DEMAND, "
    cQuery+=" 		CAST(MONTH(CAST(D2.D2_EMISSAO AS DATE))AS VARCHAR) MES, "
    cQuery+=" 		CAST(YEAR(CAST(D2.D2_EMISSAO AS DATE))AS VARCHAR) ANO "
    
    cQuery+=" 	FROM "
    cQuery+=" 		"+RetSqlName("Z20")+" Z20 "
    
    cQuery+=" 			INNER JOIN "+RetSqlName("SB1")+" B1 ON "
    cQuery+=" 				B1.B1_COD = Z20.Z20_PRODUT AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "
    
    cQuery+=" 			INNER JOIN "+RetSqlName("SD2")+" D2 ON "
    cQuery+=" 				D2.D2_COD = B1.B1_COD AND D2.D2_FILIAL='"+xFilial("SD2")+"' AND D2.D_E_L_E_T_<>'*' "
    
    cQuery+=" 			INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
    cQuery+=" 				Z15.Z15_CODPRO = Z20.Z20_CODPRO AND Z15.Z15_GRPTIP='8' AND Z15.Z15_FILIAL='"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*'  "
    
    cQuery+=" 			INNER JOIN "+RetSqlName("SB2")+" B2 ON "
    cQuery+=" 				B2.B2_LOCAL = B1.B1_LOCPAD AND B2.B2_COD=B1.B1_COD AND B2.D_E_L_E_T_<>'*' AND B2.B2_FILIAL='"+xFilial("SB2")+"'  "
    
    cQuery+=" 	WHERE "
    cQuery+=" 		D2.D_E_L_E_T_<>'*' "
    cQuery+=" 		AND "
    cQuery+=" 		Z20_FILIAL='"+xFilial("Z20")+"' "
    cQuery+=" 		AND "
    cQuery+=" 		Z20_PRODUT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+=" 		AND "
    cQuery+=" 		D2_EMISSAO BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
   
    cQuery+=" 	GROUP BY "
    cQuery+=" 		D2_QUANT, "
    cQuery+=" 		B2_QATU, "
    cQuery+=" 		Z15_DEMAND, "
    cQuery+=" 		Z20_PRODUT, "
    cQuery+=" 		B1_DESC, "
    cQuery+=" 		MONTH(CAST(D2.D2_EMISSAO AS DATE)), "
    cQuery+=" 		YEAR(CAST(D2.D2_EMISSAO AS DATE))  "
   
    cQuery+=" )CS "
   
    cQuery+=" GROUP BY "
    cQuery+=" 	Z20_PRODUT, "
    cQuery+=" 	B1_DESC, "
    cQuery+=" 	B2_QATU, "
    cQuery+=" 	Z15_DEMAND, "
    cQuery+=" 	MES, "
    cQuery+=" 	ANO "
   
    cQuery+=" ORDER BY  "
    cQuery+=" 		Z20_PRODUT, "
    cQuery+=" 		ANO, "
    cQuery+=" 		MES	 "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	/*TCSetField("QRY","Z20_PRODUT","C")
	TCSetField("QRY","B1_DESC","C")
    TCSetField("QRY","D2_QUANT","C")
    TCSetField("QRY","B2_QATU","C")
    TCSetField("QRY","Z15_DEMAND","C")
    TCSetField("QRY","MES","C")
    TCSetField("QRY","ANO","C")*/
    
    oSection1:CELL("Z20_PRODUT"):SetBlock({|| QRY->Z20_PRODUT })
    oSection1:CELL("B1_DESC"):SetBlock({|| QRY->B1_DESC })
    oSection1:CELL("D2_QUANT"):SetBlock({|| QRY->D2_QUANT /*TRANSFORM(QRY->D2_QUANT, "@E 999,999,999.99")*/ })
    oSection1:CELL("B2_QATU"):SetBlock({|| QRY->B2_QATU /*TRANSFORM(QRY->B2_QATU, "@E 999,999,999.99")*/ })
    oSection1:CELL("Z15_DEMAND"):SetBlock({|| QRY->Z15_DEMAND /*TRANSFORM(QRY->Z15_DEMAND, "@E 999,999,999.99")*/ })
    oSection1:CELL("MES"):SetBlock({|| QRY->MES })
    oSection1:CELL("ANO"):SetBlock({|| QRY->ANO })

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
	U_XPutSx1(cPerg,"03","Dt. Emissใo Inicial"	 	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Dt. Emissใo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Dt. Emissใo Final"  		,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Dt. Emissใo Final"},{""},{""})
Return
