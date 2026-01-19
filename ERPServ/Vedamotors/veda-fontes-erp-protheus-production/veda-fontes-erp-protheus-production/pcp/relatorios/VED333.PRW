#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED333    ºAutor  ³Willian Wamser Rosa    º Data ³  05/05/20º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED333()
**********************
    Local oReport
    Local cPerg	:= 'VED333'
    
	fAjusteSx1(cPerg)

	
        Pergunte(cPerg,.T.)
	

    oReport:= ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED333',"Relatório Status Estoque",,{|oReport| PrintReport(oReport)},"Relatório Status Estoque")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)
        
    oSection1 := TRSection():New(oReport,"Status Estoque",{"QRY"},/*Ordem*/)
    
    
    oSection1:SetReadOnly()
    
    

    //monta cabeçalho

	TRCell():New(oSection1,"CTT_DESC01"	                ,"QRY","Nome CC "   	    ,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"H1_CCUSTO"		            ,"QRY","Cód. CC"		    ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C2_PRODUTO"		            ,"QRY","Cód. Produto"	    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"		            ,"QRY","Produto"	        ,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"G2_RECURSO"		            ,"QRY","Cód. Recurso"	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"H1_DESCRI"		            ,"QRY","Recurso"	        ,,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CARGA_MAQUINA"		        ,"QRY","Carga Máquina"	    ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_OP"		                ,"QRY","Qtd. OP"            ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DIAS_TRABALHAR_1_TURNO"		,"QRY","Dias. T. 1 Turno"   ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_ATUAL"		        ,"QRY","Sld. Atual"         ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PEDIDO_VENDA"		        ,"QRY","Pedido Venda"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"EMPENHO"		            ,"QRY","Empenho"		    ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_ATUAL_DISPONIVEL"     ,"QRY","Sld. Atual Disp."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B3_MEDIA"		            ,"QRY","Média"		        ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DIAS_ESTOQUE2"		        ,"QRY","Qtd. Est. Atual"	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DIAS_ESTOQUE_FUTURO"		,"QRY","Qtd. Est. Futuro"	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)

    //Totaliza cada vez que muda o centro de custo
    oBreak := TRBreak():New(oSection1, {|| QRY->H1_CCUSTO } , {|| "S U B - T O T A L --->" },.F. )
    
    //Totalizadores
    TRFunction():New(oSection1:Cell("CARGA_MAQUINA"),"CARGA_MAQUINA","SUM",oBreak,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("QTD_OP"),"QTD_OP","SUM",oBreak,,		        	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("DIAS_TRABALHAR_1_TURNO"),"DIAS_TRABALHAR_1_TURNO","SUM",oBreak,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("SALDO_ATUAL"),"SALDO_ATUAL","SUM",oBreak,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("PEDIDO_VENDA"),"PEDIDO_VENDA","SUM",oBreak,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("EMPENHO"),"EMPENHO","SUM",oBreak,,			    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("SALDO_ATUAL_DISPONIVEL"),"SALDO_ATUAL_DISPONIVEL","SUM",oBreak,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("B3_MEDIA"),"B3_MEDIA","SUM",oBreak,,			    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        
    TRFunction():New(oSection1:Cell("DIAS_ESTOQUE2"),"TD_EST2","ONPRINT",oBreak,,"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("DIAS_ESTOQUE_FUTURO"),"TD_EST_FUT","ONPRINT",oBreak,,"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oReport:GetFunction("TD_EST2"):SetFormula({|| Round((oReport:GetFunction("SALDO_ATUAL"):GetValue()/(oReport:GetFunction("B3_MEDIA"):GetValue()/30)),0)})
    oReport:GetFunction("TD_EST_FUT"):SetFormula({|| Round(((oReport:GetFunction("QTD_OP"):GetValue()+oReport:GetFunction("SALDO_ATUAL"):GetValue())/(oReport:GetFunction("B3_MEDIA"):GetValue()/30)),0)})
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
    Local cCcCusto:=""

    //Criação totalizador centro de custo
    Local nCargaMaquina:=0
    Local nQtdOP:=0
    Local nDiasTb1Tr:=0
    Local nSldAtual:=0
    Local nPedVenda:=0
    Local nEmpenho:=0
    Local nSldAtlDis:=0
    Local nMedia:=0
    
    //Criação totalizadores total geral
    Local nCgMaqTot:=0
    Local nQtdOPTot:=0
    Local nDsTb1TrTot:=0
    Local nSldAtlTot:=0
    Local nPedVndTot:=0
    Local nEmpTot:=0
    Local nSldAtlDTot:=0
    Local nMediaTot:=0
    

    cQuery+= " SELECT "
    cQuery+= "  CTT_DESC01, "
    cQuery+= "  H1_CCUSTO, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  B1_DESC, "
    cQuery+= "  G2_RECURSO, "
    cQuery+= "  H1_DESCRI, "
    cQuery+= "  SUM(CARGA_MAQUINA) AS CARGA_MAQUINA, "
    cQuery+= "  SUM(QTD_OP) AS QTD_OP, "
    cQuery+= "  SUM(DIAS_TRABALHAR_1_TURNO) AS DIAS_TRABALHAR_1_TURNO, "
    cQuery+= "  AVG(SALDO_ATUAL) AS SALDO_ATUAL, "
    cQuery+= "  AVG(PEDIDOS_VENDA) AS PEDIDO_VENDA, "
    cQuery+= "  AVG(EMPENHO) AS EMPENHO, "
    cQuery+= "  AVG(SALDO_ATUAL_DISPONIVEL) AS SALDO_ATUAL_DISPONIVEL, "
    cQuery+= "  AVG(B3_MEDIA) AS B3_MEDIA, "
    cQuery+= "  CASE "
    cQuery+= "   WHEN AVG(B3_MEDIA) = 0 THEN 0 "
    cQuery+= "     ELSE ROUND ( "
    cQuery+= "       (AVG(SALDO_ATUAL_DISPONIVEL)) /(AVG(B3_MEDIA) / 30), "
    cQuery+= "       0 "
    cQuery+= "     ) "
    cQuery+= "  END AS DIAS_ESTOQUE2, "
    cQuery+= "  CASE "
    cQuery+= "     WHEN AVG(B3_MEDIA) = 0 THEN 0 "
    cQuery+= "     ELSE ROUND ( "
    cQuery+= "       (AVG(SALDO_ATUAL_DISPONIVEL) + SUM(QTD_OP)) /(AVG(B3_MEDIA) / 30), "
    cQuery+= "       0 "
    cQuery+= "     ) "
    cQuery+= "  END AS DIAS_ESTOQUE_FUTURO "
    cQuery+= " FROM ( "
    cQuery+= "     SELECT "
    cQuery+= "       *, "
    cQuery+= "       CASE "
    cQuery+= "         WHEN B3_MEDIA = 0 THEN 0 "
    cQuery+= "         ELSE ROUND ((SALDO_ATUAL) /(B3_MEDIA / 30), 0) "
    cQuery+= "       END AS DIAS_ESTOQUE, "
    cQuery+= "       CASE "
    cQuery+= "         WHEN B3_MEDIA = 0 THEN 0 "
    cQuery+= "         ELSE ROUND ((SALDO_ATUAL_DISPONIVEL) /(B3_MEDIA / 30), 0) "
    cQuery+= "       END AS DIAS_ESTOQUE2, "
    cQuery+= "       CASE "
    cQuery+= "         WHEN B3_MEDIA = 0 THEN 0 "
    cQuery+= "         ELSE ROUND ( "
    cQuery+= "           (SALDO_ATUAL_DISPONIVEL + SUM(QTD_OP)) /(B3_MEDIA / 30), "
    cQuery+= "           0 "
    cQuery+= "         ) "
    cQuery+= "       END AS DIAS_ESTOQUE_FUTURO "
    cQuery+= "     FROM ( "
    cQuery+= "         SELECT "
    cQuery+= "           CTT_DESC01, "
    cQuery+= "           H1_CCUSTO, "
    cQuery+= "           C2_PRODUTO, "
    cQuery+= "           B1_DESC, "
    cQuery+= "           G2_RECURSO, "
    cQuery+= "           H1_DESCRI, "
    cQuery+= "           C2_NUM, "
    cQuery+= "           ROUND( "
    cQuery+= "             ( "
    cQuery+= "               SELECT "
    cQuery+= "                 TOP 1 HH_USO "
    cQuery+= "               FROM "+RetSqlName("SHH")+ " "
    cQuery+= "               WHERE "
    cQuery+= "                 HH_RECURSO = G2_RECURSO "
    cQuery+= "                 AND C2_NUM = HH_OP "
    cQuery+= "                 AND D_E_L_E_T_ = ' ' "
    cQuery+= "                 AND HH_FILIAL = '"+xFilial("SHH")+"' "
    cQuery+= "             ), "
    cQuery+= "             2 "
    cQuery+= "           ) AS CARGA_MAQUINA, "
    cQuery+= "           SUM(QTD_OP) AS QTD_OP, "
    cQuery+= "           ROUND( "
    cQuery+= "             ( "
    cQuery+= "               SELECT "
    cQuery+= "                 TOP 1 HH_USO /(8.8) "
    cQuery+= "               FROM "+RetSqlName("SHH")+ " "
    cQuery+= "               WHERE "
    cQuery+= "                 HH_RECURSO = G2_RECURSO "
    cQuery+= "                 AND C2_NUM = HH_OP "
    cQuery+= "                 AND D_E_L_E_T_ = ' ' "
    cQuery+= "                 AND HH_FILIAL = '"+xFilial("SHH")+"' "
    cQuery+= "             ), "
    cQuery+= "             2 "
    cQuery+= "           ) AS DIAS_TRABALHAR_1_TURNO, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               B2_QATU "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = C2_PRODUTO "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS SALDO_ATUAL, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               B2_RESERVA + B2_QPEDVEN "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = C2_PRODUTO "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS PEDIDOS_VENDA, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               B2_QEMP "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = C2_PRODUTO "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS EMPENHO, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               (B2_QATU) -(B2_QEMP + B2_RESERVA + B2_QPEDVEN) "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = C2_PRODUTO "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS SALDO_ATUAL_DISPONIVEL, "
    cQuery+= "           B3_MEDIA "
    cQuery+= "         FROM ( "
    cQuery+= "             SELECT "
    cQuery+= "               H1_CCUSTO, "
    cQuery+= "               CTT_DESC01, "
    cQuery+= "               C2_NUM + C2_ITEM + C2_SEQUEN AS C2_NUM, "
    cQuery+= "               C2_PRODUTO, "
    cQuery+= "               B1_DESC, "
    cQuery+= "               G2_RECURSO, "
    cQuery+= "               H1_DESCRI, "
    cQuery+= "               (AVG(C2_QUANT) -(AVG(C2_QUJE))) AS QTD_OP, "
    cQuery+= "               B1_LOCPAD, "
    cQuery+= "               B3_MEDIA "
    cQuery+= "             FROM "+RetSqlName("SC2")+ " SC2 "
    cQuery+= "             INNER JOIN "+RetSqlName("SG2")+ " SG2 ON G2_FILIAL = ' ' "
    cQuery+= "               AND G2_PRODUTO = C2_PRODUTO "
    cQuery+= "               AND G2_CODIGO =( "
    cQuery+= "                 CASE "
    cQuery+= "                   WHEN C2_ROTEIRO = ' ' THEN '01' "
    cQuery+= "                   ELSE C2_ROTEIRO "
    cQuery+= "                 END "
    cQuery+= "               ) "
    cQuery+= "               AND SG2.D_E_L_E_T_ <> '*' "
    cQuery+= "             INNER JOIN "+RetSqlName("SB1")+ " SB1 ON B1_FILIAL = '' "
    cQuery+= "               AND B1_COD = C2_PRODUTO "
    cQuery+= "               AND C2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+= "             INNER JOIN "+RetSqlName("SH1")+ " SH1 ON H1_FILIAL = ' ' "
    cQuery+= "               AND H1_CODIGO = G2_RECURSO "
    cQuery+= "               AND SH1.D_E_L_E_T_ <> '*' "
    cQuery+= "             INNER JOIN "+RetSqlName("SG1")+ " G1 ON G1_COD = C2_PRODUTO "
    cQuery+= "               AND C2_REVISAO BETWEEN G1_REVINI "
    cQuery+= "               AND G1_REVFIM "
    cQuery+= "               AND G1_FILIAL = ' ' "
    cQuery+= "               AND G1.D_E_L_E_T_ = ' ' "
    cQuery+= "             INNER JOIN "+RetSqlName("CTT")+ " CTT ON CTT_CUSTO = H1_CCUSTO "
    cQuery+= "               AND CTT.D_E_L_E_T_ = ' ' "
    cQuery+= "               AND CTT_FILIAL = ' ' "
    cQuery+= "             INNER JOIN "+RetSqlName("SB3")+ " B3 ON B3_COD = C2_PRODUTO "
    cQuery+= "               AND B3.D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B3.B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+= "             INNER JOIN "+RetSqlName("SHH")+ " HH ON HH_RECURSO = G2_RECURSO "
    cQuery+= "               AND C2_NUM + C2_ITEM + C2_SEQUEN = HH_OP "
    cQuery+= "               AND HH.D_E_L_E_T_ = ' ' "
    cQuery+= "               AND HH.HH_FILIAL = '"+xFilial("SHH")+"' "
    cQuery+= "             WHERE "
    cQuery+= "               C2_FILIAL IN ('01') "
    cQuery+= "               AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+= "               AND C2_DATRF = ' ' "
    cQuery+= "               AND SC2.D_E_L_E_T_ <> '*' "
    cQuery+= "             GROUP BY "
    cQuery+= "               G2_RECURSO, "
    cQuery+= "               H1_DESCRI, "
    cQuery+= "               C2_NUM, "
    cQuery+= "               CTT_DESC01, "
    cQuery+= "               H1_CCUSTO, "
    cQuery+= "               C2_PRODUTO, "
    cQuery+= "               B1_DESC, "
    cQuery+= "               C2_QUANT, "
    cQuery+= "               B1_LOCPAD, "
    cQuery+= "               B3_MEDIA, "
    cQuery+= "               C2_ITEM, "
    cQuery+= "               C2_SEQUEN, "
    cQuery+= "               C2_QUJE, "
    cQuery+= "               C2_QUANT "
    cQuery+= "           ) AS TAB "
    cQuery+= "         GROUP BY "
    cQuery+= "           G2_RECURSO, "
    cQuery+= "           H1_DESCRI, "
    cQuery+= "           CTT_DESC01, "
    cQuery+= "           H1_CCUSTO, "
    cQuery+= "           C2_PRODUTO, "
    cQuery+= "           B1_DESC, "
    cQuery+= "           B1_LOCPAD, "
    cQuery+= "           B3_MEDIA, "
    cQuery+= "           C2_NUM "
    cQuery+= "       ) AS TESTE "
    cQuery+= "     GROUP BY "
    cQuery+= "       QTD_OP, "
    cQuery+= "       CTT_DESC01, "
    cQuery+= "       H1_CCUSTO, "
    cQuery+= "       C2_PRODUTO, "
    cQuery+= "       B1_DESC, "
    cQuery+= "       G2_RECURSO, "
    cQuery+= "       H1_DESCRI, "
    cQuery+= "       C2_NUM, "
    cQuery+= "       CARGA_MAQUINA, "
    cQuery+= "       DIAS_TRABALHAR_1_TURNO, "
    cQuery+= "       SALDO_ATUAL, "
    cQuery+= "       PEDIDOS_VENDA, "
    cQuery+= "       EMPENHO, "
    cQuery+= "       SALDO_ATUAL_DISPONIVEL, "
    cQuery+= "       B3_MEDIA "
    cQuery+= "   ) AS TAB "
    cQuery+= " WHERE "
    cQuery+= "       G2_RECURSO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+= "       AND C2_PRODUTO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+= "       AND H1_CCUSTO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+= " GROUP BY "
    cQuery+= "   CTT_DESC01, "
    cQuery+= "   H1_CCUSTO, "
    cQuery+= "   C2_PRODUTO, "
    cQuery+= "   B1_DESC, "
    cQuery+= "   G2_RECURSO, "
    cQuery+= "   H1_DESCRI "
    cQuery+= " UNION ALL "
    cQuery+= " SELECT "
    cQuery+= "   CTT_DESC01, "
    cQuery+= "   H1_CCUSTO, "
    cQuery+= "   B1_COD AS C2_PRODUTO, "
    cQuery+= "   B1_DESC, "
    cQuery+= "   G2_RECURSO, "
    cQuery+= "   H1_DESCRI, "
    cQuery+= "   CARGA_MAQUINA = 0, "
    cQuery+= "   QTD_OP = 0, "
    cQuery+= "   DIAS_TRABALHAR_1_TURNO = 0, "
    cQuery+= "   AVG(SALDO_ATUAL) AS SALDO_ATUAL, "
    cQuery+= "   AVG(PEDIDOS_VENDA) AS PEDIDO_VENDA, "
    cQuery+= "   AVG(EMPENHO) AS EMPENHO, "
    cQuery+= "   AVG(SALDO_ATUAL_DISPONIVEL) AS SALDO_ATUAL_DISPONIVEL, "
    cQuery+= "   AVG(B3_MEDIA) AS B3_MEDIA, "
    cQuery+= "   CASE "
    cQuery+= "     WHEN AVG(B3_MEDIA) = 0 THEN 0 "
    cQuery+= "     ELSE ROUND ( "
    cQuery+= "       (AVG(SALDO_ATUAL_DISPONIVEL)) /(AVG(B3_MEDIA) / 30), "
    cQuery+= "       0 "
    cQuery+= "     ) "
    cQuery+= "   END AS DIAS_ESTOQUE2, "
    cQuery+= "   CASE "
    cQuery+= "     WHEN AVG(B3_MEDIA) = 0 THEN 0 "
    cQuery+= "     ELSE ROUND ( "
    cQuery+= "       (AVG(SALDO_ATUAL_DISPONIVEL)) /(AVG(B3_MEDIA) / 30), "
    cQuery+= "       0 "
    cQuery+= "     ) "
    cQuery+= "   END DIAS_ESTOQUE_FUTURO "
    cQuery+= " FROM ( "
    cQuery+= "     SELECT "
    cQuery+= "       *, "
    cQuery+= "       CASE "
    cQuery+= "         WHEN B3_MEDIA = 0 THEN 0 "
    cQuery+= "         ELSE ROUND ((SALDO_ATUAL) /(B3_MEDIA / 30), 0) "
    cQuery+= "       END AS DIAS_ESTOQUE, "
    cQuery+= "       CASE "
    cQuery+= "         WHEN B3_MEDIA = 0 THEN 0 "
    cQuery+= "         ELSE ROUND ((SALDO_ATUAL_DISPONIVEL) /(B3_MEDIA / 30), 0) "
    cQuery+= "       END AS DIAS_ESTOQUE2, "
    cQuery+= "       DIAS_ESTOQUE_FUTURO = ' ' "
    cQuery+= "     FROM ( "
    cQuery+= "         SELECT "
    cQuery+= "           CTT_DESC01, "
    cQuery+= "           H1_CCUSTO, "
    cQuery+= "           B1_COD, "
    cQuery+= "           B1_DESC, "
    cQuery+= "           G2_RECURSO, "
    cQuery+= "           H1_DESCRI, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               B2_QATU "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = B1_COD "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS SALDO_ATUAL, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               B2_RESERVA + B2_QPEDVEN "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = B1_COD "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS PEDIDOS_VENDA, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               B2_QEMP "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = B1_COD "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS EMPENHO, "
    cQuery+= "           ( "
    cQuery+= "             SELECT "
    cQuery+= "               (B2_QATU) -(B2_QEMP + B2_RESERVA + B2_QPEDVEN) "
    cQuery+= "             FROM "+RetSqlName("SB2")+ " "
    cQuery+= "             WHERE "
    cQuery+= "               B2_COD = B1_COD "
    cQuery+= "               AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "               AND D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "           ) AS SALDO_ATUAL_DISPONIVEL, "
    cQuery+= "           B3_MEDIA "
    cQuery+= "         FROM ( "
    cQuery+= "             SELECT "
    cQuery+= "               H1_CCUSTO, "
    cQuery+= "               CTT_DESC01, "
    cQuery+= "               B1_COD, "
    cQuery+= "               B1_DESC, "
    cQuery+= "               G2_RECURSO, "
    cQuery+= "               H1_DESCRI, "
    cQuery+= "               B1_LOCPAD, "
    cQuery+= "               B3_MEDIA "
    cQuery+= "             FROM "+RetSqlName("SG2")+ " SG2 "
    cQuery+= "             INNER JOIN "+RetSqlName("SB1")+ " SB1 ON B1_FILIAL = '' "
    cQuery+= "               AND B1_COD = G2_PRODUTO "
    cQuery+= "               AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+= "             INNER JOIN "+RetSqlName("SH1")+ " SH1 ON H1_FILIAL = ' ' "
    cQuery+= "               AND H1_CODIGO = G2_RECURSO "
    cQuery+= "               AND SH1.D_E_L_E_T_ <> '*' "
    cQuery+= "             INNER JOIN "+RetSqlName("SG1")+ " G1 ON G1_COD = B1_COD "
    cQuery+= "               AND B1_REVATU BETWEEN G1_REVINI "
    cQuery+= "               AND G1_REVFIM "
    cQuery+= "               AND G1_FILIAL = ' ' "
    cQuery+= "               AND G1.D_E_L_E_T_ = ' ' "
    cQuery+= "             INNER JOIN "+RetSqlName("CTT")+ " CTT ON CTT_CUSTO = H1_CCUSTO "
    cQuery+= "               AND CTT.D_E_L_E_T_ = ' ' "
    cQuery+= "               AND CTT_FILIAL = ' ' "
    cQuery+= "             INNER JOIN "+RetSqlName("SB3")+ " B3 ON B3_COD = B1_COD "
    cQuery+= "               AND B3.D_E_L_E_T_ = ' ' "
    cQuery+= "               AND B3.B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+= "             WHERE "
    cQuery+= "               G2_FILIAL = ' ' "
    cQuery+= "               AND G2_PRODUTO = B1_COD "
    cQuery+= "               AND G2_CODIGO =( "
    cQuery+= "                 CASE "
    cQuery+= "                   WHEN B1_OPERPAD = ' ' THEN '01' "
    cQuery+= "                   ELSE B1_OPERPAD "
    cQuery+= "                 END "
    cQuery+= "               ) "
    cQuery+= "               AND SG2.D_E_L_E_T_ <> '*' "
    cQuery+= "               AND B1_COD NOT IN ( "
    cQuery+= "                 SELECT "
    cQuery+= "                   C2_PRODUTO "
    cQuery+= "                 FROM SC2010 C2 "
    cQuery+= "                 WHERE "
    cQuery+= "                   C2_DATRF = ' ' "
    cQuery+= "                   AND C2.D_E_L_E_T_ = ' ' "
    cQuery+= "                   AND C2_FILIAL = '01' "
    cQuery+= "                 GROUP BY "
    cQuery+= "                   C2_PRODUTO "
    cQuery+= "               ) "
    cQuery+= "               AND B1_GRUPO BETWEEN 'A.01' "
    cQuery+= "               AND 'B.99' "
    cQuery+= "               OR B1_GRUPO BETWEEN 'I001' "
    cQuery+= "               AND 'I999' "
    cQuery+= "             GROUP BY "
    cQuery+= "               G2_RECURSO, "
    cQuery+= "               H1_DESCRI, "
    cQuery+= "               CTT_DESC01, "
    cQuery+= "               H1_CCUSTO, "
    cQuery+= "               B1_DESC, "
    cQuery+= "               B1_LOCPAD, "
    cQuery+= "               B3_MEDIA, "
    cQuery+= "               B1_COD " 
    cQuery+= "           ) AS TAB "
    cQuery+= "         GROUP BY "
    cQuery+= "           G2_RECURSO, "
    cQuery+= "           H1_DESCRI, "
    cQuery+= "           CTT_DESC01, "
    cQuery+= "           H1_CCUSTO, "
    cQuery+= "           B1_DESC, "
    cQuery+= "           B1_LOCPAD, "
    cQuery+= "           B3_MEDIA, "
    cQuery+= "           B1_COD "
    cQuery+= "       ) AS TESTE "
    cQuery+= "     WHERE "
    cQuery+= "       G2_RECURSO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+= "       AND B1_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+= "       AND H1_CCUSTO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+= "     GROUP BY "
    cQuery+= "       CTT_DESC01, "
    cQuery+= "       H1_CCUSTO, "
    cQuery+= "       B1_DESC, "
    cQuery+= "       G2_RECURSO, "
    cQuery+= "       H1_DESCRI, "
    cQuery+= "       SALDO_ATUAL, "
    cQuery+= "       PEDIDOS_VENDA, "
    cQuery+= "       EMPENHO, "
    cQuery+= "       SALDO_ATUAL_DISPONIVEL, "
    cQuery+= "       B1_COD, "
    cQuery+= "       B3_MEDIA "
    cQuery+= "   ) AS TAB "
    cQuery+= " GROUP BY "
    cQuery+= "   CTT_DESC01, "
    cQuery+= "   H1_CCUSTO, "
    cQuery+= "   B1_DESC, "
    cQuery+= "   G2_RECURSO, "
    cQuery+= "   H1_DESCRI, "
    cQuery+= "   B1_COD "
    cQuery+= " ORDER BY "
    cQuery+= "  H1_CCUSTO "
   

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

   /* TCSetField("QRY","CTT_DESC01","C")
    TCSetField("QRY","H1_CCUSTO","C")
	TCSetField("QRY","C2_PRODUTO","C")
	TCSetField("QRY","B1_DESC","C")
	TCSetField("QRY","G2_RECURSO","C")
    TCSetField("QRY","H1_DESCRI","C")
    TCSetField("QRY","CARGA_MAQUINA","C")
    TCSetField("QRY","QTD_OP","C")
    TCSetField("QRY","DIAS_TRABALHAR_1_TURNO","C")
    TCSetField("QRY","SALDO_ATUAL","C")
    TCSetField("QRY","PEDIDO_VENDA","C")
    TCSetField("QRY","EMPENHO","C")
    TCSetField("QRY","SALDO_ATUAL_DISPONIVEL","C")
    TCSetField("QRY","B3_MEDIA","C")
    TCSetField("QRY","DIAS_ESTOQUE2","C")
    TCSetField("QRY","DIAS_ESTOQUE_FUTURO","C")*/
		
    cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init(.F.)
    
    //oReport:AddHeaderPage( oSection1 )
    //oSection1:PrintHeader()

	While QRY->(!Eof())
	//coloca os registros na tela
		
		If oReport:Cancel()
			Exit
		ENDIF

        //TRFunction():New(oSection1:Cell("CARGA_MAQUINA"),"CARGA_MAQUINA","SUM",oBreak,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("QTD_OP"),"QTD_OP","SUM",oBreak,,		        	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("DIAS_TRABALHAR_1_TURNO"),"DIAS_TRABALHAR_1_TURNO","SUM",oBreak,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("SALDO_ATUAL"),"SALDO_ATUAL","SUM",oBreak,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("PEDIDO_VENDA"),"PEDIDO_VENDA","SUM",oBreak,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("EMPENHO"),"EMPENHO","SUM",oBreak,,			    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("SALDO_ATUAL_DISPONIVEL"),"SALDO_ATUAL_DISPONIVEL","SUM",oBreak,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("B3_MEDIA"),"B3_MEDIA","SUM",oBreak,,			    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        
        //TRFunction():New(oSection1:Cell("DIAS_ESTOQUE2"),"TD_EST2","ONPRINT",oBreak,,"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
        //TRFunction():New(oSection1:Cell("DIAS_ESTOQUE_FUTURO"),"TD_EST_FUT","ONPRINT",oBreak,,"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

        //oReport:GetFunction("TD_EST2"):SetFormula({|| Round((oReport:GetFunction("SALDO_ATUAL"):GetValue()/(oReport:GetFunction("B3_MEDIA"):GetValue()/30)),0)})
        //oReport:GetFunction("TD_EST_FUT"):SetFormula({|| Round(((oReport:GetFunction("QTD_OP"):GetValue()+oReport:GetFunction("SALDO_ATUAL"):GetValue())/(oReport:GetFunction("B3_MEDIA"):GetValue()/30)),0)})

        //Totalizador grupo
        If(QRY->H1_CCUSTO<>cCcCusto .and. cCcCusto<>"")
           
            oSection1:CELL("CTT_DESC01"):SetBlock({||/*QRY->H1_CCUSTO+" - "+QRY->CTT_DESC01+*/"TOTALIZADOR CENTRO DE CUSTO: " })
            oSection1:CELL("H1_CCUSTO"):SetBlock({|| "" })
            oSection1:CELL("C2_PRODUTO"):SetBlock({|| "" })
            oSection1:CELL("B1_DESC"):SetBlock({|| "" })
            oSection1:CELL("G2_RECURSO"):SetBlock({|| "" })
            oSection1:CELL("H1_DESCRI"):SetBlock({|| "" }) 
            oSection1:CELL("CARGA_MAQUINA"):SetBlock({|| nCargaMaquina })
            oSection1:CELL("QTD_OP"):SetBlock({||nQtdOP })
            oSection1:CELL("DIAS_TRABALHAR_1_TURNO"):SetBlock({|| nDiasTb1Tr })
            oSection1:CELL("SALDO_ATUAL"):SetBlock({|| nSldAtual})
            oSection1:CELL("PEDIDO_VENDA"):SetBlock({|| nPedVenda})
            oSection1:CELL("EMPENHO"):SetBlock({|| nEmpenho})
            oSection1:CELL("SALDO_ATUAL_DISPONIVEL"):SetBlock({|| nSldAtlDis})
            oSection1:CELL("B3_MEDIA"):SetBlock({|| nMedia})
            oSection1:CELL("DIAS_ESTOQUE2"):SetBlock({|| Round((nSldAtual/(nMedia/30)),0)})
            oSection1:CELL("DIAS_ESTOQUE_FUTURO"):SetBlock({||Round(((nQtdOP+nSldAtual)/(nMedia/30)),0)})
            
            oSection1:PrintLine()
            
            nCargaMaquina:=0
            nQtdOP:=0
            nDiasTb1Tr:=0
            nSldAtual:=0
            nPedVenda:=0
            nEmpenho:=0
            nSldAtlDis:=0
            nMedia:=0

        EndIf

        //Impressão registros correntes
        oSection1:CELL("CTT_DESC01"):SetBlock({|| QRY->CTT_DESC01 })
        oSection1:CELL("H1_CCUSTO"):SetBlock({|| QRY->H1_CCUSTO })
        oSection1:CELL("C2_PRODUTO"):SetBlock({|| QRY->C2_PRODUTO })
        oSection1:CELL("B1_DESC"):SetBlock({|| QRY->B1_DESC })
		oSection1:CELL("G2_RECURSO"):SetBlock({|| QRY->G2_RECURSO })
		oSection1:CELL("H1_DESCRI"):SetBlock({|| QRY->H1_DESCRI }) 
        oSection1:CELL("CARGA_MAQUINA"):SetBlock({|| QRY->CARGA_MAQUINA })
		oSection1:CELL("QTD_OP"):SetBlock({||QRY->QTD_OP })
        oSection1:CELL("DIAS_TRABALHAR_1_TURNO"):SetBlock({|| QRY->DIAS_TRABALHAR_1_TURNO })
        oSection1:CELL("SALDO_ATUAL"):SetBlock({|| QRY->SALDO_ATUAL})
        oSection1:CELL("PEDIDO_VENDA"):SetBlock({|| QRY->PEDIDO_VENDA})
		oSection1:CELL("EMPENHO"):SetBlock({|| QRY->EMPENHO})
        oSection1:CELL("SALDO_ATUAL_DISPONIVEL"):SetBlock({|| QRY->SALDO_ATUAL_DISPONIVEL})
		oSection1:CELL("B3_MEDIA"):SetBlock({|| QRY->B3_MEDIA})
		oSection1:CELL("DIAS_ESTOQUE2"):SetBlock({|| QRY->DIAS_ESTOQUE2})
		oSection1:CELL("DIAS_ESTOQUE_FUTURO"):SetBlock({|| QRY->DIAS_ESTOQUE_FUTURO})
        
        //Alimentação totalizadores centro custo
        nCargaMaquina+=QRY->CARGA_MAQUINA 
        nQtdOP+=QRY->QTD_OP 
        nDiasTb1Tr+=QRY->DIAS_TRABALHAR_1_TURNO
        nSldAtual+=QRY->SALDO_ATUAL
        nPedVenda+=QRY->PEDIDO_VENDA
        nEmpenho+=QRY->EMPENHO
        nSldAtlDis+=QRY->SALDO_ATUAL_DISPONIVEL
        nMedia+=QRY->B3_MEDIA

        //Alimentação Totalizadores total geral
        nCgMaqTot+=QRY->CARGA_MAQUINA 
        nQtdOPTot+=QRY->QTD_OP 
        nDsTb1TrTot+=QRY->DIAS_TRABALHAR_1_TURNO
        nSldAtlTot+=QRY->SALDO_ATUAL
        nPedVndTot+=QRY->PEDIDO_VENDA
        nEmpTot+=QRY->EMPENHO
        nSldAtlDTot+=QRY->SALDO_ATUAL_DISPONIVEL
        nMediaTot+=QRY->B3_MEDIA

		oSection1:PrintLine()
        cCcCusto:=H1_CCUSTO
		QRY->(dbSkip())
		
	End

    //ultimo totalizador grupo
    If(QRY->(Eof()))
      
        oSection1:CELL("CTT_DESC01"):SetBlock({||/*QRY->H1_CCUSTO+" - "+QRY->CTT_DESC01+*/"TOTALIZADOR CENTRO DE CUSTO: " })
        oSection1:CELL("H1_CCUSTO"):SetBlock({|| "" })
        oSection1:CELL("C2_PRODUTO"):SetBlock({|| "" })
        oSection1:CELL("B1_DESC"):SetBlock({|| "" })
        oSection1:CELL("G2_RECURSO"):SetBlock({|| "" })
        oSection1:CELL("H1_DESCRI"):SetBlock({|| "" }) 
        oSection1:CELL("CARGA_MAQUINA"):SetBlock({|| nCargaMaquina })
        oSection1:CELL("QTD_OP"):SetBlock({||nQtdOP })
        oSection1:CELL("DIAS_TRABALHAR_1_TURNO"):SetBlock({|| nDiasTb1Tr })
        oSection1:CELL("SALDO_ATUAL"):SetBlock({|| nSldAtual})
        oSection1:CELL("PEDIDO_VENDA"):SetBlock({|| nPedVenda})
        oSection1:CELL("EMPENHO"):SetBlock({|| nEmpenho})
        oSection1:CELL("SALDO_ATUAL_DISPONIVEL"):SetBlock({|| nSldAtlDis})
        oSection1:CELL("B3_MEDIA"):SetBlock({|| nMedia})
        oSection1:CELL("DIAS_ESTOQUE2"):SetBlock({|| Round((nSldAtual/(nMedia/30)),0)})
        oSection1:CELL("DIAS_ESTOQUE_FUTURO"):SetBlock({||Round(((nQtdOP+nSldAtual)/(nMedia/30)),0)})
        
        oSection1:PrintLine()
        
        nCargaMaquina:=0
        nQtdOP:=0
        nDiasTb1Tr:=0
        nSldAtual:=0
        nPedVenda:=0
        nEmpenho:=0
        nSldAtlDis:=0
        nMedia:=0

    EndIf

    //Totalizador geral
    If(QRY->(Eof()))

        oSection1:CELL("CTT_DESC01"):SetBlock({||/*QRY->H1_CCUSTO+" - "+QRY->CTT_DESC01+*/"TOTALIZADOR FINAL: " })
        oSection1:CELL("H1_CCUSTO"):SetBlock({|| "" })
        oSection1:CELL("C2_PRODUTO"):SetBlock({|| "" })
        oSection1:CELL("B1_DESC"):SetBlock({|| "" })
        oSection1:CELL("G2_RECURSO"):SetBlock({|| "" })
        oSection1:CELL("H1_DESCRI"):SetBlock({|| "" }) 
        oSection1:CELL("CARGA_MAQUINA"):SetBlock({|| nCgMaqTot })
        oSection1:CELL("QTD_OP"):SetBlock({||nQtdOPTot })
        oSection1:CELL("DIAS_TRABALHAR_1_TURNO"):SetBlock({|| nDsTb1TrTot })
        oSection1:CELL("SALDO_ATUAL"):SetBlock({|| nSldAtlTot})
        oSection1:CELL("PEDIDO_VENDA"):SetBlock({|| nPedVndTot})
        oSection1:CELL("EMPENHO"):SetBlock({|| nEmpTot})
        oSection1:CELL("SALDO_ATUAL_DISPONIVEL"):SetBlock({|| nSldAtlDTot})
        oSection1:CELL("B3_MEDIA"):SetBlock({|| nMediaTot})
        oSection1:CELL("DIAS_ESTOQUE2"):SetBlock({|| Round((nSldAtlTot/(nMediaTot/30)),0)})
        oSection1:CELL("DIAS_ESTOQUE_FUTURO"):SetBlock({||Round(((nQtdOPTot+nSldAtlTot)/(nMediaTot/30)),0)})
        
        oSection1:PrintLine()
            
    EndIf

    oSection1:Finish()
    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

    U_XPutSx1(cPerg,"01","Recurso Inicial"	        ,"","","mv_ch1","C",6,0,1,"G","","SH1","","","mv_par01","","","","","","","","","","","","","","","","",{"Recurso Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Recurso Final"	        ,"","","mv_ch2","C",6,0,1,"G","","SH1","","","mv_par02","","","","","","","","","","","","","","","","",{"Recurso Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Produto Inicial"	        ,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Produto Final"	        ,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Centro Custo Inicial"	    ,"","","mv_ch5","C",6,0,1,"G","","CTT","","","mv_par05","","","","","","","","","","","","","","","","",{"Centro Custo Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Centro Custo Final"	    ,"","","mv_ch6","C",6,0,1,"G","","CTT","","","mv_par06","","","","","","","","","","","","","","","","",{"Centro Custo Final"},{""},{""})

Return