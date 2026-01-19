#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED318    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  30/01/20∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria estrutura do relatÛrio                                 ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED318()
**********************
    Local oReport
    Local cPerg	:= 'VED318'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED318',"RelatÛrio de Produto/Recurso PA",,{|oReport| PrintReport(oReport)},"RelatÛrio de Produto/Recurso PA")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relatorio de Produto/Recurso PA",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabeÁalho
	
	TRCell():New(oSection1,"COD_PA"	            ,,"CÛd. Produto PA"   	    ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESCR_PA"	    	,,"Desc. Produto PA"	    ,,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"LOTE_PA"		    ,,"Lote EconÙmico PA"	   	,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_PRODUZIDA"		,,"Qtde. Produzida"	   	    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RESERVA_PEDIDOS"	,,"Qtde. Reserva Pedidos"	,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PRODUZIR_PA"		,,"Qtde. Produzir PA"	   	,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_PI"		        ,,"CÛd. Produto PI"	   	    ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESCR_PI"		    ,,"Desc. Produto PI"	   	,,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PRODUZIR_PI"	    ,,"Qtde. Produzir PI"   	,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_PI"		    ,,"Qtde. Saldo PI"	        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_EMP_PI"		    ,,"Qtde. Emp. PI"	        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OP"		            ,,"OP"	                    ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_RECURSO"		,,"CÛd. Recurso"	        ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RECURSO"		    ,,"Desc. Recurso"	        ,,45,.F.,/*{|| code-block de impressao }*/)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
    
    //consulta SQL

    cQuery += " SELECT "
    cQuery += "     COD_PA, "
    cQuery += "     DESCR_PA, "
    cQuery += "     LOTE_PA, "
    cQuery += "     QTD_PRODUZIDA, "
    cQuery += "     RESERVA_PEDIDOS, "
    cQuery += "     PRODUZIR_PA, "
    cQuery += "     COD_PI, "
    cQuery += "     DESCR_PI, "
    cQuery += "     PRODUZIR_PI, "
    cQuery += "     SALDO_PI, "
    cQuery += "     QTD_EMP_PI, "
    cQuery += "     OP, "
    cQuery += "     COD_RECURSO, "
    cQuery += "     RECURSO "
    cQuery += " FROM ( "
    cQuery += "     SELECT "
    cQuery += "         COD_PA, "
    cQuery += "         DESCR_PA, "
    cQuery += "         LOTE_PA, "
    cQuery += "         C2_QUJE AS QTD_PRODUZIDA, "
    cQuery += "         C9_QTDLIB AS RESERVA_PEDIDOS, "
    cQuery += "         PRODUZIR PRODUZIR_PA, "
    cQuery += "         COD_PI, "
    cQuery += "         DESCR_PI, "
    cQuery += "         SALDO_PI - LOTE_PA AS PRODUZIR_PI, "
    cQuery += "         SALDO_PI, "
    cQuery += "         B2_QEMP QTD_EMP_PI, "
    cQuery += "         B1_TIPO AS TIPO_PI, "
    cQuery += "         ( "
    cQuery += "             SELECT "
    cQuery += "                 TOP 1(C2OP.C2_NUM + C2OP.C2_ITEM + C2OP.C2_SEQUEN) "
    cQuery += "             FROM "+RetSqlName("SC2")+" C2OP "
    cQuery += "             WHERE "
    cQuery += "             C2OP.D_E_L_E_T_ = ' ' "
    cQuery += "             AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery += "             AND C2OP.C2_PRODUTO = COD_PI "
    cQuery += "             AND C2OP.C2_DATRF = ' ' "
    cQuery += "             ORDER BY "
    cQuery += "                 C2OP.C2_NUM + C2OP.C2_ITEM + C2OP.C2_SEQUEN DESC "
    cQuery += "         ) AS OP, "
    cQuery += "         H1_CODIGO AS COD_RECURSO, "
    cQuery += "         H1_DESCRI AS RECURSO "
    cQuery += " FROM ( "
    cQuery += "         SELECT "
    cQuery += "             C9_PRODUTO COD_PA, "
    cQuery += "             DESCR_PA, "
    cQuery += "             ( "
    cQuery += "                 SELECT "
    cQuery += "                     TOP 1 C2_QUANT "
    cQuery += "                 FROM "+RetSqlName("SC2")+" "
    cQuery += "                 WHERE "
    cQuery += "                     C2_PRODUTO = C9_PRODUTO "
    cQuery += "                     AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery += "                     AND SC2010.D_E_L_E_T_ = ' ' "
    cQuery += "                     AND C2_DATRF = ' ' "
    cQuery += "                 ORDER BY "
    cQuery += "                     C2_NUM + C2_SEQUEN + C2_ITEM DESC "
    cQuery += "             ) AS LOTE_PA, "
    cQuery += "             PRODUZIR, "
    cQuery += "             C9_QTDLIB, "
    cQuery += "             G1_COMP COD_PI, "
    cQuery += "             B1PI.B1_DESC AS DESCR_PI, "
    cQuery += "             B1PI.B1_TIPO, "
    cQuery += "             B2PI.B2_QATU AS SALDO_PI, "
    cQuery += "             B2_QEMP "
    cQuery += "         FROM ( "
    cQuery += "                 SELECT "
    cQuery += "                     C9_PRODUTO, "
    cQuery += "                     SB1.B1_DESC AS DESCR_PA, "
    cQuery += "                     B1_GRUPO, "
    cQuery += "                     SUM(C9_QTDLIB) C9_QTDLIB, "
    cQuery += "                     B2_QATU, "
    cQuery += "                     B2_RESERVA,(B2_QATU - B2_RESERVA) AS DISPONIVEL, "
    cQuery += "                     (B2_QATU - B2_RESERVA) -(SUM(C9_QTDLIB)) AS PRODUZIR, "
    cQuery += "                     CASE "
    cQuery += "                       WHEN B1_TIPO <> 'ME' THEN ( "
    cQuery += "                         SELECT "
    cQuery += "                           TOP 1 H1_CODIGO "
    cQuery += "                         FROM "+RetSqlName("SG2")+" G2  "
    cQuery += "                         INNER JOIN "+RetSqlName("SH1")+" H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "                         WHERE "
    cQuery += "                           G2.D_E_L_E_T_ = ' ' "
    cQuery += "                           AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "                           AND G2_OPERAC LIKE 'X%' "
    cQuery += "                           OR G2_OPERAC = 'SZ' "
    cQuery += "                           AND G2.G2_PRODUTO = C9_PRODUTO "
    cQuery += "                           AND G2_CODIGO = B1_OPERPAD "
    cQuery += "                         GROUP BY "
    cQuery += "                           H1_CODIGO "
    cQuery += "                       ) "
    cQuery += "                       WHEN B1_TIPO = 'ME' THEN 'ME' "
    cQuery += "                     END COD_RECURSO, "
    cQuery += "                     CASE "
    cQuery += "                       WHEN B1_TIPO <> 'ME' THEN ( "
    cQuery += "                         SELECT "
    cQuery += "                           TOP 1 H1_DESCRI "
    cQuery += "                         FROM "+RetSqlName("SG2")+" G2  "
    cQuery += "                         INNER JOIN "+RetSqlName("SH1")+" H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "                         WHERE "
    cQuery += "                           G2.D_E_L_E_T_ = ' ' "
    cQuery += "                           AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "                           AND G2_OPERAC LIKE 'X%' "
    cQuery += "                           OR G2_OPERAC = 'SZ' "
    cQuery += "                           AND G2.G2_PRODUTO = C9_PRODUTO "
    cQuery += "                           AND G2_CODIGO = B1_OPERPAD "
    cQuery += "                         GROUP BY "
    cQuery += "                           H1_DESCRI "
    cQuery += "                       ) "
    cQuery += "                       WHEN B1_TIPO = 'ME' THEN 'PRODUTO ME' "
    cQuery += "                       ELSE 'VER' "
    cQuery += "                     END RECURSO, "
    cQuery += "                     B1_OPERPAD, "
    cQuery += "                     B1_REVATU "
    cQuery += "         FROM "+RetSqlName("SC9")+" "
    cQuery += "             INNER JOIN "+RetSqlName("SB2")+" SB2  ON B2_FILIAL = C9_FILIAL "
    cQuery += "               AND B2_COD = C9_PRODUTO "
    cQuery += "               AND B2_LOCAL = C9_LOCAL "
    cQuery += "               AND SB2.D_E_L_E_T_ <> '*' "
    cQuery += "             INNER JOIN "+RetSqlName("SC6")+" SC6  ON C6_FILIAL = C9_FILIAL "
    cQuery += "               AND C6_NUM = C9_PEDIDO "
    cQuery += "               AND C6_ITEM = C9_ITEM "
    cQuery += "               AND SC6.D_E_L_E_T_ <> '*' "
    cQuery += "             INNER JOIN "+RetSqlName("SF4")+" SF4  ON F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery += "               AND F4_CODIGO = C6_TES "
    cQuery += "               AND F4_ESTOQUE = 'S' "
    cQuery += "               AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += "             INNER JOIN "+RetSqlName("SB1")+" SB1  ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "               AND B1_COD = C9_PRODUTO "
    cQuery += "               AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "             INNER JOIN "+RetSqlName("SC5")+" SC5  ON C5_FILIAL = C9_FILIAL "
    cQuery += "               AND C5_NUM = C9_PEDIDO "
    cQuery += "               AND SC5.D_E_L_E_T_ <> '*' "
    cQuery += "             INNER JOIN "+RetSqlName("SA1")+" SA1  ON A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery += "               AND A1_COD = C5_CLIENTE "
    cQuery += "               AND A1_LOJA = C5_LOJACLI " 
    cQuery += "               AND SA1.D_E_L_E_T_ <> '*' "
    cQuery += "         WHERE "
    cQuery += "             C9_FILIAL = '"+xFilial("SC9")+"' "
    cQuery += "             AND C9_BLEST <> ' ' "
    cQuery += "             AND C9_NFISCAL = ' ' "
    cQuery += "             AND C9_BLCRED = ' ' "
    cQuery += "             AND C6_ENTREG BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
    cQuery += "             AND C6_CLI BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
    cQuery += "             AND C6_PRODUTO BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
    cQuery += "             AND SC9010.D_E_L_E_T_ <> '*' "
    cQuery += "         GROUP BY "
    cQuery += "             C9_PRODUTO, "
    cQuery += "             SB1.B1_DESC, "
    cQuery += "             B2_QATU, "
    cQuery += "             B2_RESERVA, "
    cQuery += "             B2_SALPEDI, "
    cQuery += "             B1_OPERPAD, "
    cQuery += "             B1_TIPO, "
    cQuery += "             B1_GRUPO, "
    cQuery += "             B1_OPERPAD, "
    cQuery += "             B1_REVATU "
    cQuery += "         HAVING "
    cQuery += "             (B2_QATU - B2_RESERVA) -(SUM(C9_QTDLIB)) < '0' "
    cQuery += "       ) AS A "
    cQuery += "       LEFT OUTER JOIN "+RetSqlName("SG1")+" G1 ON G1_COD = C9_PRODUTO "
    cQuery += "         AND B1_REVATU BETWEEN G1_REVINI "
    cQuery += "         AND G1_REVFIM "
    cQuery += "       LEFT OUTER JOIN "+RetSqlName("SB1")+" B1PI ON B1_COD = G1_COMP "
    cQuery += "         AND B1PI.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "         AND B1PI.D_E_L_E_T_ = ' ' "
    cQuery += "       LEFT OUTER JOIN "+RetSqlName("SB2")+" B2PI ON B2_COD = G1_COMP "
    cQuery += "         AND B1PI.B1_LOCPAD = B2_LOCAL "
    cQuery += "         AND B2PI.D_E_L_E_T_ = ' ' "
    cQuery += "         AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery += "       WHERE "
    cQuery += "         B1PI.B1_TIPO IN ('PI', 'PS', 'PA') "
    cQuery += "         AND G1.D_E_L_E_T_ = ' ' "
    cQuery += "       GROUP BY "
    cQuery += "         C9_PRODUTO, "
    cQuery += "         DESCR_PA, "
    cQuery += "         B1_DESC, "
    cQuery += "         PRODUZIR, "
    cQuery += "         G1_COMP, "
    cQuery += "         C9_QTDLIB, "
    cQuery += "         B2PI.B2_QATU, "
    cQuery += "         B2_QEMP, "
    cQuery += "         B1PI.B1_TIPO "
    cQuery += "     ) AS B "
    cQuery += " LEFT OUTER JOIN "+RetSqlName("SC2")+" C2 ON C2_PRODUTO = COD_PI "
    cQuery += "   AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery += "   AND C2.D_E_L_E_T_ = '  ' "
    cQuery += "   AND C2_DATRF = ' ' "
    cQuery += " LEFT OUTER JOIN "+RetSqlName("SG2")+" G2 ON G2_PRODUTO = C2_PRODUTO "
    cQuery += "   AND G2_FILIAL = '"+xFilial("SG2")+"' "
    cQuery += "   AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "   AND G2.G2_MSBLQL <> '1' "
    cQuery += "   AND G2_OPERAC <> 'RT' "
    cQuery += " LEFT OUTER JOIN "+RetSqlName("SH1")+" H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "   AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "   AND H1_FILIAL = '"+xFilial("SH1")+"' "
    cQuery += "   ) AS TESTE "
    cQuery += " WHERE "
    cQuery += "   PRODUZIR_PI < 0 "
    cQuery += " GROUP BY "
    cQuery += "   COD_PA, "
    cQuery += "   DESCR_PA, "
    cQuery += "   LOTE_PA, "
    cQuery += "   COD_PI, "
    cQuery += "   DESCR_PI, "
    cQuery += "   OP, "
    cQuery += "   COD_RECURSO, "
    cQuery += "   RECURSO, "
    cQuery += "   LOTE_PA, "
    cQuery += "   QTD_PRODUZIDA, "
    cQuery += "   RESERVA_PEDIDOS, "
    cQuery += "   PRODUZIR_PA, "
    cQuery += "   PRODUZIR_PI, "
    cQuery += "   SALDO_PI, "
    cQuery += "   QTD_EMP_PI "
    
    If (MV_PAR07 ==2)
            cQuery += "    HAVING "
            cQuery += "    (AVG(SALDO_PI) -(SUM(RESERVA_PEDIDOS)))<0 "
    EndIf

    /*cQuery += "SELECT "
    cQuery += "COD_PA, "
    cQuery += "LOTE_ECONOMICO, "
    cQuery += "SUM(SALDO_PA) SALDO_PA, "
    cQuery += "SUM(RESERVA_PA) RESERVA_PA, "
    cQuery += "SUM(SALDO_PEDIDOS) QTD_LIB, "
    cQuery += "(AVG(SALDO_PI) - SUM(RESERVA_PA)) AS DISPONIVEL, "
    cQuery += "COD_PI, "
    cQuery += "AVG(SALDO_PI) SALDO_PI, "
    cQuery += "((AVG(SALDO_PI) -(SUM(SALDO_PEDIDOS)))) AS PRODUZIR, "
    cQuery += "CASE "
    cQuery += "  WHEN ( "
    cQuery += "    SELECT "
    cQuery += "      TOP 1 G2_RECURSO "
    cQuery += "    FROM SG2010 G2 "
    cQuery += "    INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "    WHERE "
    cQuery += "      G2_PRODUTO = COD_PI "
    cQuery += "      AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "      AND H1_FILIAL = ' ' "
    cQuery += "      AND G2_FILIAL = ' ' "
    cQuery += "      AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "      AND G2.G2_MSBLQL <> '1' "
    cQuery += "    ORDER BY "
    cQuery += "      G2_OPERAC DESC "
    cQuery += "  ) IS NULL THEN 'SEM OPERACAO' "
    cQuery += "  ELSE ( "
    cQuery += "    SELECT "
    cQuery += "      TOP 1 G2_RECURSO "
    cQuery += "    FROM SG2010 G2 "
    cQuery += "    INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "    WHERE "
    cQuery += "      G2_PRODUTO = COD_PI "
    cQuery += "      AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "      AND H1_FILIAL = ' ' "
    cQuery += "      AND G2_FILIAL = ' ' "
    cQuery += "      AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "      AND G2.G2_MSBLQL <> '1' "
    cQuery += "    ORDER BY "
    cQuery += "      G2_OPERAC DESC "
    cQuery += "  ) "
    cQuery += "END AS COD_RECURSO, "
    cQuery += "CASE "
    cQuery += "  WHEN ( "
    cQuery += "    SELECT "
    cQuery += "      TOP 1 G2_RECURSO "
    cQuery += "    FROM SG2010 G2 "
    cQuery += "    INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "    WHERE "
    cQuery += "      G2_PRODUTO = COD_PI "
    cQuery += "      AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "      AND H1_FILIAL = ' ' "
    cQuery += "      AND G2_FILIAL = ' ' "
    cQuery += "      AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "      AND G2.G2_MSBLQL <> '1' "
    cQuery += "    ORDER BY "
    cQuery += "      G2_OPERAC DESC "
    cQuery += "  ) IS NULL THEN 'SEM OPERACAO CADASTRADA' "
    cQuery += "  ELSE ( "
    cQuery += "    SELECT "
    cQuery += "      TOP 1 H1_DESCRI "
    cQuery += "    FROM SG2010 G2 "
    cQuery += "    INNER JOIN SH1010 H1 ON H1_CODIGO = G2_RECURSO "
    cQuery += "    WHERE "
    cQuery += "      G2_PRODUTO = COD_PI "
    cQuery += "      AND H1.D_E_L_E_T_ = ' ' "
    cQuery += "      AND H1_FILIAL = ' ' "
    cQuery += "      AND G2_FILIAL = ' ' "
    cQuery += "      AND G2.D_E_L_E_T_ = ' ' "
    cQuery += "      AND G2.G2_MSBLQL <> '1' "
    cQuery += "    ORDER BY "
    cQuery += "      G2_OPERAC DESC "
    cQuery += "  ) "
    cQuery += "END AS RECURSO, "
    cQuery += "DESCRICAO_PA, "
    cQuery += "DESCRICAO_PI "
    cQuery += "FROM( "
    cQuery += "  SELECT "
    cQuery += "    C9_PRODUTO COD_PA, "
    cQuery += "    SB1.B1_DESC AS DESCRICAO_PA, "
    cQuery += "    SB1.B1_LE AS LOTE_ECONOMICO, "
    cQuery += "    SG1.G1_COMP AS COD_PI, "
    cQuery += "    SB12.B1_DESC DESCRICAO_PI, "
    cQuery += "    SUM(C9_QTDLIB) AS SALDO_PEDIDOS, "
    cQuery += "    (SB2.B2_QATU) AS SALDO_PA, "
    cQuery += "    (SB2.B2_RESERVA) AS RESERVA_PA, "
    cQuery += "    AVG(SB22.B2_QATU) AS SALDO_PI, "
    cQuery += "    (SUM(SB2.B2_QATU) - SUM(SB2.B2_RESERVA)) AS DISPONIVEL, "
    cQuery += "    ( "
    cQuery += "      ( "
    cQuery += "        (SUM(SB2.B2_QATU) -(SUM(SB2.B2_RESERVA))) -(SUM(C9_QTDLIB)) "
    cQuery += "      ) "
    cQuery += "    ) AS PRODUZIR_PA, "
    cQuery += "    ' ' AS COD_RECURSO, "
    cQuery += "    ' ' AS RECURSO "
    cQuery += "  FROM SC9010 SC9  "
    cQuery += "  INNER JOIN SB2010 SB2  ON B2_FILIAL = C9_FILIAL "
    cQuery += "    AND B2_COD = C9_PRODUTO "
    cQuery += "    AND B2_LOCAL = C9_LOCAL "
    cQuery += "    AND SB2.D_E_L_E_T_ <> '*' "
    cQuery += "  INNER JOIN SC6010 SC6  ON C6_FILIAL = C9_FILIAL "
    cQuery += "    AND C6_NUM = C9_PEDIDO "
    cQuery += "    AND C6_ITEM = C9_ITEM "
    cQuery += "    AND SC6.D_E_L_E_T_ <> '*' "
    cQuery += "  INNER JOIN SF4010 SF4  ON F4_FILIAL = ' ' "
    cQuery += "    AND F4_CODIGO = C6_TES "
    cQuery += "    AND F4_ESTOQUE = 'S' "
    cQuery += "    AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += "  INNER JOIN SB1010 SB1  ON B1_FILIAL = ' ' "
    cQuery += "    AND B1_COD = C9_PRODUTO "
    cQuery += "    AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "  INNER JOIN SC5010 SC5  ON C5_FILIAL = C9_FILIAL "
    cQuery += "    AND C5_NUM = C9_PEDIDO "
    cQuery += "    AND SC5.D_E_L_E_T_ <> '*' "
    cQuery += "  INNER JOIN SA1010 SA1  ON A1_FILIAL = ' ' "
    cQuery += "    AND A1_COD = C5_CLIENTE "
    cQuery += "    AND A1_LOJA = C5_LOJACLI "
    cQuery += "    AND SA1.D_E_L_E_T_ <> '*' "
    cQuery += "  INNER JOIN SG1010 SG1  ON G1_COD = C9_PRODUTO "
    cQuery += "    AND G1_FILIAL = ' ' "
    cQuery += "    AND SG1.D_E_L_E_T_ = ' ' "
    cQuery += "    AND SB1.B1_REVATU BETWEEN SG1.G1_REVINI "
    cQuery += "    AND SG1.G1_REVFIM "
    cQuery += "  INNER JOIN SB1010 SB12  ON SB12.B1_FILIAL = ' ' "
    cQuery += "    AND SB12.B1_COD = G1_COMP "
    cQuery += "    AND SB12.D_E_L_E_T_ <> '*' "
    cQuery += "    AND SB12.B1_TIPO IN ('PI') "
    cQuery += "  INNER JOIN SB2010 SB22  ON SB22.B2_FILIAL = '01' "
    cQuery += "    AND SB22.B2_COD = G1_COMP "
    cQuery += "    AND SB22.B2_LOCAL = SB12.B1_LOCPAD "
    cQuery += "    AND SB22.D_E_L_E_T_ <> '*'  "
    cQuery += "  WHERE "
    cQuery += "    C9_FILIAL = '01' "
    cQuery += "    AND C9_BLEST <> ' ' "
    cQuery += "    AND C9_NFISCAL = ' ' "
    cQuery += "    AND C9_BLCRED = ' ' "
    cQuery += "    AND C6_ENTREG BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
    cQuery += "    AND C6_CLI BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
    cQuery += "    AND C6_PRODUTO BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
    cQuery += "    AND SC9.D_E_L_E_T_ <> '*' "
    cQuery += "  GROUP BY "
    cQuery += "    G1_COMP, "
    cQuery += "    C9_PRODUTO, "
    cQuery += "    SB2.B2_QATU, "
    cQuery += "    SB1.B1_DESC, "
    cQuery += "    SB2.B2_RESERVA, "
    cQuery += "    SB12.B1_DESC, "
    cQuery += "    SB1.B1_LE "
    cQuery += ") AS T "
    cQuery += "GROUP BY "
    cQuery += "COD_PI, "
    cQuery += "DESCRICAO_PI, "
    cQuery += "COD_RECURSO, "
    cQuery += "RECURSO, "
    cQuery += "COD_PA, "
    cQuery += "DESCRICAO_PA, "
    cQuery += "LOTE_ECONOMICO "*/


    /*If (MV_PAR07 ==2)
            cQuery += "    HAVING "
            cQuery += "    (AVG(SALDO_PI) -(SUM(SALDO_PEDIDOS)))<0 "
    EndIf*/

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

        oSection1:CELL("COD_PA"):SetBlock({|| QRY->COD_PA })
        oSection1:CELL("DESCR_PA"):SetBlock({|| QRY->DESCR_PA })
        oSection1:CELL("LOTE_PA"):SetBlock({|| QRY->LOTE_PA })
        oSection1:CELL("QTD_PRODUZIDA"):SetBlock({|| QRY->QTD_PRODUZIDA})
        oSection1:CELL("RESERVA_PEDIDOS"):SetBlock({|| QRY->RESERVA_PEDIDOS })
        oSection1:CELL("PRODUZIR_PA"):SetBlock({|| QRY->PRODUZIR_PA })
        oSection1:CELL("COD_PI"):SetBlock({|| QRY->COD_PI })
        oSection1:CELL("DESCR_PI" ):SetBlock({|| QRY->DESCR_PI })
        oSection1:CELL("PRODUZIR_PI"):SetBlock({|| QRY->PRODUZIR_PI })
        oSection1:CELL("SALDO_PI"):SetBlock({|| QRY->SALDO_PI })
        oSection1:CELL("QTD_EMP_PI"):SetBlock({|| QRY->QTD_EMP_PI })
        oSection1:CELL("OP"):SetBlock({|| QRY->OP })
        oSection1:CELL("COD_RECURSO"):SetBlock({|| QRY->COD_RECURSO })
        oSection1:CELL("RECURSO"):SetBlock({|| QRY->RECURSO })

        oSection1:PrintLine()
    	QRY->(dbSkip())
		
	End
    oSection1:Finish()
    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Data Emiss„o Inicial"	 ,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Emiss„o Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Data Emiss„o Final"	 ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Emiss„o Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Cliente de"	 	     ,"","","mv_ch3","C",15,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Cliente atÈ"	 	     ,"","","mv_ch4","C",15,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Produto de"	 	 	 ,"","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Produto atÈ"	 	 	 ,"","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Apenas Negativo?"      ,"","","mv_ch7","N",15,0,1,"C","","","","","mv_par07","N„o","","","","Sim","","","","","","","","","","","",{"Trazer apenas quantidade negativa?"},{""},{""})
    
Return