#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

Static __cMark := nil

/*
	PERGUNTE ERGCTR02
	MV_PAR01 = Fornecedores? 1 = Marcados; 2=Posicional
	MV_PAR02 = Periodo inicial
	MV_PAR03 = Periodo Final
*/
User Function ERGCTR02(cAliasBrw,nRecno, opc, cMark)
	Local aParamBox := {}
	Local aParam    := {}
	Local oReport   := Nil

	__cMark := cMark

	aAdd(aParamBox, { 1, "Periodo Inicial"         , "  /    ","@R 99/9999","U_GCTM0205(M->MV_PAR01)" ,"",".T.",55,.T.})
	aAdd(aParamBox, { 1, "Periodo Final"           , "  /    ","@R 99/9999","U_GCTM0205(M->MV_PAR02,.T.)" ,"",".T.",55,.T.})
	aAdd(aParamBox, { 2, "Periodo?"                , 1        ,{"1=Fechado","2=Aberto"}    ,60   ,  ,.T.})

	IF  FWAlertYesNo("O relatorio é gerado a partir do cliente posicionado, deseja continuar?", "Aviso!")
		If ParamBox( aParamBox,"Parametros do Relatorio Calculo D.A.",aParam,,,,,,,,.T.,.T.)
			oReport := ReportDef(aParam,nRecno)
			oReport:PrintDialog()
		Endif
	Endif


Return nil

