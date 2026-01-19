#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED474    บAutor  ณWillian Wamser Rosa    บ Data ณ  04/07/22 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de aplica็ใo continua.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED474()
	**********************
	Local oReport
	Local cPerg	:= 'VED474'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED474',"Aplica็ใo continua",,{|oReport| PrintReport(oReport)},"Aplica็ใo continua")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Aplica็ใo continua",{"QRYVED474"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"PRODUTO"		    ,"QRYVED474","Produto"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESC_PROD"	        ,"QRYVED474","Desc. Produto" ,/*"@E 999,999.99"*/,70,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"APLICACAO"	        ,"QRYVED474","Aplica็๕es"	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    
    cQuery+=" SELECT Z35.Z35_PRODUT PRODUTO, "
    cQuery+="   ISNULL( "
    cQuery+=" 		CAST( "
    cQuery+=" 			CAST(SB5.B5_DSCSITE AS VARBINARY(8000)) AS VARCHAR(8000) "
    cQuery+=" 		), "
    cQuery+=" 		'' "
	cQuery+="   ) DESC_PROD "
	
    cQuery+=" FROM "+RetSqlName("Z35")+" Z35 "

    cQuery+=" 	INNER JOIN "+RetSqlName("Z03")+" Z03 ON Z03.Z03_CODIGO = Z35.Z35_MODELO "
    cQuery+=" 	    AND Z03.Z03_CC = Z35.Z35_CC "
    cQuery+=" 	    AND Z03.Z03_FABRIC = Z35.Z35_FABRIC "
    cQuery+=" 	    AND Z03.Z03_SEGMEN = Z35.Z35_SEGMEN "
    cQuery+=" 	    AND Z03.Z03_FILIAL = '"+xFilial("Z03")+"' "
    cQuery+=" 	    AND Z03.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z01")+" Z01 ON Z01.Z01_CODIGO = Z03.Z03_FABRIC "
    cQuery+=" 	    AND Z01.Z01_FILIAL = '"+xFilial("Z01")+"' "
    cQuery+=" 	    AND Z01.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z02")+" Z02 ON Z02.Z02_CODIGO = Z03.Z03_CC "
    cQuery+=" 	    AND Z02.Z02_FILIAL = '"+xFilial("Z02")+"' "
    cQuery+=" 	    AND Z02.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("Z32")+" Z32 ON Z32.Z32_CODIGO = Z03.Z03_SEGMEN "
    cQuery+=" 	    AND Z32.Z32_FILIAL = '"+xFilial("Z32")+"' "
    cQuery+=" 	    AND Z32.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("Z34")+" Z34 ON Z34.Z34_CODIGO = Z35.Z35_SUCASI "
    cQuery+=" 	    AND Z34.Z34_FILIAL = '"+xFilial("Z34")+"' "
    cQuery+=" 	    AND Z34.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = Z35.Z35_PRODUT "
    cQuery+=" 	    AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	    AND B1_TIPO IN ('PA', 'ME') "
    cQuery+=" 	    AND B1_MSBLQL <> '1' "
    cQuery+=" 	    AND SB1.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("SZV")+" SZV ON SZV.ZV_GRUPO = SB1.B1_GRVENDA "
    cQuery+=" 	    AND SZV.ZV_FILIAL = '"+xFilial("SZV")+"' "
    cQuery+=" 	    AND SZV.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("SX5")+" SX5 ON SX5.X5_CHAVE = SZV.ZV_FAMILIA "
    cQuery+="   	AND SX5.D_E_L_E_T_ <> '*' "
    cQuery+=" 	    AND SX5.X5_TABELA = 'ZV' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("SB5")+" SB5 ON SB5.B5_COD = SB1.B1_COD "
    cQuery+=" 	    AND SB5.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+=" 	    AND SB5.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("Z33")+" Z33 ON Z33.Z33_PRODUT = SB1.B1_COD "
    cQuery+=" 	    AND Z33.Z33_MODELO = Z03.Z03_CODIGO "
    cQuery+=" 	    AND Z33.Z33_FILIAL = '"+xFilial("Z33")+"' "
    cQuery+=" 	    AND Z33.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("Z36")+" Z36 ON B5_SEGPROD = Z36_CODIGO " 
    cQuery+=" 	    AND Z36_FILIAL = '"+xFilial("Z36")+"' "
    cQuery+=" 	    AND Z36.D_E_L_E_T_ <>'*' "

    cQuery+=" WHERE Z35.D_E_L_E_T_ <> '*' "
    cQuery+=" 	    AND Z35.Z35_FILIAL = '"+xFilial("Z35")+"' "
    cQuery+=" 	    AND	Z35.Z35_PRODUT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+=" GROUP BY "
    cQuery+=" 	    Z35.Z35_PRODUT,SB5.B5_DSCSITE "
    cQuery+=" ORDER BY "
    cQuery+=" 	    Z35_PRODUT "

	If Select("QRYVED474") > 0
		dbSelectARea("QRYVED474")
		dbCloseArea()
	Endif

	TCQUERY cQuery NEW ALIAS "QRYVED474"

    oSection1:CELL("PRODUTO"):SetBlock({|| AllTrim(QRYVED474->PRODUTO) })
    oSection1:CELL("DESC_PROD"):SetBlock({|| QRYVED474->DESC_PROD})
    oSection1:CELL("APLICACAO"):SetBlock({|| retAplicac(AllTrim(QRYVED474->PRODUTO))})
    
	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRYVED474")

	oSection1:Init()

	While QRYVED474->(!Eof())
		//coloca os registros na tela

		If oReport:Cancel()
			Exit
		ENDIF
		oSection1:PrintLine()

		QRYVED474->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Produto Inicial"	 	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Final"  		,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

