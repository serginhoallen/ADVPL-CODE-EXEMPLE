#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  VED433    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  31/08/21 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥relatÛrio de n„o conformidade.                              ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED433()
	**********************
	Local oReport
	Local cPerg	:= 'VED433'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED433',"RelatÛrio N„o Conformidade",,{|oReport| PrintReport(oReport)},"RelatÛrio N„o Conformidade")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"RelatÛrio N„o Conformidade",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()
    TRCell():New(oSection1,"QI2_GARINC"	        ,"QRY","Cod Garant"             ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_DTCHEG"	    ,"QRY","Dt. Chegada"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_DTCADA"	        ,"QRY","Dt. Cadastro"           ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_DOC"	        ,"QRY","Doc"                    ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)    
    TRCell():New(oSection1,"Z43_SEMNOT"	        ,"QRY","Sem nota"               ,/*"@E 999,999.99"*/,4,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_ERRIMP"	        ,"QRY","Erro Imp."              ,/*"@E 999,999.99"*/,4,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_SEMFIC"	        ,"QRY","S/ Fich."               ,/*"@E 999,999.99"*/,4,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_SMDSGR"	        ,"QRY","S/ Dec.Erro"            ,/*"@E 999,999.99"*/,4,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_SEMPEC"	        ,"QRY","S/ PeÁa"                ,/*"@E 999,999.99"*/,4,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z43_RESOLV"	        ,"QRY","Resolvido?"             ,/*"@E 999,999.99"*/,4,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DATA_ENCERRADO"	    ,"QRY","Dt.Encerrado"           ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DIAS_ENTRADA"	    ,"QRY","Dias Encer."            ,/*"@E 999,999.99"*/,5,.F.,/*{|| code-block de impressao }*/)

    TRCell():New(oSection1,"QI2_FNC"	        ,"QRY","FNC"                    ,/*"@E 999,999.99"*/,30,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"ATENDIMENTO"	    ,"QRY","Atendimento"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SUPER_RESP"	        ,"QRY","Sup. Resp"              ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QI2_CODCLI"	        ,"QRY","Cliente"                ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QI2_LOJCLI"	        ,"QRY","Lj. Cliente"            ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"A1_NOME"	        ,"QRY","Nome Cliente"           ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOTA_FISCAL"	    ,"QRY","Nota Fiscal"            ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"COD_PRODUTO"	    ,"QRY","Produto"                ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESCRICAO"	        ,"QRY","Desc. Produto"          ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI2_DTPROD"	        ,"QRY","Dt. ProduÁ„o"          ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DSC_ORIGEM"	        ,"QRY","Desc. Origem"           ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SUBGRUPO"	        ,"QRY","Subgrupo"                ,/*"@E 999,999.99"*/,100,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FAMILIA"	        ,"QRY","FamÌlia"                ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD_DEFEITO"	    ,"QRY","Qtde. Defeito"          ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD_DEVOLVIDA"	    ,"QRY","Qtde. Devolvida"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESC_QNC"	        ,"QRY","Desc. Detalhada"         ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QI2_STATUS"	        ,"QRY","Status"                 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DATA_CORRENCIA"	    ,"QRY","Dt. InÌcio"             ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DATA_PREV_ENCERRA"	,"QRY","Dt. Prev. Enc."         ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DATA_CONCLUSAO_REAL","QRY","Dt. Conclus„o"          ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TEMPO_ABERTURA"	    ,"QRY","Tempo Abertura (Dias)"  ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI2_MATRES"	        ,"QRY","Responsavel"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QAA_NOME"	        ,"QRY","Nome Resp."             ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI2_ORIGEM"	        ,"QRY","Origem"                 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI2_CODFOR"	        ,"QRY","Fornecedor"             ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI2_LOJFOR"	        ,"QRY","Lj. Fornecedor"         ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI0_DESC1"	        ,"QRY","Causa 1"                ,/*"@E 999,999.99"*/,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI0_DESC2"	        ,"QRY","Causa 2"                ,/*"@E 999,999.99"*/,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI0_DESC3"	        ,"QRY","Causa 3"                ,/*"@E 999,999.99"*/,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI0_DESC4"	        ,"QRY","Causa 4"                ,/*"@E 999,999.99"*/,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QI8_VLCUST"	        ,"QRY","Vlr. Custo"             ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PERC"	            ,"QRY","% Perc."                ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
   	
	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT "
    cQuery+="     DISTINCT(I2.QI2_FNC) QI2_FNC, "
    cQuery+="     QI2_GARINC, "
    cQuery+="     CONVERT(DATE, Z43_DTCHEG, 103) Z43_DTCHEG , " 
    cQuery+="     CONVERT(DATE, Z43_DTCADA, 103) Z43_DTCADA , "
    cQuery+="     Z43_DOC, "
    cQuery+="     CASE WHEN Z43_SEMNOT ='S' THEN 'SIM' WHEN Z43_SEMNOT IS NULL THEN '' ELSE 'N√O' END AS Z43_SEMNOT, "
    cQuery+="     CASE WHEN Z43_ERRIMP ='S' THEN 'SIM' WHEN Z43_ERRIMP IS NULL THEN ''ELSE 'N√O' END AS Z43_ERRIMP, "
    cQuery+="     CASE WHEN Z43_SEMFIC ='S' THEN 'SIM' WHEN Z43_SEMFIC IS NULL THEN ''ELSE 'N√O' END AS Z43_SEMFIC, "
    cQuery+="     CASE WHEN Z43_SMDSGR ='S' THEN 'SIM' WHEN Z43_SMDSGR IS NULL THEN ''ELSE 'N√O' END AS Z43_SMDSGR, "
    cQuery+="     CASE WHEN Z43_SEMPEC ='S' THEN 'SIM' WHEN Z43_SEMPEC IS NULL THEN ''ELSE 'N√O' END AS Z43_SEMPEC, "
    cQuery+="     CASE WHEN Z43_RESOLV ='S' THEN 'SIM' WHEN Z43_RESOLV IS NULL THEN ''ELSE 'N√O' END AS Z43_RESOLV, "
    cQuery+="     CASE WHEN Z43_RESOLV ='S' THEN  CONVERT(DATE, Z43_DTALTE, 103)  WHEN Z43_RESOLV IS NULL THEN NULL ELSE NULL END AS DATA_ENCERRADO, "
    cQuery+="     CASE WHEN Z43_RESOLV ='S' THEN (DATEDIFF(DAY, Z43_DTCADA, Z43_DTALTE))  WHEN Z43_RESOLV ='N' THEN (DATEDIFF(DAY, Z43_DTCADA, GETDATE())) ELSE 0 END AS DIAS_ENTRADA, "
    cQuery+="     QI2_NCHAMA ATENDIMENTO, "
    cQuery+="     X5.X5_DESCRI AS SUPER_RESP, "
    cQuery+="     I2.QI2_CODCLI, "
    cQuery+="     I2.QI2_LOJCLI, "
    cQuery+="     QI2_VENDA NOTA_FISCAL, "
    cQuery+="     I2.QI2_CODPRO COD_PRODUTO, "
    cQuery+="     B1.B1_DESC DESCRICAO, "
    cQuery+="     QI2_DTPROD, "
    cQuery+="     QI2_QTDPRO QTD_DEFEITO, "
    cQuery+="     QI2_QTDDEV QTD_DEVOLVIDA, "
    cQuery+="      ZV_DESC SUBGRUPO, "
    cQuery+="     X52.X5_DESCRI FAMILIA, "
    cQuery+="    ISNULL(CONVERT(VARCHAR(8000), ( "
	cQuery+="        SELECT "
	cQuery+="            REPLACE(REPLACE(LTRIM(RTRIM(SYP.YP_TEXTO)),'\13\10',''),'\14\10','') "
	cQuery+="        FROM "
	cQuery+="            SYP010 SYP "
	cQuery+="        WHERE "
	cQuery+="            SYP.YP_CHAVE = QI2_DDETA "
	cQuery+="            AND SYP.YP_CAMPO = 'QI2_DDETA'  "
	cQuery+="            AND SYP.D_E_L_E_T_<>'*'  "
	cQuery+="        ORDER BY  "
	cQuery+="            YP_SEQ  "
	cQuery+="        FOR XML PATH ('')  "
	cQuery+="    )),'') DESC_QNC, "

    cQuery+="  CASE WHEN QI2_OCORRE ='' THEN  DATEDIFF(DAY, QI2_OCORRE, GETDATE())   WHEN  QI2_CONREA =''  THEN DATEDIFF(DAY, QI2_OCORRE, GETDATE())  ELSE  DATEDIFF(DAY, QI2_OCORRE, QI2_CONREA) END AS  DATA_DIF, "


    cQuery+="     CASE "
    cQuery+="         WHEN I2.QI2_STATUS = '1' THEN 'REGISTRADA' "
    cQuery+="         WHEN I2.QI2_STATUS = '2' THEN 'EM ANALISE' "
    cQuery+="         WHEN I2.QI2_STATUS = '3' THEN 'PROCEDE' "
    cQuery+="         WHEN I2.QI2_STATUS = '4' THEN 'NAO PROCEDE' "
    cQuery+="         WHEN I2.QI2_STATUS = '5' THEN 'CANCELADA' "
    cQuery+="         ELSE I2.QI2_STATUS "
    cQuery+="     END QI2_STATUS, "

    cQuery+="     CONVERT(DATE, I2.QI2_OCORRE, 103) AS DATA_CORRENCIA, "

    cQuery+="     CASE "
    cQuery+="         WHEN I2.QI2_CONPRE = '' THEN NULL "
    cQuery+="         ELSE CONVERT(DATE, I2.QI2_CONPRE, 103) "
    cQuery+="     END AS DATA_PREV_ENCERRA, "

    cQuery+="     CASE "
    cQuery+="         WHEN I2.QI2_CONREA = '' THEN NULL "
    cQuery+="         ELSE CONVERT(DATE, I2.QI2_CONREA, 103) "
    cQuery+="     END AS DATA_CONCLUSAO_REAL, "

    cQuery+="     QI2_MATRES, "
    cQuery+="     QA.QAA_NOME, "
    cQuery+="     I2.QI2_DESCR, "

    cQuery+="     CASE "
    cQuery+="         WHEN I2.QI2_ORIGEM = 'QIE' THEN 'INSP ENTRADA' "
    cQuery+="         WHEN I2.QI2_ORIGEM = 'TMK' THEN 'CALLCENTER' "
    cQuery+="         WHEN I2.QI2_ORIGEM = 'QNC' THEN 'QUALIDADE' "
    cQuery+="         ELSE I2.QI2_ORIGEM "
    cQuery+="     END QI2_ORIGEM, "

    cQuery+="     ZV_DESC GRUPO_VENDA, "
    cQuery+="     X52.X5_DESCRI FAMILIA, "

    cQuery+="     CASE "
    cQuery+="         WHEN I2.QI2_CONPRE = '' THEN NULL "
    cQuery+="         ELSE CONVERT(DATE, I2.QI2_CONPRE, 103) "
    cQuery+="     END AS DATA_PREV_ENCERRA, "

    cQuery+="     CASE "
    cQuery+="         WHEN I2.QI2_CONREA = '' THEN NULL "
    cQuery+="         ELSE CONVERT(DATE, I2.QI2_CONREA, 103) "
    cQuery+="     END AS DATA_CONCLUSAO_REAL, "

    cQuery+="     I2.QI2_CODFOR, "
    cQuery+="     I2.QI2_LOJFOR, "
    cQuery+="     Q1.QI0_DESC QI0_DESC1, "
    cQuery+="     Q2.QI0_DESC QI0_DESC2, "
    cQuery+="     Q3.QI0_DESC QI0_DESC3, "
    cQuery+="     Q4.QI0_DESC QI0_DESC4, "
    cQuery+="     A1.A1_NOME, "
    cQuery+="     ( "
    cQuery+="         SELECT ISNULL (SUM (Q8.QI8_VLCUST), 0) "
    cQuery+="         FROM QI8010 Q8 "
    cQuery+="         WHERE I2.QI2_CODACA = Q8.QI8_CODIGO "
    cQuery+="             AND Q8.D_E_L_E_T_ <> '*' "
    cQuery+="             AND Q8.QI8_REV = '00' "
    cQuery+="     ) AS QI8_VLCUST "
    cQuery+=" FROM "+RetSqlName("QI2")+" I2 "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("SB1")+" AS B1 ON B1.B1_COD = QI2_CODPRO "
    cQuery+="       AND B1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="       AND B1.D_E_L_E_T_ <> '*' "


    cQuery+="     LEFT OUTER JOIN "+RetSqlName("SZV")+" AS ZV ON ZV.ZV_GRUPO = B1.B1_GRVENDA "
	cQuery+="     AND ZV.ZV_FILIAL='"+xFilial("SZV")+"' "
	cQuery+="     AND ZV.D_E_L_E_T_<>'*' "

	cQuery+="     LEFT OUTER JOIN "+RetSqlName("SX5")+" AS X52 ON X52.X5_FILIAL='"+xFilial("SX5")+"' "
	cQuery+="     AND X52.D_E_L_E_T_<>'*' "
	cQuery+="     AND X52.X5_TABELA='ZV' "
    cQuery+="     AND X52.X5_CHAVE=ZV.ZV_FAMILIA "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("QI0")+" Q1 ON ( "
    cQuery+="         I2.QI2_CODCAU = Q1.QI0_CODIGO "
    cQuery+="         AND Q1.QI0_TIPO = '1' "
    cQuery+="     ) "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("QI0")+" Q2 ON ( "
    cQuery+="         I2.QI2_CODEFE = Q2.QI0_CODIGO "
    cQuery+="         AND Q2.QI0_TIPO = '2' "
    cQuery+="     ) "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("QI0")+" Q3 ON ( "
    cQuery+="         I2.QI2_CODORI = Q3.QI0_CODIGO "
    cQuery+="         AND Q3.QI0_TIPO = '3' "
    cQuery+="     ) "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("QI0")+" Q4 ON ( "
    cQuery+="         I2.QI2_CODCAT = Q4.QI0_CODIGO "
    cQuery+="         AND Q4.QI0_TIPO = '4' "
    cQuery+="     ) "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("SA1")+" A1 ON A1.A1_COD = I2.QI2_CODCLI "
    cQuery+="       AND A1.D_E_L_E_T_ <> '*' "
    cQuery+="       AND A1.A1_LOJA = I2.QI2_LOJCLI "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("QAA")+" QA ON QAA_MAT = QI2_MATRES "
    cQuery+="       AND QA.D_E_L_E_T_ <> '*' "
    cQuery+="       AND QAA_FILIAL = '"+xFilial("QAA")+"' "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("QAA")+" QA2 ON QA2.QAA_MAT = QI2_MAT "
    cQuery+="       AND QA2.D_E_L_E_T_ <> '*' "
    cQuery+="       AND QA2.QAA_FILIAL = '"+xFilial("QAA")+"' "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("SX5")+" X5 ON X5.X5_TABELA = 'ZX' "
    cQuery+="       AND X5.D_E_L_E_T_ <> '*' "
    cQuery+="       AND X5.X5_FILIAL = '"+xFilial("SX5")+"' "
    cQuery+="       AND X5.X5_CHAVE = QI2_SUPERV "

    cQuery+="     LEFT OUTER JOIN "+RetSqlName("Z43")+" Z43 ON Z43_CODIGO = QI2_GARINC  "
    cQuery+="       AND Z43.D_E_L_E_T_ ='' "
    cQuery+="       AND Z43_FILIAL = '"+xFilial("SX5")+"' "

    cQuery+=" WHERE I2.D_E_L_E_T_ <> '*' "
    cQuery+="     AND QI2_OCORRE BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"' "
    cQuery+="     AND "
    cQuery+="     QI2_FNC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="     AND "
    cQuery+="     QI2_CODPRO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
 
	oSection1:CELL("QI2_GARINC"):SetBlock({||QRY->QI2_GARINC})
    oSection1:CELL("Z43_DTCHEG"):SetBlock({|| DTOC(QRY->Z43_DTCHEG)})
    oSection1:CELL("Z43_DTCADA"):SetBlock({|| DTOC(QRY->Z43_DTCADA)})
    oSection1:CELL("Z43_DOC"):SetBlock({||QRY->Z43_DOC})
    oSection1:CELL("Z43_SEMNOT"):SetBlock({||QRY->Z43_SEMNOT})
    oSection1:CELL("Z43_ERRIMP"):SetBlock({||QRY->Z43_ERRIMP})
    oSection1:CELL("Z43_SEMFIC"):SetBlock({||QRY->Z43_SEMFIC})
    oSection1:CELL("Z43_SMDSGR"):SetBlock({||QRY->Z43_SMDSGR})
    oSection1:CELL("Z43_SEMPEC"):SetBlock({||QRY->Z43_SEMPEC})
    oSection1:CELL("Z43_RESOLV"):SetBlock({||QRY->Z43_RESOLV})
    oSection1:CELL("DATA_ENCERRADO"):SetBlock({|| DTOC(QRY->DATA_ENCERRADO)})
    oSection1:CELL("DIAS_ENTRADA"):SetBlock({||QRY->DIAS_ENTRADA})
    oSection1:CELL("QI2_FNC"):SetBlock({||QRY->QI2_FNC})
	oSection1:CELL("ATENDIMENTO"):SetBlock({||QRY->ATENDIMENTO})
    oSection1:CELL("SUPER_RESP"):SetBlock({||QRY->SUPER_RESP})
	oSection1:CELL("QI2_CODCLI"):SetBlock({||QRY->QI2_CODCLI})
	oSection1:CELL("QI2_LOJCLI"):SetBlock({||QRY->QI2_LOJCLI})
	oSection1:CELL("NOTA_FISCAL"):SetBlock({||QRY->NOTA_FISCAL})
	oSection1:CELL("COD_PRODUTO"):SetBlock({||QRY->COD_PRODUTO})
	oSection1:CELL("DESCRICAO"):SetBlock({|| QRY->DESCRICAO})
    oSection1:CELL("QI2_DTPROD"):SetBlock({|| DTOC(STOD(QRY->QI2_DTPROD))})
	oSection1:CELL("QTD_DEFEITO"):SetBlock({|| QRY->QTD_DEFEITO})
	oSection1:CELL("QTD_DEVOLVIDA"):SetBlock({|| QRY->QTD_DEVOLVIDA})
	oSection1:CELL("DESC_QNC"):SetBlock({|| QRY->DESC_QNC})
	oSection1:CELL("QI2_STATUS"):SetBlock({|| QRY->QI2_STATUS})
    oSection1:CELL("SUBGRUPO"):SetBlock({||QRY->SUBGRUPO})
    oSection1:CELL("FAMILIA"):SetBlock({||QRY->FAMILIA})
	oSection1:CELL("DATA_CORRENCIA"):SetBlock({|| DTOC(QRY->DATA_CORRENCIA)})
    oSection1:CELL("DATA_PREV_ENCERRA"):SetBlock({|| DTOC(QRY->DATA_PREV_ENCERRA)})
    oSection1:CELL("DATA_CONCLUSAO_REAL"):SetBlock({||DTOC(QRY->DATA_CONCLUSAO_REAL)})
    oSection1:CELL("TEMPO_ABERTURA"):SetBlock({|| Iif(QRY->DATA_DIF<1,"",cValToChar(QRY->DATA_DIF))})
    oSection1:CELL("QI2_MATRES"):SetBlock({||QRY->QI2_MATRES})
    oSection1:CELL("QAA_NOME"):SetBlock({||QRY->QAA_NOME})
    oSection1:CELL("QI2_ORIGEM"):SetBlock({||QRY->QI2_ORIGEM})
    oSection1:CELL("QI2_CODFOR"):SetBlock({||QRY->QI2_CODFOR})
    oSection1:CELL("QI2_LOJFOR"):SetBlock({||QRY->QI2_LOJFOR})
    oSection1:CELL("QI0_DESC1"):SetBlock({||QRY->QI0_DESC1})
    oSection1:CELL("QI0_DESC2"):SetBlock({||QRY->QI0_DESC2})
    oSection1:CELL("QI0_DESC3"):SetBlock({||QRY->QI0_DESC3})
    oSection1:CELL("QI0_DESC4"):SetBlock({||QRY->QI0_DESC4})
    oSection1:CELL("A1_NOME"):SetBlock({||QRY->A1_NOME})
    oSection1:CELL("QI8_VLCUST"):SetBlock({||QRY->QI8_VLCUST})
    oSection1:CELL("PERC"):SetBlock({|| Iif(QRY->DATA_DIF<5,"100%",strtran(cValToChar(NOROUND((5/QRY->DATA_DIF)*100,2)),'.',',')+"%")})
    	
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
    
    U_XPutSx1(cPerg,"01","Data Inicial"	    ,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Data Final"  	    ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
    
    U_XPutSx1(cPerg,"03","FNC Inicial"	    ,"","","mv_ch3","C",15,0,1,"G","","QI2","","","mv_par03","","","","","","","","","","","","","","","","",{"FNC Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","FNC Final"  	    ,"","","mv_ch4","C",15,0,1,"G","","QI2","","","mv_par04","","","","","","","","","","","","","","","","",{"FNC Final"},{""},{""})
    
    U_XPutSx1(cPerg,"05","Produto Inicial"	,"","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Produto Final"  	,"","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

Return
