#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  VED430    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  16/08/21 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥relatÛrio de retrabalhos da SH6.                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED430()
	**********************
	Local oReport
	Local cPerg	:= 'VED430'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED430',"Retrabalho",,{|oReport| PrintReport(oReport)},"Retrabalho")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Retrabalho",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()
    TRCell():New(oSection1,"TIPO"	    ,"QRY","Tipo"                 ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"H6_OP"	    ,"QRY","OP"                 ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_PRODUTO"	,"QRY","Produto"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	,"QRY","Desc. Produto"      ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_RECURSO"	,"QRY","Recurso"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H1_DESCRI"	,"QRY","Desc. Recurso"      ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection1,"H6_QTDPROD"	,"QRY","Qtde. Produzida"     ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_QTDEREP"	,"QRY","Qtde. Retrab"        ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MOTIVO_RETRAB"	,"QRY","Motivo Retrabalho"  ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_DATAINI"	,"QRY","Dt. Inicial"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_HORAINI"	,"QRY","Hr. Inicial"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_DATAFIN"	,"QRY","Dt. Fim"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_HORAFIN"	,"QRY","Hr. Fim"            ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TEMPOTOTAL","QRY","Tempo Total"         ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_OPERAC"	,"QRY","OperaÁ„o"           ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_OPERADO"	,"QRY","Operador"           ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"H6_POSCOMP"	,"QRY","PosiÁ„o Componente" ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
   // TRCell():New(oSection1,"TEMPO_MOD_DEC"	,"QRY","TEMPO_MOD_DEC"         ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
   // TRCell():New(oSection1,"TEMPO_OP_DEC_MAQ"	,"QRY","TEMPO_OP_DEC_MAQ"    ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
   // TRCell():New(oSection1,"MOD_HR"	,"QRY","MOD_HR"                 ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
   // TRCell():New(oSection1,"MOD_MAQ"	,"QRY","MOD_MAQ"            ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CUSTO"	,"QRY","Custo"                  ,"@E 999,999.99",8,.F.,/*{|| code-block de impressao }*/)
   	
	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    cQuery+="SELECT H6_OP,H6_PRODUTO,B1_DESC,H6_RECURSO,H1_DESCRI,H6_QTDEREP,MOTIVO_RETRAB,H6_DATAINI,H6_DATAFIN,H6_HORAINI ,H6_HORAFIN,"
    cQuery+="TEMPOTOTAL,H6_OPERAC,H6_OPERADO,H6_POSCOMP,TIPO,ROUND((COALESCE(MOD_HR,0) * TEMPO_MOD_DEC) +(COALESCE(MOD_MAQ,0) * TEMPO_OP_DEC_MAQ),2) AS CUSTO,TEMPO_MOD_DEC,TEMPO_OP_DEC_MAQ,MOD_HR,MOD_MAQ"
    cQuery+=" FROM ("
    cQuery+=" SELECT H6_OP, "
    cQuery+=" 	H6_PRODUTO, "
    cQuery+=" 	B1.B1_DESC, "
    cQuery+=" 	H6_RECURSO, "
    cQuery+=" 	H1_DESCRI, "
    cQuery+=" 	CASE "
    cQuery+=" 		WHEN B1.B1_UM = 'ML' THEN H6_QTDEREP * 1000 "
    cQuery+=" 		ELSE H6_QTDEREP "
    cQuery+=" 	END AS H6_QTDEREP, "
	cQuery+="(SELECT CYO_DSRF FROM CYO010 WHERE CYO_LGRT ='T' AND D_E_L_E_T_ = ' ' AND CYO_FILIAL ='' AND H6_CDRF = CYO_CDRF)  AS MOTIVO_RETRAB, "
    cQuery+=" 	H6_DATAINI, "
    cQuery+=" 	H6_DATAFIN, "
    cQuery+=" 	H6_HORAINI, "
    cQuery+=" 	H6_HORAFIN, "
    cQuery+=" 	RIGHT(H6_TEMPO,LEN(H6_TEMPO)-1) AS TEMPOTOTAL, "
    cQuery+=" 	H6_OPERAC, "
	//cQuery+=" 	H6_QTDPROD, "
    cQuery+=" 	H6_OPERADO, "
    cQuery+=" 	H6_POSCOMP, "
	cQuery+="TIPO ='REPROCESSO',"
    
    /*cQuery+="   B1MOD.B5_CUSNCF MOD_HR,"
    cQuery+="  B1MAQ.B5_CUSNCF MOD_MAQ,"*/

    cQuery+=" 	CASE "
    cQuery+=" 	    WHEN B1MOD.B1_CUSTD IS NULL THEN B5MOD.B5_CUSNCF "
    cQuery+=" 	    WHEN B1MOD.B1_CUSTD = '' THEN B5MOD.B5_CUSNCF "
    cQuery+=" 	    WHEN B1MOD.B1_CUSTD = 0 THEN B5MOD.B5_CUSNCF " 
    cQuery+=" 	    ELSE B1MOD.B1_CUSTD "
    cQuery+=" 	END  MOD_HR, "

    cQuery+=" 	CASE " 
    cQuery+=" 	    WHEN B1MAQ.B1_CUSTD IS NULL THEN B5MAQ.B5_CUSNCF "
    cQuery+=" 		WHEN B1MAQ.B1_CUSTD = '' THEN B5MAQ.B5_CUSNCF "
    cQuery+=" 		WHEN B1MAQ.B1_CUSTD = 0 THEN B5MAQ.B5_CUSNCF "
    cQuery+=" 		ELSE B1MAQ.B1_CUSTD "
    cQuery+=" 	END MOD_MAQ, "


	cQuery+="   CAST(REPLACE(CASE "
    cQuery+="        WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="        WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="      ELSE '0'"
    cQuery+="        END, ',', '.') AS FLOAT) TEMPO_OP_DEC_MAQ,"
    cQuery+="	CASE WHEN H6_OPERADO LIKE'%2 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*2"
    cQuery+="	 WHEN H6_OPERADO LIKE'%3 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*3"
    cQuery+="	 WHEN H6_OPERADO LIKE'%4 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*4"
    cQuery+="	 WHEN H6_OPERADO LIKE'%5 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*5"
    cQuery+="	 WHEN H6_OPERADO LIKE'%6 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*6"
	cQuery+="								ELSE"
	cQuery+="								CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                   WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                               END, ',', '.') AS FLOAT) END as TEMPO_MOD_DEC"
    cQuery+=" FROM SH6010 H6 "
    
    cQuery+=" 	INNER JOIN SH1010 H1 ON H1_FILIAL = '"+xFilial("SH1")+"' "
    cQuery+=" 	AND H1_CODIGO = H6_RECURSO "
    cQuery+=" 	AND H1.D_E_L_E_T_<>'*' "
    
    cQuery+=" 	INNER JOIN SB1010 B1 ON B1_COD = H6_PRODUTO "
    cQuery+=" 	AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	AND B1.D_E_L_E_T_<>'*' "

    cQuery+="   LEFT OUTER JOIN SB1010 B1MOD ON B1MOD.B1_COD =  'MOD'+H1_ZVDCC "
    cQuery+="   AND B1MOD.B1_FILIAL = '"+xFilial("SB1")+"'   "
    cQuery+="   AND B1MOD.D_E_L_E_T_ <> '*'  " 
    cQuery+="   AND B1MOD.B1_UM ='HR'"

    cQuery+="	LEFT OUTER JOIN SB1010 B1MAQ ON B1MAQ.B1_COD =  'MOD'+H1_CCUSTO "
    cQuery+="   AND B1MAQ.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="   AND B1MAQ.D_E_L_E_T_ <> '*'   "
	cQuery+="   AND B1MAQ.B1_UM ='HM' "

    cQuery+="   LEFT JOIN SB5010 B5MOD ON B5MOD.B5_COD = 'MOD' + H1_ZVDCC "
    cQuery+="   AND B5MOD.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+="   AND B5MOD.D_E_L_E_T_ <> '*' "

    cQuery+="   LEFT JOIN SB5010 B5MAQ ON B5MAQ.B5_COD = 'MOD' + H1_CCUSTO "
    cQuery+="   AND B5MAQ.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+="   AND B5MAQ.D_E_L_E_T_ <> '*' "

    cQuery+=" WHERE H6.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND H6_FILIAL = '"+xFilial("SH6")+"' "
    
    cQuery+=" 	AND H6_PRODUTO NOT LIKE '%MOD%' "
    cQuery+=" 	AND ((H6_RETRABA = 'S' AND H6_OPERAC <> 'V1') OR ((H6_OPERAC IN ('ZZ','V1')))) "
    cQuery+=" 	AND H6_PRODUTO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+=" 	AND H6_DATAINI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
    cQuery+=" 	AND H6_OPERAC BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+=" 	AND H6_RECURSO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "

    cQuery+=" 	AND (H6_TEMPO NOT IN ('')) AND H6_HREINI='' "
    cQuery+=" 	AND ((H6_RETRABA = 'S' AND H6_OPERAC <> 'V1') OR ((H6_OPERAC IN ('ZZ','V1')))) "
	
	cQuery+=" UNION ALL "
	
	cQuery+=" SELECT H6_OP, "
    cQuery+=" 	H6_PRODUTO, "
    cQuery+=" 	B1.B1_DESC, "
    cQuery+=" 	H6_RECURSO, "
    cQuery+=" 	H1_DESCRI, "
    cQuery+=" 	CASE "
    cQuery+=" 		WHEN B1.B1_UM = 'ML' THEN H6_QTDPROD * 1000 "
    cQuery+=" 		ELSE H6_QTDPROD "
    cQuery+=" 	END AS H6_QTDEREP, "
	cQuery+="(SELECT TOP 1 C2_MOTIRET FROM SC2010 WHERE C2_NUM+C2_ITEM+C2_SEQUEN = H6_OP AND D_E_L_E_T_ ='' AND C2_FILIAL ='01')  AS MOTIVO_RETRAB, "
    cQuery+=" 	H6_DATAINI, "
    cQuery+=" 	H6_DATAFIN, "
    cQuery+=" 	H6_HORAINI, "
    cQuery+=" 	H6_HORAFIN, "
    cQuery+=" 	RIGHT(H6_TEMPO,LEN(H6_TEMPO)-1) AS TEMPOTOTAL, "
    cQuery+=" 	H6_OPERAC, "
    cQuery+=" 	H6_OPERADO, "
    cQuery+=" 	H6_POSCOMP ,"
	cQuery+="TIPO ='RETRABALHO' ,"
    
    /*cQuery+="         	 B1MOD.B5_CUSNCF MOD_HR  , "
    cQuery+="  B1MAQ.B5_CUSNCF MOD_MAQ ,          "*/

    cQuery+=" 	CASE "
    cQuery+=" 	    WHEN B1MOD.B1_CUSTD IS NULL THEN B5MOD.B5_CUSNCF "
    cQuery+=" 	    WHEN B1MOD.B1_CUSTD = '' THEN B5MOD.B5_CUSNCF "
    cQuery+=" 	    WHEN B1MOD.B1_CUSTD = 0 THEN B5MOD.B5_CUSNCF " 
    cQuery+=" 	    ELSE B1MOD.B1_CUSTD "
    cQuery+=" 	END  MOD_HR, "

    cQuery+=" 	CASE " 
    cQuery+=" 	    WHEN B1MAQ.B1_CUSTD IS NULL THEN B5MAQ.B5_CUSNCF "
    cQuery+=" 		WHEN B1MAQ.B1_CUSTD = '' THEN B5MAQ.B5_CUSNCF "
    cQuery+=" 		WHEN B1MAQ.B1_CUSTD = 0 THEN B5MAQ.B5_CUSNCF "
    cQuery+=" 		ELSE B1MAQ.B1_CUSTD "
    cQuery+=" 	END MOD_MAQ, "

	cQuery+="   CAST(REPLACE(CASE "
    cQuery+="        WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="        WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="      ELSE '0'"
    cQuery+="        END, ',', '.') AS FLOAT) TEMPO_OP_DEC_MAQ,"
    cQuery+="	CASE WHEN H6_OPERADO LIKE'%2 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*2"
    cQuery+="	 WHEN H6_OPERADO LIKE'%3 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*3"
    cQuery+="	 WHEN H6_OPERADO LIKE'%4 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*4"
    cQuery+="	 WHEN H6_OPERADO LIKE'%5 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*5"
    cQuery+="	 WHEN H6_OPERADO LIKE'%6 PESSOA%' THEN "
	cQuery+="	                          	CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                                END, ',', '.') AS FLOAT)*6"
	cQuery+="								ELSE"
	cQuery+="								CAST(REPLACE(CASE"
    cQuery+="                                    WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 5 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                   WHEN LEN(dbo.REMOVEESPACO(H6_TEMPO)) = 6 THEN dbo.SECTOHRD(dbo.HRTOSECM24(H6_TEMPO))"
    cQuery+="                                    ELSE '0'"
    cQuery+="                               END, ',', '.') AS FLOAT) END as TEMPO_MOD_DEC"
    cQuery+=" FROM SH6010 H6 "
    
    cQuery+=" 	INNER JOIN SH1010 H1 ON H1_FILIAL = '"+xFilial("SH1")+"' "
    cQuery+=" 	    AND H1_CODIGO = H6_RECURSO "
    cQuery+=" 	    AND H1.D_E_L_E_T_<>'*' "
    
    cQuery+=" 	INNER JOIN SB1010 B1 ON B1_COD = H6_PRODUTO "
    cQuery+=" 	    AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	    AND B1.D_E_L_E_T_<>'*' "

    cQuery+="   LEFT OUTER JOIN SB1010 B1MOD ON B1MOD.B1_COD =  'MOD'+H1_ZVDCC "
    cQuery+="AND B1MOD.B1_FILIAL = '"+xFilial("SB1")+"'   "
    cQuery+="AND B1MOD.D_E_L_E_T_ <> '*'  " 
    cQuery+="AND B1MOD.B1_UM ='HR'"

    cQuery+="LEFT OUTER JOIN SB1010 B1MAQ ON B1MAQ.B1_COD =  'MOD'+H1_CCUSTO "
    cQuery+="AND B1MAQ.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="AND B1MAQ.D_E_L_E_T_ <> '*'   "
	cQuery+="AND B1MAQ.B1_UM ='HM' "

    cQuery+="LEFT JOIN SB5010 B5MOD ON B5MOD.B5_COD = 'MOD' + H1_ZVDCC "
    cQuery+="AND B5MOD.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+="AND B5MOD.D_E_L_E_T_ <> '*' "

    cQuery+="LEFT JOIN SB5010 B5MAQ ON B5MAQ.B5_COD = 'MOD' + H1_CCUSTO "
    cQuery+="AND B5MAQ.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+="AND B5MAQ.D_E_L_E_T_ <> '*' "

    cQuery+=" WHERE H6.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND H6_FILIAL = '"+xFilial("SH6")+"' "
    cQuery+=" 	AND H6_OPERAC = 'RT' AND H6_DATAFIN <>'' "
    cQuery+=" 	AND H6_PRODUTO NOT LIKE '%MOD%' "
   // cQuery+=" 	AND H6_OPERAC <> 'V1' "
    cQuery+=" 	AND H6_PRODUTO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+=" 	AND H6_DATAINI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
    cQuery+=" 	AND H6_OPERAC BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+=" 	AND H6_RECURSO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' " 
    cQuery+=")AS TAB "
    
    cQuery+=" ORDER BY H6_DATAINI "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("TIPO"):SetBlock({||QRY->TIPO})
	oSection1:CELL("H6_OP"):SetBlock({||QRY->H6_OP})
	oSection1:CELL("H6_PRODUTO"):SetBlock({||QRY->H6_PRODUTO})
    oSection1:CELL("B1_DESC"):SetBlock({||QRY->B1_DESC})
	oSection1:CELL("H6_RECURSO"):SetBlock({||QRY->H6_RECURSO})
	oSection1:CELL("H1_DESCRI"):SetBlock({||QRY->H1_DESCRI})
	//oSection1:CELL("H6_QTDPROD"):SetBlock({||QRY->H6_QTDPROD})
	oSection1:CELL("H6_QTDEREP"):SetBlock({||QRY->H6_QTDEREP})
	oSection1:CELL("MOTIVO_RETRAB"):SetBlock({||QRY->MOTIVO_RETRAB})
	oSection1:CELL("H6_DATAINI"):SetBlock({|| DTOC(STOD(QRY->H6_DATAINI))})
	oSection1:CELL("H6_HORAINI"):SetBlock({|| QRY->H6_HORAINI})
	oSection1:CELL("H6_DATAFIN"):SetBlock({|| DTOC(STOD(QRY->H6_DATAFIN))})
	oSection1:CELL("H6_HORAFIN"):SetBlock({|| QRY->H6_HORAFIN})
	oSection1:CELL("TEMPOTOTAL"):SetBlock({|| QRY->TEMPOTOTAL})
	oSection1:CELL("H6_OPERAC"):SetBlock({|| QRY->H6_OPERAC})
	oSection1:CELL("H6_OPERADO"):SetBlock({|| QRY->H6_OPERADO})
    oSection1:CELL("H6_POSCOMP"):SetBlock({|| QRY->H6_POSCOMP})
    //oSection1:CELL("MOD_HR"):SetBlock({|| QRY->MOD_HR})
    //oSection1:CELL("MOD_MAQ"):SetBlock({|| QRY->MOD_MAQ})
    //oSection1:CELL("TEMPO_MOD_DEC"):SetBlock({|| QRY->TEMPO_MOD_DEC})
    //oSection1:CELL("TEMPO_OP_DEC_MAQ"):SetBlock({|| QRY->TEMPO_OP_DEC_MAQ})
    oSection1:CELL("CUSTO"):SetBlock({|| QRY->CUSTO})

	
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

    U_XPutSx1(cPerg,"01","Produto Inicial"	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Produto Final"  	,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
    
    U_XPutSx1(cPerg,"03","Data Inicial"	    ,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Data Final"  	    ,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
    
    U_XPutSx1(cPerg,"05","OperaÁ„o Inicial"	,"","","mv_ch5","C",2,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"OperaÁ„o Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","OperaÁ„o Final"  	,"","","mv_ch6","C",2,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"OperaÁ„o Final"},{""},{""})
    
    U_XPutSx1(cPerg,"07","Recurso Inicial"	,"","","mv_ch7","C",6,0,1,"G","","SH1","","","mv_par07","","","","","","","","","","","","","","","","",{"Recurso Inicial"},{""},{""})
    U_XPutSx1(cPerg,"08","Recurso Final"  	,"","","mv_ch8","C",6,0,1,"G","","SH1","","","mv_par08","","","","","","","","","","","","","","","","",{"Recurso Final"},{""},{""})

Return
