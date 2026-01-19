#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED360    บAutor  ณWillian Wamser Rosa    บ Data ณ  30/09/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED360()
**********************
Local oReport
Local cPerg	:= 'VED360'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED360',"Relat๓rio Lotes de Produ็ใo",,{|oReport| PrintReport(oReport)},"Relat๓rio Lotes de Produ็ใo")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Lotes de Produ็ใo",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"COD_COMP"	        ,"QRY","Produto"	   		    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_COMP"		    ,"QRY","Nome Produto"	   		,,70,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TIPO_COMP"		    ,"QRY","Tipo Produto"	   		,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_GRUPO"		    ,"QRY","Grupo"	   		        ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"LOTE_MINIMO"		,"QRY","Lote Mํn."	   		    ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_ATUAL"		,"QRY","Saldo Atual"	   		,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MULTIPLO"	        ,"QRY","M๚ltiplo"	   	        ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"LOTE_PRODUCAO"		,"QRY","Lote Produ็ใo"	  	 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ORIGEM"		        ,"QRY","Origem"	   			    ,,70,.F.,/*{|| code-block de impressao }*/)

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""

    cQuery+=" SELECT "
    cQuery+="     COD_COMP, "
    cQuery+="     DESC_COMP, "
    cQuery+="     TIPO_COMP, "
    cQuery+="     B1_GRUPO, "
    cQuery+="     LOTE_MINIMO, "
    cQuery+="     COALESCE(B2_QATU, 0) SALDO_ATUAL, "
    cQuery+="     CASE "
    cQuery+="         WHEN LOTE_MINIMO = 0 THEN 1 "
    cQuery+="         WHEN LOTE_MINIMO = 1 THEN 1 "
    cQuery+="         ELSE CAST( "
    cQuery+="             CEILING( "
    cQuery+="                 CAST( "
    cQuery+="                     (COALESCE(B2_QATU, 0) - LOTE_PRODUCAO) * -1 AS float "
    cQuery+="                 ) / LOTE_MINIMO "
    cQuery+="             ) AS numeric(18, 2) "
    cQuery+="         ) "
    cQuery+="     END AS MULTIPLO, "
    cQuery+="     CASE "
    cQuery+="         WHEN LOTE_MINIMO = 0 THEN CAST( "
    cQuery+="             (COALESCE(B2_QATU, 0) - LOTE_PRODUCAO) * -1 AS float "
    cQuery+="         ) "
    cQuery+="         WHEN CAST( "
    cQuery+="             (COALESCE(B2_QATU, 0) - LOTE_PRODUCAO) * -1 AS float "
    cQuery+="         ) <= LOTE_MINIMO THEN LOTE_MINIMO "
    cQuery+="         WHEN LOTE_MINIMO < CAST( "
    cQuery+="             (COALESCE(B2_QATU, 0) - LOTE_PRODUCAO) * -1 AS float "
    cQuery+="         ) THEN CAST( "
    cQuery+="             CEILING( "
    cQuery+="                 CAST( "
    cQuery+="                     (COALESCE(B2_QATU, 0) - LOTE_PRODUCAO) * -1 AS float "
    cQuery+="                 ) / LOTE_MINIMO "
    cQuery+="             ) AS numeric(18, 2) "
    cQuery+="         ) * LOTE_MINIMO "
    cQuery+="     END AS LOTE_PRODUCAO, "
    cQuery+="     ORIGEM "
    cQuery+=" FROM ( "
    cQuery+="         SELECT COD_COMP, "
    cQuery+="             DESC_COMP, "
    cQuery+="             TIPO_COMP, "
    cQuery+="             B1_GRUPO, "
    cQuery+="             (PRODUZIR_COMP) AS PRODUZIR_COMP, "
    cQuery+="             B1_LM LOTE_MINIMO, "
    cQuery+="             B1_LOCPAD, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B1_LM = 0 THEN 1 "
    cQuery+="                 WHEN B1_LM = 1 THEN 1 "
    cQuery+="                 ELSE CAST( "
    cQuery+="                     CEILING(CAST((PRODUZIR_COMP * -1) AS float) / B1_LM) AS numeric(18, 2) "
    cQuery+="                 ) "
    cQuery+="             END AS MULTIPLO, "
    cQuery+="             CASE "
    cQuery+="                 WHEN B1_LM = 0 THEN (PRODUZIR_COMP * -1) "
    cQuery+="                 WHEN (PRODUZIR_COMP * -1) <= B1_LM THEN B1_LM "
    cQuery+="                 WHEN B1_LM < (PRODUZIR_COMP * -1) THEN CAST( "
    cQuery+="                     CEILING(CAST((PRODUZIR_COMP * -1) AS float) / B1_LM) AS numeric(18, 2) "
    cQuery+="                 ) * B1_LM "
    cQuery+="             END AS LOTE_PRODUCAO, "
    cQuery+="             ORIGEM "
    cQuery+="         FROM ( "
    cQuery+="                 SELECT COD_COMP, "
    cQuery+="                     DESC_COMP, "
    cQuery+="                     TIPO_COMP, "
    cQuery+="                     B1_GRUPO, "
    cQuery+="                     B1_LM, "
    cQuery+="                     B1_LOCPAD, "
    cQuery+="                     SUM(PRODUZIR_COMP) PRODUZIR_COMP, "
    cQuery+="                     CASE "
    cQuery+="                         WHEN B1_GRUPO LIKE 'A.%' "
    cQuery+="                         OR B1_GRUPO LIKE 'B.%' "
    cQuery+="                         OR B1_GRUPO LIKE 'I.%' THEN 'PRODUZIDO' "
    cQuery+="                         ELSE 'COMPRADO' "
    cQuery+="                     END AS ORIGEM "
    cQuery+="                 FROM ( "
    cQuery+="                         SELECT C9_PRODUTO, "
    cQuery+="                             PRODUZIR, "
    cQuery+="                             COD_COMP, "
    cQuery+="                             DESC_COMP, "
    cQuery+="                             TIPO_COMP, "
    cQuery+="                             QTD, "
    cQuery+="                             (QTD * LOTE_PRODUCAO) PRODUZIR_COMP, "
    cQuery+="                             V_BI_PI2.NIVEL "
    cQuery+="                         FROM ( "
    cQuery+="                                 SELECT *, "
    cQuery+="                                     CASE "
    cQuery+="                                         WHEN LM_PA = 0 THEN 1 "
    cQuery+="                                         WHEN LM_PA = 1 THEN 1 "
    cQuery+="                                         ELSE CAST( "
    cQuery+="                                             CEILING(CAST((PRODUZIR * -1) AS float) / LM_PA) AS numeric(18, 2) "
    cQuery+="                                         ) "
    cQuery+="                                     END AS MULTIPLO, "
    cQuery+="                                     CASE "
    cQuery+="                                         WHEN LM_PA = 0 THEN (PRODUZIR * -1) * -1 "
    cQuery+="                                         WHEN (PRODUZIR * -1) <= LM_PA THEN LM_PA * -1 "
    cQuery+="                                         WHEN LM_PA < (PRODUZIR * -1) THEN ( "
    cQuery+="                                             CAST( "
    cQuery+="                                                 CEILING(CAST((PRODUZIR * -1) AS float) / LM_PA) AS numeric(18, 2) "
    cQuery+="                                             ) * LM_PA "
    cQuery+="                                         ) * -1 "
    cQuery+="                                     END AS LOTE_PRODUCAO "
    cQuery+="                                 FROM ( "
    cQuery+="                                         SELECT C9_PRODUTO, "
    cQuery+="                                             B1_DESC, "
    cQuery+="                                             B1_GRUPO, "
    cQuery+="                                             SUM(C9_QTDLIB) C9_QTDLIB, "
    cQuery+="                                             B2_QATU, "
    cQuery+="                                             B2_RESERVA, "
    cQuery+="                                             B1_LM LM_PA, "
    cQuery+="                                             (B2_QATU - B2_RESERVA) AS DISPONIVEL, "
    cQuery+="                                             (B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB)) AS PRODUZIR "
    cQuery+="                                         FROM "+RetSqlName("SC9")+" "
    cQuery+="                                             INNER JOIN "+RetSqlName("SB2")+" SB2 ON B2_FILIAL = C9_FILIAL "
    cQuery+="                                               AND B2_COD = C9_PRODUTO "
    cQuery+="                                               AND B2_LOCAL = C9_LOCAL "
    cQuery+="                                               AND SB2.D_E_L_E_T_ <> '*' "
    cQuery+="                                             INNER JOIN "+RetSqlName("SC6")+" SC6 ON C6_FILIAL = C9_FILIAL "
    cQuery+="                                               AND C6_NUM = C9_PEDIDO "
    cQuery+="                                               AND C6_ITEM = C9_ITEM "
    cQuery+="                                               AND SC6.D_E_L_E_T_ <> '*' "
    cQuery+="                                             INNER JOIN "+RetSqlName("SF4")+" SF4 ON F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery+="                                               AND F4_CODIGO = C6_TES "
    cQuery+="                                               AND F4_ESTOQUE = 'S' "
    cQuery+="                                               AND SF4.D_E_L_E_T_ <> '*' "
    cQuery+="                                             INNER JOIN "+RetSqlName("SB1")+" SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="                                               AND B1_COD = C9_PRODUTO "
    cQuery+="                                               AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+="                                             INNER JOIN "+RetSqlName("SC5")+" SC5 ON C5_FILIAL = C9_FILIAL "
    cQuery+="                                               AND C5_NUM = C9_PEDIDO "
    cQuery+="                                               AND SC5.D_E_L_E_T_ <> '*' "
    cQuery+="                                             INNER JOIN "+RetSqlName("SA1")+" SA1 ON A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery+="                                               AND A1_COD = C5_CLIENTE "
    cQuery+="                                               AND A1_LOJA = C5_LOJACLI "
    cQuery+="                                               AND SA1.D_E_L_E_T_ <> '*' "
    cQuery+="                                             INNER JOIN "+RetSqlName("SX5")+" SX5 ON X5_FILIAL = '"+xFilial("SX5")+"' "
    cQuery+="                                               AND X5_TABELA = 'ZY' "
    cQuery+="                                               AND X5_DESCSPA = A1_CTAREC "
    cQuery+="                                               AND X5_CHAVE BETWEEN 'OATIVO' AND 'VINDUS' "
    cQuery+="                                               AND SX5.D_E_L_E_T_ <> '*' "
    cQuery+="                                         WHERE C9_FILIAL = '"+xFilial("SC9")+"' "
    cQuery+="                                             AND C9_BLEST <> ' ' "
    cQuery+="                                             AND C9_NFISCAL = ' ' "
    cQuery+="                                             AND C9_BLCRED = ' ' "
    cQuery+="                                             AND C6_ENTREG BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="                                             AND C6_CLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="                                             AND C6_NUM BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+="                                             AND SC9010.D_E_L_E_T_ <> '*' "
    cQuery+="                                         GROUP BY C9_PRODUTO, "
    cQuery+="                                             B1_DESC, "
    cQuery+="                                             B2_QATU, "
    cQuery+="                                             B2_RESERVA, "
    cQuery+="                                             B2_SALPEDI, "
    cQuery+="                                             B1_OPERPAD, "
    cQuery+="                                             B1_TIPO, "
    cQuery+="                                             B1_GRUPO, "
    cQuery+="                                             B1_LM "
    cQuery+="                                         HAVING (B2_QATU - B2_RESERVA) - (SUM(C9_QTDLIB)) < '0' "
    cQuery+="                                     ) AS PA "
    cQuery+="                             ) AS PA2 "
    cQuery+="                             INNER JOIN V_BI_PI2 ON CODIGO = C9_PRODUTO "
    cQuery+="                         WHERE TIPO_COMP NOT IN ('MF', 'BN', 'MO', 'MC') "
    cQuery+="                         GROUP BY C9_PRODUTO, "
    cQuery+="                             PRODUZIR, "
    cQuery+="                             COD_COMP, "
    cQuery+="                             DESC_COMP, "
    cQuery+="                             TIPO_COMP, "
    cQuery+="                             QTD, "
    cQuery+="                             LOTE_PRODUCAO, "
    cQuery+="                             V_BI_PI2.NIVEL "
    cQuery+="                     ) AS TAB2 "
    cQuery+="                     INNER JOIN "+RetSqlName("SB1")+" B1COMP ON B1COMP.B1_COD = COD_COMP "
    cQuery+="                     AND B1COMP.D_E_L_E_T_ = ' ' "
    cQuery+="                     AND B1COMP.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="                 GROUP BY COD_COMP, "
    cQuery+="                     DESC_COMP, "
    cQuery+="                     TIPO_COMP, "
    cQuery+="                     B1_LM, "
    cQuery+="                     B1_GRUPO, "
    cQuery+="                     B1_LOCPAD "
    cQuery+="             ) AS TAB3 "
    cQuery+="     ) TAB4 "
    cQuery+="     LEFT OUTER JOIN "+RetSqlName("SB2")+" B2 ON B2.B2_COD = COD_COMP "
    cQuery+="     AND B2.B2_LOCAL = B1_LOCPAD "
    cQuery+="     AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+="     AND B2.D_E_L_E_T_ = ' ' "

    If(mv_par07=2)
        cQuery+=" WHERE "
        cQuery+="   ORIGEM='COMPRADO'"
    ElseIf(mv_par07=3)
        cQuery+=" WHERE "
        cQuery+="   ORIGEM='PRODUZIDO'"
    EndIf

    cQuery+=" GROUP BY COD_COMP, "
    cQuery+="     DESC_COMP, "
    cQuery+="     TIPO_COMP, "
    cQuery+="     B1_GRUPO, "
    cQuery+="     PRODUZIR_COMP, "
    cQuery+="     LOTE_MINIMO, "
    cQuery+="     B2_QATU, "
    cQuery+="     MULTIPLO, "
    cQuery+="     LOTE_PRODUCAO, "
    cQuery+="     ORIGEM "
    cQuery+=" HAVING COALESCE(B2_QATU, 0) - LOTE_PRODUCAO < '0' "
    cQuery+=" ORDER BY COD_COMP "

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
            
                oSection1:CELL("COD_COMP"):SetBlock({|| QRY->COD_COMP })
                oSection1:CELL("DESC_COMP"):SetBlock({|| QRY->DESC_COMP })
                oSection1:CELL("TIPO_COMP"):SetBlock({|| QRY->TIPO_COMP })
                oSection1:CELL("B1_GRUPO"):SetBlock({|| QRY->B1_GRUPO })
                oSection1:CELL("LOTE_MINIMO"):SetBlock({|| QRY->LOTE_MINIMO })
                oSection1:CELL("SALDO_ATUAL"):SetBlock({|| QRY->SALDO_ATUAL })
                oSection1:CELL("MULTIPLO"):SetBlock({|| QRY->MULTIPLO })
                oSection1:CELL("LOTE_PRODUCAO"):SetBlock({|| QRY->LOTE_PRODUCAO })
                oSection1:CELL("ORIGEM"):SetBlock({|| QRY->ORIGEM })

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
	U_XPutSx1(cPerg,"03","Cliente Inicial"	 	,"","","mv_ch3","C",6,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Cliente Final"  		,"","","mv_ch4","C",6,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Pedido Inicial"	 	,"","","mv_ch5","C",6,0,1,"G","","SC5","","","mv_par05","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Pedido Final"  		,"","","mv_ch6","C",6,0,1,"G","","SC5","","","mv_par06","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
    //U_xPutSx1(cPerg,"07","Origem"		        ,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Sem Op็ใo","","","","Comprado","","","","Produzido","","","","","","","",{"Sem op็ใo"},{"Comprado"},{"Produzido"})
    U_xPutSx1(cPerg,"07","Origem"		        ,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Sem Opcao","","","","Comprado","","","Produzido","","","","","","","","",{"Sem op็ใo"},{"Comprado"},{"Produzido"})
    
    //cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp

Return