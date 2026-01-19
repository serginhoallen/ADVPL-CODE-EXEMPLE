#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED317    บAutor  ณWillian Wamser Rosa    บ Data ณ  29/01/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED317()
**********************
    Local oReport
    Local cPerg	:= 'VED317'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED317',"Relat๓rio de Produto/Recurso PI",,{|oReport| PrintReport(oReport)},"Relat๓rio de Produto/Recurso PI")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relatorio de Produto/Recurso PI",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabe็alho
	
	TRCell():New(oSection1,"COD_PI"	                ,,"C๓d. Produto"   	            ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_PI"		        ,,"Desc. Produto"	            ,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_LIB"		        ,,"Qtde. Lib."	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_PI"		        ,,"Saldo PI"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_PA"		        ,,"Saldo PA"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RESERVA_PA"		        ,,"Reserva PA"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DISPONIVEL"		        ,,"Disponํvel"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PRODUZIR"		        ,,"Produzir"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_RECURSO"	        ,,"C๓d. Recurso"   	            ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RECURSO"		        ,,"Desc. Recurso"	            ,,70,.F.,/*{|| code-block de impressao }*/)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""

    //consulta SQL
    
    cQuery += "  SELECT "
    cQuery += "    COD_PI, "
    cQuery += "    DESC_PI, "
    cQuery += "    SUM(SALDO_PEDIDOS) QTD_LIB, "
    cQuery += "    AVG(SALDO_PI) SALDO_PI, "
    cQuery += "    SUM(SALDO_PA) SALDO_PA, "
    cQuery += "    SUM(RESERVA_PA) RESERVA_PA, "
    cQuery += "    (AVG(SALDO_PI) - SUM(RESERVA_PA)) AS DISPONIVEL, "
    cQuery += "    ((AVG(SALDO_PI) -(SUM(SALDO_PEDIDOS)))) AS PRODUZIR, "
    cQuery += "    CASE "
    cQuery += "      WHEN ( "
    cQuery += "        SELECT "
    cQuery += "          TOP 1 G2_RECURSO "
    cQuery += "        FROM SG2010 G2 "
    cQuery += "        INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "        WHERE "
    cQuery += "          G2_PRODUTO = COD_PI "
    cQuery += "          AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "          AND H1_FILIAL = ' ' "
    cQuery += "          AND G2_FILIAL = ' ' "
    cQuery += "          AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "          AND G2.G2_MSBLQL <> '1' "
    cQuery += "        ORDER BY "
    cQuery += "          G2_OPERAC DESC "
    cQuery += "      ) IS NULL THEN 'SEM OPERACAO' "
    cQuery += "      ELSE ( "
    cQuery += "        SELECT "
    cQuery += "          TOP 1 G2_RECURSO "
    cQuery += "        FROM SG2010 G2 "
    cQuery += "        INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "        WHERE "
    cQuery += "          G2_PRODUTO = COD_PI "
    cQuery += "          AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "          AND H1_FILIAL = ' ' "
    cQuery += "          AND G2_FILIAL = ' ' "
    cQuery += "          AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "          AND G2.G2_MSBLQL <> '1' "
    cQuery += "        ORDER BY "
    cQuery += "          G2_OPERAC DESC "
    cQuery += "      ) "
    cQuery += "    END AS COD_RECURSO, "
    cQuery += "    CASE "
    cQuery += "      WHEN ( "
    cQuery += "        SELECT "
    cQuery += "          TOP 1 G2_RECURSO "
    cQuery += "        FROM SG2010 G2 "
    cQuery += "        INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "        WHERE "
    cQuery += "          G2_PRODUTO = COD_PI "
    cQuery += "          AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "          AND H1_FILIAL = ' ' "
    cQuery += "          AND G2_FILIAL = ' ' "
    cQuery += "          AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "          AND G2.G2_MSBLQL <> '1' "
    cQuery += "        ORDER BY "
    cQuery += "          G2_OPERAC DESC "
    cQuery += "      ) IS NULL THEN 'SEM OPERACAO CADASTRADA' "
    cQuery += "      ELSE ( "
    cQuery += "        SELECT "
    cQuery += "          TOP 1 H1_DESCRI "
    cQuery += "        FROM SG2010 G2 "
    cQuery += "        INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "        WHERE "
    cQuery += "          G2_PRODUTO = COD_PI "
    cQuery += "          AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "          AND H1_FILIAL = ' ' "
    cQuery += "          AND G2_FILIAL = ' ' "
    cQuery += "          AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "          AND G2.G2_MSBLQL <> '1' "
    cQuery += "        ORDER BY "
    cQuery += "          G2_OPERAC DESC "
    cQuery += "      ) "
    cQuery += "    END AS RECURSO "
    cQuery += "  FROM( "
    cQuery += "      SELECT "
    cQuery += "        SG1.G1_COMP AS COD_PI, "
    cQuery += "        SB12.B1_DESC DESC_PI, "
    cQuery += "        SUM(C9_QTDLIB) AS SALDO_PEDIDOS, "
    cQuery += "        (SB2.B2_QATU) AS SALDO_PA, "
    cQuery += "        (SB2.B2_RESERVA) AS RESERVA_PA, "
    cQuery += "        AVG(SB22.B2_QATU) AS SALDO_PI, "
    cQuery += "        (SUM(SB2.B2_QATU) - SUM(SB2.B2_RESERVA)) AS DISPONIVEL, "
    cQuery += "        ( "
    cQuery += "          ( "
    cQuery += "            (SUM(SB2.B2_QATU) -(SUM(SB2.B2_RESERVA))) -(SUM(C9_QTDLIB)) "
    cQuery += "          ) "
    cQuery += "        ) AS PRODUZIR_PA, "
    cQuery += "        ' ' AS COD_RECURSO, "
    cQuery += "        ' ' AS RECURSO "
    cQuery += "      FROM SC9010 SC9  "
    cQuery += "      INNER JOIN SB2010 SB2  ON B2_FILIAL = C9_FILIAL "
    cQuery += "        AND B2_COD = C9_PRODUTO "
    cQuery += "        AND B2_LOCAL = C9_LOCAL "
    cQuery += "        AND SB2.D_E_L_E_T_ <> '*' "
    cQuery += "      INNER JOIN SC6010 SC6  ON C6_FILIAL = C9_FILIAL "
    cQuery += "        AND C6_NUM = C9_PEDIDO "
    cQuery += "        AND C6_ITEM = C9_ITEM "
    cQuery += "        AND SC6.D_E_L_E_T_ <> '*' "
    cQuery += "      INNER JOIN SF4010 SF4  ON F4_FILIAL = ' ' "
    cQuery += "        AND F4_CODIGO = C6_TES "
    cQuery += "        AND F4_ESTOQUE = 'S' "
    cQuery += "        AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += "      INNER JOIN SB1010 SB1  ON B1_FILIAL = ' ' "
    cQuery += "        AND B1_COD = C9_PRODUTO "
    cQuery += "        AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "      INNER JOIN SC5010 SC5  ON C5_FILIAL = C9_FILIAL "
    cQuery += "        AND C5_NUM = C9_PEDIDO "
    cQuery += "        AND SC5.D_E_L_E_T_ <> '*' "
    cQuery += "      INNER JOIN SA1010 SA1  ON A1_FILIAL = ' ' "
    cQuery += "        AND A1_COD = C5_CLIENTE "
    cQuery += "        AND A1_LOJA = C5_LOJACLI "
    cQuery += "        AND SA1.D_E_L_E_T_ <> '*' "
    cQuery += "      INNER JOIN SG1010 SG1  ON G1_COD = C9_PRODUTO "
    cQuery += "        AND G1_FILIAL = ' ' "
    cQuery += "        AND SG1.D_E_L_E_T_ = ' ' "
    cQuery += "        AND SB1.B1_REVATU BETWEEN SG1.G1_REVINI "
    cQuery += "        AND SG1.G1_REVFIM "
    cQuery += "      INNER JOIN SB1010 SB12  ON SB12.B1_FILIAL = ' ' "
    cQuery += "        AND SB12.B1_COD = G1_COMP "
    cQuery += "        AND SB12.D_E_L_E_T_ <> '*' "
    cQuery += "        AND SB12.B1_TIPO IN ('PI') "
    cQuery += "      INNER JOIN SB2010 SB22  ON SB22.B2_FILIAL = '01' "
    cQuery += "        AND SB22.B2_COD = G1_COMP "
    cQuery += "        AND SB22.B2_LOCAL = SB12.B1_LOCPAD "
    cQuery += "        AND SB22.D_E_L_E_T_ <> '*' "
    cQuery += "      WHERE "
    cQuery += "        C9_FILIAL = '01' "
    cQuery += "        AND C9_BLEST <> ' ' "
    cQuery += "        AND C9_NFISCAL = ' ' "
    cQuery += "        AND C9_BLCRED = ' ' "
    cQuery += "        AND C6_ENTREG BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
    cQuery += "        AND C6_CLI BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
    cQuery += "        AND C6_PRODUTO BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
    cQuery += "        AND SC9.D_E_L_E_T_ <> '*' "
    cQuery += "      GROUP BY "
    cQuery += "        G1_COMP, "
    cQuery += "        SB2.B2_QATU, "
    cQuery += "        SB2.B2_RESERVA, "
    cQuery += "        SB12.B1_DESC "
    cQuery += "    ) AS T "
    cQuery += "  GROUP BY "
    cQuery += "    COD_PI, "
    cQuery += "    DESC_PI, "
    cQuery += "    COD_RECURSO, "
    cQuery += "    RECURSO "
    If (MV_PAR07 ==2)
        cQuery += "    HAVING "
        cQuery += "    (AVG(SALDO_PI) -(SUM(SALDO_PEDIDOS)))<0 "
    EndIf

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
		ENDIF
		
        oSection1:CELL("COD_PI"):SetBlock({|| QRY->COD_PI })
        oSection1:CELL("DESC_PI"):SetBlock({|| QRY->DESC_PI })
        oSection1:CELL("QTD_LIB"):SetBlock({|| QRY->QTD_LIB })
        oSection1:CELL("SALDO_PI"):SetBlock({|| QRY->SALDO_PI})
        oSection1:CELL("SALDO_PA"):SetBlock({|| QRY->SALDO_PA })
        oSection1:CELL("RESERVA_PA"):SetBlock({|| QRY->RESERVA_PA })
        oSection1:CELL("DISPONIVEL"):SetBlock({|| QRY->DISPONIVEL })
        oSection1:CELL("PRODUZIR" ):SetBlock({|| QRY->PRODUZIR })
        oSection1:CELL("COD_RECURSO"):SetBlock({|| QRY->COD_RECURSO })
        oSection1:CELL("RECURSO"):SetBlock({|| QRY->RECURSO })

        //oSection1:CELL("DESCPROD"):SetBlock({|| cValToChar(QRY->DESCPROD) })
            
        oSection1:PrintLine()
    	QRY->(dbSkip())
		
	End
    oSection1:Finish()
    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Data Emissใo Inicial"	 ,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Emissใo Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Data Emissใo Final"	 ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Emissใo Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Cliente de"	 	     ,"","","mv_ch3","C",15,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Cliente at้"	 	     ,"","","mv_ch4","C",15,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Produto de"	 	 	 ,"","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Produto at้"	 	 	 ,"","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Apenas Negativo?"      ,"","","mv_ch7","N",15,0,1,"C","","","","","mv_par07","Nใo","","","","Sim","","","","","","","","","","","",{"Trazer apenas quantidade negativa?"},{""},{""})

    //U_xPutSx1(cPerg,"10","Moeda"	             ,"","","mv_ch10","N",1,0,1,"C","","","","","mv_par10","Real","","","","Dolar","","","Euro","","","China Yuan","","","Franco Suico","","",{""},{""},{""})
    
Return