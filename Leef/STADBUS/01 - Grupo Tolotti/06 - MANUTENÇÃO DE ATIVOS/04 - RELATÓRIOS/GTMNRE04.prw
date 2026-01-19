#include "totvs.ch"
#include "protheus.ch"
#Include "TopConn.ch"
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GTMNRE04     ∫ Autor ≥ DARIO JR	       ∫ Data ≥	  17/12/18∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Relatorio Personalizado de Ordens de ServiÁo Abertas		  ∫±± 
±±?       	                                         	                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Analista  ≥ Data	   ≥Manutencao Efetuada                              ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±∫          ≥  /  /   ≥                                                  ∫±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
/*{Protheus.doc} GTMNRE04
Relatorio Personalizado de Ordens de ServiÁo Abertas.
@type function
@author DARIO JR
@since 18/12/2018
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

USER FUNCTION	GTMNRE04()
	Private	cPerg	:=	"GTMNRE04  "
	//	ParametrizaÁ„o do RelatÛrio
	ValidPerg(cPerg)
	Pergunte(cPerg,.F.)
	//	ExecuÁ„o do RelatÛrio
	oReport := REPORTDEF()
	oReport:PrintDialog()
RETURN
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	MONTAGEM DO RELAT”RIO	*/
STATIC FUNCTION	REPORTDEF()
	Local oReport	:= NIL
	Local oSect1	:= NIL	//	RESUMO DOS TOTALIZADORES DE ORDENS DE SERVI«O (ABERTAS / FINALIZADAS (15 DIAS) / CANCELADAS (15 DIAS))
	Local oSect2	:= NIL	//	VIS√O POR UNIDADE (MUNICÕPIO OU FILIAL) (C.CUSTOS SINT…TICO DE 4 DÕGITOS	/	C”DIGO DA FILIAL)
	Local oSect2_1	:= NIL	//	DETALHAMENTO 1 DAS O.S. ABERTAS POR C.CUSTO (TOTALIZA O.S./CUSTOS APONTADOS, POR FROTA-OPERA«√O-MUNICÕPIO)
							//	Esta seÁ„o depende do par‚metro '07' (Lista O.S. por Municipio?) para ser apresentada (MV_PAR07 = 1 ('Sim'))
/*
//	Local oSect2_2	:= NIL	//	DETALHAMENTO 2 DAS O.S. ABERTAS POR C.CUSTO E FROTA (INFORMA«’ES DO VEÕCULO - TOTALIZA O.S./CUSTOS APONTADOS)
							//	Esta seÁ„o depende do par‚metro '08' (Lista O.S. Ab. por Frota?) para ser apresentada (MV_PAR08 = 1 ('Sim'))
//	Local oSect2_3	:= NIL	//	DETALHAMENTO 3 DAS O.S. ABERTAS POR C.CUSTO, FROTA ,O.S. (INFORMA«’ES DA O.S. - INCLUSIVE OBS. - AGRUPA POR SERVI«O)
							//	Esta seÁ„o depende do par‚metro '09' (Detalhamento O.S Abertas?) para ser apresentada (MV_PAR09 = 1 ('Sim'))
//	Local oSect2_4	:= NIL	//	DETALHAMENTO 4 DAS O.S. ABERTAS POR C.CUSTO, FROTA ,O.S., INSUMOS (DADOS DO INSUMO, NF, TÕTULO)
							//	Esta seÁ„o depende do par‚metro '10' (Detalhamento dos Insumos?) para ser apresentada (MV_PAR10 = 1 ('Sim'))
*/
	Local oSect3	:= NIL	//	VIS√O POR FROTA
	Local oSect3_1	:= NIL	//	DETALHAMENTO 1 DAS O.S. ABERTAS FROTA (TOTALIZA O.S./CUSTOS APONTADOS, POR FROTA, INDEPENDENTE DO CENTRO DE CUSTOS)
							//	Esta seÁ„o depende dos par‚metros '07' (Lista O.S. por Municipio?) e '08' (Lista O.S. Ab. por Frota?).
							//	Para ser apresentada (MV_PAR07 = 2 ('N„o') E MV_PAR08 = 1 ('Sim'))
