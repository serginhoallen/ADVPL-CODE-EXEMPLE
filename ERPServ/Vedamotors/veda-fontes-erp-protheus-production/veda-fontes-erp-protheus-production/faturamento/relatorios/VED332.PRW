#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED322    ºAutor  ³Willian Wamser Rosa    º Data ³  27/04/20º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED332()
**********************
    Local oReport
    Local cPerg	:= 'VED332'
    
	fAjusteSx1(cPerg)

	if UsaPerg
        Pergunte(cPerg,.T.)
		
	Endif
    oReport:= ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    Local nSegundos:=0

    nSegundos:=fTotSeg()

    dbSelectARea("SH1")
    DBSetOrder(1)
    DBSeek(xFilial("SH1")+mv_par01)

  
    oReport := TReport():New('VED332',"Sequência de produção "+rtrim(ltrim(mv_par01))+" - "+SH1->H1_DESCRI,,{|oReport| PrintReport(oReport)},"Sequência de produção "+rtrim(ltrim(mv_par01))+" - "+SH1->H1_DESCRI)
    oReport:nfontbody:=9
    oReport:SetColSpace(1)
    
    dbCloseArea("SH1")

    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Sequência de produção",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabeçalho
	
	TRCell():New(oSection1,"Z14_SEQUEN"	        ,"QRY","Seq."   	    ,,6,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)
    TRCell():New(oSection1,"OP"		            ,"QRY","OP"		        ,,16,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)
    TRCell():New(oSection1,"C2_PRODUTO"		    ,"QRY","Produto"	    ,,25,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)
    TRCell():New(oSection1,"G2_OPERAC"		    ,"QRY","Oper."	        ,,6,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)
    TRCell():New(oSection1,"C2_QUANT"		    ,"QRY","Qtd."	        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)
    TRCell():New(oSection1,"SALDO_DISP"		    ,"QRY","Sld. Disp."	    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)
    TRCell():New(oSection1,"B1_CODCART"		    ,"QRY","C. Cart."       ,,15,.F.,/*{|| code-block de impressao }*/,"RIGHT",,"LEFT",,0)
    TRCell():New(oSection1,"TP_PROD_T"		    ,"QRY","Tmp. Prod."     ,/*"@E 99:99"*/,8,.F.,/*{|| code-block de impressao }*/,"CENTER",,"CENTER",,0)
    TRCell():New(oSection1,"C2_NOMCLI"		    ,"QRY","Cliente"		,,90,.F.,/*{|| code-block de impressao }*/,"LEFT",,"LEFT",,0)

    TRFunction():New(oSection1:Cell("C2_QUANT"),"C2_QUANT","SUM",,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("SALDO_DISP"),"SALDO_DISP","SUM",,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    
    If(nSegundos>=360000)
        TRFunction():New(oSection1:Cell("TP_PROD_T"),"TP_PROD_T","TIMESUM",,,			"@E 999:99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    Else
        TRFunction():New(oSection1:Cell("TP_PROD_T"),"TP_PROD_T","TIMESUM",,,			"@E 99:99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    EndIf

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function fTotSeg()
    
    Local nSegundos:=0
    Local cQuery:=""

    cQuery+=" SELECT "
    cQuery+="  SUM(TEMPO_SEC) TEMPO_SEC"
    cQuery+="  FROM "
    cQuery+=" (SELECT "
    cQuery+=" 		dbo.HRDTOSEC( "
    cQuery+=" 			REPLACE( "
    cQuery+=" 				CAST( "
    cQuery+=" 					((C2_QUANT - C2_QUJE) *((G2_TEMPAD / G2_LOTEPAD))) AS VARCHAR "
    cQuery+=" 				), "
    cQuery+=" 				'.', "
    cQuery+=" 				',' "
    cQuery+=" 			) "
    cQuery+=" 	) TEMPO_SEC "
    cQuery+=" FROM ( "
    cQuery+=" 		SELECT C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
    cQuery+=" 			C2_PRODUTO, "
    cQuery+=" 			C2_QUANT, "
    cQuery+=" 			G2_OPERAC, "
    cQuery+=" 			C2_NOMCLI, "
    cQuery+=" 			Z14.Z14_SEQUEN, "
    cQuery+=" 			Z14_PDTINI, "
    cQuery+=" 			Z14_PDTFIM, "
    cQuery+=" 			SB2.B2_QPEDVEN, "
    cQuery+=" 			SB2.B2_QATU, "
    cQuery+=" 			SB2.B2_QEMP, "
    cQuery+=" 			SB2.B2_RESERVA, "
    cQuery+=" 			B3_MEDIA, "
    cQuery+=" 			C2_QUJE, "
    cQuery+=" 			G2_MAT01, "
    cQuery+=" 			G2_LOTEPAD, "
    cQuery+=" 			G2_TEMPAD, "
    cQuery+=" 			G2_SETUP, "
    cQuery+=" 			SB1.B1_CODCART "
    cQuery+=" 		FROM SC2010 SC2 "
    cQuery+=" 			INNER JOIN SG2010 SG2 ON G2_FILIAL = ' ' "
    cQuery+=" 			AND G2_PRODUTO = C2_PRODUTO "
    cQuery+=" 			AND G2_CODIGO =( "
    cQuery+=" 				CASE "
    cQuery+=" 					WHEN C2_ROTEIRO = ' ' THEN '01' "
    cQuery+=" 					ELSE C2_ROTEIRO "
    cQuery+=" 				END "
    cQuery+=" 			) "
    cQuery+=" 			AND SG2.D_E_L_E_T_ <> '*' "
    cQuery+=" 			INNER JOIN SB1010 SB1 ON B1_FILIAL = '' "
    cQuery+=" 			AND B1_COD = C2_PRODUTO "
    //cQuery+=" 			AND C2_LOCAL = B1_LOCPAD "
    cQuery+=" 			AND (C2_LOCAL = B1_LOCPAD OR C2_LOCAL = '11') "
    cQuery+=" 			AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+=" 			INNER JOIN SB2010 SB2 ON B2_FILIAL = '01' "
    cQuery+=" 			AND B2_COD = C2_PRODUTO "
    cQuery+=" 			AND B2_LOCAL = C2_LOCAL "
    cQuery+=" 			AND SB2.D_E_L_E_T_ <> '*' "
    cQuery+=" 			INNER JOIN SH1010 SH1 ON H1_FILIAL = ' ' "
    cQuery+=" 			AND H1_CODIGO = G2_RECURSO "
    cQuery+=" 			AND SH1.D_E_L_E_T_ <> '*' "
    cQuery+=" 			INNER JOIN SG1010 G1 ON G1_COD = C2_PRODUTO "
    cQuery+=" 			AND C2_REVISAO BETWEEN G1_REVINI AND G1_REVFIM "
    cQuery+=" 			AND G1_FILIAL = '  ' "
    cQuery+=" 			AND G1.D_E_L_E_T_ = ' ' "
    cQuery+=" 			INNER JOIN Z14010 Z14 ON Z14.Z14_OP = SC2.C2_NUM + C2_ITEM + C2_SEQUEN "
    cQuery+=" 			AND Z14.D_E_L_E_T_ <> '*' "
    cQuery+=" 			AND Z14.Z14_FILIAL = '01' "
    cQuery+=" 			AND Z14.Z14_OPERAC = SG2.G2_OPERAC "
    cQuery+=" 			LEFT OUTER JOIN SD4010 D4PI ON D4_COD = G1_COMP "
    cQuery+=" 			AND D4PI.D_E_L_E_T_ = ' ' "
    cQuery+=" 			AND D4PI.D4_FILIAL = '01' "
    cQuery+=" 			AND D4_QUANT <> 0 "
    cQuery+=" 			AND C2_NUM + C2_ITEM + C2_SEQUEN = D4_OP "
    cQuery+=" 			LEFT OUTER JOIN SB1010 B1PI ON B1PI.B1_COD = G1_COMP "
    cQuery+=" 			AND B1PI.B1_FILIAL = '  ' "
    cQuery+=" 			AND B1PI.D_E_L_E_T_ = ' ' "
    cQuery+=" 			AND B1PI.B1_TIPO NOT IN('MO', 'II') "
    cQuery+=" 			LEFT OUTER JOIN SB2010 B2PI ON B2PI.B2_COD = B1PI.B1_COD "
    cQuery+=" 			AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
    cQuery+=" 			AND B2PI.D_E_L_E_T_ = ' ' "
    cQuery+=" 			AND B2PI.B2_FILIAL = '01' "
    cQuery+=" 			LEFT OUTER JOIN SB3010 SB3 ON B3_COD = C2_PRODUTO "
    cQuery+=" 			AND B3_FILIAL = '01' "
    cQuery+=" 			AND SB3.D_E_L_E_T_ = ' ' "
    cQuery+=" 		WHERE C2_FILIAL = '01' "
    cQuery+=" 			AND C2_DATRF = ' ' "
    cQuery+=" 			AND SC2.D_E_L_E_T_ <> '*' "
    cQuery+=" 			AND Z14_RECURS = '"+mv_par01+"' "
    cQuery+=" 			AND B1PI.B1_TIPO NOT IN('MO', 'II') "
    cQuery+=" 		GROUP BY C2_NUM, "
    cQuery+=" 			C2_ITEM, "
    cQuery+=" 			C2_SEQUEN, "
    cQuery+=" 			C2_PRODUTO, "
    cQuery+=" 			C2_QUANT, "
    cQuery+=" 			C2_UM, "
    cQuery+=" 			C2_EMISSAO, "
    cQuery+=" 			C2_DATRF, "
    cQuery+=" 			C2_QUJE, "
    cQuery+=" 			C2_DTPRO, "
    cQuery+=" 			C2_NOMCLI, "
    cQuery+=" 			C2_PEDV2, "
    cQuery+=" 			C2_SIT, "
    cQuery+=" 			G2_RECURSO, "
    cQuery+=" 			SB1.B1_EMIN, "
    cQuery+=" 			SB1.B1_CODCART, "
    cQuery+=" 			H1_DESCRI, "
    cQuery+=" 			G2_OPERAC, "
    cQuery+=" 			G1_COMP, "
    cQuery+=" 			G1_QUANT, "
    cQuery+=" 			B2PI.B2_QATU, "
    cQuery+=" 			B3_MEDIA, "
    cQuery+=" 			C2_IMPRESS, "
    cQuery+=" 			G2_SETUP, "
    cQuery+=" 			G2_LOTEPAD, "
    cQuery+=" 			G2_TEMPAD, "
    cQuery+=" 			Z14.Z14_SEQUEN, "
    cQuery+=" 			Z14.Z14_PDTINI, "
    cQuery+=" 			Z14.Z14_PDTFIM, "
    cQuery+=" 			C2_NOMCLI, "
    cQuery+=" 			SB2.B2_QPEDVEN, "
    cQuery+=" 			SB2.B2_QATU, "
    cQuery+=" 			SB2.B2_QEMP, "
    cQuery+=" 			SB2.B2_RESERVA, "
    cQuery+=" 			C2_QUJE, "
    cQuery+=" 			G2_LOTEPAD, "
    cQuery+=" 			G2_TEMPAD, "
    cQuery+=" 			G2_SETUP, "
    cQuery+=" 			G2_MAT01 "
    cQuery+=" 	) AS TAB "
    cQuery+=" GROUP BY OP, "
    cQuery+=" 	C2_PRODUTO, "
    cQuery+=" 	G2_OPERAC, "
    cQuery+=" 	Z14_SEQUEN, "
    cQuery+=" 	Z14_PDTINI, "
    cQuery+=" 	Z14_PDTFIM, "
    cQuery+=" 	C2_NOMCLI, "
    cQuery+=" 	C2_QUANT, "
    cQuery+=" 	C2_QUJE, "
    cQuery+=" 	G2_LOTEPAD, "
    cQuery+=" 	G2_TEMPAD, "
    cQuery+=" 	G2_SETUP, "
    cQuery+=" 	B2_QPEDVEN, "
    cQuery+=" 	B2_QATU, "
    cQuery+=" 	B2_QEMP, "
    cQuery+=" 	B2_RESERVA, "
    cQuery+=" 	B3_MEDIA, "
    cQuery+=" 	B1_CODCART, "
    cQuery+=" 	G2_MAT01 "
    cQuery+=" )TAB1 "

    If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRY"

    If(QRY->(!Eof()))
        nSegundos:= QRY->TEMPO_SEC
    EndIf

Return nSegundos

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""

    cQuery+= " SELECT "
    cQuery+= "  Z14_SEQUEN, "
    cQuery+= "  Z14_PDTINI, "
    cQuery+= "  Z14_PDTFIM, "
    cQuery+= "  OP, "
    cQuery+= "  C2_NOMCLI, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  G2_OPERAC, "
    cQuery+= "  C2_QUANT, "

    cQuery += "   CASE WHEN  B1_CODCART <> ' ' THEN B1_CODCART ELSE G2_MAT01 END AS B1_CODCART , "
    

    
	cQuery += "  ROUND(B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP,0)  SALDO_DISP, "
  

    cQuery += "   dbo.SECTOHR(dbo.HRDTOSEC(REPLACE(CAST(((C2_QUANT-C2_QUJE) *(( G2_TEMPAD/G2_LOTEPAD))) AS VARCHAR),'.',','))) TP_PROD_T "

    cQuery+= "  FROM ( "
    cQuery+= "   SELECT "
    cQuery+= "      C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
    cQuery+= "      C2_PRODUTO, "
    cQuery+= "      C2_QUANT, "
    cQuery+= "      G2_OPERAC, "
    cQuery+= "      C2_NOMCLI, "
    cQuery+= "      Z14.Z14_SEQUEN, "
    cQuery+= "      Z14_PDTINI, "
    cQuery+= "      Z14_PDTFIM, "
    cQuery += "     SB2.B2_QPEDVEN, "
    cQuery += "     SB2.B2_QATU, "
	cQuery += "     SB2.B2_QEMP, "
	cQuery += "     SB2.B2_RESERVA, "
    cQuery+= "      B3_MEDIA, "
    cQuery+= "      C2_QUJE, "
    cQuery+= "      G2_MAT01, "
    cQuery+= "      G2_LOTEPAD, "
    cQuery+= "      G2_TEMPAD, "
    cQuery+= "      G2_SETUP, "
    cQuery+= "      SB1.B1_CODCART "
    cQuery+= "   FROM "+RetSqlName("SC2")+ " SC2 "
    cQuery+= "      INNER JOIN "+RetSqlName("SG2")+ " SG2 ON G2_FILIAL = ' ' "
    cQuery+= "          AND G2_PRODUTO = C2_PRODUTO "
    cQuery+= "          AND G2_CODIGO =( "
    cQuery+= "          CASE "
    cQuery+= "              WHEN C2_ROTEIRO = ' ' THEN '01' "
    cQuery+= "              ELSE C2_ROTEIRO "
    cQuery+= "          END) "
    cQuery+= "          AND SG2.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SB1")+ " SB1 ON B1_FILIAL = '' "
    cQuery+= "          AND B1_COD = C2_PRODUTO "
    //cQuery+= "          AND C2_LOCAL = B1_LOCPAD "
    cQuery+= "          AND (C2_LOCAL = B1_LOCPAD OR C2_LOCAL = '11')"
    cQuery+= "          AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SB2")+ " SB2 ON B2_FILIAL = '01' "
    cQuery+= "          AND B2_COD = C2_PRODUTO "
    cQuery+= "          AND B2_LOCAL = C2_LOCAL "
    cQuery+= "          AND B2_LOCAL = C2_LOCAL "
    cQuery+= "          AND SB2.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SH1")+ " SH1 ON H1_FILIAL = ' ' "
    cQuery+= "          AND H1_CODIGO = G2_RECURSO "
    cQuery+= "          AND SH1.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SG1")+ " G1 ON G1_COD = C2_PRODUTO "
    cQuery+= "          AND C2_REVISAO BETWEEN G1_REVINI "
    cQuery+= "          AND G1_REVFIM "
    cQuery+= "          AND G1_FILIAL = '"+xFilial("SG1")+"' "
    cQuery+= "          AND G1.D_E_L_E_T_ = ' ' "
    cQuery+= "      INNER JOIN "+RetSqlName("Z14")+ " Z14 ON "
    cQuery+= "          Z14.Z14_OP = SC2.C2_NUM+C2_ITEM+C2_SEQUEN "
    cQuery+= "          AND Z14.D_E_L_E_T_<>'*' "
    cQuery+= "          AND Z14.Z14_FILIAL = '"+xFilial("Z14")+"' "
    cQuery+= "          AND Z14.Z14_OPERAC = SG2.G2_OPERAC "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SD4")+ " D4PI ON D4_COD = G1_COMP "
    cQuery+= "          AND D4PI.D_E_L_E_T_ = ' ' "
    cQuery+= "          AND D4PI.D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery+= "          AND D4_QUANT <> 0 "
    cQuery+= "          AND C2_NUM + C2_ITEM + C2_SEQUEN = D4_OP "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SB1")+ " B1PI ON B1PI.B1_COD = G1_COMP "
    cQuery+= "          AND B1PI.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+= "          AND B1PI.D_E_L_E_T_ = ' ' "
    cQuery+= "          AND B1PI.B1_TIPO NOT IN('MO', 'II') "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SB2")+ " B2PI ON B2PI.B2_COD = B1PI.B1_COD "
    cQuery+= "          AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
    cQuery+= "          AND B2PI.D_E_L_E_T_ = ' ' "
    cQuery+= "          AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SB3")+ " SB3 ON B3_COD = C2_PRODUTO "
    cQuery+= "          AND B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+= "          AND SB3.D_E_L_E_T_ = ' ' "
    cQuery+= "   WHERE "
    cQuery+= "      C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+= "      AND C2_DATRF = ' ' "
    cQuery+= "      AND SC2.D_E_L_E_T_ <> '*' "
    cQuery+= "      AND Z14_RECURS = '"+mv_par01+"' "
             
    cQuery+= "      AND B1PI.B1_TIPO NOT IN('MO', 'II') "
    cQuery+= " GROUP BY "
    cQuery+= "  C2_NUM, "
    cQuery+= "  C2_ITEM, "
    cQuery+= "  C2_SEQUEN, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  C2_QUANT, "
    cQuery+= "  C2_UM, "
    cQuery+= "  C2_EMISSAO, "
    cQuery+= "  C2_DATRF, "
    cQuery+= "  C2_QUJE, "
    cQuery+= "  C2_DTPRO, "
    cQuery+= "  C2_NOMCLI, "
    cQuery+= "  C2_PEDV2, "
    cQuery+= "  C2_SIT, "
    cQuery+= "  G2_RECURSO, "
    cQuery+= "  SB1.B1_EMIN, "
    cQuery+= "  SB1.B1_CODCART, "
    cQuery+= "  H1_DESCRI, "
    cQuery+= "  G2_OPERAC, "
    cQuery+= "  G1_COMP, "
    cQuery+= "  G1_QUANT, "
    cQuery+= "  B2PI.B2_QATU, "
    cQuery+= "  B3_MEDIA, "
    cQuery+= "  C2_IMPRESS, "
    cQuery+= "  G2_SETUP, "
    cQuery+= "  G2_LOTEPAD, "
    cQuery+= "  G2_TEMPAD, "
    cQuery+= "  Z14.Z14_SEQUEN, "
    cQuery+= "  Z14.Z14_PDTINI, "
    cQuery+= "  Z14.Z14_PDTFIM, "
    cQuery+= "  C2_NOMCLI, "
    cQuery += "     SB2.B2_QPEDVEN, "
    cQuery += "     SB2.B2_QATU, "
	cQuery += "     SB2.B2_QEMP, "
	cQuery += "     SB2.B2_RESERVA, "
    cQuery+= "  C2_QUJE, "
    cQuery+= "  G2_LOTEPAD, "
    cQuery+= "  G2_TEMPAD, "
    cQuery+= "  G2_SETUP, "
    cQuery+= "  G2_MAT01 "
    cQuery+= " ) AS TAB "
    cQuery+= " GROUP BY "
    cQuery+= "  OP, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  G2_OPERAC, "
    cQuery+= "  Z14_SEQUEN, "
    cQuery+= "  Z14_PDTINI, "
    cQuery+= "  Z14_PDTFIM, "
    cQuery+= "  C2_NOMCLI, "
    cQuery+= "  C2_QUANT, "
    cQuery+= "  C2_QUJE, "
    cQuery+= "  G2_LOTEPAD, "
    cQuery+= "  G2_TEMPAD, "
    cQuery+= "  G2_SETUP, "
    cQuery+= "  B2_QPEDVEN,
    cQuery+= "  B2_QATU, "
    cQuery+= "  B2_QEMP, "
    cQuery+= "  B2_RESERVA, "
    cQuery+= "  B3_MEDIA, "
    cQuery+= "  B1_CODCART, "
    cQuery+= "  G2_MAT01 "
    cQuery+= " ORDER BY "
    
    cQuery+= "  CAST(Z14_SEQUEN as INT) "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    TCSetField("QRY","Z14_SEQUEN","C")
    TCSetField("QRY","OP","C")
    TCSetField("QRY","C2_PRODUTO","C")
	TCSetField("QRY","G2_OPERAC","C")
	TCSetField("QRY","C2_QUANT","C")
    TCSetField("QRY","SALDO_DISP","C")
    TCSetField("QRY","B1_CODCART","C")
    TCSetField("QRY","TP_PROD_T","C")
    TCSetField("QRY","C2_NOMCLI","C")
		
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
		
	End

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

    U_XPutSx1(cPerg,"01","Recurso"	  ,"","","mv_ch1","C",15,0,1,"G","","SH1","","","mv_par01","","","","","","","","","","","","","","","","",{"Recurso"},{""},{""})

Return
