#include "totvs.ch"
#Include "protheus.ch"
#Include "topconn.ch"


#DEFINE ANOBASE			1
#DEFINE MESBASE			2
#DEFINE EMISSAO 		3                   
#DEFINE GESTOR 			4
#DEFINE REPRESE			5
#DEFINE CODORC			6                 
#DEFINE CODPED			7
#DEFINE CLIENTE 		8
#DEFINE CLASSIF			9
#DEFINE REGIONAL		10
#DEFINE MUNICIP			11
#DEFINE REGIAO			12
#DEFINE MICROREG		13
#DEFINE MESORREG		14
#DEFINE ESTADO 			15
#DEFINE VALOR 			16
#DEFINE VALIPI 			17 
#DEFINE TOTPED 			18 
#DEFINE QUANITE			19
#DEFINE QUANPROD		20
#DEFINE TICKEMED		21
#DEFINE PERCOREP		22
#DEFINE VALCOREP		23
#DEFINE PERCOGES		24
#DEFINE VALCOGES		25
#DEFINE PRODUTO			26
#DEFINE FATURAMENTO		27
#DEFINE CONDPAG			28

/*/{Protheus.doc} FB604FAT
Relatório de Comercial de Pedidos de Venda
@author Bruno Silva
@since 31/03/2017
@version 1.0
@return Nil, Nulo
/*/
User Function FB604FAT()
	Private cPerg := PADR("FB604FAT", Len(SX1->X1_GRUPO), " ")	
	
	
	Private _aItens := {}
	Private _aCab   := aClone(CabPlan())
	
	 
	ValidPerg()
	If Pergunte(cPerg,.T.)
		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf	
	
	
Return

/*/{Protheus.doc} ReportDef
Metodo de impressao classe TReport.
@type method
@author Bruno Silva
@since 31/03/2017
@version 1.0
@return oReport, Objeto de impressao TReport
/*/Static Function ReportDef()

	Local oSection1 := NIL
	Local oSection2 := NIL
	Local oSection3 := NIL
	Local oSection4 := NIL	
	Local oFont11  := TFont():New( "Arial",, 11,,.F.)
		
	oReport := TReport():New("FB604FAT","Relatório Comercial",cPerg,{|oReport| PrintReport(oReport)},"Este relatório exibe as informações comerciais dos Pedidos de Venda")
	
