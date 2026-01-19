#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED434    บAutor  ณWillian Wamser Rosa    บ Data ณ  31/08/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de nใo conformidade.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED434()
	**********************
	Local oReport
	Local cPerg	:= 'VED434'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED434',"Hist๓rico Fun็ใo",,{|oReport| PrintReport(oReport)},"Hist๓rico Fun็ใo")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Hist๓rico Fun็ใo",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"CC"	            ,"QRY","C. Custo"         ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"CC_DESC"	    ,"QRY","CC. Descri็ใo"    ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MATRICULA"	    ,"QRY","Matrํcula"        ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"NOME"	        ,"QRY","Nome"             ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DT_ADMISSAO"	,"QRY","Dt Admissใo"      ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"COD_FUNC"	    ,"QRY","Fun็ใo"           ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_FUNCAO"	,"QRY","Desc. Fun็ใo"     ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DT_ALTERACAO"	,"QRY","Dt. Altera็ใo"    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	   	
	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT * "
    cQuery+=" FROM ( "
    cQuery+="         SELECT RA_CC CC, "
    cQuery+="         CTT.CTT_DESC01 CC_DESC, "
    cQuery+="             RA_MAT MATRICULA, "
    cQuery+="             RA_NOME NOME, "
    cQuery+="             RA_ADMISSA DT_ADMISSAO, "
    cQuery+="             R7_FUNCAO COD_FUNC, "
    cQuery+="             RJ_DESC DESC_FUNCAO, "
    cQuery+="             ( "
    cQuery+="                 SELECT TOP 1 R7_DATA "
    cQuery+="                 FROM SR7010 R72 "
    cQuery+="                 WHERE R72.R7_MAT = RA_MAT "
    cQuery+="                     AND R7.R7_FUNCAO = R72.R7_FUNCAO "
    cQuery+="                     AND R72.D_E_L_E_T_ = '' "
    cQuery+="                 ORDER BY R72.R7_DATA "
    cQuery+="             ) DT_ALTERACAO "
    cQuery+="         FROM "+RetSqlName("SR7")+" R7 "
    cQuery+="             INNER JOIN "+RetSqlName("SRJ")+" SR ON RJ_FUNCAO = R7_FUNCAO "
    cQuery+="             INNER JOIN "+RetSqlName("SRA")+" RA ON RA_MAT = R7_MAT "
    cQuery+="             INNER JOIN CTT010 CTT ON CTT.CTT_CUSTO=RA.RA_CC AND CTT.D_E_L_E_T_<>'*' AND CTT.CTT_FILIAL='"+xFilial("CTT")+"' "
    cQuery+="         WHERE R7.D_E_L_E_T_ <> '*' "
    cQuery+="             AND R7_FILIAL = '"+xFilial("SR7")+"' "
    cQuery+="             AND RA_DEMISSA = '' "
    cQuery+="             AND RA_FILIAL = '"+xFilial("SRA")+"' "
    cQuery+="             AND RA.D_E_L_E_T_ <> '*' "
    cQuery+="             AND SR.D_E_L_E_T_ <> '*' "
    cQuery+="             AND RJ_FILIAL = '"+xFilial("SRJ")+"' "
    cQuery+="             AND RA_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+="             AND RA_CC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="             AND R7_DATA BETWEEN '"+DTOS(mv_par05)+"' AND '"+DTOS(mv_par06)+"' "
    cQuery+="         GROUP BY RA_CC, "
    cQuery+="             RA_MAT, "
    cQuery+="             RA_NOME, "
    cQuery+="             RA_ADMISSA, "
    cQuery+="             R7_FUNCAO, "
    cQuery+="             RJ_DESC, "
    cQuery+="             CTT.CTT_DESC01 "
    cQuery+="     ) AS TAB "
    cQuery+=" ORDER BY MATRICULA, "
    cQuery+="     DT_ALTERACAO "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
   
	oSection1:CELL("CC"):SetBlock({||QRY->CC})
	oSection1:CELL("CC_DESC"):SetBlock({||QRY->CC_DESC})
    oSection1:CELL("MATRICULA"):SetBlock({||QRY->MATRICULA})
	oSection1:CELL("NOME"):SetBlock({||QRY->NOME})
	oSection1:CELL("DT_ADMISSAO"):SetBlock({|| DTOC(STOD(QRY->DT_ADMISSAO))})
    oSection1:CELL("COD_FUNC"):SetBlock({|| QRY->COD_FUNC})
	oSection1:CELL("DESC_FUNCAO"):SetBlock({|| QRY->DESC_FUNCAO})
    oSection1:CELL("DT_ALTERACAO"):SetBlock({|| DTOC(STOD(QRY->DT_ALTERACAO))})
       	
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
       
    U_XPutSx1(cPerg,"01","Matrํcula Inicial","","","mv_ch1","C",6,0,1,"G","","SRA","","","mv_par01","","","","","","","","","","","","","","","","",{"Matrํcula Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Matrํcula Final"  ,"","","mv_ch2","C",6,0,1,"G","","SRA","","","mv_par02","","","","","","","","","","","","","","","","",{"Matrํcula Final"},{""},{""})
    
    U_XPutSx1(cPerg,"03","C. Custo Inicial"	,"","","mv_ch3","C",9,0,1,"G","","CTT","","","mv_par03","","","","","","","","","","","","","","","","",{"CC Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","C. Custo Final"  	,"","","mv_ch4","C",9,0,1,"G","","CTT","","","mv_par04","","","","","","","","","","","","","","","","",{"CC Final"},{""},{""})

    U_XPutSx1(cPerg,"05","Data Inicial"	    ,"","","mv_ch5","D",8,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Data Final"  	    ,"","","mv_ch6","D",8,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})

Return
