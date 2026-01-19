#include "totvs.ch"
#include "protheus.ch"
#Include "TopConn.ch"
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GTMNCO01     ∫ Autor ≥ DARIO JR	       ∫ Data ≥	  10/04/19∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Consulta Personalizada de Custos do Bem					  ∫±± 
±±?       	                                         	                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Analista  ≥ Data	   ≥Manutencao Efetuada                               ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±∫          ≥  /  /   ≥                                                  ∫±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
/*{Protheus.doc} GTMNCO01
Consulta Personalizada de Custos do Bem.
@type function
@author DARIO JR
@since 10/04/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

USER FUNCTION	GTMNCO01()
	Local	cArqTrb		:=	""
	Local	cIndice1	:=	""
	Local	cIndice2	:=	""
	Local	cIndice3	:=	""
	Local	i
	Private	oBrowse
	Private	aRotina		:=	MenuDef()
	Private	cCadastro	:=	"CONSULTA CUSTOS DO BEM"
	Private	aCampos		:=	{}
	Private	aSeek		:=	{}
	Private	aDados		:=	{}
	Private	aValores	:=	{}
	Private	aFilter		:=	{}
	Private	cPerg		:=	"GTMNCO01"
	//	Campos da Tabela tempor·ria
	Aadd(aCampos,{ "TRB_FROTA"	,	"C"	,	16	,	0 })	//	CODIGO DO BEM
	Aadd(aCampos,{ "TRB_KMPERC"	,	"N"	,	6	,	0 })	//	KM PERCORRIDO
	Aadd(aCampos,{ "TRB_CUSMN"	,	"N"	,	14	,	2 })	//	CUSTO COM MANUTEN«√O
	Aadd(aCampos,{ "TRB_MDMNKM"	,	"N"	,	14	,	2 })	//	CUSTO MNT/KM
	Aadd(aCampos,{ "TRB_CUSAB"	,	"N"	,	14	,	2 })	//	CUSTO COM ABASTECIMENTOS
	Aadd(aCampos,{ "TRB_MDABKM"	,	"N"	,	14	,	2 })	//	CUSTO COM ABASTECIMENTOS/KM
	Aadd(aCampos,{ "TRB_CUSLC"	,	"N"	,	14	,	2 })	//	CUSTO COM LICENCIALMENTO
	Aadd(aCampos,{ "TRB_MDTOKM"	,	"N"	,	14	,	2 })	//	CUSTO TOTAL/KM
	//	Verifica duplicidade do arquivo tempor·rio
	If	( Select("TRB") <> 0 )
		dbSelectArea("TRB")
	EndIf
	//	CriaÁ„o do arquivo tempor·rio
	cArqTrb	:=	CriaTrab( aCampos,.T. )
	//	DefiniÁ„o dos Õndices do arquivo tempor·rio
	cIndice1:= Left( cIndice1,5 ) + Right( cIndice1,2 ) + "A"
 	If File( cIndice1+OrdBagExt() )
		FErase( cIndice1+OrdBagExt() )
	EndIf
	// CriaÁ„o e abertura da tabela tempor·ria
	//dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)
	aDadosQry := GTMNCO011()
	dbUseArea(.T.,'TOPCONN',aDadosQry,"TRB",Nil,.F.)
	//CriaÁ„o dos indices tempor·rios
	IndRegua("TRB", cIndice1, "TRB_FROTA"	,,, "FROTA...")
	dbClearIndex()
	dbSetIndex(cIndice1+OrdBagExt())
	/*
	//popular a tabela
	aDadosQry := GTMNCO011()	
	For nDados = 1	To	Len( aDadosQry )
		aadd(aValores,{ aDadosQry[ nDados,01 ] })	//	CODIGO DO BEM
		aadd(aValores,{ aDadosQry[ nDados,06 ] })	//	KM PERCORRIDO
		aadd(aValores,{ aDadosQry[ nDados,07 ] })	//	CUSTO COM MANUTEN«√O
		aadd(aValores,{ aDadosQry[ nDados,08 ] })	//	CUSTO MNT/KM
		aadd(aValores,{ aDadosQry[ nDados,10 ] })	//	CUSTO COM ABASTECIMENTOS
		aadd(aValores,{ aDadosQry[ nDados,12 ] })	//	CUSTO COM ABASTECIMENTOS/KM
		aadd(aValores,{ aDadosQry[ nDados,13 ] })	//	CUSTO COM LICENCIALMENTO
		aadd(aValores,{ aDadosQry[ nDados,14 ] })	//	CUSTO TOTAL/KM
	Next
	For	i = 1	To	Len(aValores)
		If	RecLock( "TRB",.T. )
			TRB_FROTA	:=	aValores[ i,1 ]
			TRB_KMPERC	:=	aValores[ i,2 ]
			TRB_CUSMN	:=	aValores[ i,3 ]
			TRB_MDMNKM	:=	aValores[ i,4 ]
			TRB_CUSAB	:=	aValores[ i,5 ]
			TRB_MDABKM	:=	aValores[ i,6 ]
			TRB_CUSLC	:=	aValores[ i,7 ]
			TRB_MDTOKM	:=	aValores[ i,8 ]
			MsUnlock()
		EndIf
	Next
	*/
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	//	Campos de Pesquisa
	aAdd( aSeek,{ "FROTA"	,	{{ "","C",16,0,"TRB_FROTA","@!" }},1,.T. } )
	//	Campos para Filtro
	aAdd( aFilter,{ "TRB_FROTA","FROTA","C",16,0,"@!" }	)
	//	Montagem da Browse
	oBrowse	:=	FWmBrowse():New()
	oBrowse:SetAlias( "TRB" )
	oBrowse:SetDescription( cCadastro )
	oBrowse:SetSeek( .T.,aSeek )
	oBrowse:SetTemporary( .T. )
	oBrowse:SetLocate()
	oBrowse:SetUseFilter( .T. )
	oBrowse:SetDBFFilter( .T. )
	oBrowse:SetFilterDefault( "" )
	oBrowse:SetFieldFilter( aFilter )
	oBrowse:DisableDetails()
	//Legenda da grade, È obrigatÛrio carregar antes de montar as colunas
	//oBrowse:AddLegend("TR_ST=='A'","GREEN" 	,"Grupo Administradores")
	//oBrowse:AddLegend("TR_ST=='C'","BLUE"  	,"Grupo Cont·bil")
	//oBrowse:AddLegend("TR_ST=='R'","RED"  	,"Grupo RH")
	//Detalhes das colunas que ser„o exibidas
	oBrowse:SetColumns(MontaColunas("TRB_FROTA"	,"FROTA"		,01,"@!"			,0,016,0))
	oBrowse:SetColumns(MontaColunas("TRB_KMPERC","KM_PERC"		,02,"@E99,999.99"	,2,014,2))
	oBrowse:SetColumns(MontaColunas("TRB_CUSMN"	,"CUSTO_MANUT"	,03,"@E99,999.99"	,2,014,2))
	oBrowse:SetColumns(MontaColunas("TRB_MDMNKM","$$_MNT/KM"	,04,"@E99,999.99"	,2,014,2))
	oBrowse:SetColumns(MontaColunas("TRB_CUSAB"	,"CUSTO_ABAST"	,05,"@E99,999.99"	,2,014,2))
	oBrowse:SetColumns(MontaColunas("TRB_MDABKM","$$_ABAST/KM"	,06,"@E99,999.99"	,2,014,2))
	oBrowse:SetColumns(MontaColunas("TRB_CUSLC"	,"CUSTO_LICENC"	,07,"@E99,999.99"	,2,014,2))
	oBrowse:SetColumns(MontaColunas("TRB_MDTOKM","$$_LIC/KM"	,08,"@E99,999.99"	,2,014,2))	
	oBrowse:Activate()
	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		TRB->(DbCloseArea())
		delTabTmp('TRB')
    	dbClearAll()
	Endif

