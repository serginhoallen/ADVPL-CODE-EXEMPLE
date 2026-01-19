#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED402    บAutor  ณWillian Wamser Rosa    บ Data ณ  22/03/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED402()
**********************
Local oReport
Local cPerg	:= 'VED402'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED402',"Relat๓rio IBGE",,{|oReport| PrintReport(oReport)},"Relat๓rio IBGE")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relat๓rio IBGE",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"ANO"	    ,"QRY","Ano"	   	    ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MES"	    ,"QRY","M๊s"	        ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QUANT"		,"QRY","Qtde."	   	    ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
        
    //TRFunction():New(oSection1:Cell("HORAS"),"HORAS","SUM",,,				            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    //TRFunction():New(oSection1:Cell("VALOR"),"VALOR","SUM",,,		                    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""
    //Local cVerba:=""

    //cVerba:=alltrim(StrTran(mv_par03,",","','"))
    
    cQuery+=" SELECT CAST(YEAR(D3_EMISSAO) AS VARCHAR)  ANO, " 
    cQuery+="   CAST(MONTH(D3_EMISSAO) AS VARCHAR) MES, "
    cQuery+="        SUM(D3_QUANT) QUANT " 
    cQuery+="           FROM ( "
    cQuery+=" SELECT D3_TM, "
    cQuery+="        D3_OP, "
    cQuery+="           D3_COD, "
    cQuery+="           D3_UM, "
    cQuery+="           CASE WHEN D3_UM ='ML' THEN D3_QUANT*1000 ELSE D3_QUANT END AS D3_QUANT, "
    cQuery+="           D3_GRUPO, "
    cQuery+="           D3_LOCAL, "
    cQuery+="           D3_DOC, "
    cQuery+="           D3_EMISSAO, "
    cQuery+="           D3_ESTORNO, "
    cQuery+="           TIPO = 'PI' "
    cQuery+=" FROM "+RetSqlName("SD3")+" D3  "
    cQuery+=" WHERE D3.D_E_L_E_T_ <> '*'  "
    cQuery+=" AND D3.D3_FILIAL ='"+xFilial("SD3")+"' "
    cQuery+=" AND D3_TM ='010' "
    cQuery+=" AND D3_TIPO IN ('PI') "
    cQuery+=" AND D3_ESTORNO = ' ' "
    cQuery+=" AND D3_UM <> 'JG' "
    cQuery+=" AND D3_TIPO = 'PI' "
    cQuery+=" UNION ALL  "
    cQuery+=" SELECT "
    cQuery+=" D3_TM, "
    cQuery+="         D3_OP, "
    cQuery+="              D3_COD, "
    cQuery+="              D3_UM, "
    cQuery+="              D3_QUANT, "
    cQuery+="              D3_GRUPO, "
    cQuery+="              D3_LOCAL, "
    cQuery+="              D3_DOC, "
    cQuery+="              D3_EMISSAO, "
    cQuery+="              D3_ESTORNO, "
    cQuery+="              TIPO = 'PA' "
    cQuery+="              FROM ( "
    cQuery+=" SELECT D3_TM, "
    cQuery+="        D3_OP, "
    cQuery+="           D3_COD, "
    cQuery+="           D3_UM, "
    cQuery+="           CASE WHEN D3_UM ='ML' THEN D3_QUANT*1000 ELSE D3_QUANT END AS D3_QUANT, "
    cQuery+="           D3_GRUPO, "
    cQuery+="           D3_LOCAL, "
    cQuery+="           D3_DOC, "
    cQuery+="           D3_EMISSAO, "
    cQuery+="           D3_ESTORNO, "
    cQuery+="           D3_TIPO, "
    cQuery+="           D3_IDENT, "
    cQuery+="           (SELECT TOP 1  B1COMP.B1_TIPO  FROM  "+RetSqlName("SG1")+" G1  "
    cQuery+="              INNER JOIN SB1010 B1 ON B1.B1_COD = G1_COD AND B1.B1_REVATU BETWEEN G1_REVINI AND G1_REVFIM "
    cQuery+="              INNER JOIN SB1010 B1COMP ON B1COMP.B1_COD = G1_COMP AND B1COMP.D_E_L_E_T_ <> '*' AND B1COMP.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="              WHERE G1.D_E_L_E_T_ <> '*' AND G1_FILIAL ='"+xFilial("SG1")+"'  AND G1_COD = D3_COD AND B1COMP.B1_TIPO IN('MP','AP'))  TIPO_COMP "
    cQuery+="          FROM "+RetSqlName("SD3")+" D3  "
    cQuery+=" WHERE D3.D_E_L_E_T_ <> '*'  "
    cQuery+=" AND D3.D3_FILIAL ='"+xFilial("SD3")+"' "
    cQuery+=" AND D3_TM ='010' "
    cQuery+=" AND D3_TIPO IN ('PA') "
    cQuery+=" AND D3_ESTORNO = ' ' "
    cQuery+=" ) AS TAB "
    cQuery+=" WHERE TIPO_COMP IN ('MP','AP') "
    cQuery+=" GROUP BY D3_TM, "
    cQuery+="         D3_OP, "
    cQuery+="              D3_COD, "
    cQuery+="              D3_UM, "
    cQuery+="              D3_QUANT, "
    cQuery+="              D3_GRUPO, "
    cQuery+="              D3_LOCAL, "
    cQuery+="              D3_DOC, "
    cQuery+="              D3_EMISSAO, "
    cQuery+="              D3_ESTORNO, "
    cQuery+="              D3_IDENT "
    cQuery+=" )AS TAB4 "
    cQuery+="              WHERE  D3_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+=" GROUP BY YEAR(D3_EMISSAO) ,MONTH(D3_EMISSAO) "
    cQuery+=" ORDER BY ANO, MES  "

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
                   
                oSection1:CELL("ANO"):SetBlock({|| QRY->ANO })
                oSection1:CELL("MES"):SetBlock({|| QRY->MES })
                oSection1:CELL("QUANT"):SetBlock({|| QRY->QUANT })
                                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************
	U_XPutSx1(cPerg,"01","Perํodo Inicial","","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})
    U_XPutSx1(cPerg,"02","Perํodo Final","","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})
Return
