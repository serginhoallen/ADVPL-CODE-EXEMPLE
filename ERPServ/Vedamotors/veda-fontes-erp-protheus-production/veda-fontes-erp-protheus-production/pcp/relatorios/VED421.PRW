#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED421    ºAutor  ³Willian Wamser Rosa    º Data ³  01/07/21 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³relatório de concentração em partes por milhão (PPM)        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED421()
	**********************
	Local oReport
	Local cPerg	:= 'VED421'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED421',"PPM Por Operação",,{|oReport| PrintReport(oReport)},"PPM Por Operação")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"PPM Por Operação",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"DATA_PROD"	        ,"QRY","Data"           ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TP_APONT"	        ,"QRY","Tp. Apontamento"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_PRODUTO"	        ,"QRY","Cod Produto"        ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"	        ,"QRY","Desc. Produto"        ,/*"@E 999,999.99"*/,100,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SETOR"	            ,"QRY","Setor"          ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
	 TRCell():New(oSection1,"H6_RECURSO"	        ,"QRY","Recurso"        ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"H1_DESCRI"	        ,"QRY","Desc. Recurso"  ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_OPERADO"	        ,"QRY","Operador"  ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MOTIVO_PERDA"	        ,"QRY","Motivo Perda"  ,/*"@E 999,999.99"*/,100,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_OBSQUAL"	        ,"QRY","Causa"  ,/*"@E 999,999.99"*/,100,.F.,/*{|| code-block de impressao }*/)
    //TRCell():New(oSection1,"H6_OP"	            ,"QRY","OP"             ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
   // TRCell():New(oSection1,"H6_OPERAC"	        ,"QRY","Operação"       ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD_APONT"	        ,"QRY","Qtde. Produzida"	,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD_PERDA"	        ,"QRY","Qtde. Perdida"  ,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QTD_PROD"	        ,"QRY","Qtde. Saldo"	,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)    
   // TRCell():New(oSection1,"STD"	            ,"QRY","Standard"       ,"@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VALOR_PERDA_TOTAL"	,"QRY","Vlr. Tot. Perda","@E 999,999.99",25,.F.,/*{|| code-block de impressao }*/)
    	    
    //Totalizadores
    TRFunction():New(oSection1:Cell("QTD_APONT"),"QTD_APONT","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("QTD_PERDA"),"QTD_PERDA","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
   	TRFunction():New(oSection1:Cell("QTD_PROD"),"QTD_SALDO","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
   // TRFunction():New(oSection1:Cell("STD"),"STD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VALOR_PERDA_TOTAL"),"VALOR_PERDA_TOTAL","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT CONVERT (VARCHAR,DATA_PROD,112) DATA_PROD, "
    cQuery+="    H6_OP, "
    cQuery+="    H6_PRODUTO, "
   
    cQuery+=" 	CASE "
	cQuery+=" 	    WHEN H6_RECURSO = '000048' THEN 'PINTURA' "
	cQuery+=" 		WHEN H6_RECURSO = '000113' THEN 'ESTAMPARIA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000016','000072') THEN 'ESTAMPARIA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000113','000081','','','') THEN 'ESTAMPARIA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000002','000021') THEN 'CORTE E VINCO' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('XA','X2') THEN 'EMBALAGEM' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('A3') THEN 'CORTE E VINCO' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('H2','V0') THEN 'ESTAMPARIA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('H2','V0') THEN 'ESTAMPARIA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('H1') THEN 'PINTURA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('YYYYYY') AND H6_OPERAC IN ('H0') THEN 'CORTE E VINCO' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000036') AND H6_OPERAC IN ('V1') THEN 'QUALIDADE' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('H0') THEN 'ANEL DE ESCAPE' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('E1','H0','H7') THEN 'CORTE E VINCO' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('E1') THEN 'ELASTÔMEROS' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000059') THEN 'PINTURA' "
	cQuery+=" 		WHEN H6_RECURSO IN ('000015') AND H6_OPERAC IN ('A1','A2','B2','B3','DC') THEN 'CORTE MP' "
	cQuery+=" 		ELSE SETOR END AS  "
	cQuery+="      SETOR, "

    cQuery+="      H6_RECURSO, "
    cQuery+="      H1_DESCRI, "
	cQuery+="      B1_DESC, "
    cQuery+="      H6_OPERAC, "
    cQuery+="      QTD_PROD, "
    cQuery+="      QTD_PERDA, "
	cQuery+="      QTD_PROD+QTD_PERDA AS QTD_APONT,"
	cQuery+="      H6_OPERADO, "
	cQuery+="      MOTIVO_PERDA, "
	cQuery+="      ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), H6_OBSQUAL)),'')  AS H6_OBSQUAL , "
    cQuery+="      STD, "
    cQuery+="      QTD_PERDA2*STD AS VALOR_PERDA_TOTAL, "
	cQuery+="      CASE "
	cQuery+="      		WHEN TEMPO_SETUP>0 THEN 'Setup' "
	cQuery+="       	ELSE 'Produção' "
    cQuery+="      END TP_APONT "

    cQuery+=" FROM V_BI_PCP_RECURSO "
    cQuery+=" WHERE CONVERT (VARCHAR,DATA_PROD,112) BETWEEN '"+DtoS(mv_par01)+"' AND '"+DtoS(mv_par02)+"' "
    cQuery+=" 	AND H6_RECURSO  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+=" 	AND H6_OPERAC  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("DATA_PROD"):SetBlock({|| DTOC(STOD(QRY->DATA_PROD)) })
    //oSection1:CELL("H6_OP"):SetBlock({||QRY->H6_OP})
	
	oSection1:CELL("TP_APONT"):SetBlock({||QRY->TP_APONT})
    oSection1:CELL("H6_PRODUTO"):SetBlock({||QRY->H6_PRODUTO})
    oSection1:CELL("B1_DESC"):SetBlock({||QRY->B1_DESC})
    oSection1:CELL("SETOR"):SetBlock({|| QRY->SETOR})
    oSection1:CELL("H6_RECURSO"):SetBlock({|| QRY->H6_RECURSO})
    oSection1:CELL("H1_DESCRI"):SetBlock({|| QRY->H1_DESCRI})
	oSection1:CELL("H6_OPERADO"):SetBlock({|| QRY->H6_OPERADO})
	oSection1:CELL("MOTIVO_PERDA"):SetBlock({|| QRY->MOTIVO_PERDA})
	oSection1:CELL("H6_OBSQUAL"):SetBlock({|| QRY->H6_OBSQUAL})
    //oSection1:CELL("H6_OPERAC"):SetBlock({|| QRY->H6_OPERAC})
    oSection1:CELL("QTD_APONT"):SetBlock({|| QRY->QTD_APONT})
	oSection1:CELL("QTD_PROD"):SetBlock({|| QRY->QTD_PROD})
    oSection1:CELL("QTD_PERDA"):SetBlock({|| QRY->QTD_PERDA})
   // oSection1:CELL("STD"):SetBlock({|| QRY->STD})
    oSection1:CELL("VALOR_PERDA_TOTAL"):SetBlock({|| QRY->VALOR_PERDA_TOTAL})
	//oSection1:CELL("VALOR_PERDA_TOTAL"):SetBlock({|| QRY->VALOR_PERDA_TOTAL})
        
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
    
    U_XPutSx1(cPerg,"01","Data Inicial"	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final"  		,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
    
	U_XPutSx1(cPerg,"03","Recurso Inicial"	,"","","mv_ch3","C",6,0,1,"G","","SH1","","","mv_par03","","","","","","","","","","","","","","","","",{"Recurso Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Recurso Final"  	,"","","mv_ch4","C",6,0,1,"G","","SH1","","","mv_par04","","","","","","","","","","","","","","","","",{"Recurso Final"},{""},{""})
    
    U_XPutSx1(cPerg,"05","Operação Inicial"	,"","","mv_ch5","C",2,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Operação Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Operação Final"  	,"","","mv_ch6","C",2,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Operação Final"},{""},{""})
    
Return
