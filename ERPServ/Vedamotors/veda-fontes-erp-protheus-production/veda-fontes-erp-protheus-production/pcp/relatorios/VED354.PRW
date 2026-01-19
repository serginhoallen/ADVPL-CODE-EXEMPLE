#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED354    บAutor  ณWillian Wamser Rosa    บ Data ณ  24/08/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED354()
**********************
Local oReport
Local cPerg	:= 'VED354'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
Local oReport

Local oSection1
Local oSection2

oReport := TReport():New('VED354',"Relat๓rio de PI",,{|oReport| PrintReport(oReport)},"Relat๓rio de PI")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,"Resumido",{"QRY"},/*Ordem*/)
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()

if (mv_par07=1)
//Resumido

	TRCell():New(oSection1,"COD_COMP"	        ,"QRY","Produto"	   		    ,,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESC_COMP"		    ,"QRY","Nome Produto"	   		,,70,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TIPO_COMP"		    ,"QRY","Tipo Produto"	   		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"GRUPO"		        ,"QRY","Grupo"	   		        ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"SALDO"		        ,"QRY","Qtde. Saldo"	   		,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"EMPENHO"		    ,"QRY","Qtde. Empenho"	   		,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"ENTRADA_PREVISTA"	,"QRY","Qtde. Ent. Prev."	   	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PRODUZIR_COMP"		,"QRY","Qtde. Produzir"	  	 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"RECURSO"		    ,"QRY","Recurso"	   			,,70,.F.,/*{|| code-block de impressao }*/)
	
	//TRFunction():New(oSection1:Cell("SALDO"),"SALDO","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	//TRFunction():New(oSection1:Cell("EMPENHO"),"EMPENHO","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	//TRFunction():New(oSection1:Cell("ENTRADA_PREVISTA"),"ENTRADA_PREVISTA","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	//TRFunction():New(oSection1:Cell("PRODUZIR_COMP"),"PRODUZIR_COMP","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)
elseif (mv_par07=2)
//Detalhado
	oSection2 := TRSection():New(oReport,"Detalhado",{"QRY"},/*Ordem*/)
	    
	TRCell():New(oSection2,"C9_PRODUTO"		,"QRY","Produto"	   		    ,,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"PRODUZIR"		,"QRY","Qtde. Produzir"	   	    ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"COD_COMP"		,"QRY","Componente"	   		    ,,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"DESC_COMP"		,"QRY","Nome Componente"	   	,,70,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"TIPO_COMP"		,"QRY","Tipo Componente"	   	,,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"QTD"		    ,"QRY","Qtde."	   		        ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"PRODUZIR_COMP"	,"QRY","Qtde. Prod. Comp."	   	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)

 	//TRFunction():New(oSection2:Cell("PRODUZIR"),"PRODUZIR","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	//TRFunction():New(oSection2:Cell("QTD"),"QTD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	//TRFunction():New(oSection2:Cell("PRODUZIR_COMP"),"PRODUZIR_COMP","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)

	oSection2:SetTotalInLine(.F.)
	oSection2:SetPageBreak(.T.)
	
	endif

Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESSรO PARA A VARIAVEL oSection1
Local oSection2 := oReport:Section(2) 

Local cQuery := ""

Local nTSaldo:=0	
Local nTEmpenho:=0
Local nTEntPrev:=0
Local nTProdComp:=0
Local nTQtde:=0
Local nTProdPdt:=0
Local nTProComp2:=0

if (mv_par07=1)
//consulta da op็ใo analitico
	
	cQuery += " SELECT "  
	
    //----------------------------------------------
    //-----RESUMIDO----------------------------------------
    //----------------------------------------------
    cQuery += " COD_COMP, "
    cQuery += " DESC_COMP, "
    cQuery += " TIPO_COMP,  "
    cQuery += " B1_GRUPO AS GRUPO, "
    cQuery += " AVG(B2_QATU) SALDO,  "
    cQuery += " AVG(B2_QEMP) EMPENHO, "
    cQuery += " AVG(B2_SALPEDI) ENTRADA_PREVISTA, "
    cQuery += " ROUND(((AVG(B2_QATU))-SUM(PRODUZIR_COMP)*-1),4)PRODUZIR_COMP,  "
    cQuery += " (SELECT TOP 1 G2_RECURSO + ' - ' + H1_DESCRI "
    cQuery += "       FROM "+RetSqlName("SG2")+" G2 INNER JOIN "+RetSqlName("SH1")+" H1 ON H1_CODIGO = G2_RECURSO AND H1.D_E_L_E_T_ = ' ' AND H1_FILIAL = '"+xFilial("SH1")+"' "
    cQuery += "          WHERE G2.G2_PRODUTO = COD_COMP AND G2.G2_CODIGO = (CASE WHEN B1.B1_OPERPAD = ' ' THEN '01' ELSE B1.B1_OPERPAD END)  AND G2_FILIAL ='"+xFilial("SG2")+"' AND G2.D_E_L_E_T_ = '' ORDER BY G2_OPERAC) AS RECURSO "
    cQuery += " FROM ( "
EndIf
    //----------------------------------------------
    //----COMPLETO--------------------------------------------------
    //----------------------------------------------
    cQuery += " SELECT C9_PRODUTO, PRODUZIR, COD_COMP, DESC_COMP, TIPO_COMP, QTD, (QTD*PRODUZIR) PRODUZIR_COMP "
    cQuery += " FROM  (SELECT C9_PRODUTO, "
    cQuery += "     B1_DESC, "
    cQuery += "     B1_GRUPO, "
    cQuery += "     SUM(C9_QTDLIB) C9_QTDLIB, "
    cQuery += "     B2_QATU, "
    cQuery += "     B2_RESERVA, "
    cQuery += " (B2_QATU - B2_RESERVA) AS DISPONIVEL, "
    cQuery += "     (B2_QATU - B2_RESERVA) -(SUM(C9_QTDLIB)) AS PRODUZIR "
    cQuery += " FROM "+RetSqlName("SC9")+"  "
    cQuery += "     INNER JOIN "+RetSqlName("SB2")+" SB2  ON B2_FILIAL = C9_FILIAL "
    cQuery += "     AND B2_COD = C9_PRODUTO "
    cQuery += "     AND B2_LOCAL = C9_LOCAL "
    cQuery += "     AND SB2.D_E_L_E_T_ <> '*' "
    cQuery += "     INNER JOIN "+RetSqlName("SC6")+" SC6  ON C6_FILIAL = C9_FILIAL "
    cQuery += "     AND C6_NUM = C9_PEDIDO "
    cQuery += "     AND C6_ITEM = C9_ITEM "
    cQuery += "     AND SC6.D_E_L_E_T_ <> '*' "
    cQuery += "     INNER JOIN "+RetSqlName("SF4")+" SF4  ON F4_FILIAL = '"+xFilial("SF4")+"' "
    cQuery += "     AND F4_CODIGO = C6_TES "
    cQuery += "     AND F4_ESTOQUE = 'S' "
    cQuery += "     AND SF4.D_E_L_E_T_ <> '*' "
    cQuery += "     INNER JOIN "+RetSqlName("SB1")+" SB1  ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += "     AND B1_COD = C9_PRODUTO "
    cQuery += "     AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "     INNER JOIN "+RetSqlName("SC5")+" SC5  ON C5_FILIAL = C9_FILIAL "
    cQuery += "     AND C5_NUM = C9_PEDIDO "
    cQuery += "     AND SC5.D_E_L_E_T_ <> '*' "
    cQuery += "     INNER JOIN "+RetSqlName("SA1")+" SA1  ON A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery += "     AND A1_COD = C5_CLIENTE "
    cQuery += "     AND A1_LOJA = C5_LOJACLI "
    cQuery += "     AND SA1.D_E_L_E_T_ <> '*' "
    cQuery += "     INNER JOIN "+RetSqlName("SX5")+" SX5  ON X5_FILIAL = '"+xFilial("SX5")+"' "
    cQuery += "     AND X5_TABELA = 'ZY' "
    cQuery += "     AND X5_DESCSPA = A1_CTAREC "
    cQuery += "     AND X5_CHAVE BETWEEN 'OATIVO' AND 'VINDUS' "
    cQuery += "     AND SX5.D_E_L_E_T_ <> '*' "
    cQuery += " WHERE C9_FILIAL = '"+xFilial("SC9")+"' "
    cQuery += "     AND C9_BLEST <> ' ' "
    cQuery += "     AND C9_NFISCAL = ' ' "
    cQuery += "     AND C9_BLCRED = ' ' "
    cQuery += "     AND C6_ENTREG BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery += "     AND C6_CLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery += "        AND C6_NUM BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery += "        AND SC9010.D_E_L_E_T_ <> '*' "
    cQuery += " GROUP BY C9_PRODUTO, "
    cQuery += "     B1_DESC,  "
    cQuery += "     B2_QATU, "
    cQuery += "     B2_RESERVA, "
    cQuery += "     B2_SALPEDI, "
    cQuery += "     B1_OPERPAD, "
    cQuery += "     B1_TIPO, "
    cQuery += "     B1_GRUPO "
    cQuery += " HAVING (B2_QATU - B2_RESERVA) -(SUM(C9_QTDLIB)) < '0') AS PA "
    cQuery += "  INNER JOIN V_BI_PI2 ON CODIGO = C9_PRODUTO "
    cQuery += " WHERE TIPO_COMP NOT IN ('MF','BN','MO','MC') "
    cQuery += " GROUP BY C9_PRODUTO, PRODUZIR, COD_COMP,DESC_COMP, TIPO_COMP, QTD "
    //----------------------------------------------
    //--------FIM COMPLETO------------------------
    //----------------------------------------------
if (mv_par07=1)
    cQuery += " ) AS TAB "
    cQuery += "        INNER JOIN "+RetSqlName("SB1")+" B1 ON COD_COMP = B1_COD  "
    cQuery += "           LEFT OUTER JOIN "+RetSqlName("SB2")+" B2 ON B2_COD = COD_COMP AND B1.B1_LOCPAD = B2.B2_LOCAL  "
    cQuery += "           WHERE B1.D_E_L_E_T_ ='' "
    cQuery += "        AND B2.D_E_L_E_T_ = '' "
    cQuery += "        AND B1_FILIAL ='"+xFilial("SB1")+"' "
    cQuery += "        AND B2_FILIAL ='"+xFilial("SB2")+"' "
    cQuery += "           AND B1_GRUPO BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
    cQuery += "           AND B1_TIPO BETWEEN '"+mv_par10+"' AND '"+mv_par11+"' "
    cQuery += "           AND B1_COD BETWEEN '"+mv_par12+"' AND '"+mv_par13+"' "
    cQuery += " GROUP BY COD_COMP,DESC_COMP,TIPO_COMP,B1_OPERPAD,B1_GRUPO "
    cQuery += " HAVING   (((AVG(B2_QATU))-SUM(PRODUZIR_COMP)*-1)< '0') "
    cQuery += " ORDER BY COD_COMP "
    //----------------------------------------------
    //----------------FIM RESUMIDO-------------------------------------------
    //----------------------------------------------
EndIf

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif
	
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

if(mv_par07=1)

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

        oSection1:CELL("COD_COMP"):SetBlock({|| QRY->COD_COMP })
        oSection1:CELL("DESC_COMP"):SetBlock({|| QRY->DESC_COMP })
        oSection1:CELL("TIPO_COMP"):SetBlock({|| QRY->TIPO_COMP })
        oSection1:CELL("GRUPO"):SetBlock({|| QRY->GRUPO })
        oSection1:CELL("SALDO"):SetBlock({|| QRY->SALDO })
        oSection1:CELL("EMPENHO"):SetBlock({|| QRY->EMPENHO })
        oSection1:CELL("ENTRADA_PREVISTA"):SetBlock({|| QRY->ENTRADA_PREVISTA })
        oSection1:CELL("PRODUZIR_COMP"):SetBlock({|| QRY->PRODUZIR_COMP })
        oSection1:CELL("RECURSO"):SetBlock({|| QRY->RECURSO })

        oSection1:PrintLine()

        nTSaldo+=QRY->SALDO	
        nTEmpenho+=QRY->EMPENHO
        nTEntPrev+=QRY->ENTRADA_PREVISTA
        nTProdComp+=QRY->PRODUZIR_COMP
                
		QRY->(dbSkip())
		
	EndDo

    If(QRY->(Eof()))
	//Totalizador
        oSection1:CELL("COD_COMP"):SetBlock({|| "Totalizadores: " })
        oSection1:CELL("DESC_COMP"):SetBlock({|| "" })
        oSection1:CELL("TIPO_COMP"):SetBlock({|| "" })
        oSection1:CELL("GRUPO"):SetBlock({|| "" })
        oSection1:CELL("SALDO"):SetBlock({|| TRANSFORM(nTSaldo, "@E 999,999,999.99")})
        oSection1:CELL("EMPENHO"):SetBlock({|| TRANSFORM(nTEmpenho, "@E 999,999,999.99") })
        oSection1:CELL("ENTRADA_PREVISTA"):SetBlock({|| TRANSFORM(nTEntPrev, "@E 999,999,999.99") })
        oSection1:CELL("PRODUZIR_COMP"):SetBlock({|| TRANSFORM(nTProdComp, "@E 999,999,999.99") })
        oSection1:CELL("RECURSO"):SetBlock({|| "" })
        oSection1:PrintLine()

        nTSaldo:=0
        nTEmpenho:=0
        nTEntPrev:=0
        nTProdComp:=0

	EndIf

    oSection1:Finish()

elseif(mv_par07=2)
	
	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection2:Init()
   
	While QRY->(!Eof())
		
		If oReport:Cancel()
			Exit
		ENDIF
		
		oSection2:CELL("C9_PRODUTO"):SetBlock({|| QRY->C9_PRODUTO })
        oSection2:CELL("PRODUZIR"):SetBlock({|| QRY->PRODUZIR })
        oSection2:CELL("COD_COMP"):SetBlock({|| QRY->COD_COMP })
        oSection2:CELL("DESC_COMP"):SetBlock({|| QRY->DESC_COMP })
        oSection2:CELL("TIPO_COMP"):SetBlock({|| QRY->TIPO_COMP })
        oSection2:CELL("QTD"):SetBlock({|| QRY->QTD })
        oSection2:CELL("PRODUZIR_COMP"):SetBlock({|| QRY->PRODUZIR_COMP })
       
        oSection2:PrintLine()
        
        nTProdPdt+=QRY->PRODUZIR 
        nTQtde+=QRY->QTD
        nTProComp2+=QRY->PRODUZIR_COMP

		QRY->(dbSkip())
		
	EndDo

    If(QRY->(Eof()))
	//Totalizador
        oSection2:CELL("C9_PRODUTO"):SetBlock({|| "Totalizador: " })
        oSection2:CELL("PRODUZIR"):SetBlock({|| TRANSFORM(nTProdPdt, "@E 999,999,999.99") })
        oSection2:CELL("COD_COMP"):SetBlock({|| "" })
        oSection2:CELL("DESC_COMP"):SetBlock({|| "" })
        oSection2:CELL("TIPO_COMP"):SetBlock({|| "" })
        oSection2:CELL("QTD"):SetBlock({|| TRANSFORM(nTQtde, "@E 999,999,999.99") })
        oSection2:CELL("PRODUZIR_COMP"):SetBlock({|| TRANSFORM(nTProComp2, "@E 999,999,999.99") })
    	oSection2:PrintLine()	
       
        nTProComp2:=0
        nTQtde:=0
        nTProdPdt:=0
        
	EndIf

	oSection2:Finish()

endif

oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Dt. Entrega Inicial"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Entrega Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Entrega Final"  	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Entrega Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Cliente Inicial"	 	,"","","mv_ch3","C",6,0,1,"G","","SA1","","","mv_par07","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Cliente Final"  		,"","","mv_ch4","C",6,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Pedido Inicial"	 	,"","","mv_ch5","C",6,0,1,"G","","SC5","","","mv_par05","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Pedido Final"  		,"","","mv_ch6","C",6,0,1,"G","","SC5","","","mv_par06","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
    U_xPutSx1(cPerg,"07","Tipo Relat๓rio"		,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Resumido","","","","Detalhado","","","","","","","","","","","",{"Resumido"},{"Detalhado"}/*,{"Sem op็ใo"}*/)
    U_XPutSx1(cPerg,"08","Grupo Inicial"	 	,"","","mv_ch8","C",4,0,1,"G","","SBM","","","mv_par08","","","","","","","","","","","","","","","","",{"Grupo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"09","Grupo Final"  		,"","","mv_ch9","C",4,0,1,"G","","SBM","","","mv_par09","","","","","","","","","","","","","","","","",{"Grupo Final"},{""},{""})
	U_XPutSx1(cPerg,"10","Tipo Inicial"	 	    ,"","","mv_ch10","C",2,0,1,"G","","02","","","mv_par10","","","","","","","","","","","","","","","","",{"Tipo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"11","Tipo Final"  		    ,"","","mv_ch11","C",2,0,1,"G","","02","","","mv_par11","","","","","","","","","","","","","","","","",{"Tipo Final"},{""},{""})
    U_XPutSx1(cPerg,"12","Produto Inicial"	 	,"","","mv_ch12","C",15,0,1,"G","","SB1","","","mv_par12","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"13","Produto Final"  		,"","","mv_ch13","C",15,0,1,"G","","SB1","","","mv_par13","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
Return