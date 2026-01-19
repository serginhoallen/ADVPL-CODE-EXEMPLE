#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED356    บAutor  ณWillian Wamser Rosa    บ Data ณ  27/08/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED356()
**********************
    Local oReport
    Local cPerg	:= 'VED356'
    
	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif
  
Return

Static Function ReportDef()
    Local oReport
    Local oSection1
     
    oReport := TReport():New('VED356',"Relat๓rio de Inventแrio 99",,{|oReport| PrintReport(oReport)},"Relat๓rio de Inventแrio 99")
    //oReport:nfontbody:=9
    //oReport:SetColSpace(1)
    
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relat๓rio de Inventแrio 99",{"QRYSB1"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabe็alho
	
	TRCell():New(oSection1,"B1_COD"	    ,"QRYSB1","Produto"       ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	,"QRYSB1","Desc. Produto" ,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_UM"	    ,"QRYSB1","Unid. Med."    ,,8,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_TIPO"	,"QRYSB1","Tipo"          ,,8,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_LOCPAD"  ,"QRYSB1","Local Pad."    ,,8,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_LOCFIS"	,"QRYSB1","Local Fis."    ,,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ARM_PADRAO"	,"QRYSB1","Arm. Padrใo"   ,"@E 99,999,999.99",21,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ARM_99"	    ,"QRYSB1","Arm. 99"       ,"@E 99,999,999.99",21,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTDE_INV"	,"QRYSB1","Qtde. Invent." ,,10,.F.,/*{|| code-block de impressao }*/)
            
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
   
    cQuery+= "SELECT "
    cQuery+= "  B1_COD, "
	cQuery+= "  B1_DESC, "
	cQuery+= "  B1_UM, "
	cQuery+= "  B1_TIPO, "
	cQuery+= "  B1_LOCPAD, "
	cQuery+= "  B1_LOCFIS, "
	cQuery+= "  ( "
	cQuery+= "  	SELECT B2_QATU "
	cQuery+= "  	FROM "+RetSqlName("SB2")+" B2 "
	cQuery+= "  	WHERE B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery+= "  		AND B1_LOCPAD = B2_LOCAL "
	cQuery+= "  		AND B1_COD = B2_COD "
	cQuery+= "  		AND B2.D_E_L_E_T_ <> '*' "
	cQuery+= "  ) ARM_PADRAO, "
	cQuery+= "  ( "
	cQuery+= "  	SELECT B2_QATU "
	cQuery+= "  	FROM "+RetSqlName("SB2")+" B2 "
	cQuery+= "  	WHERE B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery+= "  		AND B2_LOCAL = '99' "
	cQuery+= "  		AND B1_COD = B2_COD "
	cQuery+= "  		AND B2.D_E_L_E_T_ <> '*' "
	cQuery+= "  ) ARM_99, "
	cQuery+= " QTDE_INV = ' ' "
    cQuery+= "FROM "+RetSqlName("SB1")+" B1 "
    cQuery+= "WHERE B1_APROPRI = 'I' "
    cQuery+= "  AND B1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+= "  AND B1.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+= "ORDER BY "
    cQuery+= "  B1_COD"

	If Select("QRYSB1") > 0
		dbSelectARea("QRYSB1")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1"
  
    cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRYSB1")

	oSection1:Init()

	While QRYSB1->(!Eof())
			
		If oReport:Cancel()
			Exit
		ENDIF

        oSection1:CELL("B1_COD"):SetBlock({|| QRYSB1->B1_COD })
        oSection1:CELL("B1_DESC"):SetBlock({|| QRYSB1->B1_DESC })
        oSection1:CELL("B1_UM"):SetBlock({|| QRYSB1->B1_UM })
        oSection1:CELL("B1_TIPO"):SetBlock({|| QRYSB1->B1_TIPO })
        oSection1:CELL("B1_LOCPAD"):SetBlock({|| QRYSB1->B1_LOCPAD })
        oSection1:CELL("B1_LOCFIS"):SetBlock({|| QRYSB1->B1_LOCFIS })
        oSection1:CELL("ARM_PADRAO"):SetBlock({|| QRYSB1->ARM_PADRAO })
        oSection1:CELL("ARM_99"):SetBlock({|| QRYSB1->ARM_99 })
        oSection1:CELL("QTDE_INV"):SetBlock({|| QRYSB1->QTDE_INV })

        oSection1:PrintLine()
		QRYSB1->(dbSkip())
		
	End

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

    U_XPutSx1(cPerg,"01","Produto inicial"  ,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Produto final"	  ,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto final"},{""},{""})
    
Return