/*
//	Local oSect3_2	:= NIL	//	DETALHAMENTO 2 DAS O.S. ABERTAS POR FROTA (INFORMA«’ES DO VEÕCULO - TOTALIZA O.S./CUSTOS APONTADOS)

//	Local oSect3_3	:= NIL	//	DETALHAMENTO 3 DAS O.S. ABERTAS POR FROTA ,O.S. (INFORMA«’ES DA O.S. - INCLUSIVE OBS. - AGRUPA POR SERVI«O)
							//	Esta seÁ„o depende do par‚metro '09' (Detalhamento O.S Abertas?) para ser apresentada (MV_PAR09 = 1 ('Sim'))
//	Local oSect3_4	:= NIL	//	DETALHAMENTO 4 DAS O.S. ABERTAS POR FROTA ,O.S., INSUMOS (DADOS DO INSUMO, NF, TÕTULO)
							//	Esta seÁ„o depende do par‚metro '10' (Detalhamento dos Insumos?) para ser apresentada (MV_PAR10
*/
	Local oBreak

	oReport := TReport():New(	"GTMNRE04","POSI«√O DAS ORDENS DE SERVI«O DE MANUTEN«√O",cPerg,{|oReport| PrintReport(oReport)},;
	"POSI«√O DAS ORDENS DE SERVI«O DE MANUTEN«√O.")
	oReport:HideParamPage()
	oReport:SetLandscape()     	
	oReport:SetTotalInLine(.F.)
	//
	oSect1:= TRSection():New( oReport,"TOTAIS",{"STJ"},,.F.,.F. )
	oSect1:SetTotalInLine( .F. )
	oSect1:CellBorder( 5,.T. )
	//
	oSect2:= TRSection():New( oReport,"TOTAL DE OS ABERTAS POR MUNICÕPIO",{"STJ"},,.F.,.F.,"TOTAL: ",,,.T.,.T. )
	oSect2:SetTotalInLine( .T. )
	oSect2:CellBorder( 5,.T. )
	//
	oSect3:= TRSection():New( oReport,"TOTAL DE OS ABERTAS POR FROTA",{"STJ"},,.F.,.F.,"TOTAL: ",,,.T.,.T. )
	oSect3:SetTotalInLine( .T. )
	oSect3:CellBorder( 5,.T. )

	//
	If MV_PAR07	=	1	//	Lista O.S. por Municipio?
		oSect2_1:= TRSection():New( oReport,"LISTAGEM DAS OS ABERTAS POR MUNICÕPIO",{"STJ"},,.F.,.F.,"TOTAL: ",,,.T.,.T. )
		oSect2_1:SetTotalInLine( .T. )
		oSect2_1:CellBorder( 5,.T. )
	EndIf
	//
	If MV_PAR07	=	2	.And.	MV_PAR08	=	1	//	//	N„o Lista O.S. por Municipio E Lista O.S. Ab. por Frota
		oSect3_1:= TRSection():New( oSect2_1,"LISTAGEM DAS O.S. ABERTAS POR C.CUSTO E FROTA ",{"STJ"},,.F.,.F.,"TOTAL: ",,,.T.,.T. )
		oSect3_1:SetTotalInLine( .T. )
		oSect3_1:CellBorder( 5,.T. )
	EndIf
	//
	/*
	If MV_PAR09	=	1	//	Detalhamento O.S Abertas?
		oSect2_3:= TRSection():New( oSect2_2,"LISTAGEM DAS O.S. ABERTAS POR C.CUSTO E FROTA ",{"STJ"},,.F.,.F.,"TOTAL: ",,,.T.,.T. )
		oSect2_3:SetTotalInLine( .T. )
		oSect2_3:CellBorder( 5,.T. )
	EndIf
	//
	If MV_PAR10	=	1	//	Detalhamento dos Insumos?
		oSect2_4:= TRSection():New( oSect2_3,"LISTAGEM DAS O.S. ABERTAS POR C.CUSTO E FROTA ",{"STJ"},,.F.,.F.,"TOTAL: ",,,.T.,.T. )
		oSect2_4:SetTotalInLine( .T. )
		oSect2_4:CellBorder( 5,.T. )
	EndIf
	*/

	//-----------------------------------------------------------------------------------------------
	//	SE«√O 1 - RESUMO
	TRCell():new( oSect1, "QRY_DESCRI"			,"QRY",'DESCRIC«√O'			,"@E 999,999"					,100					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,			,,.T.)
	TRCell():new( oSect1, "QRY_QUANT"			,"QRY",'QUANTIDADE'			,"@E 999,999"					,009					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,			,,.T.)
	oSect1:SetPageBreak( .F. )
	//-----------------------------------------------------------------------------------------------
	//	SE«√O 2 - VIS√O POR CENTRO DE CUSTOS
	If	Substring(cFilAnt,1,2)	=	'02'	
		//	SE«√O 2 - TOTAL DE ORDENS DE SERVI«O ABERTAS(POR MUNICÕPIO)
		TRCell():new(oSect2, "QRY_MUN"			, "QRY",'MUNICIPIO'			,PesqPict('CTT',"CTT_DESC01")	,TamSX3("CTT_DESC01")[1],.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	Else
		//	SE«√O 2 - TOTAL DE ORDENS DE SERVI«O ABERTAS(POR FILIAL)
		TRCell():new(oSect2, "QRY_FILIAL"		, "QRY",'FILIAL'			,PesqPict('STJ',"TJ_FILIAL")	,TamSX3("TJ_FILIAL")[1]	,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	EndIf
	//TRCell():new( oSect2, "QRY_OPERACAO"		, "QRY",'OPERACAO'			,PesqPict('CTT',"CTT_DESC01")	,TamSX3("CTT_DESC01")[1],.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	TRCell():new( oSect2, "QRY_QUANT"			, "QRY",'QUANTIDADE'		,"@E 999,999"					,009					,.F.,,'CENTER',.T.,'CENTER',,5	,.T.,CLR_HGRAY	,,	)
	//TRCell():new( oSect2, "QRY_OS"				, "QRY",'OS MAIS ANTIGA'	,PesqPict('STJ',"TJ_ORDEM")		,TamSX3("TJ_ORDEM")[1]	,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	//TRCell():new( oSect2, "QRY_DATA"			, "QRY",'DATA'				,								,010					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	//TRCell():new( oSect2, "QRY_FROTA"			, "QRY",'FROTA'				,PesqPict('STJ',"TJ_CODBEM")	,008					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	//TRCell():new( oSect2, "QRY_OBS"				, "QRY",'OBSERVACOES DA OS'	,'@!'							,080					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
	oSect2:SetPageBreak( .F. )
	If MV_PAR07	=	1	//	Lista O.S. por Municipio?
		//-----------------------------------------------------------------------------------------------
		//	SE«√O 2.1 - LISTAGEM DAS ORDENS DE SERVI«O ABERTAS POR CENTRO DE CUSTOS
		TRCell():new(oSect2_1, "QRY_MUN"		, "QRY",'MUNICIPIO'			,PesqPict('CTT',"CTT_DESC01")	,TamSX3("CTT_DESC01")[1],.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_OPERACAO"	, "QRY",'OPERACAO'			,PesqPict('CTT',"CTT_DESC01")	,TamSX3("CTT_DESC01")[1],.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_FROTA"		, "QRY",'FROTA'				,PesqPict('STJ',"TJ_CODBEM")	,TamSX3("T9_CODBEM")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_DESCRI"		, "QRY",'DESCRICAO'			,PesqPict('STJ',"T9_NOME")		,TamSX3("T9_NOME")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_O.S."		, "QRY",'O.S.'				,PesqPict('STJ',"TJ_ORDEM")		,006					,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_SERVICO"	, "QRY",'SERVICO'			,PesqPict('ST4',"T4_NOME")		,TamSX3("T4_NOME")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_DATAOS"		, "QRY",'DATA INCLUSAO OS'	,								,010					,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_OBS"		, "QRY",'OBSERVACOES DA OS'	,'@!'							,080					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_1, "QRY_CUSTOOS"	, "QRY",'CUSTO ATUAL'		,'9,999,999.99'					,010					,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		oSect2_1:SetPageBreak( .T. )
	EndIf

	If MV_PAR07	=	2	.And.	MV_PAR08	=	1	//	//	N„o Lista O.S. por Municipio E Lista O.S. Ab. por Frota
		//-----------------------------------------------------------------------------------------------
		//	SE«√O 3.1 - LISTAGEM DAS ORDENS DE SERVI«O ABERTAS POR FROTA
		TRCell():new(oSect3_1, "QRY_FROTA"		, "QRY",'FROTA'				,PesqPict('STJ',"TJ_CODBEM")	,TamSX3("T9_CODBEM")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_DESCRI"		, "QRY",'DESCRICAO'			,PesqPict('STJ',"T9_NOME")		,TamSX3("T9_NOME")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_MUN"		, "QRY",'MUNICIPIO'			,PesqPict('CTT',"CTT_DESC01")	,TamSX3("CTT_DESC01")[1],.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_OPERACAO"	, "QRY",'OPERACAO'			,PesqPict('CTT',"CTT_DESC01")	,TamSX3("CTT_DESC01")[1],.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_O.S."		, "QRY",'O.S.'				,PesqPict('STJ',"TJ_ORDEM")		,006					,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_SERVICO"	, "QRY",'SERVICO'			,PesqPict('ST4',"T4_NOME")		,TamSX3("T4_NOME")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_DATAOS"		, "QRY",'DATA INCLUSAO OS'	,								,010					,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_OBS"		, "QRY",'OBSERVACOES DA OS'	,'@!'							,080					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect3_1, "QRY_CUSTOOS"	, "QRY",'CUSTO ATUAL'		,'9,999,999.99'					,010					,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		oSec31:SetPageBreak( .F. )
	EndIf
/*********************************************************************************************************************/
/************************************************CORRIGIR*************************************************************/
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/************************************************CORRIGIR*************************************************************/
/*********************************************************************************************************************/
/*
	If MV_PAR09	=	1
		//-----------------------------------------------------------------------------------------------
		//	SE«√O 2.2 - DETALHAMENTO DAS ORDENS DE SERVI«O ABERTAS
		TRCell():new(oSect2_2, "QRY_PRODUTO"	, "QRY",'PRODUTO'			,PesqPict('SB1',"B1_COD")		,TamSX3("B1_COD")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_DESCRICAO"	, "QRY",'DESCRICAO'			,PesqPict('SB1',"B1_DESC")		,040					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_QUANT"		, "QRY",'QUANT'				,PesqPict('STL',"TL_QUANTID")	,TamSX3("TL_QUANTID")[1],	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_UNIDADE"	, "QRY",'UNIDADE'			,PesqPict('STL',"TL_UNIDADE")	,TamSX3("TL_UNIDADE")[1],	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_CUSTO"		, "QRY",'CUSTO'				,PesqPict('STL',"TL_CUSTO")		,TamSX3("TL_CUSTO")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_ARMAZEM"	, "QRY",'ARMAZEM'			,PesqPict('STL',"TL_LOCAL")		,TamSX3("TL_LOCAL")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_FORNECEDOR"	, "QRY",'FORNECEDOR'		,PesqPict('STL',"TL_FORNEC")	,TamSX3("TL_FORNEC")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_LOJA"		, "QRY",'LOJA'				,PesqPict('STL',"TL_LOJA")		,TamSX3("TL_LOJA")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_NOME"		, "QRY",'NOME'				,PesqPict('SA2',"A2_NOME")		,040					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		oSec31:SetPageBreak( .F. )
	EndIf

	If MV_PAR10	=	1
		//-----------------------------------------------------------------------------------------------
		//	SE«√O 2.2 - DETALHAMENTO DOS INSUMOS DAS ORDENS DE SERVI«O ABERTAS
		TRCell():new(oSect2_2, "QRY_PRODUTO"	, "QRY",'PRODUTO'			,PesqPict('SB1',"B1_COD")		,TamSX3("B1_COD")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_DESCRICAO"	, "QRY",'DESCRICAO'			,PesqPict('SB1',"B1_DESC")		,040					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_QUANT"		, "QRY",'QUANT'				,PesqPict('STL',"TL_QUANTID")	,TamSX3("TL_QUANTID")[1],	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_UNIDADE"	, "QRY",'UNIDADE'			,PesqPict('STL',"TL_UNIDADE")	,TamSX3("TL_UNIDADE")[1],	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_CUSTO"		, "QRY",'CUSTO'				,PesqPict('STL',"TL_CUSTO")		,TamSX3("TL_CUSTO")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_ARMAZEM"	, "QRY",'ARMAZEM'			,PesqPict('STL',"TL_LOCAL")		,TamSX3("TL_LOCAL")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_FORNECEDOR"	, "QRY",'FORNECEDOR'		,PesqPict('STL',"TL_FORNEC")	,TamSX3("TL_FORNEC")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_LOJA"		, "QRY",'LOJA'				,PesqPict('STL',"TL_LOJA")		,TamSX3("TL_LOJA")[1]	,	,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		TRCell():new(oSect2_2, "QRY_NOME"		, "QRY",'NOME'				,PesqPict('SA2',"A2_NOME")		,040					,.F.,,'CENTER',.T.,'CENTER',,	,.T.,CLR_HGRAY	,,	)
		oSec31:SetPageBreak( .F. )
	EndIf
/*********************************************************************************************************************/
/************************************************CORRIGIR*************************************************************/
/*********************************************************************************************************************/

	oReport:SetTotalInLine( .F. )

RETURN oReport
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	IMPRESS√O	*/
STATIC FUNCTION	PRINTREPORT(oReport)
	Local cQry		:=	""
	Local oSect1 :=	oReport:Section(1)
	Local oSect2 :=	oReport:Section(2)
	Local oSect3 :=	oReport:Section(3)
	Local oSec2_1	:=	oSect2:Section(1)
	Local oSec3_1	:=	oSect3:Section(1)
	Local cOsObs	:=	""
	Local cPrintObs	:=	""
	Local aMaisAnt	:=	{}
	Local aItensOs	:=	{}
	/*
	If MV_PAR07	=	1
		oSect2_1 :=	oReport:Section(3)
		If MV_PAR08	=	1
			oSec31	:=	oSect2_1:Section(1)
		EndIf
	EndIf
	*/
	//-----------------------------------------------------------------------------------------------
	//	SE«√O 1 - TOTAIS
	cQry := GTMNRE041(1)
	//Fecha arquivo tempor·rio
	If Select("QRY") <> 0
		DbSelectArea("QRY")
		QRY->(dbCloseArea())
	EndIf
	//	Cria arquivo tempor·rio
	TCQUERY cQry NEW ALIAS "QRY"	
	dbSelectArea("QRY")
	QRY->(dbGoTop())	
	Count to nCount
	oReport:SetMeter(nCount)	
	QRY->(dbGoTop())	
	While ! QRY->(Eof())
		If oReport:Cancel()
			MsgAlert("Impress„o cancelada pelo usu·rio.")
			Exit
		EndIf
		oSect1:Init()
		oReport:IncMeter()
		IncProc("SE«√O 1 - TOTAIS ")
		aAdd(oSect1:Cell("QUANT"	):aFormatCond, {"QRY->QUANT > 100 " ,CLR_YELLOW,})
		oSect1:Cell("QUANT"):SetValue(QRY->QUANT)
		oSect1:Printline()
		QRY->(dbSkip()) 				 		 		 				
	Enddo
	oReport:FatLine()
	oSect1:Finish()
	oReport:SkipLine( 01 )
	//-----------------------------------------------------------------------------------------------
	//	SE«√O 2 - TOTAL DE ORDENS DE SERVI«O ABERTAS(POR CENTRO DE CUSTOS)
	cQry := GTMNRE041(2)
	//Fecha arquivo tempor·rio
	If Select("QRY") <> 0
		DbSelectArea("QRY")
		QRY->(dbCloseArea())
	EndIf
	//	Cria arquivo tempor·rio
	TCQUERY cQry NEW ALIAS "QRY"	
	dbSelectArea("QRY")
	QRY->(dbGoTop())	
	Count to nCount
	oReport:SetMeter(nCount)	
	QRY->(dbGoTop())
	While ! QRY->(Eof())
		If oReport:Cancel()
			MsgAlert("Impress„o cancelada pelo usu·rio.")
			Exit
		EndIf
		oSect2:Init()
		oReport:IncMeter()
		aAdd(oSect2:Cell("OPERACAO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
		aAdd(oSect2:Cell("QUANT"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
		aAdd(oSect2:Cell("OS"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
		aAdd(oSect2:Cell("DATA"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
		aAdd(oSect2:Cell("FROTA"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
		aAdd(oSect2:Cell("OBS"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
		aAdd(oSect2:Cell("OPERACAO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
		aAdd(oSect2:Cell("QUANT"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
		aAdd(oSect2:Cell("OS"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
		aAdd(oSect2:Cell("DATA"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
		aAdd(oSect2:Cell("FROTA"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
		aAdd(oSect2:Cell("OBS"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
		If	Substring(cFilAnt,1,2)	=	'02'
			IncProc("SE«√O 2 - TOTAL DE ORDENS DE SERVI«O ABERTAS(POR CENTRO DE CUSTOS) ")
			aAdd(oSect2:Cell("MUNICIPIO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2:Cell("MUNICIPIO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			oSect2:Cell("MUNICIPIO"):SetValue(QRY->MUNICIPIO)
		Else
			IncProc("SE«√O 2 - TOTAL DE ORDENS DE SERVI«O ABERTAS(POR CENTRO FILIAL) ")
			aAdd(oSect2:Cell("FILIAL"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2:Cell("FILIAL"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			oSect2:Cell("FILIAL"):SetValue(QRY->FILIAL)
		EndIf
		oSect2:Cell("OPERACAO"):SetValue(QRY->OPERACAO)
		oSect2:Cell("QUANT"):SetValue(QRY->QUANT)
		cQry1		:=	GTMNRE041(21,QRY->CCUSTO)
 		aMaisAnt	:=	{}
		aMaisAnt	:=	U_Qry2Array(cQry1)
		If Len(aMaisAnt) > 0
			For nI := 1 To Len(aMaisAnt)
				oSect2:Cell("OS MAIS ANTIGA"):SetValue( aMaisAnt[ nI,1 ])
				oSect2:Cell("DATA"):SetValue(STOD( aMaisAnt[ nI,2 ] ))
				oSect2:Cell("FROTA"):SetValue( aMaisAnt[ nI,3 ])
				//	Busca ObservaÁıes da OS
				cOsObs	:=	Posicione("STJ",1,xFilial("STJ") + aMaisAnt[ nI,1 ],"TJ_OBSERVA")
					For nXi := 1 To MLCount(cOsObs,080)
						If !Empty(MLCount(cOsObs,080))
							If !Empty( AllTrim( MemoLine( cOsObs,080,nXi ) ) )
								If !Empty(cPrintObs)
									cPrintObs	+=	" " + AllTrim( MemoLine( cOsObs,080,nXi ) )
								Else
									cPrintObs	:=	AllTrim( MemoLine( cOsObs,080,nXi ) )
								EndIf
							EndIf
						EndIf
					Next nXi
				oSect2:Cell("OBSERVACOES DA OS"):SetValue( cPrintObs )
				cPrintObs	:=	""
			Next
		EndIf
		oSect2:Printline()
		//oReport:ThinLine()
		QRY->(dbSkip()) 				 		 		 				
	Enddo
	oSect2:Finish()
	oReport:FatLine()
	oReport:SkipLine( 01 )
	If MV_PAR07	=	1
		//-----------------------------------------------------------------------------------------------
		//	SE«√O 3 - LISTAGEM DAS ORDENS DE SERVI«O ABERTAS POR CENTRO DE CUSTOS
		cQry := GTMNRE041(3)
		//Fecha arquivo tempor·rio
		If Select("QRY") <> 0
			DbSelectArea("QRY")
			QRY->(dbCloseArea())
		EndIf
		//	Cria arquivo tempor·rio
		TCQUERY cQry NEW ALIAS "QRY"	
		dbSelectArea("QRY")
		QRY->(dbGoTop())	
		Count to nCount
		oReport:SetMeter(nCount)	
		QRY->(dbGoTop())	
		While ! QRY->(Eof())
			If oReport:Cancel()
				MsgAlert("Impress„o cancelada pelo usu·rio.")
				Exit
			EndIf
			oSect2_1:Init()
			oReport:IncMeter()
			IncProc("SE«√O 3 - LISTAGEM DAS ORDENS DE SERVI«O ABERTAS ")
			aAdd(oSect2_1:Cell("OPERACAO"			):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("O.S."				):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("FROTA"				):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("SERVICO"			):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("DATAOS"			):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("DATAFIM"			):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("OBSERVACOES DA OS"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
			aAdd(oSect2_1:Cell("OPERACAO"			):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			aAdd(oSect2_1:Cell("O.S."				):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			aAdd(oSect2_1:Cell("FROTA"				):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			aAdd(oSect2_1:Cell("SERVICO"			):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			aAdd(oSect2_1:Cell("DATAOS"			):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			aAdd(oSect2_1:Cell("DATAFIM"			):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			aAdd(oSect2_1:Cell("OBSERVACOES DA OS"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
			If	Substring(cFilAnt,1,2)	=	'02'
				aAdd(oSect2_1:Cell("MUNICIPIO"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
				aAdd(oSect2_1:Cell("MUNICIPIO"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
				oSect2_1:Cell("MUNICIPIO"	):SetValue(QRY->MUNICIPIO)
			Else
				aAdd(oSect2_1:Cell("FILIAL"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
				aAdd(oSect2_1:Cell("FILIAL"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
				oSect2_1:Cell("FILIAL"	):SetValue(QRY->FILIAL)
			EndIf
			oSect2_1:Cell("OPERACAO"	):SetValue(QRY->OPERACAO)
			oSect2_1:Cell("O.S."		):SetValue(QRY->ORDEM)
			oSect2_1:Cell("FROTA"		):SetValue(QRY->FROTA)
			oSect2_1:Cell("SERVICO"	):SetValue(QRY->SERVICO)
			oSect2_1:Cell("DATAOS"		):SetValue(STOD(QRY->DATAOS))
			oSect2_1:Cell("DATAFIM"	):SetValue(STOD(QRY->DATAFIM))
			//	Busca ObservaÁıes da OS
			cOsObs	:=	Posicione("STJ",1,xFilial("STJ") + QRY->ORDEM,"TJ_OBSERVA")
				For nXi := 1 To MLCount(cOsObs,080)
					If !Empty(MLCount(cOsObs,080))
						If !Empty( AllTrim( MemoLine( cOsObs,080,nXi ) ) )
							If !Empty(cPrintObs)
								cPrintObs	+=	" " + AllTrim( MemoLine( cOsObs,080,nXi ) )
							Else
								cPrintObs	:=	AllTrim( MemoLine( cOsObs,080,nXi ) )
							EndIf
						EndIf
					EndIf
				Next nXi
			oSect2_1:Cell("OBSERVACOES DA OS"):SetValue( cPrintObs )
			cPrintObs	:=	""
			oSect2_1:Printline()
			If MV_PAR08	=	1
				//-----------------------------------------------------------------------------------------------
				//	SE«√O 3.1 - LISTAGEM DOS INSUMOS APLICADOS NAS ORDENS DE SERVI«O
				cQry1 := GTMNRE041(31,QRY->ORDEM)
				aItensOs	:=	{}
				aItensOs	:=	U_Qry2Array(cQry1)
				If Len(aItensOs) > 0
					For nI := 1 To Len(aItensOs)
						oSec31:Init()
						oReport:IncMeter()
						IncProc("SE«√O 3.1 - LISTAGEM DOS INSUMOS APLICADOS NAS ORDENS DE SERVI«O")
						aAdd(oSect2_1:Cell("PRODUTO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("DESCRICAO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("QUANT"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("UNIDADE"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("CUSTO"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("ARMAZEM"	):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("FORNECEDOR"):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("LOJA"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("NOME"		):aFormatCond, {"MOD(QRY->NUMLIN,2) == 0 " ,CLR_WHITE,})
						aAdd(oSect2_1:Cell("PRODUTO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("DESCRICAO"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("QUANT"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("UNIDADE"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("CUSTO"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("ARMAZEM"	):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("FORNECEDOR"):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("LOJA"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						aAdd(oSect2_1:Cell("NOME"		):aFormatCond, {"MOD(QRY->NUMLIN,2) <> 0 " ,CLR_HGRAY,})
						oSec31:Cell("PRODUTO"		):SetValue( aItensOs[ nI,1 ])
						oSec31:Cell("DESCRICAO"		):SetValue( aItensOs[ nI,2 ])
						oSec31:Cell("QUANT"			):SetValue( aItensOs[ nI,3 ])
						oSec31:Cell("UNIDADE"		):SetValue(	aItensOs[ nI,4 ])	
						oSec31:Cell("CUSTO"			):SetValue(	aItensOs[ nI,5 ])								
						oSec31:Cell("ARMAZEM"		):SetValue(	aItensOs[ nI,6 ])
						oSec31:Cell("FORNECEDOR"	):SetValue(	aItensOs[ nI,7 ])	
						oSec31:Cell("LOJA"			):SetValue(	aItensOs[ nI,8 ])
						oSec31:Cell("NOME"			):SetValue(	aItensOs[ nI,9 ])
						oSec31:Printline()
					Next
					oSec31:Finish()
				EndIf
				//-----------------------------------------------------------------------------------------------
			EndIf
			QRY->(dbSkip())
			//oReport:ThinLine() 				 		 		 				
		Enddo
		oSect2_1:Finish()
	EndIf
	oReport:FatLine()
	oReport:SkipLine( 01 )
RETURN
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	LEVANTAMENTO DOS DADOS	*/
STATIC FUNCTION	GTMNRE041( nTipo,cParam1 )
	Local cQuery := ""
	Local _cEnt := Chr(13) + Chr(10)
	DO CASE
		CASE	nTipo	=	1
			//-----------------------------------------------------------------------------------------------
			//	SE«√O 1 - TOTAL DAS ORDENS DE SERVI«O ABERTAS
			cQuery	:=	"	SELECT		COUNT(TJ_ORDEM)				AS	'QUANT'	" + _cEnt
			cQuery	+=	"	FROM		"	+	RetSqlName("STJ") + _cEnt
			cQuery	+=	"	WHERE		TJ_FILIAL					>=	'" + MV_PAR01 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_FILIAL					<=	'" + MV_PAR02 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					>=	'" + MV_PAR03 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					<=	'" + MV_PAR04 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					>=	'" + MV_PAR05 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					<=	'" + MV_PAR06 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_SITUACA					=	'L'	" + _cEnt
			cQuery	+=	"	AND			TJ_TERMINO					=	'N'	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("STJ")	+	".D_E_L_E_T_			=	''	" + _cEnt
		CASE	nTipo	=	2
			//-----------------------------------------------------------------------------------------------
			//	SE«√O 2 - TOTAL DE ORDENS DE SERVI«O ABERTAS(POR CENTRO DE CUSTOS)
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	:=	"	SELECT		ROW_NUMBER() OVER(ORDER BY	COUNT(TJ_ORDEM) DESC,CTT_MUN.CTT_DESC01,CTT_SER.CTT_DESC01) as 'NUMLIN',	" + _cEnt
				cQuery	+=	"				RTRIM(CTT_MUN.CTT_DESC01)	AS	'MUNICIPIO'		,	" + _cEnt
			Else
				cQuery	:=	"	SELECT		ROW_NUMBER() OVER(ORDER BY	TJ_FILIAL,COUNT(TJ_ORDEM) DESC,CTT_SER.CTT_DESC01) as 'NUMLIN',	" + _cEnt
				cQuery	+=	"				TJ_FILIAL					AS	'FILIAL'		,	" + _cEnt
			EndIf
			cQuery	+=	"				RTRIM(CTT_SER.CTT_DESC01)	AS	'OPERACAO'		,	" + _cEnt
			cQuery	+=	"				TJ_CCUSTO					AS	'CCUSTO'		,	" + _cEnt
			cQuery	+=	"				COUNT(TJ_ORDEM)				AS	'QUANT'				" + _cEnt
			cQuery	+=	"	FROM		"	+	RetSqlName("STJ") + _cEnt
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("CTT")	+	"	AS	CTT_MUN	" + _cEnt
				cQuery	+=	"	ON			CTT_MUN.CTT_FILIAL		=	SUBSTRING(TJ_FILIAL,1,2)	" + _cEnt
				cQuery	+=	"	AND			CTT_MUN.CTT_CUSTO		=	SUBSTRING(TJ_CCUSTO,1,4)	" + _cEnt
			EndIf
			cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("CTT")	+	"	AS	CTT_SER	" + _cEnt
			cQuery	+=	"	ON			CTT_SER.CTT_FILIAL			=	SUBSTRING(TJ_FILIAL,1,2)	" + _cEnt
			cQuery	+=	"	AND			CTT_SER.CTT_CUSTO			=	TJ_CCUSTO	" + _cEnt
			cQuery	+=	"	WHERE		TJ_FILIAL					>=	'" + MV_PAR01 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_FILIAL					<=	'" + MV_PAR02 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					>=	'" + MV_PAR03 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					<=	'" + MV_PAR04 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					>=	'" + MV_PAR05 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					<=	'" + MV_PAR06 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_SITUACA					=	'L'	" + _cEnt
			cQuery	+=	"	AND			TJ_TERMINO					=	'N'	" + _cEnt
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	+=	"	AND			CTT_MUN.D_E_L_E_T_			=	''	" + _cEnt
			EndIf
			cQuery	+=	"	AND			CTT_SER.D_E_L_E_T_			=	''	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=	''	" + _cEnt
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	+=	"	GROUP BY	CTT_MUN.CTT_DESC01,CTT_SER.CTT_DESC01,TJ_CCUSTO	" + _cEnt
				cQuery	+=	"	ORDER BY	QUANT DESC,CTT_MUN.CTT_DESC01,CTT_SER.CTT_DESC01	" + _cEnt
			Else
				cQuery	+=	"	GROUP BY	TJ_FILIAL,CTT_SER.CTT_DESC01,TJ_CCUSTO	" + _cEnt
				cQuery	+=	"	ORDER BY	TJ_FILIAL,QUANT DESC,CTT_SER.CTT_DESC01	" + _cEnt
			EndIf
		CASE	nTipo	=	21
			//-----------------------------------------------------------------------------------------------
			//	SE«√O 2.1 - ORDEM DE SERVI«O ABERTA MAIS ANTIGA (POR CENTRO DE CUSTOS)
			cQuery	:=	"	SELECT		TOP 1 TJ_ORDEM							AS	'OS'		,	" + _cEnt
			cQuery	+=	"				TJ_DTORIGI								AS	'DATA'		,	" + _cEnt
			cQuery	+=	"				TJ_CODBEM								AS	'FROTA'			" + _cEnt
			cQuery	+=	"	FROM		"	+	RetSqlName("STJ") + _cEnt
			cQuery	+=	"	WHERE		TJ_FILIAL					>=	'" +	MV_PAR01	+ "'	" + _cEnt
			cQuery	+=	"	AND			TJ_FILIAL					<=	'" +	MV_PAR02	+ "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					>=	'" +	cParam1		+ "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					<=	'" +	cParam1		+ "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					>=	'" +	MV_PAR05	+ "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					<=	'" +	MV_PAR06	+ "'	" + _cEnt
			cQuery	+=	"	AND			TJ_SITUACA					=	'L'	" + _cEnt
			cQuery	+=	"	AND			TJ_TERMINO					=	'N'	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=	''	" + _cEnt
		CASE	nTipo	=	3	//.Or.	nTipo	=	4
			//-----------------------------------------------------------------------------------------------
			//	SE«√O 3 - LISTAGEM DAS ORDENS DE SERVI«O ABERTAS
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	:=	"	SELECT		ROW_NUMBER() OVER(ORDER BY	CTT_MUN.CTT_DESC01,CTT_SER.CTT_DESC01) as 'NUMLIN',	" + _cEnt
				cQuery	+=	"				RTRIM(CTT_MUN.CTT_DESC01)	AS	'MUNICIPIO'		,	" + _cEnt
			Else
				cQuery	:=	"	SELECT		ROW_NUMBER() OVER(ORDER BY	TJ_FILIAL,CTT_SER.CTT_DESC01) as 'NUMLIN',	" + _cEnt
				cQuery	+=	"				TJ_FILIAL					AS	'FILIAL'		,	" + _cEnt
			EndIf
			cQuery	+=	"				RTRIM(CTT_SER.CTT_DESC01)	AS	'OPERACAO'		,	" + _cEnt
			cQuery	+=	"				TJ_ORDEM					AS	'ORDEM'			,	" + _cEnt
			cQuery	+=	"				TJ_CODBEM					AS	'FROTA'			,	" + _cEnt
			cQuery	+=	"				TJ_CCUSTO					AS	'CCUSTO'		,	" + _cEnt
			cQuery	+=	"				T4_NOME						AS	'SERVICO'		,	" + _cEnt
			cQuery	+=	"				TJ_DTORIGI					AS	'DATAOS'		,	" + _cEnt
			cQuery	+=	"				TJ_DTMRFIM					AS	'DATAFIM'			" + _cEnt
			cQuery	+=	"	FROM		"	+	RetSqlName("STJ") + _cEnt
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("CTT")	+	"	AS	CTT_MUN	" + _cEnt
				cQuery	+=	"	ON			CTT_MUN.CTT_FILIAL		=	SUBSTRING(TJ_FILIAL,1,2)	" + _cEnt
				cQuery	+=	"	AND			CTT_MUN.CTT_CUSTO		=	SUBSTRING(TJ_CCUSTO,1,4)	" + _cEnt
			EndIf
			cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("CTT")	+	"	AS	CTT_SER	" + _cEnt
			cQuery	+=	"	ON			CTT_SER.CTT_FILIAL			=	SUBSTRING(TJ_FILIAL,1,2)	" + _cEnt
			cQuery	+=	"	AND			CTT_SER.CTT_CUSTO			=	TJ_CCUSTO	" + _cEnt
			cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("ST4") + _cEnt
			cQuery	+=	"	ON			T4_SERVICO					=	TJ_SERVICO	" + _cEnt
			cQuery	+=	"	WHERE		TJ_FILIAL					>=	'" + MV_PAR01 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_FILIAL					<=	'" + MV_PAR02 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					>=	'" + MV_PAR03 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CCUSTO					<=	'" + MV_PAR04 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					>=	'" + MV_PAR05 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_CODBEM					<=	'" + MV_PAR06 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_SITUACA					=	'L'	" + _cEnt
			cQuery	+=	"	AND			TJ_TERMINO					=	'N'	" + _cEnt
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	+=	"	AND			CTT_MUN.D_E_L_E_T_			=	''	" + _cEnt
			EndIf
			cQuery	+=	"	AND			CTT_SER.D_E_L_E_T_			=	''	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("STJ") + ".D_E_L_E_T_	=	''	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("ST4") + ".D_E_L_E_T_	=	''	" + _cEnt
			If	Substring(cFilAnt,1,2)	=	'02'
				cQuery	+=	"	ORDER BY	CTT_MUN.CTT_DESC01,CTT_SER.CTT_DESC01	" + _cEnt
			Else
				cQuery	+=	"	ORDER BY	TJ_FILIAL,CTT_SER.CTT_DESC01	" + _cEnt
			EndIf
			//-----------------------------------------------------------------------------------------------
		CASE	nTipo	=	31
			//-----------------------------------------------------------------------------------------------
			//	SE«√O 3.1 - ORDEM DE SERVI«O ABERTA MAIS ANTIGA (POR CENTRO DE CUSTOS)
			cQuery	:=	"	SELECT		ROW_NUMBER() OVER(ORDER BY	TL_SEQRELA) as 'NUMLIN',	" + _cEnt
			cQuery	+=	"				TL_CODIGO					AS	'PRODUTO'		,	" + _cEnt
			cQuery	+=	"				SUBSTRING(B1_DESC,1,80)		AS	'DESCRICAO'		,	" + _cEnt
			cQuery	+=	"				TL_QUANTID					AS	'QUANT'			,	" + _cEnt
			cQuery	+=	"				TL_UNIDADE					AS	'UNIDADE'		,	" + _cEnt
			cQuery	+=	"				TL_CUSTO					AS	'CUSTO'			,	" + _cEnt
			cQuery	+=	"				TL_LOCAL					AS	'ARMAZEM'		,	" + _cEnt
			cQuery	+=	"				TL_DTINICI					AS	'DATAAPLIC.'	,	" + _cEnt
			cQuery	+=	"				TL_FORNEC					AS	'FORNECEDOR'	,	" + _cEnt
			cQuery	+=	"				TL_LOJA						AS	'LOJA'			,	" + _cEnt
			cQuery	+=	"				A2_NOME						AS	'NOME'				" + _cEnt	
			cQuery	+=	"	FROM		"	+	RetSqlName("STJ") + _cEnt
			cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("STL") + _cEnt
			cQuery	+=	"	ON			TL_FILIAL					=	TJ_FILIAL	" + _cEnt
			cQuery	+=	"	AND			TL_ORDEM					=	TJ_ORDEM	" + _cEnt
			cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("SB1") + _cEnt
			cQuery	+=	"	ON			B1_COD						=	TL_CODIGO	" + _cEnt
			cQuery	+=	"	LEFT JOIN	"	+	RetSqlName("SA2") + _cEnt
			cQuery	+=	"	ON			A2_COD						=	TL_FORNEC	" + _cEnt
			cQuery	+=	"	AND			A2_LOJA						=	TL_LOJA		" + _cEnt
			cQuery	+=	"	WHERE		TJ_FILIAL					>=	'" + MV_PAR01 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_FILIAL					<=	'" + MV_PAR02 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_ORDEM					=	'" + cParam1 + "'	" + _cEnt
			cQuery	+=	"	AND			TJ_SITUACA					=	'L'	" + _cEnt
			cQuery	+=	"	AND			TJ_TERMINO					=	'N'	" + _cEnt
			cQuery	+=	"	AND			TL_SEQRELA					<>	0	" + _cEnt
			cQuery	+=	"	AND			TL_TIPOREG					=	'P'	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("STJ") + ".D_E_L_E_T_	=	''	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("STL") + ".D_E_L_E_T_	=	''	" + _cEnt
			cQuery	+=	"	AND			"	+	RetSqlName("SB1") + ".D_E_L_E_T_	=	''	" + _cEnt
			cQuery	+=	"	ORDER BY	TL_SEQRELA	" + _cEnt

			//-----------------------------------------------------------------------------------------------
	END CASE
RETURN(cQuery)

/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	VALIDA PAR¬METROS NO SX1 - DICION¡RIO DE PERGUNTAS	*/
STATIC FUNCTION	VALIDPERG()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	/*	Perguntas
	MV_PAR01	-	Filial Inicial
	MV_PAR02	-	Filial Final
	MV_PAR03	-	Centro de Custos Inicial	
	MV_PAR04	-	Centro de Custos Final
	MV_PAR05	-	Bem Inicial
	MV_PAR06	-	Bem Final
	*/
	//				GRUPO		ORDEM		PERGUNTA						SPA		ENG 	VARIAVEL	 	TP		TAM		DEC		PRES	GSC	  VALID		VAR01	   DEF01 DEFSPA	  DEFENG  CNT01	 VAR02    DEF02	 DEFSPA2 DEFENG2  CNT02	  VAR03	  DEF03	 DEFSPA3 DEFENG3  CNT03	  VAR04	  DEF04	 DEFSPA4 DEFENG4  CNT04   VAR05	  DEF05	 DEFSPA5 DEFENG5  CNT05		F3			PYME
	AADD(_aRegs,{	cPerg	,	"01"	,	"Filial Inicial"			,	""	,	""	,	"mv_ch1"	,	"C"	,	06	,	0	,	0	,	"G"	,	""	,	"mv_par01",  ""	 ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"SM0"	,	""	})
	AADD(_aRegs,{	cPerg	,	"02"	,	"Filial Final"				,	""	,	""	,	"mv_ch2"	,	"C"	,	06	,	0	,	0	,	"G"	,	""	,	"mv_par02",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"SMO"	,	""	})				
	AADD(_aRegs,{	cPerg	,	"03"	,	"Centro de Custos Inicial"	,	""	,	""	,	"mv_ch3"	,	"C"	,	09	,	0	,	0	,	"G"	,	""	,	"mv_par03",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"CTT"	,	""	})
	AADD(_aRegs,{	cPerg	,	"04"	,	"Centro de Custos Final"	,	""	,	""	,	"mv_ch4"	,	"C"	,	09	,	0	,	0	,	"G"	,	""	,	"mv_par04",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"CTT"	,	""	})
	AADD(_aRegs,{	cPerg	,	"05"	,	"Bem Inicial"				,	""	,	""	,	"mv_ch5"	,	"C"	,	16	,	0	,	0	,	"G"	,	""	,	"mv_par05",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"ST9"	,	""	})
	AADD(_aRegs,{	cPerg	,	"06"	,	"Bem Final"					,	""	,	""	,	"mv_ch6"	,	"C"	,	16	,	0	,	0	,	"G"	,	""	,	"mv_par06",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"ST9"	,	""	})		
	AADD(_aRegs,{	cPerg	,	"07"	,	"Lista O.S. por Municipio?",	""	,	""	,	"mv_ch7"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par07","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"08"	,	"Lista O.S. Ab. por Frota?"	,	""	,	""	,	"mv_ch8"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par08","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"09"	,	"Detalhamento O.S Abertas?"	,	""	,	""	,	"mv_ch9"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par09","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"10"	,	"Detalhamento dos Insumos?"	,	""	,	""	,	"mv_chA"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par10","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Informe a filial inicial.               ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Informe a filial final.                 ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Informe o Centro de Custos Inicial.     ", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Informe o Centro de Custos final.       ", "                                        ", "                                        "}})
	AADD(_aHelp, {"05", {"Informe o Bem Inicial.                  ", "                                        ", "                                        "}})
	AADD(_aHelp, {"06", {"Informe o Bem final.                    ", "                                        ", "                                        "}})	
	AADD(_aHelp, {"07", {"Inform se deseja visualizar			  ", "a relaÁ„o de ordens de serviÁo abertas  ", "                                        "}})
	AADD(_aHelp, {"08", {"Inform se deseja detalhar 			  ", "a relaÁ„o de ordens de serviÁo abertas  ", "                                        "}})
	dbSelectArea("SX1")
	dbsetOrder(1)
	dbGoTop()
	For _i := 1 to Len(_aRegs)		
		If !dbSeek(cPerg+_aRegs[_i,2])
			Reclock("SX1",.T.)
			For _j := 1 to FCount()
				//Grava os dados do array nos campos, menos CNT e PRESEL.
				If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
					FieldPut(_j,_aRegs[_i,_j])
				Endif
			Next
			MsUnlock()
		Else
			Reclock("SX1",.F.)
			For _j := 1 to FCount()
				//Grava os dados do array nos campos, menos CNT e PRESEL.
				If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
					FieldPut(_j,_aRegs[_i,_j])
				Endif
			Next
			MsUnlock()
		EndIf
	Next
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next
Return
/*********************************************************************************************************************/