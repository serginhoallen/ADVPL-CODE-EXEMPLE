#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED465    บAutor  ณWillian Wamser Rosa    บ Data ณ  15/02/22บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED465()
**********************
Local oReport
Local cPerg	:= 'VED465'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED465',"DU-e",,{|oReport| PrintReport(oReport)},"DU-e")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"DU-e",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()
   
    TRCell():New(oSection1,"PART_NUMBER"	,"QRY","Part Number"	,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"AST"	        ,"QRY","*"	            ,,5,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESCRIPTION"	,"QRY","Description"	,,80,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_UM"	        ,"QRY","UM"	            ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_TES"	        ,"QRY","TES"	        ,,5,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTY"	        ,"QRY","Qty."	        ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"UNIT"	        ,"QRY","Unit."	        ,"@E 999,999,999.9999",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TOTAL"	        ,"QRY","Total"	        ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PESO_LIQ"	    ,"QRY","Net Weight"	    ,"@E 999,999,999.99999",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PESO_BRU"	    ,"QRY","Gross Weight"	,"@E 999,999,999.99999",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NCM"	        ,"QRY","NCM"	        ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ORIGEM"	        ,"QRY","Origin"	        ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DIPI"	        ,"QRY","DIPI"	        ,,10,.F.,/*{|| code-block de impressao }*/)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""
    cQuery+=" SELECT PART_NUMBER,AST,DESCRIPTION ,B1_UM, C6_TES, SUM(QTY) QTY, UNIT, SUM(TOTAL) TOTAL, PESO_LIQ, SUM(PESO_BRU) PESO_BRU, NCM, ORIGEM, DIPI "
    cQuery+=" FROM ( "
    cQuery+=" SELECT "
    cQuery+=" 	DISTINCT  C9.C9_PEDIDO,C9.C9_PRODUTO 'PART_NUMBER', "
    cQuery+=" 	CASE "
    cQuery+=" 		WHEN B1_ORIGEM IN ('0', '5') THEN '*' "
    cQuery+=" 		ELSE '' "
    cQuery+=" 	END AS 'AST', "
    cQuery+=" 	B1_DESC 'DESCRIPTION', "
    cQuery+=" 	B1_UM, "
    cQuery+=" 	C6_TES, "
    cQuery+=" 	C9_QTDLIB 'QTY', "
    cQuery+=" 	C9_PRCVEN 'UNIT', "
    cQuery+=" 	C9_QTDLIB * C9_PRCVEN 'TOTAL', "
    cQuery+=" 	B1_PESO 'PESO_LIQ', "
    cQuery+=" 	C9_QTDLIB * B1_PESO 'PESO_BRU', "
    cQuery+=" 	B1_POSIPI 'NCM', "
    cQuery+=" 	C6_CLASFIS 'ORIGEM', "
    cQuery+=" 	B5_UMDIPI 'DIPI' "

    cQuery+=" FROM "+RetSqlName("SC9")+" C9 "
    cQuery+=" 		INNER JOIN "+RetSqlName("SB1")+" B1 ON "
    cQuery+=" 			B1_COD = C9.C9_PRODUTO "
    cQuery+=" 			AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 			AND B1.D_E_L_E_T_ <> '*' "
    cQuery+=" 			AND C9_NFISCAL='"+mv_par02+"' "

    cQuery+=" 		INNER JOIN "+RetSqlName("SB5")+" B5 ON "
    cQuery+=" 			B5_COD = B1.B1_COD "
    cQuery+=" 			AND B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+=" 			AND B5.D_E_L_E_T_ <> '*' "

    cQuery+=" 		INNER JOIN "+RetSqlName("SC5")+" C5 ON  "
    cQuery+=" 			C5_NUM = C9_PEDIDO "
    cQuery+=" 			AND C5.C5_CLIENT=C9_CLIENTE "
    cQuery+=" 			AND C5_LOJACLI=C9_LOJA   "
    cQuery+=" 			AND C5_FILIAL = '"+xFilial("SC5")+"' "
    cQuery+=" 			AND C5.D_E_L_E_T_ <>'*' "
    cQuery+=" 			AND C5.C5_INVOICE='"+mv_par01+"' "

    cQuery+=" 		INNER JOIN "+RetSqlName("SC6")+" C6 ON "
    cQuery+=" 			C6.C6_NUM=C9.C9_PEDIDO "
    cQuery+=" 			AND C6.C6_PRODUTO=C9.C9_PRODUTO "
    cQuery+=" 			AND C6.C6_CLI=C9_CLIENTE "
    cQuery+=" 			AND C6_LOJA=C9_LOJA "
    cQuery+=" 			AND C6_FILIAL = '"+xFilial("SC6")+"' "
    cQuery+=" 			AND C6.D_E_L_E_T_ <>'*' "

    cQuery+=" WHERE  "
    cQuery+=" 	C9.C9_FILIAL = '"+xFilial("SC9")+"' "
    cQuery+=" 	AND C9.D_E_L_E_T_ <> '*' "
    cQuery+=" 	AND C9.C9_VDLIBES='S' "
    cQuery+=" 	) AS TAB "
    cQuery+="GROUP BY  PART_NUMBER, AST, DESCRIPTION, B1_UM, C6_TES, UNIT, PESO_LIQ, PESO_BRU, NCM, ORIGEM, DIPI "
    cQuery+="ORDER BY  PART_NUMBER, DESCRIPTION "
 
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
                    
            If oReport:Cancel()
                Exit
            EndIf
                   
                oSection1:CELL("PART_NUMBER"):SetBlock({|| QRY->PART_NUMBER })
                oSection1:CELL("AST"):SetBlock({|| QRY->AST })
                oSection1:CELL("DESCRIPTION"):SetBlock({|| QRY->DESCRIPTION })
                oSection1:CELL("B1_UM"):SetBlock({|| QRY->B1_UM })
                oSection1:CELL("C6_TES"):SetBlock({|| QRY->C6_TES })
                oSection1:CELL("QTY"):SetBlock({|| QRY->QTY })
                oSection1:CELL("UNIT"):SetBlock({|| QRY->UNIT })
                oSection1:CELL("TOTAL"):SetBlock({|| QRY->TOTAL })
                oSection1:CELL("PESO_LIQ"):SetBlock({|| QRY->PESO_LIQ })
                oSection1:CELL("PESO_BRU"):SetBlock({|| QRY->PESO_BRU })
                oSection1:CELL("NCM"):SetBlock({|| QRY->NCM })
                oSection1:CELL("ORIGEM"):SetBlock({|| QRY->ORIGEM })
                oSection1:CELL("DIPI"):SetBlock({|| QRY->DIPI })
                                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************
	U_XPutSx1(cPerg,"01","Invoice","","","mv_ch1","C",10,0,1,"G","","Z29","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})
    U_XPutSx1(cPerg,"01","Nota","","","mv_ch2","C",10,0,1,"G","","Z29","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})
    
Return
