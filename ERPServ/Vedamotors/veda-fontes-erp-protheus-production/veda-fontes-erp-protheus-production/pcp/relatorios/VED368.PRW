#include "protheus.ch"
#include "topconn.ch"
#include "tbiConn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED368    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  16/11/20∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria estrutura do relatÛrio                                 ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED368()
**********************
Local oReport
Local cPerg	:= 'VED368'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED368',"Lotes de producao",,{|oReport| PrintReport(oReport)},"Lotes de producao")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Lotes de producao",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"COD_PAI"	    ,"QRY","CÛdigo"	   		    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_PAI"		,"QRY","DecriÁ„o"	   		,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_UM"		    ,"QRY","Un. Med."	   	    ,,3,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_GRUPO"		,"QRY","Grupo"	   	        ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_TIPO"		,"QRY","Tipo"	   	        ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_PAI"		,"QRY","Saldo Atual"	   	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"LM_PAI"		    ,"QRY","Lote Minimo"	    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PRODUZIR"		,"QRY","Qtde. Produzir"	    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RECURSO"	    ,"QRY","Recurso"	   	    ,"",15,.F.,/*{|| code-block de impressao }*/)
    
    TRFunction():New(oSection1:Cell("PRODUZIR"),"PRODUZIR","SUM",,,				 	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery    := ""
  
    /*cQuery+=" SELECT COD_PAI, "
    cQuery+="   DESC_PAI, "
    cQuery+="   B1_UM, "
    cQuery+="   B1_GRUPO, "
    cQuery+="   B1_TIPO, "
    cQuery+="   SALDO_PAI, "
    cQuery+="   LM_PAI, "
    cQuery+="   CASE "
    cQuery+="     WHEN B1_UM = 'ML' THEN (1000 * SALDO_PAI) - SUM(PRODUZIR_PAI * 1000) "
    cQuery+="     ELSE SALDO_PAI - SUM(PRODUZIR_PAI) "
    cQuery+="   END PRODUZIR, "
    cQuery+="   ( "
    cQuery+="     SELECT TOP 1 G2_RECURSO "
    cQuery+="     FROM SG2010 "
    cQuery+="     WHERE G2_PRODUTO = COD_PAI "
    cQuery+="       AND B1_OPERPAD = G2_CODIGO "
    cQuery+="       AND G2_FILIAL = '"+xFilial("SG2")+"' "
    cQuery+="       AND D_E_L_E_T_ = ' ' "
    cQuery+="     ORDER BY G2_OPERAC "
    cQuery+="   ) RECURSO  "
    cQuery+=" FROM ( "
    cQuery+="     SELECT C9_PRODUTO, "
    cQuery+="       DESC_PA, "
    cQuery+="       B1_TIPO, "
    cQuery+="       B1_GRUPO, "
    cQuery+="       B1_UM, "
    cQuery+="       B1_OPERPAD, "
    cQuery+="       C9_QTDLIB, "
    cQuery+="       SALDO_PA, "
    cQuery+="       RESERVA_PA, "
    cQuery+="       MULTIPLO_PA, "
    cQuery+="       LM_PA, "
    cQuery+="       DISPONIVEL, "
    cQuery+="       PRODUZIR, "
    cQuery+="       LOTE_PRODUCAO, "
    cQuery+="       COD_PAI, "
    cQuery+="       DESC_PAI, "
    cQuery+="       B2_QATU SALDO_PAI, "
    cQuery+="       B1_LM LM_PAI, "
    cQuery+="       (LOTE_PRODUCAO * -1)*QTD_PAI AS PRODUZIR_PAI "
    cQuery+="     FROM ( "
    cQuery+="         SELECT C9_PRODUTO, "
    cQuery+="           B1_DESC DESC_PA, "
    cQuery+="           B1_GRUPO GRUPO_PA, "
    cQuery+="           SUM(C9_QTDLIB) C9_QTDLIB, "
    cQuery+="           B2_QATU SALDO_PA, "
    cQuery+="           B2_RESERVA RESERVA_PA, "
    cQuery+="           CASE "
    cQuery+="             WHEN B1_LM = 0 THEN 1 "
    cQuery+="             WHEN B1_LM = 1 THEN 1 "
    cQuery+="             ELSE CAST( "
    cQuery+="               CEILING( "
    cQuery+="                 CAST( "
    cQuery+="                   (((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) * -1) AS FLOAT "
    cQuery+="                 ) / B1_LM "
    cQuery+="               ) AS NUMERIC( 18, 2) "
    cQuery+="             ) "
    cQuery+="           END AS MULTIPLO_PA, "
    cQuery+="           B1_LM LM_PA, "
    cQuery+="           (B2_QATU - B2_RESERVA) AS DISPONIVEL, "
    cQuery+="           ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) AS PRODUZIR, "
    cQuery+="           CASE "
    cQuery+="             WHEN B1_LM = 0 THEN ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) * -1 "
    cQuery+="             WHEN ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB)) * -1) <= B1_LM THEN B1_LM * -1 "
    cQuery+="             WHEN B1_LM < ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB)) * -1) THEN ( "
    cQuery+="               CAST( "
    cQuery+="                 CEILING( "
    cQuery+="                   CAST( "
    cQuery+="                     (((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) * -1) AS FLOAT "
    cQuery+="                   ) / B1_LM "
    cQuery+="                 ) AS NUMERIC(18, 2) "
    cQuery+="               ) * B1_LM "
    cQuery+="             ) * -1 "
    cQuery+="           END AS LOTE_PRODUCAO "
    cQuery+="         FROM "+RetSqlName("SC9")+" "
    cQuery+="           INNER JOIN "+RetSqlName("SB2")+" SB2 ON B2_FILIAL = C9_FILIAL "
    cQuery+="           AND B2_COD = C9_PRODUTO "
    cQuery+="           AND B2_LOCAL = C9_LOCAL "
    cQuery+="           AND SB2.D_E_L_E_T_ <> '*' "
    cQuery+="           INNER JOIN "+RetSqlName("SC6")+" SC6 ON C6_FILIAL = C9_FILIAL "
    cQuery+="           AND C6_NUM = C9_PEDIDO "
    cQuery+="           AND C6_ITEM = C9_ITEM "
    cQuery+="           AND SC6.D_E_L_E_T_ <> '*' "
    cQuery+="           INNER JOIN "+RetSqlName("SF4")+" SF4 ON F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery+="           AND F4_CODIGO = C6_TES "
    cQuery+="           AND F4_ESTOQUE = 'S' "
    cQuery+="           AND SF4.D_E_L_E_T_ <> '*' "
    cQuery+="           INNER JOIN "+RetSqlName("SB1")+" SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="           AND B1_COD = C9_PRODUTO "
    cQuery+="           AND B1_TIPO <> 'ME' "
    cQuery+="           AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+="           INNER JOIN "+RetSqlName("SC5")+" SC5 ON C5_FILIAL = C9_FILIAL "
    cQuery+="           AND C5_NUM = C9_PEDIDO "
    cQuery+="           AND SC5.D_E_L_E_T_ <> '*' "
    cQuery+="           INNER JOIN "+RetSqlName("SA1")+" SA1 ON A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery+="           AND A1_COD = C5_CLIENTE "
    cQuery+="           AND A1_LOJA = C5_LOJACLI "
    cQuery+="           AND SA1.D_E_L_E_T_ <> '*' "
    cQuery+="           INNER JOIN "+RetSqlName("SX5")+" SX5 ON X5_FILIAL = '"+xFilial("SX5")+"' "
    cQuery+="           AND X5_TABELA = 'ZY' "
    cQuery+="           AND X5_DESCSPA = A1_CTAREC "
    cQuery+="           AND X5_CHAVE BETWEEN 'OATIVO' AND 'VINDUS' "
    cQuery+="           AND SX5.D_E_L_E_T_ <> '*' "
    cQuery+="         WHERE C9_FILIAL = '"+xFilial("SC9")+"' "
    cQuery+="           AND C9_BLEST <> ' ' "
    cQuery+="           AND C9_NFISCAL = ' ' "
    cQuery+="           AND C9_BLCRED = ' ' "
    cQuery+="           AND C6_ENTREG BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="           AND C6_CLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="           AND C6_NUM BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+="           AND C9_PRODUTO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
    cQuery+="           AND SC9010.D_E_L_E_T_ <> '*' "
    cQuery+="         GROUP BY C9_PRODUTO, "
    cQuery+="           B1_DESC, "
    cQuery+="           B2_QATU, "
    cQuery+="           B2_RESERVA, "
    cQuery+="           B2_SALPEDI, "
    cQuery+="           B1_OPERPAD, "
    cQuery+="           B1_TIPO, "
    cQuery+="           B1_GRUPO, "
    cQuery+="           B1_LM, "
    cQuery+="           B1_UM, "
    cQuery+="           B1_OPERPAD "
    cQuery+="         HAVING (B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB)) < '0' "
    cQuery+="       ) AS PA "
    cQuery+="       INNER JOIN V_BI_PI2 ON CODIGO = C9_PRODUTO "
    cQuery+="       INNER JOIN "+RetSqlName("SB1")+" B1COMP ON B1COMP.B1_COD = COD_PAI "
    cQuery+="       AND B1COMP.D_E_L_E_T_ = ' ' "
    cQuery+="       AND B1COMP.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="       AND B1_FANTASM <> 'S' "
    cQuery+="       AND B1_TIPO NOT IN ('MF', 'BN', 'MO', 'MC', 'AP', 'MP') "
    cQuery+="       AND NIVEL IN ('1', '2') "
    cQuery+="       LEFT OUTER JOIN "+RetSqlName("SB2")+" B22 ON B22.B2_COD = COD_PAI "
    cQuery+="       AND B22.B2_LOCAL = B1_LOCPAD "
    cQuery+="       AND B22.B2_FILIAL = '"+xFilial("SC9")+"' "
    cQuery+="       AND B22.D_E_L_E_T_ = ' ' "
    cQuery+="     WHERE C9_PRODUTO <> COD_PAI "
    cQuery+="     GROUP BY C9_PRODUTO, "
    cQuery+="       DESC_PA, "
    cQuery+="       B1_GRUPO, "
    cQuery+="       C9_QTDLIB, "
    cQuery+="       SALDO_PA, "
    cQuery+="       RESERVA_PA, "
    cQuery+="       MULTIPLO_PA, "
    cQuery+="       LM_PA, "
    cQuery+="       DISPONIVEL, "
    cQuery+="       PRODUZIR, "
    cQuery+="       LOTE_PRODUCAO, "
    cQuery+="       COD_PAI, "
    cQuery+="       DESC_PAI, "
    cQuery+="       B2_QATU, "
    cQuery+="       B1_LM, "
    cQuery+="       B1_UM, "
    cQuery+="       B1_OPERPAD, "
    cQuery+="       B1_TIPO, "
        cQuery+="   QTD_PAI "
    cQuery+="     HAVING (COALESCE(B22.B2_QATU, 0)) < (LOTE_PRODUCAO) * -1 "
    cQuery+="   ) AS TAB "
    cQuery+=" GROUP BY COD_PAI, "
    cQuery+="   DESC_PAI, "
    cQuery+="   SALDO_PAI, "
    cQuery+="   LM_PAI, "
    cQuery+="   B1_UM, "
    cQuery+="   B1_OPERPAD, "
    cQuery+="   B1_TIPO, "
    cQuery+="   B1_GRUPO "*/

    // comentado dia 06/05/2025.
    // Substituido pela query abaixo
    // cQuery+=" SELECT TAB2.COD_PAI, "
    // cQuery+="     TAB2.DESC_PAI, "
    // cQuery+="     TAB2.B1_UM, "
    // cQuery+="     TAB2.B1_GRUPO, "
    // cQuery+="     TAB2.B1_TIPO, "
    // cQuery+="     TAB2.SALDO_PAI, "
    // cQuery+="     TAB2.LM_PAI, "
    // cQuery+="     TAB2.PRODUZIR, "
    // cQuery+="     TAB2.RECURSO "
    // cQuery+=" FROM ( "
    // cQuery+="         SELECT TAB.COD_PAI, "
    // cQuery+="             TAB.DESC_PAI, "
    // cQuery+="             B1_UM, "
    // cQuery+="             B1_GRUPO, "
    // cQuery+="             B1_TIPO, "
    // cQuery+="             SALDO_PAI, "
    // cQuery+="             LM_PAI, "
    // cQuery+="             CASE "
    // cQuery+="                 WHEN B1_UM = 'ML' THEN (1000 * SALDO_PAI) - (1000 *(SUM(PRODUZIR_PAI))) "
    // cQuery+="                 ELSE SALDO_PAI - (SUM(PRODUZIR_PAI)) "
    // cQuery+="             END PRODUZIR, "
    // cQuery+="             ( "
    // cQuery+="                 SELECT TOP 1 G2_RECURSO "
    // cQuery+="                 FROM "+RetSqlName("SG2")+" "
    // cQuery+="                 WHERE G2_PRODUTO = TAB.COD_PAI "
    // cQuery+="                     AND B1_OPERPAD = G2_CODIGO "
    // cQuery+="                     AND G2_FILIAL = '"+xFilial("SG2")+"' "
    // cQuery+="                     AND D_E_L_E_T_ = ' ' "
    // cQuery+="                 ORDER BY G2_OPERAC "
    // cQuery+="             ) RECURSO "
    // cQuery+="         FROM ( "
    // //-----------------AS TAB
    // cQuery+="                 SELECT C9_PRODUTO, "
    // cQuery+="                     DESC_PA, "
    // cQuery+="                     B1_TIPO, "
    // cQuery+="                     B1_GRUPO, "
    // cQuery+="                     B1_UM, "
    // cQuery+="                     B1_OPERPAD, "
    // cQuery+="                     C9_QTDLIB, "
    // cQuery+="                     SALDO_PA, "
    // cQuery+="                     RESERVA_PA, "
    // cQuery+="                     MULTIPLO_PA, "
    // cQuery+="                     LM_PA, "
    // cQuery+="                     DISPONIVEL, "
    // cQuery+="                     QTD_PAI, "
    // cQuery+="                     QTD_PAI * PRODUZIR AS PRODUZIR, "
    // cQuery+="                     LOTE_PRODUCAO, "
    // cQuery+="                     COD_PAI, "
    // cQuery+="                     DESC_PAI, "
    // cQuery+="                     B2_QATU SALDO_PAI, "
    // cQuery+="                     B1_LM LM_PAI, "
    // cQuery+="                     (LOTE_PRODUCAO) * QTD_PAI AS PRODUZIR_PAI "
    // cQuery+="                 FROM ( "
    // //-----------as PA
    // cQuery+="                         SELECT C9_PRODUTO, "
    // cQuery+="                             B1_DESC DESC_PA, "
    // cQuery+="                             B1_GRUPO GRUPO_PA, "
    // cQuery+="                             SUM(C9_QTDLIB) C9_QTDLIB, "
    // cQuery+="                             B2_QATU SALDO_PA, "
    // cQuery+="                             B2_RESERVA RESERVA_PA, "
    // cQuery+="                             CASE "
    // cQuery+="                                 WHEN B1_LM = 0 THEN 1 "
    // cQuery+="                                 WHEN B1_LM = 1 THEN 1 "
    // cQuery+="                                 ELSE CAST( "
    // cQuery+="                                     CEILING( "
    // cQuery+="                                         CAST( "
    // cQuery+="                                             (((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) * -1) AS FLOAT "
    // cQuery+="                                         ) / B1_LM "
    // cQuery+="                                     ) AS NUMERIC(18, 2) "
    // cQuery+="                                 ) "
    // cQuery+="                             END AS MULTIPLO_PA, "
    // cQuery+="                             B1_LM LM_PA, "
    // cQuery+="                             (B2_QATU - B2_RESERVA) AS DISPONIVEL, "
    // cQuery+="                             ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) AS PRODUZIR, "
    // cQuery+="                             CASE "
    // cQuery+="                                 WHEN B1_LM IN ('0', '1') "
    // cQuery+="                                 AND ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) < 0 THEN ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) * -1 "
    // cQuery+="                                 WHEN B1_LM IN ('0', '1') "
    // cQuery+="                                 AND ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) > 0 THEN ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) "
    // cQuery+="                                 WHEN ((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) <= B1_LM "
    // cQuery+="                                 AND B1_LM NOT IN ('0', '1') THEN B1_LM * CAST( "
    // cQuery+="                                     CEILING( "
    // cQuery+="                                         CAST( "
    // cQuery+="                                             (((B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB))) * -1) AS FLOAT "
    // cQuery+="                                         ) / B1_LM "
    // cQuery+="                                     ) AS NUMERIC(18, 2) "
    // cQuery+="                                 ) "
    // cQuery+="                             END AS LOTE_PRODUCAO "
    // cQuery+="                         FROM "+RetSqlName("SC9")+"  "
    // cQuery+="                             INNER JOIN "+RetSqlName("SB2")+" SB2 ON B2_FILIAL = C9_FILIAL "
    // cQuery+="                             AND B2_COD = C9_PRODUTO "
    // cQuery+="                             AND B2_LOCAL = C9_LOCAL "
    // cQuery+="                             AND SB2.D_E_L_E_T_ <> '*' "
    // cQuery+="                             INNER JOIN "+RetSqlName("SC6")+"  SC6 ON C6_FILIAL = C9_FILIAL "
    // cQuery+="                             AND C6_NUM = C9_PEDIDO "
    // cQuery+="                             AND C6_ITEM = C9_ITEM "
    // cQuery+="                             AND SC6.D_E_L_E_T_ <> '*' "
    // cQuery+="                             INNER JOIN "+RetSqlName("SF4")+"  SF4 ON F4_FILIAL = '"+xFilial("SF4")+"' "
    // cQuery+="                             AND F4_CODIGO = C6_TES "
    // cQuery+="                             AND F4_ESTOQUE = 'S' "
    // cQuery+="                             AND SF4.D_E_L_E_T_ <> '*' "
    // cQuery+="                             INNER JOIN "+RetSqlName("SB1")+"  SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' "
    // cQuery+="                             AND B1_COD = C9_PRODUTO "
    // cQuery+="                             AND B1_TIPO <> 'ME' "
    // cQuery+="                             AND SB1.D_E_L_E_T_ <> '*' "
    // cQuery+="                             INNER JOIN "+RetSqlName("SC5")+"  SC5 ON C5_FILIAL = C9_FILIAL "
    // cQuery+="                             AND C5_NUM = C9_PEDIDO "
    // cQuery+="                             AND SC5.D_E_L_E_T_ <> '*' "
    // cQuery+="                             INNER JOIN "+RetSqlName("SA1")+"  SA1 ON A1_FILIAL = '"+xFilial("SA1")+"' "
    // cQuery+="                             AND A1_COD = C5_CLIENTE "
    // cQuery+="                             AND A1_LOJA = C5_LOJACLI "
    // cQuery+="                             AND SA1.D_E_L_E_T_ <> '*' "
    // cQuery+="                         WHERE C9_FILIAL = '"+xFilial("SC9")+"' "
    // cQuery+="                             AND C9_BLEST <> ' ' "
    // cQuery+="                             AND C9_NFISCAL = ' ' "
    // cQuery+="                             AND C9_BLCRED = ' ' "
    
    // cQuery+="                             AND C6_ENTREG BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    // cQuery+="                             AND C6_CLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    // cQuery+="                             AND C6_NUM BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    // cQuery+="                             AND C9_PRODUTO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "

    // cQuery+="                             AND SC9010.D_E_L_E_T_ <> '*' "
    // cQuery+="                         GROUP BY C9_PRODUTO, "
    // cQuery+="                             B1_DESC, "
    // cQuery+="                             B2_QATU, "
    // cQuery+="                             B2_RESERVA, "
    // cQuery+="                             B2_SALPEDI, "
    // cQuery+="                             B1_OPERPAD, "
    // cQuery+="                             B1_TIPO, "
    // cQuery+="                             B1_GRUPO, "
    // cQuery+="                             B1_LM, "
    // cQuery+="                             B1_UM, "
    // cQuery+="                             B1_OPERPAD "
    // cQuery+="                         HAVING (B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB)) < '0' "
    // cQuery+="                     ) AS PA "
    // cQuery+="                     INNER JOIN V_BI_PI2  ON CODIGO = C9_PRODUTO "
    // cQuery+="                     INNER JOIN "+RetSqlName("SB1")+"  B1COMP ON B1COMP.B1_COD = COD_PAI "
    // cQuery+="                     AND B1COMP.D_E_L_E_T_ = ' ' "
    // cQuery+="                     AND B1COMP.B1_FILIAL = '"+xFilial("SB1")+"' "
    // cQuery+="                     AND B1_FANTASM <> 'S' "
    // cQuery+="                     AND B1_TIPO NOT IN ('MF', 'BN', 'MO', 'MC', 'AP', 'MP') "
    // cQuery+="                     AND NIVEL IN ('1', '2') "
    // cQuery+="                     LEFT OUTER JOIN "+RetSqlName("SB2")+"  B22 ON B22.B2_COD = COD_PAI "
    // cQuery+="                     AND B22.B2_LOCAL = B1_LOCPAD "
    // cQuery+="                     AND B22.B2_FILIAL = '"+xFilial("SB2")+"' "
    // cQuery+="                     AND B22.D_E_L_E_T_ = ' ' "
    // cQuery+="                 WHERE C9_PRODUTO <> COD_PAI "
    // cQuery+="                 GROUP BY C9_PRODUTO, "
    // cQuery+="                     DESC_PA, "
    // cQuery+="                     B1_GRUPO, "
    // cQuery+="                     C9_QTDLIB, "
    // cQuery+="                     SALDO_PA, "
    // cQuery+="                     RESERVA_PA, "
    // cQuery+="                     MULTIPLO_PA, "
    // cQuery+="                     LM_PA, "
    // cQuery+="                     DISPONIVEL, "
    // cQuery+="                     PRODUZIR, "
    // cQuery+="                     LOTE_PRODUCAO, "
    // cQuery+="                     COD_PAI, "
    // cQuery+="                     DESC_PAI, "
    // cQuery+="                     B2_QATU, "
    // cQuery+="                     B1_LM, "
    // cQuery+="                     B1_UM, "
    // cQuery+="                     B1_OPERPAD, "
    // cQuery+="                     B1_TIPO, "
    // cQuery+="                     QTD_PAI "
    // cQuery+="             ) AS TAB "
    // cQuery+="         GROUP BY TAB.COD_PAI, "
    // cQuery+="             TAB.DESC_PAI, "
    // cQuery+="             SALDO_PAI, "
    // cQuery+="             LM_PAI, "
    // cQuery+="             B1_UM, "
    // cQuery+="             B1_OPERPAD, "
    // cQuery+="             B1_TIPO, "
    // cQuery+="             B1_GRUPO "
    // cQuery+="     ) AS TAB2 "
    // cQuery+=" WHERE PRODUZIR < 0 "

    cQuery := getQuery()
   
    If Select("QRY") > 0
        dbSelectARea("QRY")
        dbCloseArea()
    Endif
        
    //cQuery := ChangeQuery(cQuery)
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
            
                oSection1:CELL("COD_PAI"):SetBlock({|| QRY->COD_PAI })
                oSection1:CELL("DESC_PAI"):SetBlock({|| QRY->DESC_PAI })
                oSection1:CELL("B1_UM"):SetBlock({|| QRY->B1_UM })
                oSection1:CELL("SALDO_PAI"):SetBlock({|| QRY->SALDO_PAI })
                oSection1:CELL("LM_PAI"):SetBlock({|| QRY->LM_PAI })
                oSection1:CELL("PRODUZIR"):SetBlock({|| QRY->PRODUZIR })
                oSection1:CELL("RECURSO"):SetBlock({|| QRY->RECURSO })
                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Dt. Entrega Inicial"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Entrega Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Entrega Final"  	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Entrega Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Cliente Inicial"	    ,"","","mv_ch3","C",6,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Cliente Final"  	    ,"","","mv_ch4","C",6,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Pedido Inicial"	    ,"","","mv_ch5","C",6,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Pedido Final"  	    ,"","","mv_ch6","C",6,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Produto Inicial"	    ,"","","mv_ch7","C",15,0,1,"G","","SB1","","","mv_par07","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"08","Produto Final"  	    ,"","","mv_ch8","C",15,0,1,"G","","SB1","","","mv_par08","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

Return


static function getQuery()
   local cReturn as character
   
   cReturn := ""
   cReturn += " SELECT TAB2.COD_PAI, "
   cReturn += "     TAB2.DESC_PAI, "
   cReturn += "     TAB2.B1_UM, "
   cReturn += "     TAB2.B1_GRUPO, "
   cReturn += "     TAB2.B1_TIPO, "
   cReturn += "     TAB2.SALDO_PAI, "
   cReturn += "     TAB2.LM_PAI, "
   cReturn += "     TAB2.PRODUZIR, "
   cReturn += "     TAB2.RECURSO "
   cReturn += " FROM ( "
   cReturn += "         SELECT TAB.COD_PAI, "
   cReturn += "             TAB.DESC_PAI, "
   cReturn += "             B1_UM, "
   cReturn += "             B1_GRUPO, "
   cReturn += "             B1_TIPO, "
   cReturn += "             SALDO_PAI, "
   cReturn += "             LM_PAI, "
   cReturn += "             CASE "
   cReturn += "                 WHEN B1_UM = 'ML' THEN (1000 * SALDO_PAI) - (1000 *(SUM(PRODUZIR_PAI))) "
   cReturn += "                 ELSE SALDO_PAI - (SUM(PRODUZIR_PAI)) "
   cReturn += "             END PRODUZIR, "
   cReturn += "             ( "
   cReturn += "                 SELECT TOP 1 G2_RECURSO "
   cReturn += "                 FROM "+RetSqlName("SG2")+" "
   cReturn += "                 WHERE G2_PRODUTO = TAB.COD_PAI "
   cReturn += "                     AND B1_OPERPAD = G2_CODIGO "
   cReturn += "                     AND G2_FILIAL = '"+xFilial("SG2")+"' "
   cReturn += "                     AND D_E_L_E_T_ = ' ' "
   cReturn += "                 ORDER BY G2_OPERAC "
   cReturn += "             ) RECURSO "
   cReturn += "         FROM ( "
   //-----------------AS TAB
   cReturn += "                 SELECT C9_PRODUTO, "
   cReturn += "                     DESC_PA, "
   cReturn += "                     B1_TIPO, "
   cReturn += "                     B1_GRUPO, "
   cReturn += "                     B1_UM, "
   cReturn += "                     B1_OPERPAD, "
   cReturn += "                     C9_QTDLIB, "
   cReturn += "                     SALDO_PA, "
   cReturn += "                     RESERVA_PA, "
   cReturn += "                     MULTIPLO_PA, "
   cReturn += "                     LM_PA, "
   cReturn += "                     DISPONIVEL, "
   cReturn += "                     QTD_PAI, "
   cReturn += "                     QTD_PAI * PRODUZIR AS PRODUZIR, "
   cReturn += "                     LOTE_PRODUCAO, "
   cReturn += "                     COD_PAI, "
   cReturn += "                     DESC_PAI, "
   cReturn += "                     B2_QATU SALDO_PAI, "
   cReturn += "                     B1_LM LM_PAI, "
   cReturn += "                     (LOTE_PRODUCAO) * QTD_PAI AS PRODUZIR_PAI "
   cReturn += "                 FROM ( "
   //-----------as PA
   cReturn += "                         SELECT C9_PRODUTO, "
   cReturn += "                             B1_DESC DESC_PA, "
   cReturn += "                             B1_GRUPO GRUPO_PA, "
   cReturn += "                             SUM(C9_QTDLIB) C9_QTDLIB, "
   cReturn += "                             ISNULL(SB2.B2_QATU, 0)    + ISNULL(SB2A.B2_QATU,    0) SALDO_PA, "
   cReturn += "                             ISNULL(SB2.B2_RESERVA, 0) + ISNULL(SB2A.B2_RESERVA, 0) RESERVA_PA, "
   cReturn += "                             CASE "
   cReturn += "                                 WHEN B1_LM = 0 THEN 1 "
   cReturn += "                                 WHEN B1_LM = 1 THEN 1 "
   cReturn += "                                 ELSE CAST( "
   cReturn += "                                     CEILING( "
   cReturn += "                                         CAST( "
   cReturn += "                                             ((((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(C9_QTDLIB))) * -1) AS FLOAT
   cReturn += "                                         ) / B1_LM "
   cReturn += "                                     ) AS NUMERIC(18, 2) "
   cReturn += "                                 ) "
   cReturn += "                             END AS MULTIPLO_PA, "
   cReturn += "                             B1_LM LM_PA, "
   cReturn += "                             ((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) AS DISPONIVEL, "
   cReturn += "                             (((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) AS PRODUZIR, "
   cReturn += "                             CASE "
   cReturn += "                                 WHEN B1_LM IN ('0', '1') AND (((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) < 0 THEN (((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) * -1 "
   cReturn += "                                 WHEN B1_LM IN ('0', '1') AND (((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) > 0 THEN (((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) 
   cReturn += "                                 WHEN (((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) <= B1_LM AND B1_LM NOT IN ('0', '1') THEN B1_LM * CAST(CEILING(CAST(((((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0)))) * -1) AS FLOAT) / B1_LM) AS NUMERIC(18, 2)) "
   cReturn += "                             END AS LOTE_PRODUCAO "
   cReturn += "                         FROM "+RetSqlName("SC9")+"  "
   cReturn += "                             INNER JOIN "+RetSqlName("SB2")+" SB2     ON B2_FILIAL = C9_FILIAL "
   cReturn += "                                                                      AND B2_COD = C9_PRODUTO "
   cReturn += "                                                                      AND B2_LOCAL = C9_LOCAL "
   cReturn += "                                                                      AND SB2.D_E_L_E_T_ <> '*' "
   cReturn += "                             LEFT JOIN " + retSqlName("SB2") + " SB2A ON  SB2A.B2_FILIAL = C9_FILIAL "
   cReturn += "                                                                      AND SB2A.B2_COD = C9_PRODUTO "
   cReturn += "                                                                      AND SB2A.B2_LOCAL = '11' "
   cReturn += "                                                                      AND SB2A.D_E_L_E_T_ <> '*' "
   cReturn += "                             INNER JOIN "+RetSqlName("SC6")+"  SC6    ON C6_FILIAL = C9_FILIAL "
   cReturn += "                                                                      AND C6_NUM = C9_PEDIDO "
   cReturn += "                                                                      AND C6_ITEM = C9_ITEM "
   cReturn += "                                                                      AND SC6.D_E_L_E_T_ <> '*' "
   cReturn += "                             INNER JOIN "+RetSqlName("SF4")+"  SF4    ON F4_FILIAL = '"+xFilial("SF4")+"' "
   cReturn += "                                                                      AND F4_CODIGO = C6_TES "
   cReturn += "                                                                      AND F4_ESTOQUE = 'S' "
   cReturn += "                                                                      AND SF4.D_E_L_E_T_ <> '*' "
   cReturn += "                             INNER JOIN "+RetSqlName("SB1")+"  SB1    ON B1_FILIAL = '"+xFilial("SB1")+"' "
   cReturn += "                                                                      AND B1_COD = C9_PRODUTO "
   cReturn += "                                                                      AND B1_TIPO <> 'ME' "
   cReturn += "                                                                      AND SB1.D_E_L_E_T_ <> '*' "
   cReturn += "                             INNER JOIN "+RetSqlName("SC5")+"  SC5    ON C5_FILIAL = C9_FILIAL "
   cReturn += "                                                                      AND C5_NUM = C9_PEDIDO "
   cReturn += "                                                                      AND SC5.D_E_L_E_T_ <> '*' "
   cReturn += "                             INNER JOIN "+RetSqlName("SA1")+"  SA1    ON A1_FILIAL = '"+xFilial("SA1")+"' "
   cReturn += "                                                                      AND A1_COD = C5_CLIENTE "
   cReturn += "                                                                      AND A1_LOJA = C5_LOJACLI "
   cReturn += "                                                                      AND SA1.D_E_L_E_T_ <> '*' "
   cReturn += "                         WHERE C9_FILIAL = '"+xFilial("SC9")+"' "
   cReturn += "                         AND C9_BLEST <> ' ' "
   cReturn += "                         AND C9_NFISCAL = ' ' "
   cReturn += "                         AND C9_BLCRED = ' ' "
   cReturn += "                         AND C6_ENTREG BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
   cReturn += "                         AND C6_CLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
   cReturn += "                         AND C6_NUM BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
   cReturn += "                         AND C9_PRODUTO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
   cReturn += "                         AND SC9010.D_E_L_E_T_ <> '*' "
   cReturn += "                         GROUP BY C9_PRODUTO, "
   cReturn += "                                  B1_DESC, "
   cReturn += "                                  ISNULL(SB2.B2_QATU,0), "
   cReturn += "                                  ISNULL(SB2.B2_RESERVA,0), "
   cReturn += "                                  ISNULL(SB2A.B2_QATU,0), "
   cReturn += "                                  ISNULL(SB2A.B2_RESERVA,0), "
   cReturn += "                                  ISNULL(SB2.B2_SALPEDI,0), "
   cReturn += "                                  B1_OPERPAD, "
   cReturn += "                                  B1_TIPO, "
   cReturn += "                                  B1_GRUPO, "
   cReturn += "                                  B1_LM, "
   cReturn += "                                  B1_UM, "
   cReturn += "                                  B1_OPERPAD "
   cReturn += "                         HAVING ((ISNULL(SB2.B2_QATU,0) + ISNULL(SB2A.B2_QATU,0)) - (ISNULL(SB2.B2_RESERVA,0) + ISNULL(SB2A.B2_RESERVA,0))) - (SUM(ISNULL(C9_QTDLIB,0))) < '0' "
   cReturn += "                     ) AS PA "
   cReturn += "                     INNER JOIN V_BI_PI2  ON CODIGO = C9_PRODUTO "
   cReturn += "                     INNER JOIN "+RetSqlName("SB1")+"  B1COMP ON B1COMP.B1_COD = COD_PAI "
   cReturn += "                                                              AND B1COMP.D_E_L_E_T_ = ' ' "
   cReturn += "                                                              AND B1COMP.B1_FILIAL = '"+xFilial("SB1")+"' "
   cReturn += "                                                              AND B1_FANTASM <> 'S' "
   cReturn += "                                                              AND B1_TIPO NOT IN ('MF', 'BN', 'MO', 'MC', 'AP', 'MP') "
   cReturn += "                                                              AND NIVEL IN ('1', '2') "
   cReturn += "                     LEFT OUTER JOIN "+RetSqlName("SB2")+"  B22 ON B22.B2_COD = COD_PAI "
   cReturn += "                                                                AND B22.B2_LOCAL = B1_LOCPAD "
   cReturn += "                                                                AND B22.B2_FILIAL = '"+xFilial("SB2")+"' "
   cReturn += "                                                                AND B22.D_E_L_E_T_ = ' ' "
   cReturn += "                 WHERE C9_PRODUTO <> COD_PAI "
   cReturn += "                 GROUP BY C9_PRODUTO, "
   cReturn += "                          DESC_PA, "
   cReturn += "                          B1_GRUPO, "
   cReturn += "                          C9_QTDLIB, "
   cReturn += "                          SALDO_PA, "
   cReturn += "                          RESERVA_PA, "
   cReturn += "                          MULTIPLO_PA, "
   cReturn += "                          LM_PA, "
   cReturn += "                          DISPONIVEL, "
   cReturn += "                          PRODUZIR, "
   cReturn += "                          LOTE_PRODUCAO, "
   cReturn += "                          COD_PAI, "
   cReturn += "                          DESC_PAI, "
   cReturn += "                          B2_QATU, "
   cReturn += "                          B1_LM, "
   cReturn += "                          B1_UM, "
   cReturn += "                          B1_OPERPAD, "
   cReturn += "                          B1_TIPO, "
   cReturn += "                          QTD_PAI "
   cReturn += "             ) AS TAB "
   cReturn += "         GROUP BY TAB.COD_PAI, "
   cReturn += "                  TAB.DESC_PAI, "
   cReturn += "                  SALDO_PAI, "
   cReturn += "                  LM_PAI, "
   cReturn += "                  B1_UM, "
   cReturn += "                  B1_OPERPAD, "
   cReturn += "                  B1_TIPO, "
   cReturn += "                  B1_GRUPO "
   cReturn += "     ) AS TAB2 "
   cReturn += " WHERE PRODUZIR < 0 "
return (cReturn)