//------------------------------------------------------------------------------
/* /{Protheus.doc} ReportDef

@return oReport, Objeto de Relatório
*/
//------------------------------------------------------------------------------
Static Function ReportDef(aParam,nRecno)
	Local cTitle := "Demonstrativo de Direitos Autorais"
	Local cHelp  := ""
	Local cPerg  := ""
	Local cAliasTmp := GetNextAlias()
	Local bCodeCGC := {|| IIf(Len(Alltrim((cAliasTmp)->A2_CGC)) > 11,Transform((cAliasTmp)->A2_CGC,'@R 99.999.999/9999-99'), Transform((cAliasTmp)->A2_CGC,'@R 999.999.999-99') ) }
	Local dDtIni     := CTOD(Transform("01"+Alltrim(aParam[1]),"@R 99/99/9999"))
	Local dDtFim     := LastDate(CTOD(Transform("01"+Alltrim(aParam[2]),"@R 99/99/9999")))
	Local cAnoMesIni := SubStr(DtoS(dDtIni),1,6)
	Local cAnoMesFim := SubStr(DtoS(dDtFim),1,6)
	Local lMarcados  := .T. //cValToChar(aParam[3]) == "1"
	Local oReport    := nil
	Local oSection1  := nil
	Local oSection2  := nil
	Local oSection3  := nil

	Private lPeriodo   := .T.
	Private nZ02SIT    := iif( lPeriodo, 2, 1)

	If VALTYPE(aParam[3]) == "C"
		lPeriodo := .F.
	Else
		lPeriodo := .T.
	EndIf

	IF !lPeriodo

		oReport := TReport():New('ERGCTR02',cTitle,cPerg,{|oReport|ReportPrint(oReport, cAliasTmp, cAnoMesIni, cAnoMesFim,lMarcados, nRecno,nZ02SIT := 1, lPeriodo:= .F.  )},cHelp,/*lLandscape*/,/*uTotalText*/,/*lTotalInLine*/,/*cPageTText*/,/*lPageTInLine*/,/*lTPageBreak*/,/*nColSpace*/)
		oReport:SetTotalInLine(.F.)

		oSection1 := TRSection():New(oReport, "FORNECEDOR", {cAliasTmp, 'SA2'})
		oSection1:SetPageBreak(.T.)

		TRCell():New(oSection1	, "A2_NOME"  , 'SA2' , "Beneficiário"     ,  /*Picture*/, /*Tamanho*/, /*lPixel*/,        /*{|| code-block de impressao }*/,/*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.T./*lBold*/)
		TRCell():New(oSection1	, "A2_CGC"   , 'SA2' , "CPF/CNPJ"         ,""/*Picture*/, /*Tamanho*/, /*lPixel*/,bCodeCGC/*{|| code-block de impressao }*/,/*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.T./*lBold*/)
		TRCell():New(oSection1	, "E2_SALDO" , 'SE2' , "$ Saldo anterior" ,  /*Picture*/, /*Tamanho*/, /*lPixel*/,        /*{|| code-block de impressao }*/,/*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.T./*lBold*/)
		oSection1:Cell("A2_NOME" ):lHeaderSize:= .F.
		oSection1:Cell("A2_CGC"  ):lHeaderSize:= .F.
		oSection1:Cell("E2_SALDO"):lHeaderSize:= .F.

		oSection2 := TRSection():New(oSection1, "PRODUTOS",  {cAliasTmp, 'Z01', 'B1'})
		oSection2:SetLeftMargin(2)

		TRCell():New(oSection2, "B1_DESC" , 'SB1'    , "Produto"     , /*Picture*/, /*Tamanho*/, /*lPixel*/,/*bBlock*/   , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection2, "B1_COD"  , 'SB1'    , "Cód."        , /*Picture*/, /*Tamanho*/, /*lPixel*/,/*bBlock*/   , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection2, "DTINI."  , cAliasTmp, "Periodo Ini.", /*Picture*/, /*Tamanho*/, /*lPixel*/,{|| dDtIni } , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection2, "DTFIM."  , cAliasTmp, "Periodo Fin.", /*Picture*/, /*Tamanho*/, /*lPixel*/,{|| dDtFim } , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		oSection2:Cell("B1_DESC"):lHeaderSize:= .F.
		oSection2:Cell("B1_COD" ):lHeaderSize:= .F.

		oSection3 := TRSection():New(oSection2, "PRODUTOS", {cAliasTmp, 'Z01', 'Z02'},,,,"Total", .F.)
		oSection3:SetLeftMargin(4)
		TRCell():New(oSection3	, "Z02_MESANO", 'Z02' , "Mês/Ano"    ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_QTDVEN", 'Z02' , "Venda"      ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_QTDESP", 'Z02' , "Venda Esp"  ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_DEVOLU", 'Z02' , "Devolução"  ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_DEDUCA", 'Z02' , "Dedução"    ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_COTA"  , 'Z02' , "Cota Autor" ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_DIVULG", 'Z02' , "Cota Autor" ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_IMPRES", 'Z02' , "Impressão"  ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_QTDTOT", 'Z02' , "Total"      ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_VLRUNI", 'Z02' , "$ Unitário" ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_VLRTOT", 'Z02' , "$ Total"    ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z01_PERDA" , 'Z01' , "% D.A."     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_VLRDA" , 'Z02' , "$ D.A."     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)

		TRFunction():New(oSection3:Cell("Z02_QTDVEN"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_QTDESP"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_DEVOLU"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_DEDUCA"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_COTA")  ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_DIVULG"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_IMPRES"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_QTDTOT"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_VLRTOT"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_VLRDA") ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)

	ELSE

		oReport := TReport():New('ERGCTR02',cTitle,cPerg,{|oReport|ReportPrint(oReport, cAliasTmp, cAnoMesIni, cAnoMesFim,lMarcados, nRecno, nZ02SIT := 2, lPeriodo:= .T.)},cHelp,/*lLandscape*/,/*uTotalText*/,/*lTotalInLine*/,/*cPageTText*/,/*lPageTInLine*/,/*lTPageBreak*/,/*nColSpace*/)
		oReport:SetTotalInLine(.F.)

		oSection1 := TRSection():New(oReport, "FORNECEDOR", {cAliasTmp, 'SA2'})
		oSection1:SetPageBreak(.T.)

		TRCell():New(oSection1	, "A2_NOME"  , 'SA2' , "Beneficiário"     ,  /*Picture*/, /*Tamanho*/, /*lPixel*/,        /*{|| code-block de impressao }*/,/*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.T./*lBold*/)
		TRCell():New(oSection1	, "A2_CGC"   , 'SA2' , "CPF/CNPJ"         ,""/*Picture*/, /*Tamanho*/, /*lPixel*/,bCodeCGC/*{|| code-block de impressao }*/,/*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.T./*lBold*/)
		TRCell():New(oSection1	, "E2_SALDO" , 'SE2' , "$ Saldo anterior" ,  /*Picture*/, /*Tamanho*/, /*lPixel*/,        /*{|| code-block de impressao }*/,/*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.T./*lBold*/)
		oSection1:Cell("A2_NOME" ):lHeaderSize:= .F.
		oSection1:Cell("A2_CGC"  ):lHeaderSize:= .F.
		oSection1:Cell("E2_SALDO"):lHeaderSize:= .F.

		oSection2 := TRSection():New(oSection1, "PRODUTOS",  {cAliasTmp, 'Z01', 'B1'})
		oSection2:SetLeftMargin(2)

		TRCell():New(oSection2, "B1_DESC" , 'SB1'    , "Produto"     , /*Picture*/, /*Tamanho*/, /*lPixel*/,/*bBlock*/   , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection2, "B1_COD"  , 'SB1'    , "Cód."        , /*Picture*/, /*Tamanho*/, /*lPixel*/,/*bBlock*/   , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection2, "DTINI."  , cAliasTmp, "Periodo Ini.", /*Picture*/, /*Tamanho*/, /*lPixel*/,{|| dDtIni } , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection2, "DTFIM."  , cAliasTmp, "Periodo Fin.", /*Picture*/, /*Tamanho*/, /*lPixel*/,{|| dDtFim } , /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		oSection2:Cell("B1_DESC"):lHeaderSize:= .F.
		oSection2:Cell("B1_COD" ):lHeaderSize:= .F.

		oSection3 := TRSection():New(oSection2, "PRODUTOS", {cAliasTmp, 'Z01', 'Z02'},,,,"Total", .F.)
		oSection3:SetLeftMargin(4)
		TRCell():New(oSection3	, "Z02_MESANO", 'Z02' , "Mês/Ano"    ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_QTDVEN", 'Z02' , "Venda"      ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_QTDESP", 'Z02' , "Venda Esp"  ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_DEVOLU", 'Z02' , "Devolução"  ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_DEDUCA", 'Z02' , "Dedução"    ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_COTA"  , 'Z02' , "Cota Autor" ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_DIVULG", 'Z02' , "Cota Autor" ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_IMPRES", 'Z02' , "Impressão"  ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_QTDTOT", 'Z02' , "Total"      ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_VLRUNI", 'Z02' , "$ Unitário" ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_VLRTOT", 'Z02' , "$ Total"    ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z01_PERDA" , 'Z01' , "% D.A."     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_VLRDA" , 'Z02' , "$ D.A."     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)

		TRCell():New(oSection3	, "Z02_NUMTIT" , 'Z02' , "Titulo"     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_PREFIX" , 'Z02' , "Prefixo"     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)
		TRCell():New(oSection3	, "Z02_TPTITU" , 'Z02' , "Tipo"     ,  /*Picture*/ , /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/, /*cAlign*/,.F./*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,.T./*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,.F./*lBold*/)

		TRFunction():New(oSection3:Cell("Z02_QTDVEN"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_QTDESP"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_DEVOLU"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_DEDUCA"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_COTA")  ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_DIVULG"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_IMPRES"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_QTDTOT"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999"   ,,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_VLRTOT"),"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)
		TRFunction():New(oSection3:Cell("Z02_VLRDA") ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)

		//TRFunction():New(oSection3:Cell("Z02_NUMTIT") ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)
		//TRFunction():New(oSection3:Cell("Z02_PREFIX") ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)
		//TRFunction():New(oSection3:Cell("Z02_TPTITU") ,"TOTAL","SUM",/*oBreak*/,"","@E 999,999,999.99",,.T.,.F.,.F.,oSection3)

	ENDIF

Return oReport


Static Function ReportPrint(oReport,cAliasTmp, cAnoMesIni, cAnoMesFim, lMarcados, nRecno, nZ02SIT,lPeriodo)
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oSection1:Section(1)
	Local oSection3 := oSection2:Section(1)

	Local oTable   := u_ERM02TAB()
	Local cA2Alias := OTABLE:OSTRUCT:CALIAS
	Local cTblName := '%'+oTable:GetRealName()+'%'
	Local cWhere   := IIF(lMarcados, "% SA2.A2_COD = '"+Alltrim((cA2Alias)->A2_COD)+"' %", "% SA2.R_E_C_N_O_ = "+cValToChar(nRecno)+" %" )

	oSection1:BeginQuery()

	IF !lPeriodo
		BeginSQL Alias cAliasTmp
		SELECT 
			SA2.A2_FILIAL, 
			SA2.A2_COD, 
			SA2.A2_LOJA, 
			SA2.A2_NOME, 
			SA2.A2_CGC, 
			SB1.B1_COD, 
			SB1.B1_DESC, 
			Z02_MESANO,
			Z02.Z02_QTDVEN,
			Z02.Z02_QTDESP,
			Z02_DEVOLU,
			Z02_DEDUCA,
			Z02_COTA,
			Z02_IMPRES,
			Z02_QTDTOT,
			Z02_VLRUNI,
			Z02_VLRTOT,
			Z01.Z01_PERDA,
			Z02.Z02_VLRDA,
			Z02_NUMTIT,
			Z02_PREFIX, 
			Z02_TPTITU,
			(
				Select Sum(SE2.E2_SALDO) as E2_SALDO
				From %Table:SE2% SE2
				where
					SE2.E2_FILIAL IN (
						SELECT Z01_FILORI
						FROM %Table:Z01%
						where 
							Z01_FILIAL = SA2.A2_FILIAL
							AND Z01_FORNEC = SA2.A2_COD
							AND Z01_LOJA = SA2.A2_LOJA
							AND %Exp:dDataBase% BETWEEN Z01_DTINI AND Z01_DTFIN
							AND %NotDel% 
						)
					AND SE2.E2_FORNECE = SA2.A2_COD
					AND SE2.E2_LOJA =  SA2.A2_LOJA
					AND SE2.E2_TIPO = "PA "
					AND SE2.%NotDel%
			) AS E2_SALDO
		FROM %Exp:cTblName% SA2
			INNER JOIN %Table:Z01% Z01 ON
				Z01.Z01_FILIAL = SA2.A2_FILIAL
				AND Z01.Z01_FORNEC = SA2.A2_COD
				AND Z01.Z01_LOJA = SA2.A2_LOJA
				AND Z01.%NotDel%
			INNER JOIN %Table:SB1% SB1 ON
				SB1.B1_FILIAL = Z01.Z01_FILIAL
				AND SB1.B1_COD = Z01.Z01_PRODUT
				AND SB1.%NotDel%
			Inner Join %Table:Z02% Z02 on
				Z02.Z02_FILIAL = SA2.A2_FILIAL
				AND Z02.Z02_FORNEC = SA2.A2_COD
				AND Z02.Z02_LOJA = SA2.A2_LOJA
				AND Z02.Z02_PRODUT = Z01.Z01_PRODUT
				
				AND Z02.Z02_SITUAC = %Exp:nZ02SIT%
				AND Z02.Z02_ANOMES BETWEEN %Exp:cAnoMesIni% AND %Exp:cAnoMesFim%
				AND Z02.%NotDel% 
		WHERE 
			%Exp:cWhere%
		Order By
			SA2.A2_FILIAL, SA2.A2_COD, SA2.A2_LOJA, SB1.B1_DESC, Z02.Z02_ANOMES, Z02.Z02_NUMTIT, Z02.Z02_PREFIX, Z02.Z02_TPTITU
		EndSQL

	ELSE

		BeginSQL Alias cAliasTmp
		SELECT 
			SA2.A2_FILIAL, 
			SA2.A2_COD, 
			SA2.A2_LOJA, 
			SA2.A2_NOME, 
			SA2.A2_CGC, 
			SB1.B1_COD, 
			SB1.B1_DESC, 
			Z02_MESANO,
			Z02.Z02_QTDVEN,
			Z02.Z02_QTDESP,
			Z02_DEVOLU,
			Z02_DEDUCA,
			Z02_COTA,
			Z02_IMPRES,
			Z02_QTDTOT,
			Z02_VLRUNI,
			Z02_VLRTOT,
			Z01.Z01_PERDA,
			Z02.Z02_VLRDA,
			Z02_NUMTIT,
			Z02_PREFIX, 
			Z02_TPTITU,
			(
				Select Sum(SE2.E2_SALDO) as E2_SALDO
				From %Table:SE2% SE2
				where
					SE2.E2_FILIAL IN (
						SELECT Z01_FILORI
						FROM %Table:Z01%
						where 
							Z01_FILIAL = SA2.A2_FILIAL
							AND Z01_FORNEC = SA2.A2_COD
							AND Z01_LOJA = SA2.A2_LOJA
							AND %Exp:dDataBase% BETWEEN Z01_DTINI AND Z01_DTFIN
							AND %NotDel% 
						)
					AND SE2.E2_FORNECE = SA2.A2_COD
					AND SE2.E2_LOJA =  SA2.A2_LOJA
					AND SE2.E2_TIPO = "PA "
					AND SE2.E2_SALDO > 0
					AND SE2.%NotDel%
			) AS E2_SALDO
		FROM %Exp:cTblName% SA2
			INNER JOIN %Table:Z01% Z01 ON
				Z01.Z01_FILIAL = SA2.A2_FILIAL
				AND Z01.Z01_FORNEC = SA2.A2_COD
				AND Z01.Z01_LOJA = SA2.A2_LOJA
				AND Z01.%NotDel%
			INNER JOIN %Table:SB1% SB1 ON
				SB1.B1_FILIAL = Z01.Z01_FILIAL
				AND SB1.B1_COD = Z01.Z01_PRODUT
				AND SB1.%NotDel%
			Inner Join %Table:Z02% Z02 on
				Z02.Z02_FILIAL = SA2.A2_FILIAL
				AND Z02.Z02_FORNEC = SA2.A2_COD
				AND Z02.Z02_LOJA = SA2.A2_LOJA
				AND Z02.Z02_PRODUT = Z01.Z01_PRODUT
				AND Z02.Z02_VLRDA <> 0
				AND Z02.Z02_SITUAC = %Exp:nZ02SIT%
				AND Z02.Z02_ANOMES BETWEEN %Exp:cAnoMesIni% AND %Exp:cAnoMesFim%
				AND Z02.%NotDel% 
		WHERE 
			%Exp:cWhere%
		Order By
			SA2.A2_FILIAL, SA2.A2_COD, SA2.A2_LOJA, SB1.B1_DESC, Z02.Z02_ANOMES, Z02.Z02_NUMTIT, Z02.Z02_PREFIX, Z02.Z02_TPTITU
		EndSQL

	ENDIF

	oSection1:EndQuery()

	oSection2:SetParentQuery(.T.)
	oSection2:SetParentFilter({|cParam| (cAliasTmp)->A2_FILIAL+(cAliasTmp)->A2_COD+(cAliasTmp)->A2_LOJA == cParam},{|| (cAliasTmp)->A2_FILIAL+(cAliasTmp)->A2_COD+(cAliasTmp)->A2_LOJA})

	oSection3:SetParentQuery(.T.)
	oSection3:SetParentFilter({|cParam| (cAliasTmp)->A2_FILIAL+(cAliasTmp)->A2_COD+(cAliasTmp)->A2_LOJA+(cAliasTmp)->B1_COD == cParam},{|| (cAliasTmp)->A2_FILIAL+(cAliasTmp)->A2_COD+(cAliasTmp)->A2_LOJA+(cAliasTmp)->B1_COD})

	oSection1:nDevice  :=  6
	oSection1:lPreview := .T.
	oSection1:lViewPDF := .T.

	oSection1:Print()

Return