RETURN( Nil )
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	MONTAGEM DAS COLUNAS	*/
STATIC FUNCTION	MONTACOLUNAS( cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal )
	Local	aColumn
	Local	bData 	:= {||}
	Default	nAlign 	:= 1
	Default	nSize 	:= 20
	Default	nDecimal:= 0
	Default	nArrData:= 0
	
	
	
	If nArrData > 0
		bData := &("{||" + cCampo +"}") //&("{||oBrowse:DataArray[oBrowse:At(),"+STR(nArrData)+"]}")
	EndIf
	
	/* Array da coluna
	[n][01] TÌtulo da coluna
	[n][02] Code-Block de carga dos dados
	[n][03] Tipo de dados
	[n][04] M·scara
	[n][05] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
	[n][06] Tamanho
	[n][07] Decimal
	[n][08] Indica se permite a ediÁ„o
	[n][09] Code-Block de validaÁ„o da coluna apÛs a ediÁ„o
	[n][10] Indica se exibe imagem
	[n][11] Code-Block de execuÁ„o do duplo clique
	[n][12] Vari·vel a ser utilizada na ediÁ„o (ReadVar)
	[n][13] Code-Block de execuÁ„o do clique no header
	[n][14] Indica se a coluna est· deletada
	[n][15] Indica se a coluna ser· exibida nos detalhes do Browse
	[n][16] OpÁıes de carga dos dados (Ex: 1=Sim, 2=N„o)
	*/
	aColumn := {cTitulo,bData,,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return {aColumn}

/*********************************************************************************************************************/
/*********************************************************************************************************************/
 /*	MONTAGEM DO MENU DA ROTINA	*/
Static Function MenuDef()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	Local aRotina1 := {}
	
	//AADD(aRotina1, {"Consulta Produto"	, "MATC050()"		, 0, 6, 0, Nil })
	//AADD(aRotina1, {"Legenda"			, "U_EXEM992L"		, 0,11, 0, Nil })
	
	AADD(aRotina, {"Pesquisar"			, "PesqBrw"			, 0, 1, 0, .T. })
	//AADD(aRotina, {"Visualizar"			, "U_EXEM992I"		, 0, 2, 0, .F. })
	
	//AADD(aRotina, {"Incluir"			, "U_EXEM992I"		, 0, 3, 0, Nil })
	//AADD(aRotina, {"Alterar"			, "U_EXEM992I"		, 0, 4, 0, Nil })
	//AADD(aRotina, {"Excluir"			, "U_EXEM992I"		, 0, 5, 3, Nil })
	
	//AADD(aRotina, {"Mais aÁıes..."    	, aRotina1                   , 0, 4, 0, Nil }      )
	
Return( aRotina )



/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*********************************************************************************************************************/



/*	
	//	ParametrizaÁ„o do RelatÛrio
	ValidPerg(cPerg)
	Pergunte(cPerg,.F.)
	//	ExecuÁ„o do RelatÛrio
	oReport := REPORTDEF()
	oReport:PrintDialog()
*/
	
RETURN


/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	MONTAGEM DO RELAT”RIO	*/
STATIC FUNCTION	REPORTDEF()
	Local oReport	:= NIL
	Local oSection	:= NIL	//	RESUMO DOS TOTALIZADORES DE CUSTOS DO BEM
	Local oBreak

	oReport := TReport():New(	"GTMNRE05","CUSTOS DO BEM",cPerg,{|oReport| PrintReport(oReport)},;
	"CUSTOS DO BEM.")
	oReport:HideParamPage()
	oReport:SetLandscape()     	
	oReport:SetTotalInLine(.F.)
	//
	oSection:= TRSection():New( oReport,"TOTAIS",{"QRY"},,.F.,.F. )
	oSection:SetTotalInLine( .F. )
	oSection:CellBorder( 5,.T. )

	//-----------------------------------------------------------------------------------------------
	//	SE«√O 1 - RESUMO
	TRCell():new( oSection,"QRY_FROTA"			,"QRY",'FROTA'			,"@!"			,006,.F.,,'CENTER',.T.,'CENTER',,,.T.,,,.T.)
	If MV_PAR07	=	1
		TRCell():new( oSection,"QRY_ANO"			,"QRY",'ANO'			,"9999"			,004,.F.,,'CENTER',.T.,'CENTER',,,.T.,,,.T.)
		TRCell():new( oSection,"QRY_MES"			,"QRY",'MES'			,"@!"			,009,.F.,,'CENTER',.T.,'CENTER',,,.T.,,,.T.)
	EndIf
	TRCell():new( oSection,"QRY_CUSTOMNTKM"	,"QRY",'CUSTO_MNT/KM'	,"@E 99.999,99"	,009,.F.,,'CENTER',.T.,'CENTER',,,.T.,,,.T.)
	TRCell():new( oSection,"QRY_CUSTOCMBKM"	,"QRY",'CUSTO_ABAST/KM'	,"@E 99.999,99"	,009,.F.,,'CENTER',.T.,'CENTER',,,.T.,,,.T.)
	TRCell():new( oSection,"QRY_CUSTOTOTAL"	,"QRY",'CUSTO_TOTAL/KM'	,"@E 99.999,99"	,009,.F.,,'CENTER',.T.,'CENTER',,,.T.,,,.T.)
	oSect1:SetPageBreak( .F. )
	//-----------------------------------------------------------------------------------------------
	oReport:SetTotalInLine( .F. )

RETURN oReport
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	IMPRESS√O	*/
STATIC FUNCTION	PRINTREPORT(oReport)
	Local cQry		:=	""
	Local oSection :=	oReport:Section(1)
	//-----------------------------------------------------------------------------------------------
	//	SE«√O 1 - RESUMO
	cQry := GTMNCO011()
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
		IncProc("SE«√O 1 - RESUMO "		)
		oSection:Cell("QRY_FROTA"		):SetValue(QRY->QUANT		)
		oSection:Cell("QRY_ANO"			):SetValue(QRY->D1_FILIAL	)
		oSection:Cell("QRY_MES"			):SetValue(QRY->D1_TES		)
		oSection:Cell("QRY_CUSTOMNTKM"	):SetValue(QRY->F4_FINALID	)
		oSection:Cell("QRY_CUSTOCMBKM"	):SetValue(QRY->F4_ESTOQUE	)
		oSection:Cell("QRY_CUSTOTOTAL"	):SetValue(QRY->D1_DOC		)
		oSect1:Printline()
		QRY->(dbSkip()) 				 		 		 				
	Enddo
	oReport:FatLine()
	oSect1:Finish()
	oReport:SkipLine( 01 )
RETURN
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	DEFINI«√O DOS PAR¬METROS	*/
STATIC FUNCTION	GTMNCO011()
	Local cQry		:=	""
	Local cCodBem	:=	""
	Local nBens		:=	0
	Local nPer		:=	0
	Local dDataAtu	:=	StoD("20160131")
	Local dDataFim	:=	LastDate( dDataBase )
	Local lFim		:=	.F.
	Local aPeriodo	:=	{}
	Local aBens		:=	{}
	Local aDadosBem	:=	{}
	Local aDados	:=	{}
	//	DEFINE OS PERÕODOS
	If	MV_PAR11	=	'1'	//	Detalhamento por perÌodos
		If	Empty( MV_PAR07 )	//	Se o Par‚metro 'DE ANOMES' est· vazio, faz o detalhamento desde o inÌcio das movimentaÁıes
			While	!lFim
				Aadd(aPeriodo,{ Substr( DtoS( dDataAtu ),1,6 ) + "%" })
				dDataAtu	:=	MonthSum( dDataAtu,1 )
				Alert("dDataAtu")
				If	Empty( MV_PAR08 )	//	Se o Par‚metro 'ATE ANOMES' est· vazio, faz o detalhamento atÈ a data atual
					If	dDataAtu	=	LastDate( dDataBase )
						lFim	:=	.T.
					EndIf
				Else					//	Se o Par‚metro 'ATE ANOMES' est· preenchido, faz o detalhamento atÈ o inÌcio do perÌodo informado
					dDataFim	:=	LastDate( StoD( MV_PAR08 + "01" ) )
					If	dDataAtu	=	dDataFim
						lFim	:=	.T.
					EndIf
				EndIf
			EndDo
		Else					//	Se o Par‚metro 'DE ANOMES' est· preenchido, faz o detalhamento desde o inÌcio do perÌodo informado
			dDataAtu	:=	StoD( MV_PAR07 + "01" )
			While	!lFim
				Aadd(aPeriodo,{ DtoS( dDataAtu ) + "%" })
				dDataAtu	:=	MonthSum( dDataAtu,1 )
				If	Empty( MV_PAR08 )	//	Se o Par‚metro 'ATE ANOMES' est· vazio, faz o detalhamento atÈ a data atual
					If	dDataAtu	=	LastDate( dDataBase )
						lFim	:=	.T.
					EndIf
				Else					//	Se o Par‚metro 'ATE ANOMES' est· preenchido, faz o detalhamento atÈ o inÌcio do perÌodo informado
					dDataFim	:=	LastDate( StoD( MV_PAR08 + "01" ) )
					If	dDataAtu	=	dDataFim
						lFim	:=	.T.
					EndIf
				EndIf
			EndDo
		EndIf
	Else
		While	!lFim
			Aadd(aPeriodo,{ DtoS( dDataAtu ) + "%" })
			dDataAtu	:=	MonthSum( dDataAtu,1 )
			If	dDataAtu	=	LastDate( dDataBase )
				lFim	:=	.T.
			EndIf
		EndDo	
	EndIf
	//	DEFINE OS BENS
	/*
	cQry	:=	"	SELECT	T9_CODBEM							"
	cQry	+=	"	FROM	" + RetSqlName("ST9") + "			"
	cQry	+=	"	WHERE	T9_FILIAL	=	'" + cFilAnt + "'	"
	cQry	+=	"	AND		T9_CATBEM	=	'4'					"
	cQry	+=	"	AND		T9_SITBEM	=	'A'					"
	cQry	+=	"	AND		D_E_L_E_T_	=	''					"
	aBens := U_Qry2Array(cQry)	
	nCount	:=	Len( aBens )
	*/
	//	EXECUTA LEVANTAMENTO DOS DADOS
	/*
	For nBens = 1	To	Len( aBens )
		cCodBem	:=	aBens[ nBens,1 ]
		For	nPer = 1	To	Len( aPeriodo )	
			cDeData	:=	aPeriodo[ nPer,1 ]
			cAteData:=	aPeriodo[ nPer,2 ]
			aDadosBem	:=	GTMNCO012(cCodBem,cDeData,cAteData)
			If	!Empty( aDadosBem )	
				Aadd( aDados,aDadosBem )
			EndIF
		Next nPer
	Next nBens
	*/
	aDados	:=	GTMNCO012(cCodBem,cDeData,cAteData)
RETURN( aDados )
/*********************************************************************************************************************/
/*********************************************************************************************************************/
/*	LEVANTAMENTO DOS DADOS	*/
STATIC FUNCTION	GTMNCO012(cCodBem,cDeData,cAteData)
Local cQry		:=	""
Local aDadosBem	:=	""
	Alert("cCodBem: " + cCodBem )
	Alert("cDeData: " + cDeData )
	Alert("cAteData: " + cAteData )
	If	Empty( cCodBem )	.And.	Empty( cDeData )	.And.	Empty( cAteData )
		cQry	:=	"	------------------------------------------------------------------------------------	"
		cQry	+=	"	SELECT	*																				"
		cQry	+=	"	FROM	DW..ZZGTMNCO01																	"
		Return( cQry )
	Else
		Alert("!")
		cQry	:=	"	------------------------------------------------------------------------------------	"
		cQry	+=	"	--	CRIA AS VARI¡VEIS DA CONSULTA														"
		cQry	+=	"	DECLARE	@FILIAL varchar(6),																"
		cQry	+=	"			@CODBEM varchar(15),															"
		cQry	+=	"			@DE_ANOMES varchar(8),															"
		cQry	+=	"			@ATE_ANOMES varchar(8)															"
		cQry	+=	"	------------------------------------------------------------------------------------	"
		cQry	+=	"	------------------------------------------------------------------------------------	"
		cQry	+=	"	--	SETA VALOR INICIAL PARA AS VARI¡VEIS												"
		cQry	+=	"	SET		@FILIAL =	'" + cFilAnt + "'													"
		cQry	+=	"	SET		@CODBEM =	('" + cCodBem + "')													"
		cQry	+=	"	SET		@DE_ANOMES =	'" + cDeData + "'						 						"
		cQry	+=	"	SET		@ATE_ANOMES =	'" + cAteData + "'												"
		cQry	+=	"	------------------------------------------------------------------------------------	"
		cQry	+=	"	--	EXECUTA CONSULTA																									"
		cQry	+=	"	SELECT	DISTINCT                                                                                                        "
		cQry	+=	"			CADBEM.T9_CODBEM													AS	'FROTA'					,				"
		cQry	+=	"			--SUBSTRING(@DE_ANOMES,1,4)											AS	'ANO'					,				"
		cQry	+=	"			--SUBSTRING(@DE_ANOMES,5,2)											AS	'M S'					,				"
		cQry	+=	"			KMINI.KM_INI														AS	'KM_INI'				,				"
		cQry	+=	"			KMFIM.KM_FIM														AS	'KM_FIM'				,				"
		cQry	+=	"			(KMFIM.KM_FIM-KMINI.KM_INI)											AS	'KM_PERCORRIDO'			,				"
		cQry	+=	"			CUSTOMNT.CUSTO														AS	'CUSTO_MNT_PERIODO'		,				"
		cQry	+=	"			IIf((KMFIM.KM_FIM - KMINI.KM_INI) <> 0,	ROUND((	CUSTOMNT.CUSTO	+	                                            "
		cQry	+=	"															PNEUS_MNT.CUSTO	+		                                        "
		cQry	+=	"															LAV_MNT.CUSTO	+                                               "
		cQry	+=	"															LUB_MNT.CUSTO	+                                               "
		cQry	+=	"															COMB_MNT.CUSTO)	/                                               "
		cQry	+=	"														(	KMFIM.KM_FIM	-                                               "	
		cQry	+=	"															KMINI.KM_INI),2	),                                              "
		cQry	+=	"														(	CUSTOMNT.CUSTO	+                                               "
		cQry	+=	"															PNEUS_MNT.CUSTO	+                                               "
		cQry	+=	"															LAV_MNT.CUSTO	+                                               "
		cQry	+=	"															LUB_MNT.CUSTO	+                                               "
		cQry	+=	"															COMB_MNT.CUSTO))	AS	'CUSTO_MNT/KM'			,				"
		cQry	+=	"			CUSTOABAST.QTD_ABAST												AS	'LITRAGEM_PERIODO'		,		        "
		cQry	+=	"			CUSTOABAST.CUSTO_ABAST												AS	'CUSTO_ABAST_PERIODO'	,               "
		cQry	+=	"			IIf((	KMFIM.KM_FIM - KMINI.KM_INI) <> 0			,															"
		cQry	+=	"					ROUND( (	KMFIM.KM_FIM - KMINI.KM_INI )	/															"
		cQry	+=	"								CUSTOABAST.QTD_ABAST , 2	),0	)				AS	'MEDIA_KM/LITROS'		,				"
		cQry	+=	"			IIf((KMFIM.KM_FIM - KMINI.KM_INI) <> 0				,															"
		cQry	+=	"					ROUND(	CUSTOABAST.CUSTO_ABAST				/															"
		cQry	+=	"						(	KMFIM.KM_FIM - KMINI.KM_INI	),2	)	,															"
		cQry	+=	"							CUSTOABAST.CUSTO_ABAST				)				AS	'CUSTO_ABAST/KM'		,				"
		cQry	+=	"																															"
		cQry	+=	"			CUSTOLIC.CUSTO														AS	'CUSTO_LICENCIAMENTO'	,				"
		cQry	+=	"																															"
		cQry	+=	"			IIf((KMFIM.KM_FIM - KMINI.KM_INI) <> 0,	ROUND((	CUSTOMNT.CUSTO	+												"
		cQry	+=	"															PNEUS_MNT.CUSTO	+												"
		cQry	+=	"															LAV_MNT.CUSTO	+												"
		cQry	+=	"															LUB_MNT.CUSTO	+												"
		cQry	+=	"															COMB_MNT.CUSTO)	/												"
		cQry	+=	"														(	KMFIM.KM_FIM	-												"
		cQry	+=	"															KMINI.KM_INI),2	),												"
		cQry	+=	"														(	CUSTOMNT.CUSTO	+												"
		cQry	+=	"															PNEUS_MNT.CUSTO	+												"
		cQry	+=	"															LAV_MNT.CUSTO	+												"
		cQry	+=	"															LUB_MNT.CUSTO	+												"
		cQry	+=	"															COMB_MNT.CUSTO))+												"
		cQry	+=	"													ROUND((	CUSTOLIC.CUSTO)	/												"
		cQry	+=	"														(	KMFIM.KM_FIM	-												"
		cQry	+=	"															KMINI.KM_INI),2	)+												"
		cQry	+=	"			IIf((KMFIM.KM_FIM - KMINI.KM_INI) <> 0,																			"
		cQry	+=	"										ROUND(	CUSTOABAST.CUSTO_ABAST			/											"
		cQry	+=	"											(	KMFIM.KM_FIM - KMINI.KM_INI),2),											"
		cQry	+=	"												CUSTOABAST.CUSTO_ABAST)			AS	'CUSTO_TOTAL/KM'						"
		cQry	+=	"			FROM	" + RetSqlName("ST9") +  "						AS	CADBEM			,									"
		cQry	+=	"			--	KM INICIAL																									"
		cQry	+=	"			------------------------------------------------------------													"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT	TOP	1	KMINI.TP_POSCONT	AS	'KM_INI'																"
		cQry	+=	"			FROM			" + RetSqlName("STP") +  "	AS	KMINI															"
		cQry	+=	"			WHERE			KMINI.TP_FILIAL		=	@FILIAL																	"
		cQry	+=	"			AND				KMINI.TP_CODBEM		=	@CODBEM																	"
		cQry	+=	"			AND				KMINI.TP_DTLEITU	>=	@DE_ANOMES																"
		cQry	+=	"			AND				KMINI.TP_DTLEITU	<=	@ATE_ANOMES																"
		cQry	+=	"			AND				KMINI.D_E_L_E_T_	=	''																		"
		cQry	+=	"			ORDER BY		KMINI.TP_POSCONT																				"
		cQry	+=	"			)									AS	KMINI			,														"
		cQry	+=	"			--	KM FINAL																									"
		cQry	+=	"			------------------------------------------------------------													"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT	TOP	1	KMFIM.TP_POSCONT	AS	'KM_FIM'																"
		cQry	+=	"			FROM			" + RetSqlName("STP") +  "	AS	KMINI															"
		cQry	+=	"			WHERE			KMFIM.TP_FILIAL		=	@FILIAL																	"
		cQry	+=	"			AND				KMFIM.TP_CODBEM		=	@CODBEM																	"
		cQry	+=	"			AND				KMFIM.TP_DTLEITU	>=	@DE_ANOMES																"
		cQry	+=	"			AND				KMFIM.TP_DTLEITU	<=	@ATE_ANOMES																"
		cQry	+=	"			AND				KMFIM.D_E_L_E_T_	=	''																		"
		cQry	+=	"			ORDER BY		KMFIM.TP_POSCONT	DESC																		"
		cQry	+=	"			)									AS	KMFIM			,														"
		cQry	+=	"			--	CUSTOS - ORDENS DE SERVI«O																					"
		cQry	+=	"			------------------------------------------------------------													"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		'COMBUSTIVEIS'													AS	TIPO_CUSTO	,					"
		cQry	+=	"						IIF(ROUND(SUM(TL_CUSTO),2) IS NULL,0,ROUND(SUM(TL_CUSTO),2))	AS	'CUSTO'							"
		cQry	+=	"			FROM		" + RetSqlName("STL") +  "																			"
		cQry	+=	"			INNER JOIN	" + RetSqlName("SBM") +  "																			"
		cQry	+=	"			ON			BM_GRUPO				=	SUBSTRING(TL_CODIGO,1,4)												"
		cQry	+=	"			INNER JOIN	" + RetSqlName("STJ") +  "																			"
		cQry	+=	"			ON			TJ_FILIAL				=	TL_FILIAL																"
		cQry	+=	"			AND			TJ_ORDEM				=	TL_ORDEM																"
		cQry	+=	"			WHERE		TL_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TJ_CODBEM				=	@CODBEM																	"
		cQry	+=	"			AND			TL_DTINICI				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TL_DTINICI				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			SUBSTRING(TL_CODIGO,1,4)=	'1000'																	"
		cQry	+=	"			AND			" + RetSqlName("STJ") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("STL") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("SBM") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)									AS	COMB_MNT			,													"
		cQry	+=	"			--UNION																											"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		'LUBRIFICANTES'													AS	TIPO_CUSTO	,					"
		cQry	+=	"						IIF(ROUND(SUM(TL_CUSTO),2) IS NULL,0,ROUND(SUM(TL_CUSTO),2))	AS	'CUSTO'							"
		cQry	+=	"			FROM		" + RetSqlName("STL") +  "																			"
		cQry	+=	"			INNER JOIN	" + RetSqlName("SBM") +  "																			"
		cQry	+=	"			ON			BM_GRUPO				=	SUBSTRING(TL_CODIGO,1,4)												"
		cQry	+=	"			INNER JOIN	" + RetSqlName("STJ") +  "																			"
		cQry	+=	"			ON			TJ_FILIAL				=	TL_FILIAL																"
		cQry	+=	"			AND			TJ_ORDEM				=	TL_ORDEM																"
		cQry	+=	"			WHERE		TL_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TJ_CODBEM				=	@CODBEM																	"
		cQry	+=	"			AND			TL_DTINICI				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TL_DTINICI				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			SUBSTRING(TL_CODIGO,1,4)	=	'0900'																"
		cQry	+=	"			AND			" + RetSqlName("STJ") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("STL") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("SBM") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)									AS	LUB_MNT			,														"
		cQry	+=	"			--UNION																											"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		'LAVAGENS E GRAXAS'												AS	TIPO_CUSTO	,					"
		cQry	+=	"						IIF(ROUND(SUM(TL_CUSTO),2) IS NULL,0,ROUND(SUM(TL_CUSTO),2))	AS	'CUSTO'							"
		cQry	+=	"			FROM		" + RetSqlName("STL") +  "																			"
		cQry	+=	"			INNER JOIN	" + RetSqlName("STJ") +  "																			"
		cQry	+=	"			ON			TJ_FILIAL				=	TL_FILIAL																"
		cQry	+=	"			AND			TJ_ORDEM				=	TL_ORDEM																"
		cQry	+=	"			WHERE		TL_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TJ_CODBEM				=	@CODBEM																	"
		cQry	+=	"			AND			TL_DTINICI				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TL_DTINICI				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			TL_CODIGO				IN	('140414747001','140004735001')											"
		cQry	+=	"			AND			" + RetSqlName("STJ") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("STL") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)									AS	LAV_MNT			,														"
		cQry	+=	"			--UNION																											"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		'PNEUS'															AS	TIPO_CUSTO,						"
		cQry	+=	"						IIF(ROUND(SUM(TL_CUSTO),2) IS NULL,0,ROUND(SUM(TL_CUSTO),2))	AS	'CUSTO'							"
		cQry	+=	"			FROM		" + RetSqlName("STL") +  "																			"
		cQry	+=	"			INNER JOIN	" + RetSqlName("SBM") +  "																			"
		cQry	+=	"			ON			BM_GRUPO				=	SUBSTRING(TL_CODIGO,1,4)												"
		cQry	+=	"			INNER JOIN	" + RetSqlName("STJ") +  "																			"
		cQry	+=	"			ON			TJ_FILIAL				=	TL_FILIAL																"
		cQry	+=	"			AND			TJ_ORDEM				=	TL_ORDEM																"
		cQry	+=	"			WHERE		TL_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TJ_CODBEM				=	@CODBEM																	"
		cQry	+=	"			AND			TL_DTINICI				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TL_DTINICI				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			SUBSTRING(TL_CODIGO,1,4)	=	'1100'																"
		cQry	+=	"			AND			" + RetSqlName("STJ") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("STL") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("SBM") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)									AS	PNEUS_MNT			,													"
		cQry	+=	"			--UNION																											"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		'MANUTENCAO E REPAROS'											AS	TIPO_CUSTO	,					"
		cQry	+=	"						IIF(ROUND(SUM(TL_CUSTO),2) IS NULL,0,ROUND(SUM(TL_CUSTO),2))	AS	'CUSTO'							"
		cQry	+=	"			FROM		" + RetSqlName("STL") +  "																			"
		cQry	+=	"			INNER JOIN	" + RetSqlName("SBM") +  "																			"
		cQry	+=	"			ON			BM_GRUPO				=	SUBSTRING(TL_CODIGO,1,4)												"
		cQry	+=	"			INNER JOIN	" + RetSqlName("STJ") +  "																			"
		cQry	+=	"			ON			TJ_FILIAL				=	TL_FILIAL																"
		cQry	+=	"			AND			TJ_ORDEM				=	TL_ORDEM																"
		cQry	+=	"			WHERE		TL_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TJ_CODBEM				=	@CODBEM																	"
		cQry	+=	"			AND			TL_DTINICI				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TL_DTINICI				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			SUBSTRING(TL_CODIGO,1,4)<>	'1000'																	"
		cQry	+=	"			AND			SUBSTRING(TL_CODIGO,1,4)<>	'1100'																	"
		cQry	+=	"			AND			SUBSTRING(TL_CODIGO,1,4)<>	'0900'																	"
		cQry	+=	"			AND			TL_CODIGO			NOT	IN	('140414747001','140004735001')											"
		cQry	+=	"			AND			" + RetSqlName("STJ") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("STL") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			AND			" + RetSqlName("SBM") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)										AS	CUSTOMNT	,														"
		cQry	+=	"			--	CUSTOS - DOCUMENTA«√O																						"
		cQry	+=	"			------------------------------------------------------------													"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		'LICENCIAMENTO'													AS	TIPO_CUSTO	,					"
		cQry	+=	"						IIF(ROUND(SUM(TS2_VALOR),2) IS NULL,0,ROUND(SUM(TS2_VALOR),2))	AS	'CUSTO'							"
		cQry	+=	"			FROM		" + RetSqlName("TS2") +  "																			"
		cQry	+=	"			WHERE		TS2_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TS2_CODBEM				=	@CODBEM																	"
		cQry	+=	"			AND			TS2_DTPGTO				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TS2_DTPGTO				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			" + RetSqlName("TS2") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)										AS	CUSTOLIC	,														"
		cQry	+=	"			--	CUSTOS - ABASTECIMENTOS																						"
		cQry	+=	"			------------------------------------------------------------													"
		cQry	+=	"			(																												"
		cQry	+=	"			SELECT		ROUND(SUM(TQN_QUANT),2)		AS	'QTD_ABAST'		,													"
		cQry	+=	"						ROUND(SUM(TQN_VALTOT),2)	AS	'CUSTO_ABAST'														"
		cQry	+=	"			FROM		" + RetSqlName("TQN") +  "																			"
		cQry	+=	"			WHERE		TQN_FILIAL				=	@FILIAL																	"
		cQry	+=	"			AND			TQN_FROTA				=	@CODBEM																	"
		cQry	+=	"			AND			TQN_DTABAS				>=	@DE_ANOMES																"
		cQry	+=	"			AND			TQN_DTABAS				<=	@ATE_ANOMES																"
		cQry	+=	"			AND			" + RetSqlName("TQN") +  ".D_E_L_E_T_		=	''													"
		cQry	+=	"			)									AS	CUSTOABAST																"
		cQry	+=	"	WHERE	CADBEM.T9_FILIAL					=	@FILIAL																	"
		cQry	+=	"	AND		CADBEM.T9_CODBEM					=	@CODBEM																	"
		cQry	+=	"	------------------------------------------------------------------------------------									"
	EndIf
	aDadosBem := U_Qry2Array(cQry)