//	oReport:oFontBody := oFont11
//	oReport:oFontHeader := oFont11
		
	oReport:HideParamPage()
	//oReport:ShowParamPage()
	oReport:SetPortrait()
	//oReport:SetLandscape()     	
	oReport:SetTotalInLine(.F.)
		
		
	If MV_PAR34 == 1 // Sintetico
		If MV_PAR01 == 1 // Ordernado Por Representante
		
			// Representantes
			oSection1 := TRSection():New(oReport,"Representante",{"SA3"})
			oSection1:SetTotalInLine(.F.)							
			//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)				
			TRCell():new(oSection1, "A3_COD"	, "QRY", "Repres."   ,PesqPict("SA3","A3_COD")   ,TamSX3("A3_COD")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)	
			TRCell():new(oSection1, "A3_NOME"	, "QRY", "Nome Repres."	,PesqPict("SA2","A3_NOME")  ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)		 	  	 
			
			// Cliente
			oSection2 := TRSection():New(oReport,"Cliente",{"SA1","SC5"})
			oSection2:SetLeftMargin(2)	
			oSection2:SetTotalInLine(.F.)	
			TRCell():new(oSection2, "C5_NUM"	 , "QRY", "Pedido" ,PesqPict("SC5","C5_NUM"),TamSX3("C5_NUM")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)		
			TRCell():new(oSection2, "A1_COD"     , "QRY", "Cli/Loja",PesqPict("SA1","A1_COD"),TamSX3("A1_COD")[1]+5,/*lPixel*/,/*{|| code-block de impressao }*/)			
			TRCell():new(oSection2, "A1_NOME"    , "QRY", "Nome Cliente"	,PesqPict("SA1","A1_NOME")  ,35,/*lPixel*/,/*{|| code-block de impressao }*/,,.F.)    	
			TRCell():new(oSection2, "A1_EST"     , "QRY", "UF",PesqPict("SA1","A1_EST"),TamSX3("A1_EST")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
//			TRCell():new(oSection2, "A1_EST"     , "QRY", "UF",PesqPict("SA1","A1_EST"),TamSX3("A1_EST")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_CONDPAG" , "QRY", "Cond.Pgto" , PesqPict("SE4","E4_DESCRI"), 18 ,/*lPixel*/,/*{|| code-block de impressao }*/)

			TRCell():new(oSection2, "C6_QTDVEN"  , "QRY", "Quant."     ,PesqPict("SC6","C6_QTDVEN"),TamSX3("C6_QTDVEN")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C6_VALOR"   , "QRY", "Val.Liq."   ,PesqPict("SC6","C6_VALOR") ,TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "VAL_IPI"    , "QRY", "R$ IPI"     ,PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1]-3,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "VAL_C_IPI"  , "QRY", "Val. C/IPI",PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_HVALFAT" , "QRY", "Total Pedido",PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

			TRCell():new(oSection2, "C5_EMISSAO" , "QRY", "Emissao",PesqPict("SC5","C5_EMISSAO"),TamSX3("C5_EMISSAO")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_HFINPED" , "QRY", "Finalidade","@!",14,/*lPixel*/,/*{|| code-block de impressao }*/)
			//20171219 - Santin
			TRCell():new(oSection2, "C6_DATFAT"  , "QRY", "Dt. Faturamento"   ,PesqPict("SC5","C5_EMISSAO") ,TamSX3("C6_DATFAT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			//20171219 - Santin		
			// Totais
			TRFunction():New(oSection2:Cell("C6_QTDVEN")     ,/* cID */,"SUM", /*oBreak*/,"",PesqPict("SC6","C6_QTDVEN"),/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/) 
			TRFunction():New(oSection2:Cell("C6_VALOR")      ,/* cID */,"SUM", /*oBreak*/,"",PesqPict("SC6","C6_VALOR") ,/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)				
			TRFunction():New(oSection2:Cell("VAL_IPI")       ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
			TRFunction():New(oSection2:Cell("VAL_C_IPI")     ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
			TRFunction():New(oSection2:Cell("C5_HVALFAT")       ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
		
		Else // Ordernado Por Cliente
		
			// Cliente
			oSection1 := TRSection():New(oReport,"Cliente",{"SA1"})
			oSection1:SetTotalInLine(.F.)							
			//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)				
			TRCell():new(oSection1, "A1_COD"     , "QRY", "Cli/Loja",PesqPict("SA1","A1_COD"),TamSX3("A1_COD")[1]+5,/*lPixel*/,/*{|| code-block de impressao }*/)			
			TRCell():new(oSection1, "A1_NOME"    , "QRY", "Nome Cliente"	,PesqPict("SA1","A1_NOME")  ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.F.)     	 
			
			// Cliente
			oSection2 := TRSection():New(oReport,"Pedido",{"SC5"})
			oSection2:SetLeftMargin(2)
			oSection2:SetTotalInLine(.F.)
			TRCell():new(oSection2, "C5_NUM"	 , "QRY", "Pedido" ,PesqPict("SC5","C5_NUM"),TamSX3("C5_NUM")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)								   			
			TRCell():new(oSection2, "A3_COD"	 , "QRY", "Repres."   ,PesqPict("SA3","A3_COD")   ,TamSX3("A3_COD")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)	
			TRCell():new(oSection2, "A3_NOME"	 , "QRY", "Nome Repres."	,PesqPict("SA2","A3_NOME")  ,35,/*lPixel*/,/*{|| code-block de impressao }*/,,.F.)			
			TRCell():new(oSection2, "A1_EST"     , "QRY", "UF",PesqPict("SA1","A1_EST"),TamSX3("A1_EST")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_CONDPAG" , "QRY", "Cond.Pgto" , PesqPict("SE4","E4_DESCRI"), 18 ,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C6_QTDVEN"  , "QRY", "Quant."     ,PesqPict("SC6","C6_QTDVEN"),TamSX3("C6_QTDVEN")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C6_VALOR"   , "QRY", "Val.Liq."   ,PesqPict("SC6","C6_VALOR") ,TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "VAL_IPI"    , "QRY", "R$ IPI"     ,PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1]-3,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "VAL_C_IPI"  , "QRY", "Val. C/IPI",PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_HVALFAT" , "QRY", "Total Pedido",PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_EMISSAO" , "QRY", "Emissao",PesqPict("SC5","C5_EMISSAO"),TamSX3("C5_EMISSAO")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C5_HFINPED" , "QRY", "Finalidade","@!",14,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "C6_QTDVEN"  , "QRY", "Quant."     ,PesqPict("SC6","C6_QTDVEN"),TamSX3("C6_QTDVEN")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			//20171219 - Santin
			TRCell():new(oSection2, "C6_DATFAT"   , "QRY", "Dt. Faturamento"   ,PesqPict("SC5","C5_EMISSAO") ,TamSX3("C6_DATFAT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			//20171219 - Santin
			// Totais
			TRFunction():New(oSection2:Cell("C6_QTDVEN")     ,/* cID */,"SUM", /*oBreak*/,"",PesqPict("SC6","C6_QTDVEN"),/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/) 
			TRFunction():New(oSection2:Cell("C6_VALOR")      ,/* cID */,"SUM", /*oBreak*/,"",PesqPict("SC6","C6_VALOR") ,/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)				
			TRFunction():New(oSection2:Cell("VAL_IPI")       ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
			TRFunction():New(oSection2:Cell("VAL_C_IPI")     ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
			TRFunction():New(oSection2:Cell("C5_HVALFAT")     ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
		EndIf	
			
	Else // Analitico
		If MV_PAR01 == 1 // Ordernado Por Representante
			// Representante
			oSection1 := TRSection():New(oReport,"Representante",{"SA3"})
			oSection1:SetTotalInLine(.F.)		
			//oSection1:oFontBody := oFont11				
			//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)				
			TRCell():new(oSection1, "A3_COD"	, "QRY", "Repres."   ,PesqPict("SA3","A3_COD")   ,TamSX3("A3_COD")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)	
			TRCell():new(oSection1, "A3_NOME"	, "QRY", "Nome Repres."	,PesqPict("SA2","A3_NOME")  ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)		 	  	 
			
			// Cliente
			oSection2 := TRSection():New(oReport,"Cliente",{"SA1"})
			oSection2:SetLeftMargin(2)	
			oSection2:SetTotalInLine(.F.)			
			TRCell():new(oSection2, "A1_COD"        , "QRY", "Cli/Loja",PesqPict("SA1","A1_COD"),TamSX3("A1_COD")[1]+5,/*lPixel*/,/*{|| code-block de impressao }*/)
			//TRCell():new(oSection2, "A1_LOJA"       , "QRY", "Loja",PesqPict("SA1","A1_LOJA"),TamSX3("A1_LOJA")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection2, "A1_NOME"   	, "QRY", "Nome Cliente"	,PesqPict("SA1","A1_NOME")  ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)    	
			TRCell():new(oSection2, "A1_EST"        , "QRY", "UF",PesqPict("SA1","A1_EST"),TamSX3("A1_EST")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
		
		ELse // Ordernado Por Cliente
		
			// Cliente
			oSection1 := TRSection():New(oReport,"Cliente",{"SA1"})
			oSection1:SetTotalInLine(.F.)								
			//New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)							 	 			
			TRCell():new(oSection1, "A1_COD"        , "QRY", "Cli/Loja",PesqPict("SA1","A1_COD"),TamSX3("A1_COD")[1]+5,/*lPixel*/,/*{|| code-block de impressao }*/)
			//TRCell():new(oSection1, "A1_LOJA"       , "QRY", "Loja",PesqPict("SA1","A1_LOJA"),TamSX3("A1_LOJA")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection1, "A1_NOME"   	, "QRY", "Nome Cliente"	,PesqPict("SA1","A1_NOME")  ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)    	
			TRCell():new(oSection1, "A1_EST"        , "QRY", "UF",PesqPict("SA1","A1_EST"),TamSX3("A1_EST")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
			
			// Representante
			oSection2 := TRSection():New(oReport,"Representante",{"SA3"})
			oSection2:SetLeftMargin(2)	
			oSection2:SetTotalInLine(.F.)		
			
			TRCell():new(oSection2, "A3_COD"	, "QRY", "Repres."   ,PesqPict("SA3","A3_COD")   ,TamSX3("A3_COD")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)	
			TRCell():new(oSection2, "A3_NOME"	, "QRY", "Nome Repres."	,PesqPict("SA2","A3_NOME")  ,50,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)		 	 				
		
		EndIf	
			// Cab. Pedidos		
			oSection3 := TRSection():New(oReport,"Pedidos",{"SC5"})
			oSection3:SetLeftMargin(4)
			oSection3:SetTotalInLine(.F.)			
			TRCell():new(oSection3, "C5_NUM"	 , "QRY", "Pedido" ,PesqPict("SC5","C5_NUM"),TamSX3("C5_NUM")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)	
			TRCell():new(oSection3, "C5_EMISSAO" , "QRY", "Emissao",PesqPict("SC5","C5_EMISSAO"),TamSX3("C5_EMISSAO")[1]+3,/*lPixel*/,/*{|| code-block de impressao }*/)			
			TRCell():new(oSection3, "C5_CONDPAG" , "QRY", "Cond.Pgto" , PesqPict("SE4","E4_DESCRI"), 20 ,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection3, "C5_XSTATU"  , "QRY", "Status Comissao" , "@!", 18 ,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection3, "C5_HCTRPED"  , "QRY", "Status Aprovaçao" , "@!", 25 ,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection3, "C5_HFINPED" , "QRY", "Finalidade","@!",14,/*lPixel*/,/*{|| code-block de impressao }*/)			
			TRCell():new(oSection3, "C5_HVALFAT" , "QRY", "Total Pedido",PesqPict("SD2","D2_VALIPI"),TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			
			//Item Pedido				
			oSection4 := TRSection():New(oReport,"Item Pedido",{"SC6"})
			oSection4:SetLeftMargin(6)
			oSection4:SetTotalInLine(.F.)
			oSection4:lHeaderBreak := .T. // Imprime os cabeçalho nas quebras
			oSection4:SetTotalText("Total Representante:")
			TRCell():new(oSection4, "B1_COD"     , "QRY", "Produto"    ,PesqPict("SB1","B1_COD"),TamSX3("B1_COD")[1],/*lPixel*/,/*{|| code-block de impressao }*/)	
			TRCell():new(oSection4, "B1_DESC"    , "QRY", "Descriçao"  ,PesqPict("SB1","B1_DESC")  ,55,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.)
			TRCell():new(oSection4, "C6_QTDVEN"  , "QRY", "Quant."     ,PesqPict("SC6","C6_QTDVEN"),TamSX3("C6_QTDVEN")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection4, "C6_VALOR"   , "QRY", "Val.Liq."   ,PesqPict("SC6","C6_VALOR"),TamSX3("C6_VALOR")[1],/*lPixel*/,/*{|| code-block de impressao }*/)			
			TRCell():new(oSection4, "IPI"        , "QRY", "% IPI"      ,PesqPict("SD2","D2_IPI"),TamSX3("D2_IPI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection4, "VAL_IPI"    , "QRY", "R$ IPI"     ,PesqPict("SD2","D2_VALIPI"),TamSX3("D2_VALIPI")[1]-3,/*lPixel*/,/*{|| code-block de impressao }*/)
			TRCell():new(oSection4, "VAL_C_IPI"  , "QRY", "Val. C/IPI",PesqPict("SD2","D2_VALIPI"),TamSX3("D2_VALIPI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			//20171219 - Santin
			TRCell():new(oSection2, "C6_DATFAT"   , "QRY", "Dt. Faturamento"   ,PesqPict("SC5","C5_EMISSAO") ,TamSX3("C6_DATFAT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
			//20171219 - Santin
			//                   New(oParent   ,uBreak ,uTitle      ,lTotalInLine,cName,lPageBreak)	
			//oBreak4 := TRBreak():New(oSection4,oSection4:Cell("D2_EMISSAO"),"Total Período")
			TRFunction():New(oSection4:Cell("C6_QTDVEN")     ,/* cID */,"SUM", /*oBreak*/,"",PesqPict("SC6","C6_QTDVEN"),/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/) 
			TRFunction():New(oSection4:Cell("C6_VALOR")      ,/* cID */,"SUM", /*oBreak*/,"",PesqPict("SC6","C6_VALOR") ,/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)				
			TRFunction():New(oSection4:Cell("VAL_IPI")       ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
			TRFunction():New(oSection4:Cell("VAL_C_IPI")     ,/* cID */,"SUM", /*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,.T. /*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
			
	EndIf	
			
Return oReport

/*/{Protheus.doc} PrintReport
Metodo de impressao do TResport.
@type method
@author Bruno Silva
@since 31/03/2017
@version 1.0
@param oReport, objeto, (Descrição do parâmetro)
@return Nil,Nulo
/*/Static Function PrintReport(oReport)

	Local cQry := ""
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	Local oSection3 := Nil
	Local oSection4 := Nil
	
	Local nCount := 0
	Local cSec1  := ""
	Local lPrSec2  := ""
	Local cPed   := "" 	
	Local aTransp := {"",""}	
	Local nCont	
	
	Local nQtdVen := 0
	Local nValor := 0
	Local _nValor := 0	
	Local nValBrut := 0
	Local nIpi := 0
	Local nValIpi := 0
	Local nValCIpi := 0
	Local nQtdPlan := 0		
	
	// define titulo do relatorio
	//oReport:  02 e 03	
	oReport:SetTitle(oReport:cTitle + " | Emissao: "+ DTOC(MV_PAR02) +" a "+ DTOC(MV_PAR03) + " | Dt.Fatur.: "+ DTOC(MV_PAR04) + " a " + DTOC(MV_PAR05))
					
	If MV_PAR34 == 2 // Analitico
		oSection4 := oReport:Section(4)
		oSection3 := oReport:Section(3)	 	 		
	EndIf
		
	
	// Arquivo de trabalho QRY
	fGeraTRB()
		
	dbSelectArea("QRY")
	QRY->(dbGoTop()) //20180625
	Count to nCount //20180625
	oReport:SetMeter(nCount)
	QRY->(dbGoTop())
	
	cSec1 := ""	
	cSec2 := ""
	cPed := ""
	
	lSec1 := .T.
	lSec2 := .T.
	lSec3 := .T.
	lSec4 := .T.
	
	While ! QRY->(Eof())	
			
		If oReport:Cancel()
			MsgAlert("Impressão cancelada pelo usuário.")
			Exit
		EndIf	
		  							
		// SECTION 1
		If cSec1 != IIF(MV_PAR01 == 1,QRY->C5_VEND1,QRY->C5_CLIENTE + QRY->C5_LOJACLI)
			oSection1:Init()
			If MV_PAR01 == 1 // Por Representante
				cSec1 := QRY->C5_VEND1					
				cTotText := "Total Representante " + QRY->A3_COD + " | "+ Alltrim(QRY->A3_NOME)+": "
				oSection1:Cell("A3_COD")  :SetValue(QRY->A3_COD) 
				oSection1:Cell("A3_NOME") :SetValue(Alltrim(QRY->A3_NOME))																		
				oSection1:Printline()
			Else // por Cliente
				cSec1 := QRY->C5_CLIENTE + QRY->C5_LOJACLI
				cTotText := "Total Cliente " + QRY->C5_CLIENTE + " " + QRY->C5_LOJACLI +" | "+ Alltrim(QRY->A1_NOME) +": "
				oSection1:Cell("A1_COD")  :SetValue(QRY->C5_CLIENTE + " "+ QRY->C5_LOJACLI)		
				If QRY->C5_TIPO $ 'D/B' //20180312
					oSection1:Cell("A1_NOME") :SetValue(Alltrim(Posicione("SA2",1,xFilial("SA3") + QRY->C5_CLIENTE, "A2_NOME")))
				Else
					oSection1:Cell("A1_NOME") :SetValue(Alltrim(QRY->A1_NOME))
				EndIf							
				oSection1:Printline()
			EndIf	
			oSection1:Finish()
		EndIf
			
		If MV_PAR34 == 1 // Sintetico
			
			// SECTION 2									
			SC5->(dbSetOrder(1))
			SC5->(dbSeek(xFilial("SC5") + QRY->C6_NUM))
				
			SA4->(dbSetOrder(1))
			If SA4->(dbSeek(xFilial("SA4")+SC5->C5_TRANSP))
				aTransp[01] := SA4->A4_EST
				aTransp[02] := Iif(SA4->(FieldPos("A4_TPTRANS")) > 0,SA4->A4_TPTRANS,"")
			Endif
			
			MaFisIni(Iif(Empty(SC5->C5_CLIENT),SC5->C5_CLIENTE,SC5->C5_CLIENT),;
					SC5->C5_LOJAENT,;
					IIf(SC5->C5_TIPO$'DB',"F","C"),;
					SC5->C5_TIPO,;
					SC5->C5_TIPOCLI,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					"MATA461",; 
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					aTransp)	
						
			cPed := QRY->C6_NUM // + QRY->C6_ITEM

			nCont := 0
			nQtdVen := 0
			_nValor := 0
			nValor := 0								
			nValIpi := 0
			_vlrIPI := 0
			nValCIpi := 0
			nQtdPlan := 0	
			//20171023
			cProduto := ""	
			
			oSection2:Init()	
			//oSection2:lPrintHeader := .T.
			
			_lEntrou := .F.
			While ! QRY->(Eof()) .And. cPed == QRY->C6_NUM			
						
				If SC6->( MsSeek( xFilial( "SC6" ) + QRY->C6_NUM + QRY->C6_ITEM ) )			
//					 cProduto := IIF(Empty(cProduto),SC6->C6_PRODUTO,"MIX")
					 cProduto := SC6->C6_PRODUTO
								
					MaFisAdd(SC6->C6_PRODUTO,;   	// 1-Codigo do Produto ( Obrigatorio )
							SC6->C6_TES    ,;	   	// 2-Codigo do TES ( Opcional )
				 			SC6->C6_QTDENT ,;  		// 3-Quantidade ( Obrigatorio )
							SC6->C6_PRUNIT ,;		// 4-Preco Unitario ( Obrigatorio )
							0,; 					// 5-Valor do Desconto ( Opcional )
							"",;	   				// 6-Numero da NF Original ( Devolucao/Benef )
							"",;					// 7-Serie da NF Original ( Devolucao/Benef )
							0,;						// 8-RecNo da NF Original no arq SD1/SD2
							0,;						// 9-Valor do Frete do Item ( Opcional )
							0,;						// 10-Valor da Despesa do item ( Opcional )
							0,;						// 11-Valor do Seguro do item ( Opcional )
							0,;						// 12-Valor do Frete Autonomo ( Opcional )
							QRY->C6_VALOR,;				// 13-Valor da Mercadoria ( Obrigatorio )
							0,;						// 14-Valor da Embalagem ( Opiconal )
					   		,,,,,,,,,;             	// 15,16,17,18,19,20,21,22 e 23
							SC6->C6_LOTECTL,;		// 24-Lote Produto
							SC6->C6_NUMLOTE)		// 25-Sub-Lote Produto					
					nCont++	
				EndIf	
					
				
				//Marcelo - 20190308 - Ajustado select para considerar SF4 gera duplicata e não se existe registro da SE1
				////////////////////////////////////////////////////////////////////
				//20180618 - alterado para buscar o faturamento parcial
				//_cQuery := " SELECT D2_TOTAL, D2_QUANT, F2_VALBRUT, F2_DOC, F2_SERIE, F2_VALIPI  FROM "+RetSqlTab("SF2")
				//_cQuery += " 	INNER JOIN "+RetSqlTab("SE1")+" ON E1_NUM=F2_DOC AND E1_FILIAL=F2_FILIAL AND E1_SERIE=F2_SERIE AND SE1.D_E_L_E_T_='' "  
				//_cQuery += " 	INNER JOIN "+RetSqlTab("SD2")+" ON D2_DOC=F2_DOC AND D2_FILIAL=F2_FILIAL AND D2_SERIE=F2_SERIE AND SD2.D_E_L_E_T_=''  "
				//_cQuery += " WHERE SF2.D_E_L_E_T_='' "
				//_cQuery += " 	AND E1_PEDIDO='"+QRY->C6_NUM+"'"
				//_cQuery += " 	AND D2_COD='"+QRY->C6_PRODUTO+"'"
			    
			    _IpiCalc = .F.		
							
				_cQuery := " SELECT SUM(D2_TOTAL) D2_TOTAL, SUM(D2_QUANT) D2_QUANT, SUM(D2_VALBRUT) D2_VALBRUT, MAX(F2_DOC) F2_DOC, MAX(F2_SERIE) F2_SERIE, SUM(D2_VALIPI) D2_VALIPI FROM "+RetSqlTab("SF2")
				_cQuery += " 	INNER JOIN "+RetSqlTab("SD2")+" ON D2_DOC=F2_DOC AND D2_FILIAL=F2_FILIAL AND D2_SERIE=F2_SERIE AND SD2.D_E_L_E_T_=''  "
				_cQuery += " 	INNER JOIN "+RetSqlTab("SF4")+" ON D2_TES=F4_CODIGO AND SF4.D_E_L_E_T_='' "				
				_cQuery += " WHERE SF2.D_E_L_E_T_='' "
				_cQuery += " 	AND D2_PEDIDO='"+QRY->C6_NUM+"'"
				//If Empty(QRY->C5_NOTA)
				  _cQuery += " 	AND D2_ITEMPV='"+QRY->C6_ITEM+"'"				
				//Endif
				_cQuery += " 	AND F4_DUPLIC='S'"
				_aRet := U_Qry2array(_cQuery)	
						
				//nValor := 0 
	
				ex_vlrIPI := 0

				If len(_aRet) > 0 
					If _aRet[1][1] > 0 
					   _nValor  += _aRet[1][1]//MaFisRet(nCont,"IT_VALIPI")				
					Endif
					If _aRet[1][6] > 0
					  _vlrIPI += _aRet[1][6] 
					  ex_vlrIPI+= _aRet[1][6] 
					  _IpiCalc := .T.
					Endif
					_lEntrou := .T.
					if _aRet[1][2] > 0 
						
					    nQtdVen += _aRet[1][2]
						
					else
						nQtdVen += QRY->C6_QTDVEN	
						_nValor += QRY->C6_VALOR					
					Endif
				Else
					nQtdVen += QRY->C6_QTDVEN	
				  	_nValor += QRY->C6_VALOR
				Endif
				
			
				//nQtdVen += QRY->C6_QTDVEN
				//nValor += QRY->C6_VALOR	
				//nQtdVen := QRY->C6_QTDENT 
				////////////////////////////////////////////////////////////////////
				
				//if empty(_vlrIPI)
				// Alterado porque a partir do 2º item do pedido não entrava mais na condição 
				If !_IpiCalc
					_vlrIPI += MaFisRet(nCont,"IT_VALIPI")//20180619					
					ex_vlrIPI += MaFisRet(nCont,"IT_VALIPI")//20180619					
				Endif
				//if _lEntrou
				//	_nValor  := _aRet[1][1] - _vlrIPI //MaFisRet(nCont,"IT_VALIPI") 
				//	_lEntrou := .F.
				//endif
				
				cNumPed  := QRY->C5_NUM
				cCliLoja := QRY->A1_COD + ' ' + QRY->A1_LOJA
				If QRY->C5_TIPO $ 'D/B' //20180312			
					cNomeCli := Alltrim(Posicione("SA2",1,xFilial("SA3") + QRY->C5_CLIENTE, "A2_NOME"))
				Else
					cNomeCli := Alltrim(QRY->A1_NOME)
				EndIf
				cCodFor := QRY->A1_COD
				cNomeFor := Alltrim(QRY->A3_NOME)
				cUF      := QRY->A1_EST  						
				cCondDes := Alltrim(QRY->E4_DESCRI)
				nValIpi := _vlrIPI
				nValor := _nValor //QRY->C6_VALOR				
				nValCIpi := _nValor + _vlrIPI //QRY->C6_VALOR		 
				nQtdPlan := nQtdVen
				dEmissao := STOD(QRY->C5_EMISSAO)
				cFinPed := fRetStatus(QRY->C5_HFINPED,3)
				dFatur := STOD(QRY->C6_DATFAT)
				nHVALFAT  := QRY->C5_HVALFAT

				
				oReport:IncMeter()	
				
			
				//20171023 - acumula valores para gerar arquivos de excel.
				//deve gerar um linha por pedido, caso seja mais de 1 itens, mostra mix
				If mv_par36 = 1 // sim
					Planilha(QRY->C6_VALOR,(QRY->C6_VALOR+ex_vlrIPI),/*1*/ ncont,SC6->C6_PRODUTO,QRY->C6_QTDVEN)
				Endif
				
				
				QRY->(dbSkip())
			
			EndDo	
			MaFisEnd()	
				
			oSection2:Cell("C5_NUM")    :SetValue(cNumPed)
			If MV_PAR01 == 1 // Por Representante
				oSection2:Cell("A1_COD") :SetValue(cCliLoja)
				oSection2:Cell("A1_NOME"):SetValue(cNomeCli)
			Else	
				oSection2:Cell("A3_COD") :SetValue(cCodFor)
				oSection2:Cell("A3_NOME"):SetValue(cNomeFor)
			EndIf	
			oSection2:Cell("A1_EST"):SetValue(cUF)
			oSection2:Cell("C5_CONDPAG"):SetValue(cCondDes)
			oSection2:Cell("C6_QTDVEN"):SetValue(nQtdVen)
			oSection2:Cell("C6_VALOR"):SetValue(_nValor)
			oSection2:Cell("VAL_IPI"):SetValue(nValIpi)
			oSection2:Cell("VAL_C_IPI"):SetValue(nValCIpi)
			oSection2:Cell("C5_EMISSAO") :SetValue(dEmissao)										
			oSection2:Cell("C5_HFINPED") :SetValue(cFinPed)	
			oSection2:Cell("C5_HVALFAT") :SetValue(nHVALFAT)	
			oSection2:Cell("C6_DATFAT") :SetValue(dFatur)								
						
			oSection2:PrintLine()
				
			If cSec1 != IIF(MV_PAR01 == 1,QRY->C5_VEND1,QRY->C5_CLIENTE + QRY->C5_LOJACLI)
				oSection2:SetTotalText(cTotText)
				oSection2:Finish()			
				// Salta Pg por Cliente/Repres.
				If MV_PAR33 == 1
					oReport:EndPage()
				Else
					oReport:ThinLine()
				EndIf				
			EndIf
													
						
		Else // Analitico
		
			//-- SECAO 2				
			If cSec2 != IIF(MV_PAR01 == 1,QRY->C5_VEND1,QRY->C5_CLIENTE + QRY->C5_LOJACLI)							
				oSection2:Init()									
				If MV_PAR01 == 1  // Por Representante
					cSec2 := QRY->C5_CLIENTE + QRY->C5_LOJACLI
					oSection2:Cell("A1_COD")  :SetValue(QRY->C5_CLIENTE + " " + QRY->A1_LOJA)
					//oSection2:Cell("A1_LOJA") :SetValue(QRY->C5_LOJACLI + " " + QRY->A1_LOJA)
					If QRY->C5_TIPO $ 'D/B' //20180312
						oSection2:Cell("A1_NOME") :SetValue(Alltrim(Posicione("SA2",1,xFilial("SA3") + QRY->C5_CLIENTE, "A2_NOME")))
					Else
						oSection2:Cell("A1_NOME") :SetValue(Alltrim(QRY->A1_NOME))
					EndIf
					oSection2:Cell("A1_EST")  :SetValue(QRY->A1_EST)
					oSection2:Printline()	
				Else 	 // Por Cliente
					cSec2 := QRY->C5_VEND1												
					oSection2:Cell("A3_COD")  :SetValue(QRY->A3_COD)
					oSection2:Cell("A3_NOME") :SetValue(Alltrim(QRY->A3_NOME))																	
					oSection2:Printline()
				EndIf	
				oSection2:Finish()
			EndIf
		
			SC5->(dbSetOrder(1))
			SC5->(dbSeek(xFilial("SC5") + QRY->C6_NUM))
				
			SA4->(dbSetOrder(1))
			If SA4->(dbSeek(xFilial("SA4")+SC5->C5_TRANSP))
				aTransp[01] := SA4->A4_EST
				aTransp[02] := Iif(SA4->(FieldPos("A4_TPTRANS")) > 0,SA4->A4_TPTRANS,"")
			Endif
			
			MaFisIni(Iif(Empty(SC5->C5_CLIENT),SC5->C5_CLIENTE,SC5->C5_CLIENT),;
					SC5->C5_LOJAENT,;
					IIf(SC5->C5_TIPO$'DB',"F","C"),;
					SC5->C5_TIPO,;
					SC5->C5_TIPOCLI,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					"MATA461",; 
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					aTransp)	
					
			//	cPed := QRY->C6_NUM
			//While ! QRY->(Eof()) .and. cPed == QRY->C6_NUM
			oSection3:Init()	
			oSection3:Cell("C5_NUM"):SetValue(QRY->C5_NUM)
			oSection3:Cell("C5_EMISSAO"):SetValue(STOD(QRY->C5_EMISSAO))
			oSection3:Cell("C5_CONDPAG"):SetValue(Alltrim(QRY->E4_DESCRI))
			oSection3:Cell("C5_XSTATU"):SetValue(fRetStatus(QRY->C5_XSTATU,1))
			oSection3:Cell("C5_HCTRPED"):SetValue(fRetStatus(QRY->C5_HCTRPED,2))
			oSection3:Cell("C5_HFINPED"):SetValue(fRetStatus(QRY->C5_HFINPED,3))									
			oSection3:Cell("C5_HVALFAT") :SetValue(QRY->C5_HVALFAT)	
			
			oSection3:PrintLine()
			//QRY->(dbSkip())
			//EndDo
			oSection3:Finish()
	
			//-- SECAO 4: Itens Pedidos
			cPed := QRY->C6_NUM // + QRY->C6_ITEM
			oSection4:Init()
			oSection4:lPrintHeader := .T.
			nCont := 0
			_NaoFaturado := .T.			
			_lentrou := .F.

			nQtdVen := 0
			_nValor := 0
			_vlrIPI := 0
			
			While ! QRY->(Eof()) .And. cPed == QRY->C6_NUM // + QRY->C6_ITEM			
				
				If SC6->( MsSeek( xFilial( "SC6" ) + QRY->C6_NUM + QRY->C6_ITEM ) )							
					MaFisAdd(SC6->C6_PRODUTO,;   	// 1-Codigo do Produto ( Obrigatorio )
							SC6->C6_TES    ,;	   	// 2-Codigo do TES ( Opcional )
				 			nQtdVen ,;  		// 3-Quantidade ( Obrigatorio )
							SC6->C6_PRUNIT ,;		// 4-Preco Unitario ( Obrigatorio )
							0,; 					// 5-Valor do Desconto ( Opcional )
							"",;	   				// 6-Numero da NF Original ( Devolucao/Benef )
							"",;					// 7-Serie da NF Original ( Devolucao/Benef )
							0,;						// 8-RecNo da NF Original no arq SD1/SD2
							0,;						// 9-Valor do Frete do Item ( Opcional )
							0,;						// 10-Valor da Despesa do item ( Opcional )
							0,;						// 11-Valor do Seguro do item ( Opcional )
							0,;						// 12-Valor do Frete Autonomo ( Opcional )
							QRY->C6_VALOR,;				// 13-Valor da Mercadoria ( Obrigatorio )
							0,;						// 14-Valor da Embalagem ( Opiconal )
					   		,,,,,,,,,;             	// 15,16,17,18,19,20,21,22 e 23
							SC6->C6_LOTECTL,;		// 24-Lote Produto
							SC6->C6_NUMLOTE)		// 25-Sub-Lote Produto					
					nCont++	
					
					
				EndIf	

				//Marcelo - 20190308 - Ajustado select para considerar SF4 gera duplicata e não se existe registro da SE1				
				////////////////////////////////////////////////////////////////////
				//20180618 - alterado para buscar o faturamento parcial
				/*				
				_cQuery := " SELECT D2_TOTAL, D2_QUANT, F2_VALBRUT, F2_DOC, F2_SERIE, F2_VALIPI  FROM "+RetSqlTab("SF2")
				_cQuery += " 	INNER JOIN "+RetSqlTab("SE1")+" ON E1_NUM=F2_DOC AND E1_FILIAL=F2_FILIAL AND E1_SERIE=F2_SERIE AND SE1.D_E_L_E_T_='' " 
				_cQuery += " 	INNER JOIN "+RetSqlTab("SD2")+" ON D2_DOC=F2_DOC AND D2_FILIAL=F2_FILIAL AND D2_SERIE=F2_SERIE AND SD2.D_E_L_E_T_=''  "
				_cQuery += " WHERE SF2.D_E_L_E_T_='' "
				_cQuery += " 	AND E1_PEDIDO='"+QRY->C6_NUM+"'"
				_cQuery += " 	AND D2_COD='"+QRY->C6_PRODUTO+"'"
				*/
				_IpiCalc := .F.				
				
				_cQuery := " SELECT SUM(D2_TOTAL) D2_TOTAL, SUM(D2_QUANT) D2_QUANT, SUM(D2_VALBRUT) D2_VALBRUT, MAX(F2_DOC) F2_DOC, MAX(F2_SERIE) F2_SERIE, SUM(D2_VALIPI) D2_VALIPI FROM "+RetSqlTab("SF2")
				_cQuery += " 	INNER JOIN "+RetSqlTab("SD2")+" ON D2_DOC=F2_DOC AND D2_FILIAL=F2_FILIAL AND D2_SERIE=F2_SERIE AND SD2.D_E_L_E_T_=''  "
				_cQuery += " 	INNER JOIN "+RetSqlTab("SF4")+" ON D2_TES=F4_CODIGO AND SF4.D_E_L_E_T_='' "				
				_cQuery += " WHERE SF2.D_E_L_E_T_='' "
				_cQuery += " 	AND D2_PEDIDO='"+QRY->C6_NUM+"'"
				//If Empty(QRY->C5_NOTA)
				  _cQuery += " 	AND D2_ITEMPV='"+QRY->C6_ITEM+"'"				
				//Endif				
				_cQuery += " 	AND F4_DUPLIC='S'"
				_aRet := U_Qry2array(_cQuery)	
				
				_aRet := U_Qry2array(_cQuery)
				nValor := 0 
				
				nQtdVen := QRY->C6_QTDVEN
				_nValor := QRY->C6_VALOR
			
				//nQtdVen += QRY->C6_QTDVEN
				//_nValor += QRY->C6_VALOR					
				
				//_vlrIPI := 0
				 
				if len(_aRet) > 0 
					If _aRet[1][1] > 0 
					  _nValor := _aRet[1][1] 
					Endif 
					If _aRet[1][6] > 0  
					  _vlrIPI := _aRet[1][6]
					  _IpiCalc := .T.
					Endif 
					_lentrou := .T.
					if _aRet[1][2] > 0 
						nQtdVen := _aRet[1][2]
					endif  
				endif
				
				
				//if empty(_vlrIPI)
				//	_vlrIPI := MaFisRet(nCont,"IT_VALIPI")//20180619
				//endif
				If !_IpiCalc
					_vlrIPI := MaFisRet(nCont,"IT_VALIPI")//20180619					
				Endif				
				
				//if _lentrou
				//	nValor  := nValor -  _vlrIPI  //20180619 - Acrescentado desconto do IPI para o novo valor vndo da nota
				//	_lentrou := .F.
				//endif
				//nQtdVen += QRY->C6_QTDVEN
				nValor += _nValor	
				////////////////////////////////////////////////////////////////////
					
				oSection4:Cell("B1_COD"):SetValue(QRY->B1_COD)	
				oSection4:Cell("B1_DESC"):SetValue(Alltrim(QRY->B1_DESC))	
				oSection4:Cell("C6_QTDVEN"):SetValue(nQtdVen)							
				oSection4:Cell("C6_VALOR") :SetValue(_nValor) //20180619 - Acrescentado desconto do IPI para o novo valor vndo da nota							
				oSection4:Cell("IPI")  	   :SetValue(MaFisRet(nCont,"IT_ALIQIPI"))
				oSection4:Cell("VAL_IPI")  :SetValue(_vlrIPI)
				oSection4:Cell("VAL_C_IPI"):SetValue(_nValor+_vlrIPI )
				
				oSection4:Printline()			
				oReport:IncMeter()	
				QRY->(dbSkip())
			EndDo	
			MaFisEnd()		
			If cSec1 != IIF(MV_PAR01 == 1,QRY->C5_VEND1,QRY->C5_CLIENTE + QRY->C5_LOJACLI) 	
				oSection4:SetTotalText(cTotText)	
				oSection4:Finish()			
				//Salta Pg por Cliente/Repres.
				If MV_PAR33 == 1
					oReport:EndPage()
				Else
					oReport:ThinLine()
				EndIf				
			EndIf
								
		EndIf
									
	EndDo			
	
	//20171023 - acumula valores para gerar arquivos de excel.
	//deve gerar um linha por pedido, caso seja mais de 1 itens, mostra mix
	If mv_par36 = 1 .and. Len(_aItens) > 0 // sim
		//		DlgToExcel({ {"ARRAY", "Relatorio Comercial HDA", _aCab, _aItens} })
		
		U_ARRAY2XLS(_aCab,_aItens)
		
	Endif	
Return

/*/{Protheus.doc} fRetStatus
Retorna descricao do status.
@type function
@author Bruno Silva
@since 07/04/2017
@version 1.0
@param cCodSit, character, Codigo da situação
@param nTp, numérico, (Descrição do parâmetro)
@return cRet, Descricao da situacao
/*/Static Function fRetStatus(cCodSit,nTp)
	Local cRet := ""
	
	If nTp == 1 // Status Comissao
		If cCodSit == "1"
			cRet := "Liberado"
		ElseIf cCodSit == "2"
			cRet := "Bloqueado"
		ElseIf cCodSit == "3"
			cRet := "Aprovado"
		ElseIf cCodSit == "4"
			cRet := "Reprovado"
		EndIf
	ElseIf nTp == 2 // Status Comissao	
		dbSelectArea("SZ4")
		SZ4->(dbSetOrder(1))
		If SZ4->(dbSeek(xFilial("SZ4") + "1"+ cCodSit))
			cRet := Alltrim(SZ4->Z4_DESCRIC)			
		EndIf
		/*
		00	SS = SEM SITUACAO             
		01	AP = APROVACAO PENDENTE       
		02	RC = REPROVADO COMERCIAL      
		03	AC = APROVADO COMERCIAL       
		04	RF = REPROVADO FINANCEIRO     
		05	AF = APROVADO FINANCEIRO      
		06	RI = REPROVADO FISCAL         
		07	AI = APROVADO FISCAL          
		08	RL = REPROVADO LOGISTICA      
		09	AL = APROVADO LOGISTICA    
		*/		   
				
	ElseIf nTp == 3
	/*
	V=Venda; G=Garantia; B=Bonificação;     
	D=Demonstraçao; O=Venda a Ordem;        
	F=Venda Ent Futura; E=Feira; T=Teste;    
    C=Conserto; I=Interno HDA  
	*/	
		If cCodSit == "V"
			cRet := "Venda"
		ElseIf cCodSit == "G"
			cRet := "Garantia"
		ElseIf cCodSit == "B"
			cRet := "Bonificação"
		ElseIf cCodSit == "D"
			cRet := "Demonstraçao"
		ElseIf cCodSit == "O"
			cRet := "Ven a Ordem"
		ElseIf cCodSit == "F"
			cRet := "Ven Ent Futura"
		ElseIf cCodSit == "E"
			cRet := "Feira"
		ElseIf cCodSit == "T"
			cRet := "Teste"
		ElseIf cCodSit == "C"
			cRet := "Conserto"
		ElseIf cCodSit == "I"
			cRet := "Interno HDA"
		EndIf
		
	EndIf
	
Return cRet

/*/{Protheus.doc} fGeraTRB
Funcao que cria o TRB principal, baseado nos parametros informados.
@type function
@author Bruno Silva
@since 03/04/2017
@version 1.0
@return Nil, Nulo
/*/Static Function fGeraTRB()

	Local cQry := ""
	Local _cEnt := Chr(13) + Chr(10)	
		
	// Filtro para imprimir os registros apenas do vendedor logado - INICIO
	dbSelectArea("SA3")	
	SA3->(dbOrderNickName("HDA_SA3"))  // A3_FILIAL + A3_CODUSR
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
	
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == "1" // Representante
		If SA3->A3_XTPVEND $ "1-4-5-6" // Representante ou Representante Novo			
			MV_PAR17 := SA3->A3_COD
			MV_PAR18 := SA3->A3_COD
			MV_PAR19 := ""
			MV_PAR20 := "ZZZZZZ"
		ElseIf SA3->A3_XTPVEND == '2' // Gestor
			//MV_PAR17 := ""
			//MV_PAR18 := "ZZZZZZ"
			MV_PAR19 := SA3->A3_COD
			MV_PAR20 := SA3->A3_COD
		EndIf						 			
	EndIf
	// Filtro para imprimir os registros apenas do vendedor logado - FIM

	cQry := " SELECT C5_VEND1,C5_VEND3, C5_CLIENTE, C5_LOJACLI,A1_COD, A1_LOJA, A1_NOME, A1_EST, C6_NUM, C6_ITEM, C5_NOTA, C6_QTDVEN, C6_QTDENT, C6_VALOR, C6_PRODUTO,  C5_NUM, C5_EMISSAO, C5_HFINPED, A1_REGIAO, " + _cEnt
	cQry += " C5_XSTATU, C5_HCTRPED, C5_CONDPAG, E4_DESCRI, B1_COD, B1_DESC, A3_COD, A3_NOME, C5_TRANSP,C5_HFINPED, C5_HVALFAT, " + _cEnt
	//20171020
	cQry += " C5_VEND2, C6_COMIS1, C6_COMIS2, A1_MUN, A1_SATIV1, C5_NUMSV, A1_REGIAO, CC2_REGIAO, CC2_MESREG, CC2_MICREG    " + _cEnt

	cQry += " , C6_DATFAT, C5_TIPO   " + _cEnt 	//20180312 - Adição do campo C5_TIPO //20171219 - Santin
	cQry += " FROM "+ RetSQLName("SC5") +" SC5  " + _cEnt
		
	cQry += " 	INNER JOIN "+ RetSQLName("SC6") +" SC6 " + _cEnt
	cQry += " 	ON SC6.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND SC6.C6_FILIAL + SC6.C6_NUM = SC5.C5_FILIAL + SC5.C5_NUM " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("SF4") +" SF4 " + _cEnt
	cQry += " 	ON SF4.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND SF4.F4_FILIAL = '"+ xFilial("SF4") +"' " + _cEnt
	cQry += " 	AND SF4.F4_CODIGO = SC6.C6_TES " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("SB1") +" SB1 " + _cEnt
 	cQry += " 	ON SB1.D_E_L_E_T_ = '' " + _cEnt
 	cQry += " 	AND SB1.B1_FILIAL = '"+ xFilial("SB1") +"' " + _cEnt 
 	cQry += " 	AND SB1.B1_COD = SC6.C6_PRODUTO " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("SE4") +" SE4 " + _cEnt
	cQry += " 	ON SE4.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND SE4.E4_FILIAL = '"+ xFilial("SE4") +"' " + _cEnt
	cQry += " 	AND SE4.E4_CODIGO = SC5.C5_CONDPAG " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("SA1") +" SA1 " + _cEnt
	cQry += " 	ON SA1.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND SA1.A1_COD + SA1.A1_LOJA = SC5.C5_CLIENTE + SC5.C5_LOJACLI " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("SA3") +" SA3 " + _cEnt
	cQry += " 	ON SA3.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND SA3.A3_FILIAL = '"+ xFilial("SA3") +"' " + _cEnt
	cQry += " 	AND SA3.A3_COD = SC5.C5_VEND1 " + _cEnt
	
	cQry += " 	INNER JOIN "+ RetSQLName("CC2") +" CC2 " + _cEnt
	cQry += " 	ON CC2.D_E_L_E_T_ = '' " + _cEnt
	cQry += " 	AND CC2.CC2_FILIAL = '"+ xFilial("CC2") +"' " + _cEnt
	cQry += " 	AND CC2.CC2_EST = SA1.A1_EST " + _cEnt
	cQry += " 	AND CC2.CC2_CODMUN = SA1.A1_COD_MUN " + _cEnt


	cQry += " WHERE SC5.D_E_L_E_T_ = '' " + _cEnt
	
	cQry += " AND C5_FILIAL = '"+ xFilial("SC5") +"' " + _cEnt		
	
	cQry += " AND C5_EMISSAO BETWEEN '"+ DTOS(MV_PAR02) +"' AND '"+ DTOS(MV_PAR03) +"' " + _cEnt	
	cQry += " AND (C6_DATFAT BETWEEN '"+ DTOS(MV_PAR04) +"' AND '"+ DTOS(MV_PAR05) +"' OR C6_DATFAT = '') " + _cEnt	
	cQry += " AND ((C6_ENTREG BETWEEN '"+ DTOS(MV_PAR06) +"' AND '"+ DTOS(MV_PAR07) +"') OR C6_ENTREG = '') " + _cEnt  //machado 17/11/21
	
	//Marcelo 20190308 - Solicitado não puxar pedidos cancelados
	cQry += " AND C6_BLQ <> 'R' " + _cEnt
	
	If ! Empty(fRetSQL(MV_PAR08))
		cQry += " AND C5_HFINPED IN "+ fRetSQL(MV_PAR08) + _cEnt //('V','G','O')
	EndIf
	cQry += " AND C5_CLIENTE BETWEEN '"+ MV_PAR09 +"' AND '"+ MV_PAR10 +"' " + _cEnt
	cQry += " AND C5_LOJACLI BETWEEN '"+ MV_PAR11 +"' AND '"+ MV_PAR12 +"' " + _cEnt
	cQry += " AND C6_PRODUTO BETWEEN '"+ MV_PAR13 +"' AND '"+ MV_PAR14 +"' " + _cEnt	
		
	cQry += " AND SUBSTRING(C6_PRODUTO,1,"+ Str(Len(Alltrim(MV_PAR15))) +") BETWEEN '"+ Alltrim(MV_PAR15) +"' AND '"+ Alltrim(MV_PAR16) +"' " + _cEnt
	cQry += " AND C5_VEND1 BETWEEN '"+ MV_PAR17 +"' AND '"+ MV_PAR18 +"' " + _cEnt //REPRES
	cQry += " AND C5_VEND2 BETWEEN '"+ MV_PAR19 +"' AND '"+ MV_PAR20 +"' " + _cEnt //GESTOR
	
	// Estado
	If ! Empty(fRetSQL(MV_PAR21))	
		cQry += " AND A1_EST IN "+ fRetSQL(MV_PAR21) + _cEnt
	EndIf
	
	cQry += " AND A1_REGIAO BETWEEN '"+ MV_PAR22 +"' AND '"+ MV_PAR23 +"' " + _cEnt
	cQry += " AND A1_HRELCOM <> 'N' " + _cEnt
				
	cQry += " AND A1_NATUREZ BETWEEN '"+ MV_PAR24 +"' AND '"+ MV_PAR25 +"' " + _cEnt
	cQry += " AND A1_COD_MUN BETWEEN '"+ MV_PAR26 +"' AND '"+ MV_PAR27 +"' " + _cEnt
	If ! Empty(fRetSQL(GetMV("FB_TSRELCO")))
		cQry += " AND C6_TES NOT IN "+ fRetSQL(GetMV("FB_TSRELCO")) + _cEnt
	EndIf	
	
	//SITUACAO PEDIDO AROVACAO
	If ! Empty(fRetSQL(MV_PAR28))	
		cQry += " AND C5_HCTRPED IN "+ fRetSQL(MV_PAR28) + _cEnt
	EndIf
	
	//SITUACAO PEDIDO X FATURAMENTO
	If MV_PAR29 == 2 // EM ABERTO
		//cQry += " AND C6_BLQ <> 'R' 
		cQry += " AND (C6_QTDENT = 0 AND C6_BLQ <>'R') " + _cEnt 
	ElseIf  MV_PAR29 == 3 // COM RES ELIMINADO
		cQry += " AND C6_BLQ = 'R' " + _cEnt
	ElseIf  MV_PAR29 == 4	// FAT TOTAL/PARCIAL
		//cQry += " AND C6_QTDENT >= C6_QTDVEN " + _cEnt
		cQry += " AND (C6_QTDENT > 0 AND C6_BLQ <>'R')  " + _cEnt
	EndIf	
	
	//SITUACAO PEDIDO X COMISSAO	
	If MV_PAR30 == 2 //LIBERADO
		cQry += " AND C5_XSTATU = '1' " + _cEnt
	ElseIf MV_PAR30 == 3 //APROVADO
		cQry += " AND C5_XSTATU = '4' " + _cEnt
	ElseIf MV_PAR30 == 4 // BLOQUEADO
		cQry += " AND C5_XSTATU = '2' " + _cEnt
	ElseIf MV_PAR30 == 5 // REPROVADO
		cQry += " AND C5_XSTATU = '3' " + _cEnt
	EndIf	
	
	//ESTOQUE
	If MV_PAR31 == 1 // ATUALIZA
		cQry += " AND SF4.F4_ESTOQUE = 'S' " + _cEnt  
	ElseIf MV_PAR31 == 2 // NAO ATUALIZA
		cQry += " AND SF4.F4_ESTOQUE = 'N' " + _cEnt
	EndIf	
	
	//FINANCEIRO
	If MV_PAR32 == 1
		cQry += " AND SF4.F4_DUPLIC = 'S' " + _cEnt // GERA FINAN
	ElseIf MV_PAR32 == 2	
		cQry += " AND SF4.F4_DUPLIC = 'N' " + _cEnt // NAO GERA FINAN
	EndIf
	
	//Contribuinte de ICMS
	If MV_PAR35 > 1	
		
		cQry += " AND A1_CONTRIB = '" + IIF( MV_PAR35 == 2, "1", "2" ) + "' " + _cEnt
	
	Endif	
	
	//20181303 - Para não exibir pedidos de fornecedor
	If MV_PAR37 == 2
		cQry += " AND C5_TIPO NOT IN ('D','B') "
	EndIf
	 
	
	If MV_PAR01 == 1 // Ordena por representante
		cQry += " ORDER BY C5_VEND1, C5_CLIENTE, C5_LOJACLI, C6_NUM, C6_ITEM " + _cEnt
	Else // Ordena por cliente
		cQry += " ORDER BY C5_CLIENTE, C5_LOJACLI, C5_VEND1, C6_NUM, C6_ITEM " + _cEnt
	EndIf	
			
	MemoWrite("C:\temp\FB604FAT-QRY.txt", cQry)
						
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		QRY->(dbCloseArea())
	EndIf				
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "QRY", .T., .F.)	
	 				
Return

/*/{Protheus.doc} fRetSQL
Função auxiliar que transforma a expressão repassada no formato 'X;X;X;X' em '('X','X','X')'.
Para ser utilizada na query SQL.
@type function
@author Bruno Silva
@since 03/04/2017
@version 1.0
@param cStr, character, String no formato 'X;X;X;X'
@return cRet,  String no formato '('X','X','X')'
/*/Static Function fRetSQL(cStr)	
	Local cRet := ""
	Local nI
	Local aStr := Separa(Alltrim(cStr),";",.F.) 
	dbSelectArea("SZ4")
	SZ4->(dbSetOrder(1))	
	For nI := 1 To Len(aStr)
		IIf(nI == 1, cRet := "(",cRet:= cRet)
		cRet += "'"+ Upper(aStr[nI]) +"'"
		IIf(nI < Len(aStr), cRet += ",",cRet:= cRet)		
		IIf(nI == Len(aStr), cRet += ")",cRet:= cRet)
	Next nI
Return cRet


Static Function CabPlan()
/*
ANOBASE - Ano Base
MESBASE - Mês Base
EMISSAO - Data de Emissao
GESTOR - Gestor/Gerente
REPRESE - Representante
CODORC - Código Orçamento
CODPED - Código Pedido
CLIENTE - Nome Cliente
CLASSIF - Ramo/Classificação - Pedente
MUNICIP - Município
MICROREG - Microregião - Pendente
MESORREG - Mesorregião - Pendente
ESTADO - Estado 
CONDPAG - Condicao de pagamento
VALOR - Valor do Pedido s/Ipi
VALIPI - Valor do Pedido c/Ipi
QUANITE - Quantidade de itens
QUANPROD - Quantidade Produtos
TICKEMED - ticket médio do pedido
PERCOREP - Percentual de Comissão do Representante
VALCOREP - Valor de Comissão Representante
PERCOGES - Percentual de Comissão Gestor/Gerente
VALCOGES - Valor Comissão Gestor/Gerente
PRODUTO - Produto (se mais de 1 - MIX, senão, códigod o Produto
*/

Local _aCab := {	"Ano Base",;
			"Mês Base",;
			"Data de Emissao",;
			"Gestor/Gerente",;
			"Representante",;
			"Código Orçamento",;
			"Código Pedido",;
			"Nome Cliente",;
			"Ramo/Classificação",;
			"Regional",;
			"Município",;
			"Região",;
			"Microregião",;
			"Mesorregião",;
			"Estado",;
			"Valor do Pedido s/Ipi",;
			"Valor do Pedido c/Ipi",;
			"Total do Pedido",;
			"Quantidade de itens",;
			"Quantidade Produtos",;
			"Ticket médio do pedido",;
			"Perc. Com. do Repres.",;
			"Valor Com. do Repres.",;
			"Perc. Com. Gestor/Gerente",;
			"Valor Com. Gestor/Gerente",;
			"Produto",;
			"Data de Faturamento",;
			"Condição de Pagamento"}

Return _aCab



Static Function Planilha(nValor,nValCIpi,nCont,cProduto,nQtdPlan)



Local _nPos := aScan (_aItens , { |x| x[CODPED] == QRY->C5_NUM} )
				
/*
if _nPos > 0 
	//incrementa os valores
	//substitui o de produtos por MIX
	
	_aItens[_nPos][VALOR]   := nValor
	_aItens[_nPos][VALIPI]  := nValCIpi
	_aItens[_nPos][QUANITE] := nCont
	//_aItens[_nPos][QUANPROD] += QRY->C6_QTDENT//QRY->C6_QTDVEN
	_aItens[_nPos][QUANPROD] := nQtdPlan
	_aItens[_nPos][TICKEMED] := nValCIpi/_aItens[_nPos][QUANPROD]
	_aItens[_nPos][PRODUTO] := cProduto
	
	//20190823 (Custom) Marcelo - Ajuste para somar comissão no relatório sintético com mais de um item.
	_ipiTemp := MaFisRet(nCont,"IT_VALIPI")//20180619
	_nvaltemp := (QRY->C6_VALOR + _ipiTemp) * (QRY->C6_COMIS1/100)
    
    _comtemp := round(((_nvaltemp+_aItens[_nPos][VALCOREP])/nValCIpi)*100,2)

	_aItens[_nPos][PERCOREP] := _comtemp //QRY->C6_COMIS1
	_aItens[_nPos][VALCOREP] := nValCIpi*(_comtemp/100)
	_aItens[_nPos][PERCOGES] := QRY->C6_COMIS2
	_aItens[_nPos][VALCOGES] := nValCIpi*(QRY->C6_COMIS2/100)
	
Else
*/

	_aTmp := Array(Len(_aCab))
		
	_aTmp[ANOBASE]	:= YEAR(STOD(QRY->C5_EMISSAO))
	_aTmp[MESBASE]	:= MesExtenso(Month(STOD(QRY->C5_EMISSAO))) + "/" + cvaltochar(YEAR(STOD(QRY->C5_EMISSAO)))
	_aTmp[EMISSAO]	:= DTOC(STOD(QRY->C5_EMISSAO))
	_aTmp[GESTOR]	:= FBuscaCpo("SA3",1,xFilial("SA3")+QRY->C5_VEND2, "A3_NOME")
	_aTmp[REPRESE]	:= Alltrim(QRY->A3_NOME)
	_aTmp[CODORC]	:= QRY->C5_NUMSV
	_aTmp[CODPED]	:= QRY->C5_NUM
	_aTmp[CLIENTE]	:= Alltrim(QRY->A1_NOME)
	_aTmp[CLASSIF]	:= FBuscaCpo("SX5",1,xFilial("SX5")+ "T3" + QRY->A1_SATIV1,"X5_DESCRI")  //será utilizado campo de segumento
	
	_aTmp[REGIONAL] := FBuscaCpo("SX5",1,xFilial("SX5")+ "A2" + QRY->A1_REGIAO,"X5_DESCRI") //Campo Regiao
	_aTmp[MUNICIP]	:= Alltrim(QRY->A1_MUN)
	_aTmp[MICROREG] := Alltrim(QRY->CC2_MICREG) //Campo no CC2
	_aTmp[MESORREG] := Alltrim(QRY->CC2_MESREG) // CAmpo no CC2
	_aTmp[REGIAO]   := Alltrim(QRY->CC2_REGIAO) // CAmpo CC2
	_aTmp[ESTADO]   := QRY->A1_EST 

	_aTmp[VALOR] 	:= nValor
	_aTmp[VALIPI]	:= nValCIpi
	_aTmp[TOTPED]   :=iif(ncont==1 , nHVALFAT, 0 ) 
	_aTmp[QUANITE]	:= nCont
	_aTmp[QUANPROD] := nQtdPlan //QRY->C6_QTDENT//QRY->C6_QTDVEN
	_aTmp[TICKEMED] := nValCIpi/QRY->C6_QTDENT//QRY->C6_QTDVEN
	_aTmp[PERCOREP]	:= QRY->C6_COMIS1
	_aTmp[VALCOREP]	:= nValCIpi*(QRY->C6_COMIS1/100)
	_aTmp[PERCOGES]	:= QRY->C6_COMIS2
	_aTmp[VALCOGES]	:= nValCIpi*(QRY->C6_COMIS2/100)
	_aTmp[PRODUTO]	:= cProduto
	_aTmp[FATURAMENTO]	:= DTOC(STOD(QRY->C6_DATFAT))
	_aTmp[CONDPAG]  := FBuscaCpo("SE4",1,xFilial("SE4")+QRY->C5_CONDPAG, "E4_DESCRI")
	aADD(_aItens, _aTmp)

// Endif

Return()



// -- Perguntas SX1
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local i
	Local _j
		
   //GRUPO  ORDEM    PERGUNTA                             SPA ENG VARIAVEL   TP   TAMANHO                   DEC  PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME    
   	AADD (_aRegs, {cPerg, "01"  , "Ordenar Por"           , "" , "", "mv_ch1", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par01",  "Representante",  "",  "",  "",  "",    "Cliente",  "",      "",      "", "",      "",        "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})   	
	AADD (_aRegs, {cPerg, "02"  , "Emissão Pedido De "    , "" , "", "mv_ch2", "D", 8                       ,  0,  0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "03"  , "Emissão Pedido Até "   , "" , "", "mv_ch3", "D", 8                       ,  0,  0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})	
	AADD (_aRegs, {cPerg, "04"  , "Dt.Faturamento De "    , "" , "", "mv_ch4", "D", 8                       ,  0,  0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "05"  , "Dt.Faturamento Até "   , "" , "", "mv_ch5", "D", 8                       ,  0,  0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "06"  , "Dt.Entrega De"         , "" , "", "mv_ch6", "D", 8                       ,  0,  0,  "G", ""  , "mv_par06",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "07"  , "Dt.Entrega Até "       , "" , "", "mv_ch7", "D", 8                       ,  0,  0,  "G", ""  , "mv_par07",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "08"  , "Operação Pedido"       , "" , "", "mv_ch8", "C", 30                      ,  0,  0,  "G", "" ,  "mv_par08",  "",  "",     "",  "",  "",    "",  "",      "",      "", "",      "",        "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , "@!"})	
	//AADD (_aRegs, {cPerg, "09"  , "Cliente De "           , "" , "", "mv_ch9", "C", TamSX3("A1_COD")[01]    ,  0,  0,  "G", "IIF(EXISTBLOCK('FBVALSA1'), U_FBVALSA1('1'), .T.)"  , "mv_par09",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA1"    , ""}) 
	//AADD (_aRegs, {cPerg, "10"  , "Cliente Até "          , "" , "", "mv_cha", "C", TamSX3("A1_COD")[01]    ,  0,  0,  "G", "IIF(EXISTBLOCK('FBVALSA1'), U_FBVALSA1('1'), .T.)"  , "mv_par10",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA1"    , ""})
	AADD (_aRegs, {cPerg, "09"  , "Cliente De "           , "" , "", "mv_ch9", "C", TamSX3("A1_COD")[01]    ,  0,  0,  "G", ""  , "mv_par09",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA1AZ0"    , ""}) 
	AADD (_aRegs, {cPerg, "10"  , "Cliente Até "          , "" , "", "mv_cha", "C", TamSX3("A1_COD")[01]    ,  0,  0,  "G", ""  , "mv_par10",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA1AZ0"    , ""})
	AADD (_aRegs, {cPerg, "11"  , "Loja de "              , "" , "", "mv_chb", "C", TamSX3("A1_LOJA")[01]   ,  0,  0,  "G", ""  , "mv_par11",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})		
	AADD (_aRegs, {cPerg, "12"  , "Loja Até "             , "" , "", "mv_chc", "C", TamSX3("A1_LOJA")[01]   ,  0,  0,  "G", ""  , "mv_par12",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})			
	AADD (_aRegs, {cPerg, "13"  , "Produto De "           , "" , "", "mv_chd", "C", TamSX3("B1_COD")[01]    ,  0,  0,  "G", ""  , "mv_par13",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SB1"    , ""})
	AADD (_aRegs, {cPerg, "14"  , "Produto Até "          , "" , "", "mv_che", "C", TamSX3("B1_COD")[01]    ,  0,  0,  "G", ""  , "mv_par14",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SB1"    , ""})	
	AADD (_aRegs, {cPerg, "15"  , "Família De "           , "" , "", "mv_chd", "C", TamSX3("BP_BASE")[01]   ,  0,  0,  "G", ""  , "mv_par15",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SBP"    , ""})
	AADD (_aRegs, {cPerg, "16"  , "Família Até "          , "" , "", "mv_chg", "C", TamSX3("BP_BASE")[01]   ,  0,  0,  "G", ""  , "mv_par16",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SBP"    , ""})	
	AADD (_aRegs, {cPerg, "17"  , "Representante De "     , "" , "", "mv_chh", "C", TamSX3("A3_COD")[01]    ,  0,  0,  "G", ""  , "mv_par17",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA3"    , ""})
	AADD (_aRegs, {cPerg, "18"  , "Representante Até "    , "" , "", "mv_chi", "C", TamSX3("A3_COD")[01]    ,  0,  0,  "G", ""  , "mv_par18",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA3"    , ""})	
	AADD (_aRegs, {cPerg, "19"  , "Gestor De "            , "" , "", "mv_chj", "C", TamSX3("A3_COD")[01]    ,  0,  0,  "G", ""  , "mv_par19",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA3"    , ""})
	AADD (_aRegs, {cPerg, "20"  , "Gestor Até "           , "" , "", "mv_chk", "C", TamSX3("A3_COD")[01]    ,  0,  0,  "G", ""  , "mv_par20",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SA3"    , ""})	
	AADD (_aRegs, {cPerg, "21"  , "Estado "               , "" , "", "mv_chl", "C", 40                      ,  0,  0,  "G", ""  , "mv_par21",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","12 "    , "","", "","@!"})	
	AADD (_aRegs, {cPerg, "22"  , "Região De "            , "" , "", "mv_chm", "C", TamSX3("A1_REGIAO")[01] ,  0,  0,  "G", ""  , "mv_par22",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","A2 "    , ""})
	AADD (_aRegs, {cPerg, "23"  , "Região Até "           , "" , "", "mv_chn", "C", TamSX3("A1_REGIAO")[01] ,  0,  0,  "G", ""  , "mv_par23",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","A2 "    , ""})	
	AADD (_aRegs, {cPerg, "24"  , "Natureza De "          , "" , "", "mv_cho", "C", TamSX3("A1_NATUREZ")[01],  0,  0,  "G", ""  , "mv_par24",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SED"    , ""})
	AADD (_aRegs, {cPerg, "25"  , "Natureza Até "         , "" , "", "mv_chp", "C", TamSX3("A1_NATUREZ")[01],  0,  0,  "G", ""  , "mv_par25",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SED"    , ""})
	AADD (_aRegs, {cPerg, "26"  , "Cód. Município De "    , "" , "", "mv_chq", "C", TamSX3("A1_COD_MUN")[01] ,  0,  0,  "G", ""  , "mv_par26",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","CC2604"    , ""})
	AADD (_aRegs, {cPerg, "27"  , "Cód. Município Até "   , "" , "", "mv_chr", "C", TamSX3("A1_COD_MUN")[01] ,  0,  0,  "G", ""  , "mv_par27",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","CC2604"    , ""})	
	AADD (_aRegs, {cPerg, "28"  , "Sit. Ped. Aprovaçao"   , "" , "", "mv_chs", "C", 30                      ,  0,  0,  "G", "" ,  "mv_par28",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",        "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SZ4"    , ""})
	AADD (_aRegs, {cPerg, "29"  , "Sit. Ped. Faturamento" , "" , "", "mv_cht", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par29",  "Todos",    "",  "",  "",  "", "Em Aberto",  "",      "",      "", "",      "C/Resídio Eliminado",    "",       "",  "",  "",     "Faturado Total",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})	
	AADD (_aRegs, {cPerg, "30"  , "Sit. Ped. Comissão"    , "" , "", "mv_chu", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par30",  "Todos",    "",  "",  "",  "", "Liberados",  "",      "",      "", "",      "Aprovados",    "",       "",  "",  "",     "Bloqueados",    "",    "",  "",  "",   "Reprovados",    "",        "", "",""    , ""})		
	AADD (_aRegs, {cPerg, "31"  , "Quanto a Estoque"      , "" , "", "mv_chv", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par31",  "Atualiza",    "",  "",  "",  "", "Não Atualiza",  "",      "",      "", "",      "Ambos",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "32"  , "Quanto a Financeiro"   , "" , "", "mv_chx", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par32",  "Gera Financeiro",    "",  "",  "",  "", "Não Gera Financeiro",  "",      "",      "", "",      "Ambos",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "33"  , "Salta Pg. p/ Cli./Repres." , "" , "", "mv_chz", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par33",  "Sim",    "",  "",  "",  "", "Não",  "",      "",      "", "",      "",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "34"  , "Modelo"                , "" , "", "mv_chw", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par34",  "Sintético",    "",  "",  "",  "", "Analitico",  "",      "",      "", "",      "",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "35"  , "Contribuinte de ICMS"  , "" , "", "mv_chy", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par35",  "Ambos",    "",  "",  "",  "", "Sim",  "",      "",      "", "",      "Nao",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "36"  , "Gerar planilha Excel " , "" , "", "mv_c0y", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par36",  "Sim",    "",  "",  "",  "", "Nao",  "",      "",      "", "",      "",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "37"  , "Mostra pedidos fornec." , "" , "", "mv_c0y", "C", 1                       ,  0,  0,  "C", "" ,  "mv_par37",  "Sim",    "",  "",  "",  "", "Nao",  "",      "",      "", "",      "",    "",       "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})

	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	
	SX1->(DbSetOrder(1))

	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		// Função nao no Protheus 12
		//PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return
