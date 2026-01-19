#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED325    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED325()
**********************
    Local oReport
    Local cPerg	:= 'VED325'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport

    Local oSection1
    oReport := TReport():New('VED325',"Relat๓rio de Saldo PI Athena",,{|oReport| PrintReport(oReport)},"Relat๓rio de Saldo PI Athena")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relat๓rio de Saldo PI Athena",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

	TRCell():New(oSection1,"COD_PA"	            ,"QRY","C๓d PA"   	        ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESCR_PA"		    ,"QRY","Desc. PA"		    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_COMP"		    ,"QRY","C๓d. PI"	        ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESCR_PI"		    ,"QRY","Desc. PI"	        ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"GRUPO_PI"		    ,"QRY","Grupo PI"	        ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TIPO_COMP"		    ,"QRY","Tipo PI"	        ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"SALDO_PA"		    ,"QRY","Saldo PA"	   	    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SALDO_PI"		    ,"QRY","Saldo PI"	  	    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_PI_P_PA"		,"QRY","Qtde. PI p/ PA"	   	,"@E 999,999,999.99",60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ENT_PREV_PI"    	,"QRY","Ent. Prevista PI"	,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"CONSUMO_6"		    ,"QRY","Consumo 6 Meses"    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)    
    TRCell():New(oSection1,"CONSUMO_12"		    ,"QRY","Consumo 12 Meses"   ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_NEG_6"		    ,"QRY","Qtde Neg. 6 Meses"  ,"@E 999,999,999.99",50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTD_NEG_12"		    ,"QRY","Qtde Neg. 12 Meses" ,"@E 999,999,999.99",50,.F.,/*{|| code-block de impressao }*/)
        
    //TRFunction():New(oSection1:Cell("C6_QTDVEN"),"QTDE","SUM",,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    //TRFunction():New(oSection1:Cell("C6_VALOR"),"VLR","SUM",,,		        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""

    cQuery+=" SELECT " 
    cQuery+="    COD_PA, "
    cQuery+="    DESCR_PA, "
    cQuery+="    COD_COMP, "
    cQuery+="    GRUPO_PI, "
    cQuery+="    DESCR_PI, "
    cQuery+="    TIPO_COMP,  "
    cQuery+="    SALDO_PA, "
    cQuery+="    SALDO_PI, "
    cQuery+="    QTD_PI_P_PA, "
    cQuery+="    ENT_PREV_PI,  "
    cQuery+="    CONSUMO_6, "
    cQuery+="    CONSUMO_12, "
    cQuery+="    QTD_NEG_6,  "
    cQuery+="    QTD_NEG_12 "
    cQuery+="        FROM( "
    cQuery+="                SELECT  B1_COD AS COD_PA,  "
    cQuery+="                        DESCR_PA, "
    cQuery+="                            COD_COMP, "
    cQuery+="                            GRUPO_PI, "
    cQuery+="                            DESCR_PI, "
    cQuery+="                            TIPO_COMP,  "
    cQuery+="                            SALDO_PA, "
    cQuery+="                            SALDO_PI, "
    cQuery+="                            QTD_PI_P_PA, "
    cQuery+="                            ENT_PREV_PI,  "
    cQuery+="                        ROUND(CONSUMO_6,2) AS CONSUMO_6, "
    cQuery+="                            ROUND(CONSUMO_12,2) AS CONSUMO_12, "
    cQuery+="                        (((CONSUMO_6 * 6)-SALDO_PA)*QTD_PI_P_PA)-SALDO_PI AS QTD_NEG_6,  "
    cQuery+="                        (((CONSUMO_12 * 12)-SALDO_PA)*QTD_PI_P_PA)-SALDO_PI AS QTD_NEG_12 FROM ( "
    cQuery+="                SELECT B1.B1_COD,  "
    cQuery+="                        B1.B1_DESC AS DESCR_PA,  "
    cQuery+="                        G1_COMP AS COD_COMP,  "
    cQuery+="                        B1PI.B1_DESC AS DESCR_PI,  "
    cQuery+="                        B1PI.B1_TIPO AS TIPO_COMP, "
    cQuery+="                        B1PI.B1_GRUPO AS GRUPO_PI, "
    cQuery+="                        (B2.B2_QATU) AS SALDO_PA ,  "
    cQuery+="                        (B2PI.B2_QATU) AS SALDO_PI ,  "
    cQuery+="                        G1_QUANT AS QTD_PI_P_PA,  "
    cQuery+="                        B2PI.B2_SALPEDI AS ENT_PREV_PI, "
    cQuery+="                        (SELECT TOP 1 (B9_DEMAN06/6) FROM "+RetSqlName("SB9")+" WHERE B9_COD = B1.B1_COD AND D_E_L_E_T_ = ' ' AND B1.B1_LOCPAD = B9_LOCAL  ORDER BY B9_DATA  DESC) AS CONSUMO_6, "
    cQuery+="                        (SELECT TOP 1 (B9_DEMAN12/12) FROM "+RetSqlName("SB9")+" WHERE B9_COD = B1.B1_COD AND D_E_L_E_T_ = ' ' AND B1.B1_LOCPAD = B9_LOCAL  ORDER BY B9_DATA  DESC) AS CONSUMO_12 "
    cQuery+="                FROM SB1010 B1  "
    cQuery+="                    LEFT OUTER JOIN "+RetSqlName("SB2")+" B2 ON B2.B2_COD = B1.B1_COD  AND B1_LOCPAD = B2.B2_LOCAL  "
    cQuery+="                    LEFT OUTER JOIN  "+RetSqlName("SG1")+" G1 ON B1_REVATU BETWEEN G1_REVINI AND G1_REVFIM AND B1.B1_COD = G1_COD "
    cQuery+="                    LEFT OUTER JOIN "+RetSqlName("SB1")+" B1PI ON G1_COMP = B1PI.B1_COD   "
    cQuery+="                    LEFT OUTER JOIN "+RetSqlName("SB2")+" B2PI ON B2PI.B2_COD = B1PI.B1_COD  AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
    cQuery+="                WHERE  "
    cQuery+="                    B1.D_E_L_E_T_ = ' ' AND "
    cQuery+="                    B2.D_E_L_E_T_ = ' ' AND "
    cQuery+="                    B1PI.D_E_L_E_T_ =  ' ' AND "
    cQuery+="                    G1.D_E_L_E_T_ = ' ' AND "
    cQuery+="                    B2PI.D_E_L_E_T_ = ' ' AND "
    cQuery+="                    B1.B1_FILIAL = ' ' AND "
    cQuery+="                    B2.B2_FILIAL = '"+xFilial("SB2")+"' AND "
    cQuery+="                    B1PI.B1_FILIAL = ' ' AND  "
    cQuery+="                    G1.G1_FILIAL = ' ' AND "
    cQuery+="                    B2PI.B2_FILIAL = '"+xFilial("SB2")+"' AND "
    cQuery+="                    B1PI.B1_TIPO IN ('PI') AND "
    cQuery+="                    B1PI.B1_GRUPO BETWEEN 'C.01' AND 'D.99' AND "
    cQuery+="                    B1.B1_TIPO IN('PA','ME') AND "
    cQuery+="                    B1.B1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'  AND "
    cQuery+="                    B1PI.B1_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="                GROUP BY "
    cQuery+="                    B1.B1_COD, B1.B1_DESC, G1_COMP, B1PI.B1_DESC, B1PI.B1_TIPO,B2.B2_QATU,B2PI.B2_QATU,G1_QUANT,B2PI.B2_SALPEDI,B1.B1_LOCPAD, B1PI.B1_GRUPO "
    cQuery+="        ) AS A "
    cQuery+="   ) AS B "
    If (mv_par05=2)
        cQuery+="   WHERE QTD_NEG_6 <= 0 OR QTD_NEG_12 <=0 "
    EndIf

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    TCSetField("QRY","COD_PA","C")
    TCSetField("QRY","DESCR_PA","C")
	TCSetField("QRY","COD_COMP","C")
	TCSetField("QRY","DESCR_PI","C")
    TCSetField("QRY","GRUPO_PI","C")
	TCSetField("QRY","TIPO_COMP","C")   
	TCSetField("QRY","SALDO_PA","C")   
	TCSetField("QRY","SALDO_PI","C")   
    TCSetField("QRY","QTD_PI_P_PA","C")   
    TCSetField("QRY","ENT_PREV_PI","C")  
    TCSetField("QRY","CONSUMO_6","C")  
    TCSetField("QRY","CONSUMO_12","C")  
    TCSetField("QRY","QTD_NEG_6","C")  
    TCSetField("QRY","QTD_NEG_12","C")  
	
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

	U_XPutSx1(cPerg,"01","Produto PA de"	 	 	  ,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto PA Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Produto PA at้"	 	 	  ,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto PA Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Produto PI de"	 	      ,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto PI Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Produto PI at้"	 	      ,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto PI Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Apenas Negativo?"      ,"","","mv_ch5","N",15,0,1,"C","","","","","mv_par05","Nใo","","","","Sim","","","","","","","","","","","",{"Trazer apenas quantidade negativa?"},{""},{""})
Return