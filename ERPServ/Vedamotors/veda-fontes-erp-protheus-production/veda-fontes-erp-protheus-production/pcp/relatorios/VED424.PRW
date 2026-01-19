#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED424    บAutor  ณWillian Wamser Rosa    บ Data ณ  06/07/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de Estoque X Empenho.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED424()
	**********************
	Local oReport
	Local cPerg	:= 'VED424'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED424',"Estoque X Empenho",,{|oReport| PrintReport(oReport)},"Estoque X Empenho")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Estoque X Empenho",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"PRODUTO"	,"QRY","Produto"          ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESCRICAO"	,"QRY","Desc. Produto"    ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"GRUPO"	    ,"QRY","Grupo"            ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TIPO"	    ,"QRY","Tipo"             ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_UM"	    ,"QRY","Unid. Med."       ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"IMPORTADO"	,"QRY","Importado"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"ARMAZEM"	,"QRY","Armazem"          ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"SLD_ATUAL"	,"QRY","Sld. Atual"       ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"EMPENHO"	,"QRY","Qtde. Empenho"    ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"SLD_DISP"	,"QRY","Sld. Disponivel"  ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"CQ"	        ,"QRY","Quantidade"       ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PRC"	    ,"QRY","Valor"            ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QT_PED_COM"	,"QRY","Qtde. Ped. Compra","@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PED_COMPRA"	,"QRY","Pedido Compra"    ,/*"@E 999,999.99"*/,250,.F.,/*{|| code-block de impressao }*/)

	//Totalizadores
	TRFunction():New(oSection1:Cell("SLD_ATUAL"),"SLD_ATUAL","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("EMPENHO"),"EMPENHO","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("SLD_DISP"),"SLD_DISP","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("CQ"),"CQ","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("PRC"),"PRC","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("QT_PED_COM"),"QT_PED_COM","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+="   B2_COD PRODUTO, "
	cQuery+=" 	B1_DESC DESCRICAO, "
	cQuery+=" 	B1_GRUPO GRUPO, "
	cQuery+=" 	B1_TIPO TIPO, "
	cQuery+=" 	B1_UM, "
	cQuery+=" 	CASE "
	cQuery+=" 		WHEN B1_IMPORT = 'S' THEN 'SIM' "
	cQuery+=" 		ELSE 'NAO' "
	cQuery+=" 	END AS IMPORTADO, "
	cQuery+=" 	B2_LOCAL ARMAZEM, "
	cQuery+=" 	B2_QATU SLD_ATUAL, "
	cQuery+=" 	ROUND (B2_QEMP, 6) EMPENHO, "
	cQuery+=" 	ROUND (B2_QATU - B2_QEMP, 2) SLD_DISP, "
	cQuery+=" 	ISNULL( "
	cQuery+=" 		( "
	cQuery+=" 			SELECT B2_QATU "
	cQuery+=" 			FROM SB2010 B2Q "
	cQuery+=" 			WHERE B2Q.B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery+=" 				AND B2Q.B2_COD = TAB.B2_COD "
	cQuery+=" 				AND B2Q.D_E_L_E_T_ = '' "
	cQuery+=" 				AND B2Q.B2_LOCAL = '98' "
	cQuery+=" 		), "
	cQuery+=" 		0 "
	cQuery+=" 	) AS CQ, "
	cQuery+=" 	ISNULL( "
	cQuery+=" 		( "
	cQuery+=" 			SELECT B2_QATU "
	cQuery+=" 			FROM SB2010 B2P "
	cQuery+=" 			WHERE B2P.B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery+=" 				AND B2P.B2_COD = TAB.B2_COD "
	cQuery+=" 				AND B2P.D_E_L_E_T_ = '' "
	cQuery+=" 				AND B2P.B2_LOCAL = '99' "
	cQuery+=" 		), "
	cQuery+=" 		0 "
	cQuery+=" 	) AS PRC, "
	cQuery+=" 	B2_SALPEDI QT_PED_COM, "
	
    cQuery+=" 	COALESCE( "
    cQuery+=" 			 SUBSTRING(CAST( "
    cQuery+=" 					( "
    cQuery+=" 						SELECT (', ' + C7_NUM + ' - Dt Entrega ' + CONVERT(NVARCHAR, convert(datetime, C7_DATPRF, 103), 103)) "
    cQuery+=" 						FROM SC7010 "
    cQuery+=" 						WHERE C7_PRODUTO = B2_COD "
    cQuery+=" 							AND D_E_L_E_T_ <> '*' "
    cQuery+=" 							AND C7_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+=" 							AND C7_ENCER = ' ' "
    cQuery+=" 							AND C7_RESIDUO = ' ' FOR XML PATH(''), "
    cQuery+=" 							TYPE "
    cQuery+=" 					) AS VARCHAR(250) "
    cQuery+=" 				),2,250) "
    cQuery+=" 		, "
    cQuery+=" 		'' "
    cQuery+=" 	) PED_COMPRA "

	cQuery+=" FROM ( "
	cQuery+=" 		SELECT B2_COD, "
	cQuery+=" 			B1_DESC, "
	cQuery+=" 			B1_GRUPO, "
	cQuery+=" 			B1_TIPO, "
	cQuery+=" 			B1_UM, "
	cQuery+=" 			B1_IMPORT, "
	cQuery+=" 			B2_QATU, "
	cQuery+=" 			B2_LOCAL, "
	cQuery+=" 			B2_QEMP, "
	cQuery+=" 			B2_SALPEDI, "
	cQuery+=" 			ISNULL( "
	cQuery+=" 				( "
	cQuery+=" 					SELECT SUM(D4_QUANT) "
	cQuery+=" 					FROM SD4010 SD4 "
	cQuery+=" 					WHERE D4_FILIAL = B2_FILIAL "
	cQuery+=" 						AND D4_COD = B2_COD "
	cQuery+=" 						AND D4_LOCAL = B2_LOCAL "
	cQuery+=" 						AND SD4.D_E_L_E_T_ <> '*' "
	cQuery+=" 				), "
	cQuery+=" 				0 "
	cQuery+=" 			) D4_QUANT "
	cQuery+=" 		FROM SB2010 SB2 "
	cQuery+=" 			INNER JOIN SB1010 B1 ON B1_COD = B2_COD "
	cQuery+=" 			AND B1_LOCPAD = B2_LOCAL "
	cQuery+=" 			AND B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery+=" 			AND B1.D_E_L_E_T_ <> '*' "
	cQuery+=" 		WHERE B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery+=" 			AND SB2.D_E_L_E_T_ <> '*' "
	cQuery+=" 			AND B2_COD NOT LIKE 'MOD%' "
	cQuery+=" 			AND B2_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+=" 			AND B1_GRUPO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQuery+=" 			AND B1_TIPO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
	cQuery+=" 	) AS TAB "
	cQuery+=" WHERE (B2_QATU - B2_QEMP) < 0 "
	cQuery+=" 	AND B1_TIPO IN ('PI', 'MP', 'XE', 'MZ') "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	oSection1:CELL("PRODUTO"):SetBlock({||QRY->PRODUTO})
	oSection1:CELL("DESCRICAO"):SetBlock({||QRY->DESCRICAO})
	oSection1:CELL("GRUPO"):SetBlock({||QRY->GRUPO})
	oSection1:CELL("TIPO"):SetBlock({||QRY->TIPO})
	oSection1:CELL("B1_UM"):SetBlock({||QRY->B1_UM})
	oSection1:CELL("IMPORTADO"):SetBlock({|| QRY->IMPORTADO})
	oSection1:CELL("ARMAZEM"):SetBlock({|| QRY->ARMAZEM})
	oSection1:CELL("SLD_ATUAL"):SetBlock({|| QRY->SLD_ATUAL})
	oSection1:CELL("EMPENHO"):SetBlock({|| QRY->EMPENHO})
	oSection1:CELL("SLD_DISP"):SetBlock({|| QRY->SLD_DISP})
	oSection1:CELL("CQ"):SetBlock({|| QRY->CQ})
	oSection1:CELL("PRC"):SetBlock({|| QRY->PRC})
	oSection1:CELL("QT_PED_COM"):SetBlock({||QRY->QT_PED_COM})
	oSection1:CELL("PED_COMPRA"):SetBlock({|| QRY->PED_COMPRA})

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

	U_XPutSx1(cPerg,"01","Produto Inicial"	    ,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Final"  	    ,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Grupo Inicial"	    ,"","","mv_ch3","C",4,0,1,"G","","SBM","","","mv_par03","","","","","","","","","","","","","","","","",{"Grupo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Grupo Final"  	    ,"","","mv_ch4","C",4,0,1,"G","","SBM","","","mv_par04","","","","","","","","","","","","","","","","",{"Grupo Final"},{""},{""})
	U_XPutSx1(cPerg,"05","Tipo Inicial"	        ,"","","mv_ch5","C",2,0,1,"G","","02","","","mv_par05","","","","","","","","","","","","","","","","",{"Tipo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Tipo Final"  	        ,"","","mv_ch6","C",2,0,1,"G","","02","","","mv_par06","","","","","","","","","","","","","","","","",{"Tipo Final"},{""},{""})

Return
