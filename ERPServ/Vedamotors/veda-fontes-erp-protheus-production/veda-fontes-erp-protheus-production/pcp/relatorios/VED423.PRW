#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED423    บAutor  ณWillian Wamser Rosa    บ Data ณ  05/07/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de visualiza็ใo das observa็๕es da qualidade.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED423()
	**********************
	Local oReport
	Local cPerg	:= 'VED423'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED423',"Observa็๕es da Qualidade",,{|oReport| PrintReport(oReport)},"Observa็๕es da Qualidade")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Observa็๕es da Qualidade",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"H6_OP"	            ,"QRY","OP"               ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_PRODUTO"	        ,"QRY","Produto"          ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	        ,"QRY","Desc. Produto"    ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_RECURSO"	        ,"QRY","Recurso"          ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"H1_DESCRI"	        ,"QRY","Desc. Recurso"    ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_DATAINI"	        ,"QRY","Dt. Inicial"      ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_HORAINI"	        ,"QRY","Hr. Inicial"      ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_DATAFIN"	        ,"QRY","Dt. Final"        ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_HORAFIN"	        ,"QRY","Hr. Final"        ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_TEMPO"	        ,"QRY","Tempo Total"      ,/*"@E 999,999.99"*/,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_QTDPROD"	        ,"QRY","Qtde. Produzida"  ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_QTDPERD"	        ,"QRY","Qtde. Perdida"    ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_OPERADO"	        ,"QRY","Operador"         ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_NOME"	        ,"QRY","Nome Operador"    ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_CDRF"	        ,"QRY","Refugo"           ,/*"@E 999,999.99"*/,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CYO_DSRF"	        ,"QRY","Desc. Refugo"     ,/*"@E 999,999.99"*/,35,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"H6_OBSQUAL"	        ,"QRY","Obs. Qualidade"   ,/*"@E 999,999.99"*/,70,.F.,/*{|| code-block de impressao }*/)

	//Totalizadores
	TRFunction():New(oSection1:Cell("H6_QTDPROD"),"H6_QTDPROD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("H6_QTDPERD"),"H6_QTDPERD","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	SH6.H6_OP, "
	cQuery+=" 	SH6.H6_PRODUTO, "
    cQuery+=" 	SB1.B1_DESC, "
	cQuery+=" 	SH6.H6_RECURSO, "
    cQuery+="   SH1.H1_DESCRI, "
	cQuery+=" 	SH6.H6_DATAINI, "
	cQuery+=" 	SH6.H6_HORAINI, "
	cQuery+=" 	SH6.H6_DATAFIN, "
	cQuery+=" 	SH6.H6_HORAFIN, "
	cQuery+=" 	SH6.H6_TEMPO, "
	cQuery+=" 	SH6.H6_QTDPROD, "
	cQuery+=" 	SH6.H6_QTDPERD, "
	cQuery+=" 	SH6.H6_OPERADO, "
    cQuery+=" 	SRA.RA_NOME, "
	cQuery+=" 	SH6.H6_CDRF, "
    cQuery+=" 	CYO.CYO_DSRF, "
	cQuery+=" 	ISNULL(CAST(CAST(H6_OBSQUAL AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS H6_OBSQUAL "
	cQuery+=" FROM SH6010 SH6 "
    
    cQuery+="   INNER JOIN SB1010 SB1 ON "
    cQuery+="       SB1.B1_COD=SH6.H6_PRODUTO AND SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_ <> '*' "
    
    cQuery+="   LEFT JOIN CYO010 CYO ON  "
    cQuery+="       CYO.CYO_CDRF=SH6.H6_CDRF AND CYO.CYO_FILIAL='"+xFilial("CYO")+"' AND CYO.D_E_L_E_T_ <> '*' "
    
    cQuery+="   INNER JOIN SRA010 SRA ON "
    cQuery+="       SRA.RA_MAT=SH6.H6_OPERADO AND SRA.RA_FILIAL='"+xFilial("SRA")+"' AND SRA.D_E_L_E_T_ <> '*' "
    
    cQuery+="   INNER JOIN SH1010 SH1 ON "
    cQuery+="       SH1.H1_CODIGO=SH6.H6_RECURSO AND SH1.H1_FILIAL='"+xFilial("SH1")+"' AND SH1.D_E_L_E_T_ <> '*' "

	cQuery+=" WHERE SH6.D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND SH6.H6_FILIAL = '"+xFilial("SH6")+"' "
	cQuery+=" 	AND SH6.H6_QTDPERD > 0 "
	cQuery+=" 	AND SH6.H6_DATAINI BETWEEN '"+DtoS(mv_par01)+"' AND '"+DtoS(mv_par02)+"' "
	cQuery+=" 	AND SH6.H6_DATAFIN BETWEEN '"+DtoS(mv_par03)+"' AND '"+DtoS(mv_par04)+"' "
	cQuery+=" 	AND SH6.H6_OP BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+=" 	AND SH6.H6_RECURSO BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
    cQuery+=" ORDER BY "
    cQuery+="   SH6.H6_DATAINI,SH6.R_E_C_N_O_ "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	oSection1:CELL("H6_OP"):SetBlock({||QRY->H6_OP})
	oSection1:CELL("H6_PRODUTO"):SetBlock({||QRY->H6_PRODUTO})
    oSection1:CELL("B1_DESC"):SetBlock({||QRY->B1_DESC})
	oSection1:CELL("H6_RECURSO"):SetBlock({||QRY->H6_RECURSO})
    oSection1:CELL("H1_DESCRI"):SetBlock({||QRY->H1_DESCRI})
	oSection1:CELL("H6_DATAINI"):SetBlock({|| DTOC(STOD(QRY->H6_DATAINI))})
	oSection1:CELL("H6_HORAINI"):SetBlock({|| QRY->H6_HORAINI})
	oSection1:CELL("H6_DATAFIN"):SetBlock({|| DTOC(STOD(QRY->H6_DATAFIN))})
	oSection1:CELL("H6_HORAFIN"):SetBlock({|| QRY->H6_HORAFIN})
	oSection1:CELL("H6_TEMPO"):SetBlock({|| QRY->H6_TEMPO})
	oSection1:CELL("H6_QTDPROD"):SetBlock({|| QRY->H6_QTDPROD})
	oSection1:CELL("H6_QTDPERD"):SetBlock({|| QRY->H6_QTDPERD})
	oSection1:CELL("H6_OPERADO"):SetBlock({|| QRY->H6_OPERADO})
    oSection1:CELL("RA_NOME"):SetBlock({||QRY->RA_NOME})
	oSection1:CELL("H6_CDRF"):SetBlock({|| QRY->H6_CDRF})
    oSection1:CELL("CYO_DSRF"):SetBlock({||QRY->CYO_DSRF})
	oSection1:CELL("H6_OBSQUAL"):SetBlock({|| QRY->H6_OBSQUAL})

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

	U_XPutSx1(cPerg,"01","Dt. Inicial inicio"	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Inicial inicio"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Inicial fim"  		,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Inicial fim"},{""},{""})

	U_XPutSx1(cPerg,"03","Dt. Final inicio"	 	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Dt. Final inicio"},{""},{""})
	U_XPutSx1(cPerg,"04","Dt. Final fim"  		,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Dt. Final fim"},{""},{""})

	U_XPutSx1(cPerg,"05","OP Inicial"	    ,"","","mv_ch5","C",11,0,1,"G","","SC2","","","mv_par05","","","","","","","","","","","","","","","","",{"OP Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","OP Final"  	    ,"","","mv_ch6","C",11,0,1,"G","","SC2","","","mv_par06","","","","","","","","","","","","","","","","",{"OP Final"},{""},{""})
    
    U_XPutSx1(cPerg,"07","Recurso Inicial"	    ,"","","mv_ch7","C",6,0,1,"G","","SH1","","","mv_par07","","","","","","","","","","","","","","","","",{"Recurso Inicial"},{""},{""})
	U_XPutSx1(cPerg,"08","Recurso Final"  	    ,"","","mv_ch8","C",6,0,1,"G","","SH1","","","mv_par08","","","","","","","","","","","","","","","","",{"Recurso Final"},{""},{""})

Return