Return

/*/{Protheus.doc} retAplicac
    (Fun็ใo que retorna as aplica็๕es do produto repassado por parโmetro da tabela Z35)
    @type  Static Function
    @author Willian Wamser
    @since 04/07/2022
    @version 1.0.0
    @param cProduto
    @return cRetorno, String, retorna as aplica็๕es em uma String
/*/
Static Function retAplicac(cProduto)
    
    Local cQuery:=""
    Local cRetorno:=""
    Local cMarca:=""

    cQuery+=" SELECT 
	cQuery+="   Z35.Z35_FABRIC FABRICANTE, "
	cQuery+="   Z01.Z01_DESCRI DESC_FABRICANTE, "
	cQuery+="   Z35.Z35_MODELO MODELO, "
	cQuery+="   Z03.Z03_DESCRI DESC_MODELO, "
	cQuery+="   Z35.Z35_ANOINI ANO_INICIO, "
	cQuery+="   Z35.Z35_ANOFIM ANO_FIM "
	
    cQuery+=" FROM "+RetSqlName("Z35")+" Z35 "

    cQuery+=" 	INNER JOIN "+RetSqlName("Z03")+" Z03 ON Z03.Z03_CODIGO = Z35.Z35_MODELO "
    cQuery+=" 	    AND Z03.Z03_CC = Z35.Z35_CC "
    cQuery+=" 	    AND Z03.Z03_FABRIC = Z35.Z35_FABRIC "
    cQuery+=" 	    AND Z03.Z03_SEGMEN = Z35.Z35_SEGMEN "
    cQuery+=" 	    AND Z03.Z03_FILIAL = '"+xFilial("Z03")+"' "
    cQuery+=" 	    AND Z03.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z01")+" Z01 ON Z01.Z01_CODIGO = Z03.Z03_FABRIC "
    cQuery+=" 	    AND Z01.Z01_FILIAL = '"+xFilial("Z01")+"' "
    cQuery+=" 	    AND Z01.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z02")+" Z02 ON Z02.Z02_CODIGO = Z03.Z03_CC "
    cQuery+=" 	    AND Z02.Z02_FILIAL = '"+xFilial("Z02")+"' "
    cQuery+=" 	    AND Z02.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("Z32")+" Z32 ON Z32.Z32_CODIGO = Z03.Z03_SEGMEN "
    cQuery+=" 	    AND Z32.Z32_FILIAL = '"+xFilial("Z32")+"' "
    cQuery+=" 	    AND Z32.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("Z34")+" Z34 ON Z34.Z34_CODIGO = Z35.Z35_SUCASI "
    cQuery+=" 	    AND Z34.Z34_FILIAL = '"+xFilial("Z34")+"' "
    cQuery+=" 	    AND Z34.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = Z35.Z35_PRODUT "
    cQuery+=" 	    AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	    AND B1_TIPO IN ('PA', 'ME') "
    cQuery+=" 	    AND B1_MSBLQL <> '1' "
    cQuery+=" 	    AND SB1.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("SZV")+" SZV ON SZV.ZV_GRUPO = SB1.B1_GRVENDA "
    cQuery+=" 	    AND SZV.ZV_FILIAL = '"+xFilial("SZV")+"' "
    cQuery+=" 	    AND SZV.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("SX5")+" SX5 ON SX5.X5_CHAVE = SZV.ZV_FAMILIA "
    cQuery+="   	AND SX5.D_E_L_E_T_ <> '*' "
    cQuery+=" 	    AND SX5.X5_TABELA = 'ZV' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("SB5")+" SB5 ON SB5.B5_COD = SB1.B1_COD "
    cQuery+=" 	    AND SB5.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+=" 	    AND SB5.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("Z33")+" Z33 ON Z33.Z33_PRODUT = SB1.B1_COD "
    cQuery+=" 	    AND Z33.Z33_MODELO = Z03.Z03_CODIGO "
    cQuery+=" 	    AND Z33.Z33_FILIAL = '"+xFilial("Z33")+"' "
    cQuery+=" 	    AND Z33.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("Z36")+" Z36 ON B5_SEGPROD = Z36_CODIGO " 
    cQuery+=" 	    AND Z36_FILIAL = '"+xFilial("Z36")+"' "
    cQuery+=" 	    AND Z36.D_E_L_E_T_ <>'*' "

    cQuery+=" WHERE Z35.D_E_L_E_T_ <> '*' "
    cQuery+=" 	    AND Z35.Z35_FILIAL = '"+xFilial("Z35")+"' "
    cQuery+=" 	    AND	Z35.Z35_PRODUT = '"+cProduto+"' "
    cQuery+=" ORDER BY "
	cQuery+="   FABRICANTE, "
	cQuery+="   Z03_DESCRI, "
	cQuery+="   Z35_ANOINI "

    If Select("QRYAPLICAC") > 0
		dbSelectARea("QRYAPLICAC")
		dbCloseArea()
	Endif

	
	TCQUERY cQuery NEW ALIAS "QRYAPLICAC"

    While QRYAPLICAC->(!Eof())
	
		If(cMarca!=AllTrim(QRYAPLICAC->FABRICANTE))
            cRetorno+=" / "+AllTrim(QRYAPLICAC->DESC_FABRICANTE)+": "+AllTrim(QRYAPLICAC->DESC_MODELO)+" "+Iif(AllTrim(QRYAPLICAC->ANO_INICIO)<>"TODOS","("+AllTrim(QRYAPLICAC->ANO_INICIO)+"-"+AllTrim(QRYAPLICAC->ANO_FIM)+")","(TODOS)")
            cMarca:=AllTrim(QRYAPLICAC->FABRICANTE)
        Else
            cRetorno+=" / "+AllTrim(QRYAPLICAC->DESC_MODELO)+" "+Iif(AllTrim(QRYAPLICAC->ANO_INICIO)<>"TODOS","("+AllTrim(QRYAPLICAC->ANO_INICIO)+"-"+AllTrim(QRYAPLICAC->ANO_FIM)+")","(TODOS)")
        EndIf
    	
    	QRYAPLICAC->(dbSkip())

	EndDo

    If(Len(cRetorno)>0)
        cRetorno:=substr(cRetorno,4,Len(cRetorno)-3)
    EndIf

Return cRetorno