RETURN( aDadosBem )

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
	MV_PAR07	-	Do AnoMes
	MV_PAR08	-	Ate AnoMes
	MV_PAR09	-	Lista O.S. por Municipio?
	MV_PAR10	-	Lista O.S. Ab. por Frota?
	MV_PAR11	-	Detalhamento O.S Abertas?
	MV_PAR12	-	Detalhamento dos Insumos?
	*/
	//				GRUPO		ORDEM		PERGUNTA						SPA		ENG 	VARIAVEL	 	TP		TAM		DEC		PRES	GSC	  VALID		VAR01	   DEF01 DEFSPA	  DEFENG  CNT01	 VAR02    DEF02	 DEFSPA2 DEFENG2  CNT02	  VAR03	  DEF03	 DEFSPA3 DEFENG3  CNT03	  VAR04	  DEF04	 DEFSPA4 DEFENG4  CNT04   VAR05	  DEF05	 DEFSPA5 DEFENG5  CNT05		F3			PYME
	AADD(_aRegs,{	cPerg	,	"01"	,	"Filial Inicial"			,	""	,	""	,	"mv_ch1"	,	"C"	,	06	,	0	,	0	,	"G"	,	""	,	"mv_par01",  ""	 ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"SM0"	,	""	})
	AADD(_aRegs,{	cPerg	,	"02"	,	"Filial Final"				,	""	,	""	,	"mv_ch2"	,	"C"	,	06	,	0	,	0	,	"G"	,	""	,	"mv_par02",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"SMO"	,	""	})				
	AADD(_aRegs,{	cPerg	,	"03"	,	"Centro de Custos Inicial"	,	""	,	""	,	"mv_ch3"	,	"C"	,	09	,	0	,	0	,	"G"	,	""	,	"mv_par03",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"CTT"	,	""	})
	AADD(_aRegs,{	cPerg	,	"04"	,	"Centro de Custos Final"	,	""	,	""	,	"mv_ch4"	,	"C"	,	09	,	0	,	0	,	"G"	,	""	,	"mv_par04",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"CTT"	,	""	})
	AADD(_aRegs,{	cPerg	,	"05"	,	"Bem Inicial"				,	""	,	""	,	"mv_ch5"	,	"C"	,	16	,	0	,	0	,	"G"	,	""	,	"mv_par05",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"ST9"	,	""	})
	AADD(_aRegs,{	cPerg	,	"06"	,	"Bem Final"					,	""	,	""	,	"mv_ch6"	,	"C"	,	16	,	0	,	0	,	"G"	,	""	,	"mv_par06",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	"ST9"	,	""	})		
	AADD(_aRegs,{	cPerg	,	"07"	,	"Do AnoMes"					,	""	,	""	,	"mv_ch7"	,	"C"	,	06	,	0	,	0	,	"G"	,	""	,	"mv_par07",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"08"	,	"Ate o AnoMes"				,	""	,	""	,	"mv_ch8"	,	"C"	,	06	,	0	,	0	,	"G"	,	""	,	"mv_par08",  ""  ,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})		
	AADD(_aRegs,{	cPerg	,	"09"	,	"Lista O.S. por Municipio?",	""	,	""	,	"mv_ch9"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par09","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"10"	,	"Lista O.S. Ab. por Frota?"	,	""	,	""	,	"mv_chA"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par10","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"11"	,	"Detalhamento por perÌodo?"	,	""	,	""	,	"mv_chB"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par11","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"12"	,	"Detalhamento O.S Abertas?"	,	""	,	""	,	"mv_chC"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par12","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})
	AADD(_aRegs,{	cPerg	,	"13"	,	"Detalhamento dos Insumos?"	,	""	,	""	,	"mv_chD"	,	"C"	,	01	,	0	,	2	,	"C"	,	""	,	"mv_par13","Sim" ,	""	,	""	,	""	,	""	, "Nao"	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""	,	""		,	""	})

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Se desejar, informe a filial inicial.   ", "para filtrar os registros               ", "                                        "}})
	AADD(_aHelp, {"02", {"Se desejar, informe a filial final.     ", "para filtrar os registros               ", "                                        "}})
	AADD(_aHelp, {"03", {"Se desejar, informe o C. Custos Inicial.", "para filtrar os registros               ", "                                        "}})
	AADD(_aHelp, {"04", {"Se desejar, iInforme o C. Custos final. ", "para filtrar os registros               ", "                                        "}})
	AADD(_aHelp, {"05", {"Se desejar, informe o Bem Inicial.      ", "para filtrar os registros               ", "                                        "}})
	AADD(_aHelp, {"06", {"Se desejar, informe o Bem final.        ", "para filtrar os registros               ", "                                        "}})	
	AADD(_aHelp, {"07", {"Se desejar, informe o Ano/MÍs inicial   ", "para filtrar os registros				  ", "                                        "}})
	AADD(_aHelp, {"08", {"Se desejar, informe o Ano/MÍs final     ", "para filtrar os registros				  ", "                                        "}})
	AADD(_aHelp, {"09", {"Informe se deseja listar as O.S.		  ", "por municÌpio 						  ", "                                        "}})
	AADD(_aHelp, {"10", {"Informe se deseja listar as O.S.		  ", "por veÌculo							  ", "                                        "}})
	AADD(_aHelp, {"11", {"Informe se deseja detalhar 			  ", "por periodo  "						   , "                                        "}})
	AADD(_aHelp, {"12", {"Informe se deseja detalhar 			  ", "a relaÁ„o de ordens de serviÁo abertas  ", "                                        "}})	
	AADD(_aHelp, {"13", {"Informe se deseja detalhar 			  ", "os insumos das O.S.  "				   , "                                        "}})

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