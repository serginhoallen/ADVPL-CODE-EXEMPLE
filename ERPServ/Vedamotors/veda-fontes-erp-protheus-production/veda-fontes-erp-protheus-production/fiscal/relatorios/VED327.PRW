#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED327    บAutor  ณWillian Wamser Rosa    บ Data ณ  23/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED327()
**********************
    Local oReport
    Local cPerg	:= 'VED327'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= U_VED327PR()
		oReport:PrintDialog()
	Endif

Return

User Function VED327PR()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED327',"Relat๓rio de ficha de conte๚do de importa็ใo",,{|oReport| PrintReport(oReport)},"Relat๓rio de ficha de conte๚do de importa็ใo")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relat๓rio de ficha de conte๚do de importa็ใo",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabe็alho

 	TRCell():New(oSection1,"CFD_PERCAL"	    ,,"Per. Cแlculo"   	            ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_PERVEN"	    ,,"Per. Venda"	                ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_COD"		,,"C๓d. Produto"	   	        ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_VPARIM"		,,"Vlr. Parc. Import."	   	    ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_VSAIIE"	    ,,"Vlr. Saํda Interestadual."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_CONIMP"		,,"Conte๚do Import."	   	    ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_FCICOD"		,,"C๓d. FCI"	   	            ,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_ORIGEM"		,,"C๓d. Origem"	   	            ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_FILOP"	    ,,"Filial OP"   	            ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CFD_OP"		    ,,"Ordem Produ็ใo"	            ,,20,.F.,/*{|| code-block de impressao }*/)
   
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
    
    //consulta SQL

    cQuery += " SELECT "
    cQuery += "     CFD_PERCAL, "
    cQuery += "     CFD_PERVEN, "
    cQuery += "     LTRIM(RTRIM(CFD_COD)) CFD_COD, "
    cQuery += "     CFD_VPARIM, "
    cQuery += "     CFD_VSAIIE, "
    cQuery += "     CFD_CONIMP, "
    cQuery += "     CFD_FCICOD, "
    cQuery += "     CFD_ORIGEM, "
    cQuery += "     CFD_FILOP, "
    cQuery += "     CFD_OP "
    cQuery += " FROM " 
	cQuery += "     "+RetSqlName("CFD")+" "
    cQuery += " WHERE "
	cQuery += "     CFD_PERCAL = '"+mv_par01+"' "
	/*cQuery += "     AND "
	cQuery += "     CFD_GERROT = 'S' "*/
	cQuery += "     AND "
	cQuery += "     D_E_L_E_T_<>'*' "
    cQuery += "     AND "
    cQuery += "     CFD_FILIAL = '"+xFilial("CFD")+"' "
    cQuery += " ORDER BY"
    cQuery += "     CFD_COD "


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
		ENDIF

        oSection1:CELL("CFD_PERCAL"):SetBlock({|| QRY->CFD_PERCAL })
        oSection1:CELL("CFD_PERVEN"):SetBlock({|| QRY->CFD_PERVEN })
        oSection1:CELL("CFD_COD"):SetBlock({|| QRY->CFD_COD })
        oSection1:CELL("CFD_VPARIM"):SetBlock({|| QRY->CFD_VPARIM})
        oSection1:CELL("CFD_VSAIIE"):SetBlock({|| QRY->CFD_VSAIIE })
        oSection1:CELL("CFD_CONIMP"):SetBlock({|| QRY->CFD_CONIMP })
        oSection1:CELL("CFD_FCICOD"):SetBlock({|| QRY->CFD_FCICOD })
        oSection1:CELL("CFD_ORIGEM" ):SetBlock({|| QRY->CFD_ORIGEM })
        oSection1:CELL("CFD_FILOP"):SetBlock({|| QRY->CFD_FILOP })
        oSection1:CELL("CFD_OP"):SetBlock({|| QRY->CFD_OP })
       

        oSection1:PrintLine()
    	QRY->(dbSkip())
		
	End
    oSection1:Finish()
    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","Perํodo de Cแlculo"	            ,"","","mv_ch1","C",06,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o periodo do cแlculo, exemplo: 022020"},{""},{""})
    
Return