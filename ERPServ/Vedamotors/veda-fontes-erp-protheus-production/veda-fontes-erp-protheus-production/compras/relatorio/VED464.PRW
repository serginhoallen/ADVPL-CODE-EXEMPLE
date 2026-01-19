#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  VED464    ∫Autor  ≥Willian Wamser         ∫ Data ≥  01/02/22 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥RelatÛrio de Compras PMP.                                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED464()
	**********************
	Local oReport
	Local cPerg	:= 'VED464'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()

	Local oReport
	Local oSection1
    Local cPicture:="@E 999,999,999.99"    

	oReport := TReport():New('VED464',"Compras PMP",,{|oReport| PrintReport(oReport)},"Compras PMP")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Compras PMP",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"D1_DOC"	      ,"QRY","Documento"            ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_SERIE"	  ,"QRY","SÈrie"                ,/*cPicture*/,90,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_EMISSAO"	  ,"QRY","Dt. Emiss„o"          ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_DTDIGIT"	  ,"QRY","Dt. DigitaÁ„o"        ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_TIPODOC"   ,"QRY","Tipo Doc."            ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_FORNECE"	  ,"QRY","Fornecedor"           ,/*cPicture*/,65,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_LOJA"	  ,"QRY","Loja"                 ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"A2_NOME"	  ,"QRY","Nome Fornecedor"      ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_COD"	      ,"QRY","Produto"              ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	  ,"QRY","Desc. Produto"        ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_CF"	      ,"QRY","CÛd. Fiscal"          ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_TES"	      ,"QRY","TES"                  ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_PICM"	  ,"QRY","% ICMS"               ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_IPI"	      ,"QRY","% IPI"                ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_LOCAL"	  ,"QRY","ArmazÈm"              ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_QUANT"	  ,"QRY","Qtde."                ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_VUNIT"	  ,"QRY","V. Unit."             ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_TOTAL"	  ,"QRY","Total"                ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PERCXNOTA"	  ,"QRY","% x Nota"             ,"@E 999,999,999.9999",50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"F1_COND"	  ,"QRY","Cond. Pagamento"      ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"E4_DESCRI"	  ,"QRY","Pagamento"            ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"E4_COND"	  ,"QRY","Prazo MÈdio"          ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)    
    TRCell():New(oSection1,"PMP"	      ,"QRY","PMP"                  ,"@E 999,999,999.9999",50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_VALICM"	  ,"QRY","V. ICMS"              ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_VALIPI"	  ,"QRY","V. IPI"               ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_VALFRE"	  ,"QRY","V. Frete"             ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D1_DESPESA"	  ,"QRY","V. Despesa"           ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"F1_SEGURO"	  ,"QRY","V. Seguro"            ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"F1_DESCONT"	  ,"QRY","V. Desconto"          ,cPicture,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"F1_VALMERC"	  ,"QRY","V. Mercadoria"        ,cPicture,50,.F.,/*{|| code-block de impressao }*/)

    TRFunction():New(oSection1:Cell("D1_TOTAL"),"D1_TOTAL","SUM",,,	    cPicture,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    //Totalizadores
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function fTotal()

    Local cQuery:=""
    Local nRetorno:=0    

    /*cQuery := " SELECT "
    cQuery += "     SUM(D1_TOTAL) D1_TOTAL "
    cQuery += " FROM( "*/

   /* cQuery += " SELECT "
	
    cQuery += " SD1.D1_DOC, "
	cQuery += " SD1.D1_SERIE, "
	cQuery += " D1_EMISSAO, "
	cQuery += " D1_DTDIGIT, "
	cQuery += " D1_TIPODOC, "
	cQuery += " SD1.D1_FORNECE, "
	cQuery += " SD1.D1_LOJA, "
	cQuery += " A1_NOME, "
	cQuery += " D1_COD, "
	cQuery += " B1_DESC, "
	cQuery += " D1_CF, "
	cQuery += " D1_TES, "
	cQuery += " D1_PICM, "
	cQuery += " D1_IPI, "
	cQuery += " D1_LOCAL, "
	cQuery += " D1_QUANT, "
	cQuery += " D1_VUNIT, "
	cQuery += " D1_TOTAL, "
	cQuery += " F1_COND, "
	cQuery += " D1_VALICM, "
	cQuery += " D1_VALIPI, "
	cQuery += " D1_VALFRE, "
	cQuery += " D1_DESPESA, "
	cQuery += " F1_SEGURO, "
	cQuery += " F1_DESCONT, "
	cQuery += " F1_VALMERC "

  	cQuery += "FROM "+RetSqlName("SF1")+" SF1 ,"+RetSqlName("SD1")+" SD1 ,"
    cQuery += RetSqlName("SA1")+" SA1,  "
    cQuery += RetSqlName("SB1")+" SB1, "
    cQuery += RetSqlName("SE4")+" SE4, "
    cQuery += RetSqlName("SF4")+" SF4 "

    cQuery += " WHERE "
    cQuery += " SF1.F1_FILIAL='"+xFilial("SF1")+"' AND "
  	cQuery += " NOT ("+IsRemito(3,'SF1.F1_TIPODOC')+ ") AND "
    cQuery += " SF1.D_E_L_E_T_ <> '*' AND "

    cQuery += " SA1.A1_FILIAL ='"+xFilial("SA1")+"' AND "
    cQuery += " SA1.A1_COD = SD1.D1_FORNECE AND "
    cQuery += " SA1.A1_LOJA = SD1.D1_LOJA AND "
    cQuery += " SA1.D_E_L_E_T_ <> '*' AND "

    cQuery += " SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND "
    cQuery += " SD1.D1_DOC = SF1.F1_DOC AND "
    cQuery += " SD1.D1_SERIE = SF1.F1_SERIE AND "
    cQuery += " SD1.D1_FORNECE = SF1.F1_FORNECE AND "
    cQuery += " SD1.D1_LOJA = SF1.F1_LOJA AND "
    cQuery += " SD1.D1_TIPO IN ('D','B') AND "
    cQuery += " SD1.D1_TIPODOC = SF1.F1_TIPODOC AND "
    cQuery += " SD1.D_E_L_E_T_ <> '*' AND "
    cQuery += " D1_COD >= '"  		    + MV_PAR01	+ "' AND "
    cQuery += " D1_COD <= '"  	        + MV_PAR02	+ "' AND "
    cQuery += " D1_DTDIGIT >= '" + DTOS(MV_PAR03)	+ "' AND "
    cQuery += " D1_DTDIGIT <= '" + DTOS(MV_PAR04)	+ "' AND "
    cQuery += " D1_GRUPO >= '"  		+ MV_PAR05	+ "' AND "
    cQuery += " D1_GRUPO <= '"  		+ MV_PAR06	+ "' AND "
    cQuery += " D1_FORNECE >= '"  		+ MV_PAR07	+ "' AND "
    cQuery += " D1_FORNECE <= '"  		+ MV_PAR08	+ "' AND "
    cQuery += " D1_LOCAL >= '"  		+ MV_PAR09	+ "' AND "
    cQuery += " D1_LOCAL <= '"  		+ MV_PAR10	+ "' AND "
    cQuery += " D1_DOC >= '"  	    	+ MV_PAR11	+ "' AND "
    cQuery += " D1_DOC <= '"  		    + MV_PAR12	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE") + " >= '" + MV_PAR13	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE") + " <= '" 	+ MV_PAR14	+ "' AND "
    cQuery += " D1_TES >= '"  	        + MV_PAR15	+ "' AND "
    cQuery += " D1_TES <= '"  	        + MV_PAR16	+ "' "
    cQuery += " AND ((D1_CF LIKE '%949%' AND B1_TIPO='SV') OR (D1_CF NOT LIKE '%949%')) "
    
    cQuery += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery += " AND SB1.B1_COD = SD1.D1_COD "
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' "
        
    cQuery += " AND SE4.E4_CODIGO = SF1.F1_COND "
	cQuery += " AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
	cQuery += " AND SE4.D_E_L_E_T_ <> '*' "
	cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "
    cQuery += " AND SF4.D_E_L_E_T_<>'*' "
    cQuery += " AND SF4.F4_FILIAL='"+xFilial("SF4")+"' "
    cQuery += " AND SF4.F4_DUPLIC='S' "

	//cQuery += " AND F1_COND<>' ' "

    cQuery += "UNION "

    cQuery += "SELECT "

    cQuery += " SD1.D1_DOC, "
	cQuery += " SD1.D1_SERIE, "
	cQuery += " D1_EMISSAO, "
	cQuery += " D1_DTDIGIT, "
	cQuery += " D1_TIPODOC, "
	cQuery += " SD1.D1_FORNECE, "
	cQuery += " SD1.D1_LOJA, "
	cQuery += " A2_NOME A1_NOME, "
	cQuery += " D1_COD, "
	cQuery += " B1_DESC, "
	cQuery += " D1_CF, "
	cQuery += " D1_TES, "
	cQuery += " D1_PICM, "
	cQuery += " D1_IPI, "
	cQuery += " D1_LOCAL, "
	cQuery += " D1_QUANT, "
	cQuery += " D1_VUNIT, "
	cQuery += " D1_TOTAL, "
	cQuery += " F1_COND, "
	cQuery += " D1_VALICM, "
	cQuery += " D1_VALIPI, "
	cQuery += " D1_VALFRE, "
	cQuery += " D1_DESPESA, "
	cQuery += " F1_SEGURO, "
	cQuery += " F1_DESCONT, "
	cQuery += " F1_VALMERC "

    cQuery += "FROM "+RetSqlName("SF1")+" SF1 ,"+RetSqlName("SD1")+" SD1 ,"
    cQuery += RetSqlName("SA2")+" SA2, "
    cQuery += RetSqlName("SB1")+" SB1, "
    cQuery += RetSqlName("SE4")+" SE4, "
    cQuery += RetSqlName("SF4")+" SF4 "
    
    cQuery += "WHERE "
    cQuery += " SF1.F1_FILIAL='"+xFilial("SF1")+"' AND "
 	cQuery += " SF1.D_E_L_E_T_ <> '*' AND "
 	cQuery += " NOT ("+IsRemito(3,'SF1.F1_TIPODOC')+ ") AND "

    cQuery += " SA2.A2_FILIAL ='"+xFilial("SA2")+"' AND "
    cQuery += " SA2.A2_COD = SD1.D1_FORNECE AND "
    cQuery += " SA2.A2_LOJA = SD1.D1_LOJA AND "
    cQuery += " SA2.D_E_L_E_T_ <> '*' AND "

    cQuery += " SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND "
    cQuery += " SD1.D1_DOC = SF1.F1_DOC AND "
    cQuery += " SD1.D1_SERIE = SF1.F1_SERIE AND "
    cQuery += " SD1.D1_FORNECE = SF1.F1_FORNECE AND "
    cQuery += " SD1.D1_LOJA = SF1.F1_LOJA AND "
    cQuery += " SD1.D1_TIPO NOT IN ('D','B') AND "                       
    cQuery += " SD1.D1_TIPODOC = SF1.F1_TIPODOC AND "
    cQuery += " SD1.D_E_L_E_T_ <> '*' AND "
    cQuery += " D1_COD >= '"  		    + MV_PAR01	+ "' AND "
    cQuery += " D1_COD <= '"  	        + MV_PAR02	+ "' AND "
    cQuery += " D1_DTDIGIT >= '" + DTOS(MV_PAR03)	+ "' AND "
    cQuery += " D1_DTDIGIT <= '" + DTOS(MV_PAR04)	+ "' AND "
    cQuery += " D1_GRUPO >= '"  		+ MV_PAR05	+ "' AND "
    cQuery += " D1_GRUPO <= '"  		+ MV_PAR06	+ "' AND "
    cQuery += " D1_FORNECE >= '"  		+ MV_PAR07	+ "' AND "
    cQuery += " D1_FORNECE <= '"  		+ MV_PAR08	+ "' AND "
    cQuery += " D1_LOCAL >= '"  		+ MV_PAR09	+ "' AND "
    cQuery += " D1_LOCAL <= '"  		+ MV_PAR10	+ "' AND "
    cQuery += " D1_DOC >= '"  	    	+ MV_PAR11	+ "' AND "
    cQuery += " D1_DOC <= '"  		    + MV_PAR12	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE")+ " >= '" + MV_PAR13	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE")+ " <= '" + MV_PAR14	+ "' AND "
    cQuery += " D1_TES >= '" + MV_PAR15	+ "' AND "
    cQuery += " D1_TES <= '" + MV_PAR16	+ "' "
    cQuery += " AND ((D1_CF LIKE '%949%' AND B1_TIPO='SV') OR (D1_CF NOT LIKE '%949%')) "
    
    cQuery += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery += " AND SB1.B1_COD = SD1.D1_COD "
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' "
        
    cQuery += " AND SE4.E4_CODIGO = SF1.F1_COND "
	cQuery += " AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
	cQuery += " AND SE4.D_E_L_E_T_ <> '*' "
	cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "
    cQuery += " AND SF4.D_E_L_E_T_<>'*' "
    cQuery += " AND SF4.F4_FILIAL='"+xFilial("SF4")+"' "
    cQuery += " AND SF4.F4_DUPLIC='S' "
    //cQuery += " AND F1_COND<>'' ) AS TABELA"
	cQuery += " ) AS TABELA"*/

    cQuery += " SELECT "
    cQuery += "  SUM(D1_TOTAL) D1_TOTAL "
    cQuery += " FROM ( "
    cQuery += "     SELECT  "
    cQuery += "         SUM(D1_TOTAL) D1_TOTAL "
    cQuery += "     FROM SF1010 SF1  "
    cQuery += "         INNER JOIN SD1010 SD1 ON  "
    cQuery += "     		D1_DOC = F1_DOC "
    cQuery += "     		AND F1_FORNECE = D1_FORNECE "
    cQuery += "     		AND F1_LOJA = D1_LOJA "
    cQuery += "     		AND SD1.D_E_L_E_T_ <>'*' "
    cQuery += "     		AND SD1.D1_FILIAL ='"+xFilial("SD1")+"' "
    cQuery += "     		AND SF1.F1_TIPO NOT IN ('D','I','P') "
    cQuery += "     	INNER JOIN SF4010 SF4 ON "
    cQuery += "     		SF4.F4_CODIGO = SD1.D1_TES "
    cQuery += "     		AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += "     		AND SF4.F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery += "     		AND SF4.F4_DUPLIC = 'S' "
    cQuery += "     	INNER JOIN SA2010 SA2 ON "
    cQuery += "             SA2.A2_FILIAL = '"+xFilial("SA2")+"' "
    cQuery += "             AND SA2.A2_COD = SD1.D1_FORNECE "
    cQuery += "             AND SA2.A2_LOJA = SD1.D1_LOJA "
    cQuery += "             AND SA2.D_E_L_E_T_ <> '*' "
    cQuery += "     	INNER JOIN SB1010 SB1 ON "
    cQuery += "             SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "             AND SB1.B1_COD = SD1.D1_COD "
    cQuery += "             AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "         LEFT JOIN SE4010 SE4 ON "
    cQuery += "             SE4.E4_CODIGO = SF1.F1_COND "
    cQuery += "             AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
    cQuery += "             AND SE4.D_E_L_E_T_ <> '*' "
    cQuery += "      WHERE "
    cQuery += "       SF1.D_E_L_E_T_<>'*' "
    cQuery += "       AND SF1.F1_FILIAL ='"+xFilial("SF1")+"' "
    cQuery += "       AND SD1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
    cQuery += "     UNION ALL  "
    cQuery += "     SELECT  "
    cQuery += "      D1_TOTAL "
    cQuery += "     FROM SF1010 SF1  "
    cQuery += "         INNER JOIN SD1010 SD1 ON  "
    cQuery += "     		D1_DOC = F1_DOC "
    cQuery += "     		AND F1_FORNECE = D1_FORNECE "
    cQuery += "     		AND F1_LOJA = D1_LOJA "
    cQuery += "     		AND SD1.D_E_L_E_T_ <>'*' "
    cQuery += "     		AND SD1.D1_FILIAL ='"+xFilial("SD1")+"' "
    cQuery += "     		AND SF1.F1_TIPO NOT IN ('D','I','P') "
    cQuery += "     	INNER JOIN SF4010 SF4 ON "
    cQuery += "     		SF4.F4_CODIGO = SD1.D1_TES "
    cQuery += "     		AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += "     		AND SF4.F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery += "     		AND SF4.F4_DUPLIC = 'S' "
    cQuery += "     	INNER JOIN SA1010 SA1 ON "
    cQuery += "             SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery += "             AND SA1.A1_COD = SD1.D1_FORNECE "
    cQuery += "             AND SA1.A1_LOJA = SD1.D1_LOJA "
    cQuery += "             AND SA1.D_E_L_E_T_ <> '*' "
    cQuery += "     	INNER JOIN SB1010 SB1 ON "
    cQuery += "             SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "             AND SB1.B1_COD = SD1.D1_COD "
    cQuery += "             AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "         LEFT JOIN SE4010 SE4 ON "
    cQuery += "             SE4.E4_CODIGO = SF1.F1_COND "
    cQuery += "             AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
    cQuery += "             AND SE4.D_E_L_E_T_ <> '*' "
    cQuery += "      WHERE "
    cQuery += "       SF1.D_E_L_E_T_<>'*' "
    cQuery += "       AND SF1.F1_FILIAL ='"+xFilial("SF1")+"' "
    cQuery += "       AND SD1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"') AS TAB "

	If Select("QRYTOTAL") > 0
		dbSelectARea("QRYTOTAL")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYTOTAL"

    If QRYTOTAL->(!Eof())
    
        nRetorno:=QRYTOTAL->D1_TOTAL
    
        QRYTOTAL->(dbSkip())
    EndIf

Return nRetorno


Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    Local nTotal:=0
    Local nPrzMedio:=0

    nTotal:=fTotal()
       
  	// sql matr080

	/*cQuery := "SELECT "
	
    cQuery += " SD1.D1_DOC, "
	cQuery += " SD1.D1_SERIE, "
	cQuery += " D1_EMISSAO, "
	cQuery += " D1_DTDIGIT, "
	cQuery += " D1_TIPODOC, "
	cQuery += " SD1.D1_FORNECE, "
	cQuery += " SD1.D1_LOJA, "
	cQuery += " A1_NOME, "
	cQuery += " D1_COD, "
	cQuery += " B1_DESC, "
	cQuery += " D1_CF, "
	cQuery += " D1_TES, "
	cQuery += " D1_PICM, "
	cQuery += " D1_IPI, "
	cQuery += " D1_LOCAL, "
	cQuery += " D1_QUANT, "
	cQuery += " D1_VUNIT, "
	cQuery += " D1_TOTAL, "
	cQuery += " F1_COND, "
	cQuery += " D1_VALICM, "
	cQuery += " D1_VALIPI, "
	cQuery += " D1_VALFRE, "
	cQuery += " D1_DESPESA, "
	cQuery += " F1_SEGURO, "
	cQuery += " F1_DESCONT, "
	cQuery += " F1_VALMERC, "
    cQuery += " E4_COND, "
	cQuery += " E4_DESCRI "

  	cQuery += "FROM "+RetSqlName("SF1")+" SF1 ,"+RetSqlName("SD1")+" SD1 ,"
    cQuery += RetSqlName("SA1")+" SA1,  "
    cQuery += RetSqlName("SB1")+" SB1, "
    cQuery += RetSqlName("SE4")+" SE4, "
    cQuery += RetSqlName("SF4")+" SF4 "

    cQuery += " WHERE "
    cQuery += "  SF1.F1_FILIAL='"+xFilial("SF1")+"' AND "
  	cQuery += "  NOT ("+IsRemito(3,'SF1.F1_TIPODOC')+ ") AND "
    cQuery += "  SF1.D_E_L_E_T_ <> '*' AND "
    
    cQuery += " SA1.A1_FILIAL ='"+xFilial("SA1")+"' AND "
    cQuery += " SA1.A1_COD = SD1.D1_FORNECE AND "
    cQuery += " SA1.A1_LOJA = SD1.D1_LOJA AND "
    cQuery += " SA1.D_E_L_E_T_ <> '*' AND "

    cQuery += "  SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND "
    cQuery += "  SD1.D1_DOC = SF1.F1_DOC AND "
    cQuery += "  SD1.D1_SERIE = SF1.F1_SERIE AND "
    cQuery += "  SD1.D1_FORNECE = SF1.F1_FORNECE AND "
    cQuery += "  SD1.D1_LOJA = SF1.F1_LOJA AND "
    cQuery += "  SD1.D1_TIPO IN ('D','B') AND "
    cQuery += "  SD1.D1_TIPODOC = SF1.F1_TIPODOC AND "
    cQuery += "  SD1.D_E_L_E_T_ <> '*' AND "
    cQuery += " D1_COD >= '"  		    + MV_PAR01	+ "' AND "
    cQuery += " D1_COD <= '"  	        + MV_PAR02	+ "' AND "
    cQuery += " D1_DTDIGIT >= '" + DTOS(MV_PAR03)	+ "' AND "
    cQuery += " D1_DTDIGIT <= '" + DTOS(MV_PAR04)	+ "' AND "
    cQuery += " D1_GRUPO >= '"  		+ MV_PAR05	+ "' AND "
    cQuery += " D1_GRUPO <= '"  		+ MV_PAR06	+ "' AND "
    cQuery += " D1_FORNECE >= '"  		+ MV_PAR07	+ "' AND "
    cQuery += " D1_FORNECE <= '"  		+ MV_PAR08	+ "' AND "
    cQuery += " D1_LOCAL >= '"  		+ MV_PAR09	+ "' AND "
    cQuery += " D1_LOCAL <= '"  		+ MV_PAR10	+ "' AND "
    cQuery += " D1_DOC >= '"  	    	+ MV_PAR11	+ "' AND "
    cQuery += " D1_DOC <= '"  		    + MV_PAR12	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE") + " >= '" + MV_PAR13	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE") + " <= '" 	+ MV_PAR14	+ "' AND "
    cQuery += " D1_TES >= '"  	        + MV_PAR15	+ "' AND "
    cQuery += " D1_TES <= '"  	        + MV_PAR16	+ "' "
    cQuery += " AND ((D1_CF LIKE '%949%' AND B1_TIPO='SV') OR (D1_CF NOT LIKE '%949%')) "

    cQuery += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery += " AND SB1.B1_COD = SD1.D1_COD "
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' "
    
	//cQuery += " AND F1_COND<>' ' "
    cQuery += " AND SE4.E4_CODIGO = SF1.F1_COND "
	cQuery += " AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
	cQuery += " AND SE4.D_E_L_E_T_ <> '*' "
	cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "
	cQuery += " AND SF4.D_E_L_E_T_<>'*'"
    cQuery += " AND SF4.F4_FILIAL='"+xFilial("SF4")+"' "
    cQuery += " AND SF4.F4_DUPLIC='S' "
    
    cQuery += "UNION "

    cQuery += "SELECT "

    cQuery += " SD1.D1_DOC, "
	cQuery += " SD1.D1_SERIE, "
	cQuery += " D1_EMISSAO, "
	cQuery += " D1_DTDIGIT, "
	cQuery += " D1_TIPODOC, "
	cQuery += " SD1.D1_FORNECE, "
	cQuery += " SD1.D1_LOJA, "
	cQuery += " A2_NOME , "
	cQuery += " D1_COD, "
	cQuery += " B1_DESC, "
	cQuery += " D1_CF, "
	cQuery += " D1_TES, "
	cQuery += " D1_PICM, "
	cQuery += " D1_IPI, "
	cQuery += " D1_LOCAL, "
	cQuery += " D1_QUANT, "
	cQuery += " D1_VUNIT, "
	cQuery += " D1_TOTAL, "
	cQuery += " F1_COND, "
	cQuery += " D1_VALICM, "
	cQuery += " D1_VALIPI, "
	cQuery += " D1_VALFRE, "
	cQuery += " D1_DESPESA, "
	cQuery += " F1_SEGURO, "
	cQuery += " F1_DESCONT, "
	cQuery += " F1_VALMERC, "
    cQuery += " E4_COND, "
	cQuery += " E4_DESCRI "

    cQuery += "FROM "+RetSqlName("SF1")+" SF1 ,"+RetSqlName("SD1")+" SD1 ,"
    cQuery += RetSqlName("SA2")+" SA2, "
    cQuery += RetSqlName("SB1")+" SB1, "
    cQuery += RetSqlName("SE4")+" SE4, "
    cQuery += RetSqlName("SF4")+" SF4 "
    
    cQuery += "WHERE "
    cQuery += " SF1.F1_FILIAL='"+xFilial("SF1")+"' AND "
 	cQuery += " SF1.D_E_L_E_T_ <> '*' AND "
    
     cQuery += " SA2.A2_FILIAL ='"+xFilial("SA2")+"' AND "
    cQuery += " SA2.A2_COD = SD1.D1_FORNECE AND "
    cQuery += " SA2.A2_LOJA = SD1.D1_LOJA AND "
    cQuery += " SA2.D_E_L_E_T_ <> '*' AND "

 	cQuery += " NOT ("+IsRemito(3,'SF1.F1_TIPODOC')+ ") AND "
    cQuery += " SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND "
    cQuery += " SD1.D1_DOC = SF1.F1_DOC AND "
    cQuery += " SD1.D1_SERIE = SF1.F1_SERIE AND "
    cQuery += " SD1.D1_FORNECE = SF1.F1_FORNECE AND "
    cQuery += " SD1.D1_LOJA = SF1.F1_LOJA AND "
    cQuery += " SD1.D1_TIPO NOT IN ('D','B') AND "                       
    cQuery += " SD1.D1_TIPODOC = SF1.F1_TIPODOC AND "
    cQuery += " SD1.D_E_L_E_T_ <> '*' AND "
       
    cQuery += " D1_COD >= '"  		    + MV_PAR01	+ "' AND "
    cQuery += " D1_COD <= '"  	        + MV_PAR02	+ "' AND "
    cQuery += " D1_DTDIGIT >= '" + DTOS(MV_PAR03)	+ "' AND "
    cQuery += " D1_DTDIGIT <= '" + DTOS(MV_PAR04)	+ "' AND "
    cQuery += " D1_GRUPO >= '"  		+ MV_PAR05	+ "' AND "
    cQuery += " D1_GRUPO <= '"  		+ MV_PAR06	+ "' AND "
    cQuery += " D1_FORNECE >= '"  		+ MV_PAR07	+ "' AND "
    cQuery += " D1_FORNECE <= '"  		+ MV_PAR08	+ "' AND "
    cQuery += " D1_LOCAL >= '"  		+ MV_PAR09	+ "' AND "
    cQuery += " D1_LOCAL <= '"  		+ MV_PAR10	+ "' AND "
    cQuery += " D1_DOC >= '"  	    	+ MV_PAR11	+ "' AND "
    cQuery += " D1_DOC <= '"  		    + MV_PAR12	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE")+ " >= '" + MV_PAR13	+ "' AND "
    cQuery += SerieNfId("SD1",3,"D1_SERIE")+ " <= '" + MV_PAR14	+ "' AND "
    cQuery += " D1_TES >= '" + MV_PAR15	+ "' AND "
    cQuery += " D1_TES <= '" + MV_PAR16	+ "' "
    cQuery += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery += " AND SB1.B1_COD = SD1.D1_COD "
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += " AND ((D1_CF LIKE '%949%' AND B1_TIPO='SV') OR (D1_CF NOT LIKE '%949%')) "
	//cQuery += " AND F1_COND<>'' "
    cQuery += " AND SE4.E4_CODIGO = SF1.F1_COND "
	cQuery += " AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
	cQuery += " AND SE4.D_E_L_E_T_ <> '*' "
	cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "
	cQuery += " AND SF4.D_E_L_E_T_<>'*' "
    cQuery += " AND SF4.F4_FILIAL='"+xFilial("SF4")+"' "
    cQuery += " AND SF4.F4_DUPLIC='S' "
    
    cQuery += " ORDER BY 1,2,3,4,5,6"*/

    cQuery += " SELECT  "
    cQuery += "     SD1.D1_DOC, "
    cQuery += "     SD1.D1_SERIE, "
    cQuery += "     D1_EMISSAO, "
    cQuery += "     D1_DTDIGIT, "
    cQuery += "     D1_TIPODOC, "
    cQuery += "     SD1.D1_FORNECE, "
    cQuery += "     SD1.D1_LOJA, "
    cQuery += "     A2_NOME, "
    cQuery += "     D1_COD, "
    cQuery += "     B1_DESC, "
    cQuery += "     D1_CF, "
    cQuery += "     D1_TES, "
    cQuery += "     D1_PICM, "
    cQuery += "     D1_IPI, "
    cQuery += "     D1_LOCAL, "
    cQuery += "     D1_QUANT, "
    cQuery += "     D1_VUNIT, "
    cQuery += "     D1_TOTAL, "
    cQuery += "     F1_COND, "
    cQuery += "     D1_VALICM, "
    cQuery += "     D1_VALIPI, "
    cQuery += "     D1_VALFRE, "
    cQuery += "     D1_DESPESA, "
    cQuery += "     F1_SEGURO, "
    cQuery += "     F1_DESCONT, "
    cQuery += "     F1_VALMERC, "
    cQuery += "     E4_COND, "
    cQuery += "     E4_DESCRI "
    cQuery += " FROM SF1010 SF1 " 
    cQuery += "     INNER JOIN SD1010 SD1 ON  "
    cQuery += " 		D1_DOC = F1_DOC "
    cQuery += " 		AND F1_FORNECE = D1_FORNECE "
    cQuery += " 		AND F1_LOJA = D1_LOJA "
    cQuery += " 		AND SD1.D_E_L_E_T_ <>'*' "
    cQuery += " 		AND SD1.D1_FILIAL ='"+xFilial("SD1")+"' "
    cQuery += " 		AND SF1.F1_TIPO NOT IN ('D','I','P') "
    cQuery += " 	INNER JOIN SF4010 SF4 ON "
    cQuery += " 		SF4.F4_CODIGO = SD1.D1_TES "
    cQuery += " 		AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += " 		AND SF4.F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery += " 		AND SF4.F4_DUPLIC = 'S' "
    cQuery += " 	INNER JOIN SA2010 SA2 ON "
    cQuery += "         SA2.A2_FILIAL = '"+xFilial("SA2")+"' "
    cQuery += "         AND SA2.A2_COD = SD1.D1_FORNECE "
    cQuery += "         AND SA2.A2_LOJA = SD1.D1_LOJA "
    cQuery += "         AND SA2.D_E_L_E_T_ <> '*' "
    cQuery += " 	INNER JOIN SB1010 SB1 ON "
    cQuery += "         SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "         AND SB1.B1_COD = SD1.D1_COD "
    cQuery += "         AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "     LEFT JOIN SE4010 SE4 ON "
    cQuery += "         SE4.E4_CODIGO = SF1.F1_COND "
    cQuery += "         AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
    cQuery += "         AND SE4.D_E_L_E_T_ <> '*' "
    cQuery += "  WHERE "
    cQuery += "   SF1.D_E_L_E_T_<>'*' "
    cQuery += "   AND SF1.F1_FILIAL ='"+xFilial("SF1")+"' "
    cQuery += "   AND SD1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
    cQuery += " UNION ALL  "
    cQuery += " SELECT  "
    cQuery += "     SD1.D1_DOC, "
    cQuery += "     SD1.D1_SERIE, "
    cQuery += "     D1_EMISSAO, "
    cQuery += "     D1_DTDIGIT, "
    cQuery += "     D1_TIPODOC, "
    cQuery += "     SD1.D1_FORNECE, "
    cQuery += "     SD1.D1_LOJA, "
    cQuery += "     A1_NOME A2_NOME, "
    cQuery += "     D1_COD, "
    cQuery += "     B1_DESC, "
    cQuery += "     D1_CF, "
    cQuery += "     D1_TES, "
    cQuery += "     D1_PICM, "
    cQuery += "     D1_IPI, "
    cQuery += "     D1_LOCAL, "
    cQuery += "     D1_QUANT, "
    cQuery += "     D1_VUNIT, "
    cQuery += "     D1_TOTAL, "
    cQuery += "     F1_COND, "
    cQuery += "     D1_VALICM, "
    cQuery += "     D1_VALIPI, "
    cQuery += "     D1_VALFRE, "
    cQuery += "     D1_DESPESA, "
    cQuery += "     F1_SEGURO, "
    cQuery += "     F1_DESCONT, "
    cQuery += "     F1_VALMERC, "
    cQuery += "     E4_COND, "
    cQuery += "     E4_DESCRI "
    cQuery += " FROM SF1010 SF1 " 
    cQuery += "     INNER JOIN SD1010 SD1 ON  "
    cQuery += " 		D1_DOC = F1_DOC "
    cQuery += " 		AND F1_FORNECE = D1_FORNECE "
    cQuery += " 		AND F1_LOJA = D1_LOJA "
    cQuery += " 		AND SD1.D_E_L_E_T_ <>'*' "
    cQuery += " 		AND SD1.D1_FILIAL ='"+xFilial("SD1")+"' "
    cQuery += " 		AND SF1.F1_TIPO NOT IN ('D','I','P') "
    cQuery += " 	INNER JOIN SF4010 SF4 ON "
    cQuery += " 		SF4.F4_CODIGO = SD1.D1_TES "
    cQuery += " 		AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += " 		AND SF4.F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery += " 		AND SF4.F4_DUPLIC = 'S' "
    cQuery += " 	INNER JOIN SA1010 SA1 ON "
    cQuery += "         SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery += "         AND SA1.A1_COD = SD1.D1_FORNECE "
    cQuery += "         AND SA1.A1_LOJA = SD1.D1_LOJA "
    cQuery += "         AND SA1.D_E_L_E_T_ <> '*' "
    cQuery += " 	INNER JOIN SB1010 SB1 ON "
    cQuery += "         SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "         AND SB1.B1_COD = SD1.D1_COD "
    cQuery += "         AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "     LEFT JOIN SE4010 SE4 ON "
    cQuery += "         SE4.E4_CODIGO = SF1.F1_COND "
    cQuery += "         AND SE4.E4_FILIAL = '"+xFilial("SE4")+"' "
    cQuery += "         AND SE4.D_E_L_E_T_ <> '*' "
    cQuery += "  WHERE "
    cQuery += "   SF1.D_E_L_E_T_<>'*' "
    cQuery += "   AND SF1.F1_FILIAL ='"+xFilial("SF1")+"' "
    cQuery += "   AND SD1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "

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

        nPrzMedio:=fMedDiaPag(QRY->E4_COND)

        oSection1:CELL("D1_DOC"):SetBlock({|| QRY->D1_DOC })
        oSection1:CELL("D1_SERIE"):SetBlock({||QRY->D1_SERIE})
        oSection1:CELL("D1_EMISSAO"):SetBlock({|| StoD(QRY->D1_EMISSAO)})
        oSection1:CELL("D1_DTDIGIT"):SetBlock({|| StoD(QRY->D1_DTDIGIT)})
        oSection1:CELL("D1_TIPODOC"):SetBlock({|| QRY->D1_TIPODOC})
        oSection1:CELL("D1_FORNECE"):SetBlock({|| QRY->D1_FORNECE})
        oSection1:CELL("D1_LOJA"):SetBlock({|| QRY->D1_LOJA})
        oSection1:CELL("A2_NOME"):SetBlock({|| QRY->A2_NOME})
        oSection1:CELL("D1_COD"):SetBlock({|| QRY->D1_COD})
        oSection1:CELL("B1_DESC"):SetBlock({|| QRY->B1_DESC})
        oSection1:CELL("D1_CF"):SetBlock({|| QRY->D1_CF})
        oSection1:CELL("D1_TES"):SetBlock({|| QRY->D1_TES})
        oSection1:CELL("D1_PICM"):SetBlock({|| QRY->D1_PICM})
        oSection1:CELL("D1_IPI"):SetBlock({|| QRY->D1_IPI})
        oSection1:CELL("D1_LOCAL"):SetBlock({|| QRY->D1_LOCAL})
        oSection1:CELL("D1_QUANT"):SetBlock({|| QRY->D1_QUANT})
        oSection1:CELL("D1_VUNIT"):SetBlock({|| QRY->D1_VUNIT})
        oSection1:CELL("D1_TOTAL"):SetBlock({|| QRY->D1_TOTAL})
        oSection1:CELL("PERCXNOTA"):SetBlock({|| QRY->D1_TOTAL/nTotal})
        oSection1:CELL("F1_COND"):SetBlock({|| QRY->F1_COND})
        oSection1:CELL("E4_COND"):SetBlock({||  nPrzMedio})
        oSection1:CELL("PMP"):SetBlock({|| nPrzMedio*(QRY->D1_TOTAL/nTotal) })
        oSection1:CELL("E4_DESCRI"):SetBlock({|| QRY->E4_DESCRI})
        oSection1:CELL("D1_VALICM"):SetBlock({|| QRY->D1_VALICM})
        oSection1:CELL("D1_VALIPI"):SetBlock({|| QRY->D1_VALIPI})
        oSection1:CELL("D1_VALFRE"):SetBlock({|| QRY->D1_VALFRE})
        oSection1:CELL("D1_DESPESA"):SetBlock({|| QRY->D1_DESPESA})
        oSection1:CELL("F1_SEGURO"):SetBlock({|| QRY->F1_SEGURO})
        oSection1:CELL("F1_DESCONT"):SetBlock({|| QRY->F1_DESCONT})
        oSection1:CELL("F1_VALMERC"):SetBlock({|| QRY->F1_VALMERC})

		oSection1:PrintLine()

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fMedDiaPag(cCondicao)

    Local cFormula:=""
    Local nMediaDias:=0
    Local nRepete:=0
    Local aDias:={}
    Local i:=1

    If(AT("[", cCondicao )>0 )
        cFormula:=substr(cCondicao,AT("[", cCondicao )+1,AT("]", cCondicao )-2)
        nRepete:=u_zConta(cFormula, ",", .F.)+1
        If(nRepete=0)
            nRepete:=1
        EndIf
        aDias:=StrTokArr2( cFormula, "," )
        
        While(i<=Len(aDias))
            nMediaDias+=Val(aDias[i])
            i+=1
        EndDO
        
        nMediaDias:=nMediaDias/nRepete
    Else
        cFormula:=cCondicao
        nRepete:=u_zConta(cFormula, ",", .F.)+1
        If(nRepete=0)
            nRepete:=1
        EndIf
          aDias:=StrTokArr2( cFormula, "," )
        
        While(i<=Len(aDias))
            nMediaDias+=Val(aDias[i])
            i+=1
        EndDO

        nMediaDias:=nMediaDias/nRepete
    EndIf

Return nMediaDias

/*/{Protheus.doc} zConta
FunÁ„o que conta quantos caracteres repetem em uma string
@type function
@author Atilio
@since 13/11/2016
@version 1.0
    @param cPalavra, character, Palavra a ser considerada
    @param cCaracter, character, Caracter a ser procurado
    @param lMaiusculo, logic, Transforma tudo em maiusculo
    @return nTotal, Total de caracteres encontrados
    @example
    u_zConta("Daniel Atilio", "a", .T.) //retorna 2
/*/
 
User Function zConta(cPalavra, cCaracter, lMaiusculo)
    Local aArea       := GetArea()
    Local nTotal      := 0
    Local nAtual      := 0
    Default cPalavra  := ""
    Default cCaracter := ""
     
    //Se transforma tudo em maiusculo
    If lMaiusculo
        cPalavra  := Upper(cPalavra)
        cCaracter := Upper(cCaracter)
    EndIf
     
    //Percorre todas as letras da palavra
    For nAtual := 1 To Len(cPalavra)
        //Se a posiÁ„o atual for igual ao caracter procurado, incrementa o valor
        If SubStr(cPalavra, nAtual, 1) == cCaracter
            nTotal++
        EndIf
    Next
     
    RestArea(aArea)
Return nTotal

Static Function fAjusteSx1(cPerg)
	**********************************
    
    U_XPutSx1(cPerg,"01","Produto De"		,"","","MV_CH1","C",15,0,0,"G","","SB1"	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Ate"	,"","","MV_CH2","C",15,0,0,"G","","SB1"	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

    U_XPutSx1(cPerg,"03","Dt. Dig. De"		,"","","MV_CH3","D",08,0,0,"G","",""	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"04","Dt. Dig. Ate"		,"","","MV_CH4","D",08,0,0,"G","",""	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})

	U_XPutSx1(cPerg,"05","Grupo De"		,"","","MV_CH1","C",04,0,0,"G","","SBM"	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"06","Grupo Ate"	,"","","MV_CH2","C",04,0,0,"G","","SBM"	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

	U_XPutSx1(cPerg,"07","Fornecedor De"		,"","","MV_CH1","C",06,0,0,"G","","SA2"	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"08","Fornecedor Ate"	,"","","MV_CH2","C",06,0,0,"G","","SA2"	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

	U_XPutSx1(cPerg,"09","Armazem De"		,"","","MV_CH1","C",02,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"10","Armazem Ate"	,"","","MV_CH2","C",02,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

	U_XPutSx1(cPerg,"11","Nf De"		,"","","MV_CH1","C",09,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"12","Nf Ate"	,"","","MV_CH2","C",09,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

	U_XPutSx1(cPerg,"13","SÈrie De"		,"","","MV_CH1","C",03,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"14","SÈrie Ate"	,"","","MV_CH2","C",03,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

	U_XPutSx1(cPerg,"15","TES De"		,"","","MV_CH1","C",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"16","TES Ate"	,"","","MV_CH2","C",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

	/*U_XPutSx1(cPerg,"17","Etapa De"		,"","","MV_CH1","C",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"18","Etapa Ate"	,"","","MV_CH2","C",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	
	U_XPutSx1(cPerg,"19","Etapa De"		,"","","MV_CH1","C",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"20","Etapa Ate"	,"","","MV_CH2","C",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	
	U_XPutSx1(cPerg,"21","Etapa De"		,"","","MV_CH1","C",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"22","Etapa Ate"	,"","","MV_CH2","C",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})*/

Return
