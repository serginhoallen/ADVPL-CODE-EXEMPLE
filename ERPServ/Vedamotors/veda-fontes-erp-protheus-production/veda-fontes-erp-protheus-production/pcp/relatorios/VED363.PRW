#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED363    บAutor  ณWillian Wamser Rosa    บ Data ณ  03/11/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED363()
**********************
Local oReport
Local cPerg	:= 'VED363'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED363',"Empenhos duplicados",,{|oReport| PrintReport(oReport)},"Empenhos duplicados")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Empenhos duplicados",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"D4_OP"	            ,"QRY","OP"	   		        ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C2_QUANT"		    ,"QRY","Qtde. OP"	   		,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C2_EMISSAO"		    ,"QRY","Dt. Emissใo"	   	,,8,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D4_COD"		        ,"QRY","Produto"	   		,,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTDEORI"		    ,"QRY","Qtde. Empenhada"	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CALC_ESTRUTURA"		,"QRY","Qtde. Calc. Est."	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"G1_QUANT"	        ,"QRY","Qtde. Est."	   	    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""
    
    cQuery+=" SELECT "
    cQuery+="   D4_OP, "
    cQuery+="   C2_QUANT, "
    cQuery+="   C2_EMISSAO, "
    cQuery+="   D4_COD, "
    cQuery+="   QTDEORI, "
    cQuery+="   CALC_ESTRUTURA, "
    cQuery+="   G1_QUANT "
    cQuery+=" FROM ( "
    cQuery+="     SELECT D4_OP, "
    cQuery+="       C2_QUANT, "
    cQuery+="       C2_EMISSAO, "
    cQuery+="       D4_COD, "
    cQuery+="       SUM(D4_QTDEORI) QTDEORI, "
    cQuery+="       MAX(ROUND(G1_QUANT * C2_QUANT, 6)) CALC_ESTRUTURA, "
    cQuery+="       G1_QUANT "
    cQuery+="     FROM "+RetSqlName("SD4")+" "
    cQuery+="       INNER JOIN "+RetSqlName("SC2")+" ON C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+="       AND C2_NUM = SUBSTRING(D4_OP, 1, 6) "
    cQuery+="       AND C2_ITEM = SUBSTRING(D4_OP, 7, 2) "
    cQuery+="       AND C2_SEQUEN = SUBSTRING(D4_OP, 9, 3) "
    cQuery+="       AND SC2010.D_E_L_E_T_ <> '*' "
    cQuery+="       INNER JOIN "+RetSqlName("SG1")+" ON G1_FILIAL = '"+xFilial("SG1")+"' "
    cQuery+="       AND G1_COD = C2_PRODUTO "
    cQuery+="       AND G1_COMP = D4_COD "
    cQuery+="       AND G1_REVINI <= C2_REVISAO "
    cQuery+="       AND G1_REVFIM >= C2_REVISAO "
    cQuery+="       AND SG1010.D_E_L_E_T_ <> '*' "
    cQuery+="       INNER JOIN "+RetSqlName("SB1")+"  ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="       AND B1_COD = D4_COD "
    cQuery+="       AND SB1010.D_E_L_E_T_ <> '*' "
    cQuery+="     WHERE D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery+="       AND D4_DATA >= '20201001' "
    cQuery+="       AND C2_DATRF = ' ' "
    cQuery+="       AND SD4010.D_E_L_E_T_ <> '*' "
    cQuery+="       AND C2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="     GROUP BY D4_OP, "
    cQuery+="       G1_QUANT, "
    cQuery+="       G1_PERDA, "
    cQuery+="       B1_QB, "
    cQuery+="       C2_QUANT, "
    cQuery+="       C2_BATROT, "
    cQuery+="       D4_COD, "
    cQuery+="       G1_COMP, "
    cQuery+="       C2_EMISSAO "
    cQuery+="   ) AS TB "
    cQuery+=" WHERE (CALC_ESTRUTURA / QTDEORI) = 0.5 "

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
            
                oSection1:CELL("D4_OP"):SetBlock({|| QRY->D4_OP })
                oSection1:CELL("C2_QUANT"):SetBlock({|| QRY->C2_QUANT })
                oSection1:CELL("C2_EMISSAO"):SetBlock({|| QRY->C2_EMISSAO })
                oSection1:CELL("D4_COD"):SetBlock({|| QRY->D4_COD })
                oSection1:CELL("QTDEORI"):SetBlock({|| QRY->QTDEORI })
                oSection1:CELL("CALC_ESTRUTURA"):SetBlock({|| QRY->CALC_ESTRUTURA })
                oSection1:CELL("G1_QUANT"):SetBlock({|| QRY->G1_QUANT })
                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Dt. Emissใo Inicial"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Emissใo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Emissใo Final"  	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Emissใo Final"},{""},{""})

Return