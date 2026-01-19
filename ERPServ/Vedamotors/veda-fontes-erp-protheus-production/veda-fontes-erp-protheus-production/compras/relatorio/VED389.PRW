#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED389    บAutor  ณWillian Wamser Rosa    บ Data ณ  19/02/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED389()
**********************
Local oReport
Local cPerg	:= 'VED389'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED389',"Confer๊ncia de packing list",,{|oReport| PrintReport(oReport)},"Confer๊ncia de packing list")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Packing list",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"Z06_PALLET"	        ,"QRY","Pallet"	   		,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z06_CAIXA"		    ,"QRY","Caixa"	   		,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z06_PEDIDO"		    ,"QRY","Pedido"	   		,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z06_PESOL"		    ,"QRY","Peso Lํq."	   	,,20,.F.,/*{|| code-block de impressao }*/)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""

    cQuery+=" SELECT Z06.Z06_PALLET, "
    cQuery+="     Z06.Z06_CAIXA, "
    cQuery+="     Z06.Z06_PEDIDO, "
    cQuery+="     Z06.Z06_PESOL "
    cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
    cQuery+="     INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.C5_NUM = Z06.Z06_PEDIDO "
    cQuery+="     AND C5_FILIAL = '"+xFilial("SC5")+"' "
    cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
    cQuery+=" WHERE C5.D_E_L_E_T_ <> '*' "
    cQuery+="     AND C5.C5_INVOICE = '"+mv_par01+"' "
    cQuery+="     AND Z06.Z06_NF = '' "
    cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
    cQuery+=" GROUP BY Z06.Z06_CAIXA, "
    cQuery+="     Z06.Z06_PALLET, "
    cQuery+="     Z06.Z06_PEDIDO, "
    cQuery+="     Z06_PESOL "
    cQuery+=" ORDER BY CAST (Z06.Z06_PALLET AS INTEGER), "
    cQuery+="     CAST (Z06.Z06_CAIXA AS INTEGER), "
    cQuery+="     CAST (Z06.Z06_PEDIDO AS INTEGER) "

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
            
                oSection1:CELL("Z06_PALLET"):SetBlock({|| QRY->Z06_PALLET })
                oSection1:CELL("Z06_CAIXA"):SetBlock({|| QRY->Z06_CAIXA })
                oSection1:CELL("Z06_PEDIDO"):SetBlock({|| QRY->Z06_PEDIDO })
                oSection1:CELL("Z06_PESOL"):SetBlock({|| QRY->Z06_PESOL })
                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Invoice:","","","mv_ch1","G",10,0,1,"C","","Z29","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})
	
Return
