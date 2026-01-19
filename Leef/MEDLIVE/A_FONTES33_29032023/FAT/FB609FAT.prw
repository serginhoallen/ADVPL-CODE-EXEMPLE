#Include 'Protheus.ch'
#Include 'Matr540.ch'
#Include 'Protheus.ch'

/*/{Protheus.doc} FB609FAT
Relatorio Detalhado de Comissões
@author Everson da Costa Almeida
@since 11/11/2016
@version 1.0
@return nil, nulo
@see MATR540
/*/
User Function FB609FAT()
	Private _cAliasQry := GetNextAlias()
	Private _cAlias    := _cAliasQry 

	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()

Return

/*/{Protheus.doc} ReportDef
Definição da estrutura do relatorio
@author Everson da Costa Almeida
@since 11/11/2016
@version 1.0
@return oReport, Objeto com a estrutura definida para impressão
@example
	oReport := ReportDef()
	oReport:PrintDialog()
/*/
Static Function ReportDef()
	Local oReport := nil
	Local oComissaoA := nil
	Local oComissaoS := nil
	Local oDetalhe := nil
	Local oTotal := nil
	Local oGeral := nil
	Local cVend := ""
	Local dVencto := CTOD( "" )
	Local dBaixa := CTOD( "" )
	Local nVlrTitulo := 0
	Local nBasePrt := 0
	Local nComPrt := 0
	Local cTipo := ""
	Local cLiquid := ""
	Local aValLiq := {}
	Local nI2 := 0
	Local aLiqProp := {}
	Local nValIR := 0
	Local nTotSemIR := 0
	Local nAc1 := 0
	Local nAc2 := 0
	Local nAc3 := 0
	Local nDecPorc := TAMSX3( "E3_PORC" )[2]
	Local nTamData := Len( DTOC( MsDate() ) )
	Local lRndIrrf := GetMV( "MV_RNDIRF" )

	oReport := TReport():New( "FB609FAT", STR0025, "MTR540",;
		{|oReport| ReportPrint( oReport, _cAliasQry, oComissaoA, oComissaoS, oDetalhe, oTotal, oGeral ) }, STR0026 )
		
	oReport:SetLandscape()
	oReport:SetTotalInLine( .F. )

	AjustaSX1()
	Pergunte( "MTR540", .F. )

	oComissaoA := TRSection():New( oReport, STR0050, { "SE3", "SA3" }, { STR0046, STR0047 }, /*Campos do SX3*/, /*Campos do SIX*/ )
	oComissaoA:SetTotalInLine( .F. )

	TRCell():New( oComissaoA, "E3_VEND", "SE3", /*Titulo*/, /*Picture*/, /*Tamanho*/, /*lPixel*/, {|| cVend } )
	TRCell():New( oComissaoA, "A3_NOME", "SA3", /*Titulo*/, /*Picture*/, /*Tamanho*/, /*lPixel*/, {|| SA3->A3_NOME } )

	oDetalhe := TRSection():New( oComissaoA, STR0048, { "SE3", "SA3", "SA1" }, /*{Array com as ordens do relatório}*/, /*Campos do SX3*/, /*Campos do SIX*/ )
	oDetalhe:SetTotalInLine(.F.)
	oDetalhe:SetHeaderBreak(.T.)

	TRCell():New( oDetalhe, "E3_PREFIXO", 	_cAlias, 	/*Titulo*/, /*Picture*/, 					/*Tamanho*/, 				/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "E3_NUM", 		_cAlias, 	/*Titulo*/, /*Picture*/, 					/*Tamanho*/, 				/*lPixel*/, {|| E3_NUM } )
	TRCell():New( oDetalhe, "E3_PARCELA", 	_cAlias, 	/*Titulo*/, /*Picture*/, 					/*Tamanho*/, 				/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "E3_CODCLI", 	_cAlias, 	/*Titulo*/, /*Picture*/, 					/*Tamanho*/, 				/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "A1_NREDUZ", 	_cAlias, 	/*Titulo*/, /*Picture*/, 					30, 						/*lPixel*/, {|| Substr( SA1->A1_NREDUZ, 1, 30 ) } )
	TRCell():New( oDetalhe, "A1_NOME", 		_cAlias, 	/*Titulo*/, /*Picture*/, 					30, 						/*lPixel*/, {|| /*Substr( SA1->A1_NOME, 1, 30 )*/  } )
	TRCell():New( oDetalhe, "E3_EMISSAO",	_cAlias, 	/*Titulo*/, /*Picture*/, 					/*Tamanho*/, 				/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "DVENCTO", 		"", 		STR0033, 	/*Picture*/, 					nTamData, 					/*lPixel*/, {|| dVencto })
	TRCell():New( oDetalhe, "DBAIXA", 		"", 		STR0034, 	/*Picture*/, 					nTamData, 					/*lPixel*/, {|| dBaixa })
	TRCell():New( oDetalhe, "E3_DATA", 		_cAlias, 	/*Titulo*/, /*Picture*/, 					nTamData, 					/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "E3_PEDIDO", 	_cAlias, 	STR0039, 	/*Picture*/, 					/*Tamanho*/, 				/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "NVLRTITULO", 	"", 		STR0035, 	PesqPict('SE3','E3_COMIS'), 	TamSx3( "E3_COMIS" )[1], 	/*lPixel*/, {|| nVlrTitulo } ) //nVlrTitulo })
	TRCell():New( oDetalhe, "NBASEPRT", 	"", 		STR0036, 	PesqPict('SE3','E3_BASE'), 		TamSx3( "E3_BASE" )[1],  	/*lPixel*/, {|| nBasePrt } )
	TRCell():New( oDetalhe, "E3_PORC", 		_cAlias, 	STR0032, 	TM( SE3->E3_PORC, 6 ), 			/*Tamanho*/, 				/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New( oDetalhe, "NCOMPRT", 		"", 		STR0038, 	PESQPICT( "SE3", "E3_COMIS" ), 	TAMSX3( "E3_COMIS" )[1], 	/*lPixel*/, {|| nComPrt } )
	TRCell():New( oDetalhe, "E3_BAIEMI", 	_cAlias, 	STR0040, 	/*Picture*/, 					/*Tamanho*/, 			 	/*lPixel*/, {|| Substr( cTipo, 1, 1 ) } )
	TRCell():New( oDetalhe, "AJUSTE", 		"", 		STR0037, 	/*Picture*/, 					/*Tamanho*/, 			 	/*lPixel*/, {|| "" } )
	TRCell():New( oDetalhe, "E3_MPMARGM", 	_cAlias, 	"Margem Lucro", /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/, {|| E3_MPMARGM } )
	TRCell():New( oDetalhe, "E3_MFATOR", 	_cAlias, 	"Fator", /*Picture*/, 					    /*Tamanho*/, 				/*lPixel*/, {|| E3_MFATOR } )
	TRCell():New( oDetalhe, "E3_MBONUS", 	_cAlias, 	"Bonus", /*Picture*/, 					    /*Tamanho*/, 				/*lPixel*/, {|| E3_MBONUS } )
	
	
	oLiquida := TRSection():New( oDetalhe, STR0051, { "SE1", "SA1" }, /*{Array com as ordens do relatório}*/, /*Campos do SX3*/, /*Campos do SIX*/ )
	oLiquida:SetTotalInLine( .F. )
	
	TRCell():New( oLiquida, "E1_NUMLIQ", 	"", 	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,{|| cLiquid } )
	TRCell():New( oLiquida, "E1_PREFIXO", 	"SE1",	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "E1_NUM", 		"SE1", 	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "E1_PARCELA", 	"SE1", 	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "E1_TIPO", 		"SE1", 	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "E1_CLIENTE", 	"SE1", 	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "E1_LOJA", 		"SE1", 	/*Titulo*/, /*Picture*/, 				/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "A1_NREDUZ", 	"SA1", 	/*Titulo*/, /*Picture*/, 				TamSX3( "A1_NREDUZ" )[1],	/*lPixel*/	,{|| Substr( SA1->A1_NREDUZ, 1, 30 ) } )
	TRCell():New( oLiquida, "A1_NOME", 		"SA1", 	/*Titulo*/, /*Picture*/, 				TamSX3( "A1_NOME" )[1], 	/*lPixel*/	,{|| Substr( SA1->A1_NOME, 1, 30 ) } )
	TRCell():New( oLiquida, "E1_VALOR", 	"SE1", 	/*Titulo*/, TM( SE1->E1_VALOR, 15, 2 ),	/*Tamanho*/, 				/*lPixel*/	,/*{|| code-block de impressao }*/ )
	TRCell():New( oLiquida, "NVALLIQ1", 	"", 	STR0043, 	/*Picture*/, 				nTamData, 					/*lPixel*/	,{|| aValLiq[nI2][1] } )
	TRCell():New( oLiquida, "NVALLIQ2", 	"",		STR0044, 	TM( SE1->E1_VALOR, 15, 2 ), /*Tamanho*/, 				/*lPixel*/	,{|| aValLiq[nI2][2] } )
	TRCell():New( oLiquida, "NLIQPROP", 	"", 	STR0045, 	TM( SE1->E1_VALOR, 15, 2 ), /*Tamanho*/, 				/*lPixel*/	,{|| aLiqProp[nI2] } )

	oTotal := TRSection():New( oReport, "", {}, /*{Array com as ordens do relatório}*/, /*Campos do SX3*/, /*Campos do SIX*/ )
	
	TRCell():New( oTotal ,"TOTALIR"     ,"" ,STR0028 ,"@E 99,999,999.99" ,12 ,/*lPixel*/ ,{|| Iif( lRndIrrf, Round( nValIR, TAMSX3( "E2_IRRF" )[2] ), NoRound( nValIR, TAMSX3( "E2_IRRF" )[2] ) ) } )
	TRCell():New( oTotal ,"TOTSEMIR"    ,"" ,STR0029 ,"@E 99,999,999.99" ,12 ,/*lPixel*/ ,{|| nTotSemIR } )

	oGeral := TRSection():New( oTotal ,"" ,{} ,/*{Array com as ordens do relatório}*/ ,/*Campos do SX3*/ ,/*Campos do SIX*/ )
	
	TRCell():New( oGeral ,"TXTTOTAL" ,"" ,		  	, 								,08 						,/*lPixel*/ ,{ || "" } )
	TRCell():New( oGeral ,"GERAL"	 ,"" ,		  	,PesqPict( "SE3" ,"E3_COMIS" )   ,TamSX3( "E3_COMIS" )[1]  	,/*lPixel*/ ,/*CodeBlock*/ )
	TRCell():New( oGeral ,"PERCENT"	 ,"" , 			,PesqPict( "SE3" ,"E3_PORC"  )   ,TamSX3( "E3_PORC"  )[1]  	,/*lPixel*/ ,/*CodeBlock*/ )
	TRCell():New( oGeral ,"COMIS"	 ,"" ,			,PesqPict( "SE3" ,"E3_COMIS" )   ,TamSX3( "E3_COMIS" )[1]  	,/*lPixel*/ ,/*CodeBlock*/ )

	oComissaoS := TRSection():New( oReport ,STR0049 ,{ "SE3","SA3" }, { STR0046, STR0047 }, /*Campos do SX3*/, /*Campos do SIX*/ )
	oComissaoS:SetTotalInLine( .F. )

	TRCell():New( oComissaoS ,"E3_VEND"  ,"SE3" 	,/*Titulo*/ ,/*Picture*/                	,/*Tamanho*/          		,/*lPixel*/	,{|| cVend }  )
	TRCell():New( oComissaoS ,"A3_NOME"  ,"SA3" 	,/*Titulo*/ ,/*Picture*/					,/*Tamanho*/          		,/*lPixel*/	,{|| SA3->A3_NOME })
	TRCell():New( oComissaoS ,"TOTALTIT" ,""		,STR0027    ,PesqPict( 'SE3' ,'E3_BASE' ) 	,TamSx3( "E3_BASE" )[1] 	,/*lPixel*/	,{|| nAc3 } )
	TRCell():New( oComissaoS ,"E3_BASE"  ,_cAlias 	,STR0030    ,PesqPict( 'SE3' ,'E3_BASE' ) 	,TamSx3( "E3_BASE" )[1] 	,/*lPixel*/	,{|| nAc1 } )
	TRCell():New( oComissaoS ,"E3_PORC"  ,_cAlias 	,STR0032    ,PesqPict( 'SE3' ,'E3_PORC' ) 	,TamSx3( "E3_PORC" )[1] 	,/*lPixel*/	,{|| NoRound( ( nAc2 * 100 ) / nAc1 ), 2 } )
	TRCell():New( oComissaoS ,"E3_COMIS" ,_cAlias 	,STR0031    ,PesqPict( 'SE3' ,'E3_COMIS')	,TamSx3( "E3_COMIS")[1]		,/*lPixel*/	,{|| nAc2 })
	TRCell():New( oComissaoS ,"VALIR"    ,""   		,STR0028    ,PesqPict( 'SE3' ,'E3_COMIS')	,TamSx3( "E3_COMIS")[1]		,/*lPixel*/	,{|| If( lRndIrrf ,Round( nValIR ,TamSX3( "E2_IRRF" )[2] ) ,NoRound( nValIR ,TamSX3( "E2_IRRF" )[2] ) ) } )
	TRCell():New( oComissaoS ,"TOTSEMIR" ,""   		,STR0029    ,PesqPict( 'SE3' ,'E3_COMIS')	,TamSx3( "E3_COMIS")[1]		,/*lPixel*/	,{|| nTotSemIR})

	oReport:Section( 1 ):SetHeaderPage()
	oReport:Section( 3 ):SetHeaderPage()
	oReport:Section( 1 ):Setedit( .T. )
	oReport:Section( 1 ):Section( 1 ):SetEdit( .T. )
	oReport:Section( 1 ):Section( 1 ):Section( 1 ):SetEdit( .T. )
	oReport:Section( 2 ):SetEdit( .F. )

	oDetalhe:Cell( "NVLRTITULO" ):SetHeaderAlign( "RIGHT" )
	oDetalhe:Cell( "NBASEPRT" ):SetHeaderAlign( "RIGHT" )
	oDetalhe:Cell( "NCOMPRT" ):SetHeaderAlign( "RIGHT" )
	
	oComissaoS:Cell( "TOTALTIT" ):SetHeaderAlign( "RIGHT" )
	oComissaoS:Cell( "E3_BASE"  ):SetHeaderAlign( "RIGHT" )
	oComissaoS:Cell( "E3_COMIS" ):SetHeaderAlign( "RIGHT" )
	oComissaoS:Cell( "VALIR"    ):SetHeaderAlign( "RIGHT" )
	oComissaoS:Cell( "TOTSEMIR" ):SetHeaderAlign( "RIGHT" )

	oTotal:Cell( "TOTALIR"  ):SetHeaderAlign( "RIGHT" )
	oTotal:Cell( "TOTSEMIR" ):SetHeaderAlign( "RIGHT" )

	oGeral:Cell( "TXTTOTAL" ):SetHeaderAlign( "RIGHT" )
	oGeral:Cell( "GERAL"    ):SetHeaderAlign( "RIGHT" )
	oGeral:Cell( "PERCENT"  ):SetHeaderAlign( "RIGHT" )
	oGeral:Cell( "COMIS"    ):SetHeaderAlign( "RIGHT" )

Return oReport


/*/{Protheus.doc} ReportPrint
Executa o algoritmo de busca de dados, propriedades e impressão
@author Everson da Costa Almeida
@since 11/11/2016
@version 1.0
@param oReport, objeto, Objeto de impressão
@param _cAliasQry, caractere, Tabela da Query de consulta
@param oComissaoA, objeto, Seção do relatorio
@param oComissaoS, objeto, Seção de relatorio
@param oDetalhe, objeto, Seção de relatorio
@param oTotal, objeto, Seção de relatorio
@param oGeral, objeto, Seção de relatorio
@return nil, valor nulo
/*/
Static Function ReportPrint( oReport ,_cAliasQry ,oComissaoA ,oComissaoS ,oDetalhe ,oTotal ,oGeral )
	Local lQuery := .F.
	Local dEmissao := CTOD( "" )
	Local nTotLiq := 0
	Local aLiquid := {}
	Local nY := 0
	Local cWhere := ""
	Local cNomArq := ""
	Local cFilialSE1 := ""
	Local cFilialSE3 := ""
	Local nI := 0
	Local cOrder := ""
	Local nDecs := 0
	Local nTotPorc := 0
	Local nTotPerVen := 0
	Local nTotPerGer := 0
	Local cCondicao := ""
	Local cDocLiq := ""
	Local cTitulo := ""
	Local cAjuste := ""
	Local nTotBase := 0
	Local nTotComis	:= 0
	Local nSection := 0
	Local nOrdem := 0
	Local nTGerBas := 0
	Local nTGerCom := 0
	Local cFilSE1 := ""
	Local cFilSE3 := ""
	Local cFilSA1 := ""
	Local lVend := .F.
	Local lFirst := .F.
	Local lRndIrrf := GetMV( "MV_RNDIRF" )

	Private cCliente := ""
	
	If oReport:Section( 1 ):GetOrder() == 1		// Ordem: por Titulo
		
		nOrdem := 1

	Else										// Ordem: por Cliente

		nOrdem := 2

	EndIf

	If mv_par12 == 1// Analitico

		oReport:Section( 3 ):Disable()

		nSection := 1
	
		If mv_par14 == 1

			oReport:Section( 1 ):Section( 1 ):Cell( "A1_NOME" ):Disable()
			oReport:Section( 1 ):Section( 1 ):Section( 1 ):Cell( "A1_NOME" ):Disable()

		Else
			
			oReport:Section( 1 ):Section( 1 ):Cell( "A1_NREDUZ" ):Disable()
			oReport:Section( 1 ):Section( 1 ):Section( 1 ):Cell( "A1_NREDUZ" ):Disable()
			
		EndIf
		

		oReport:Section( 1 ):Cell( "E3_VEND" ):SetBlock( {|| cVend } )
		
		oReport:Section( 1 ):Section( 1 ):Cell( "A1_NOME" ):SetBlock( {|| cCliente} )

		oReport:Section( 1 ):Section( 1 ):Cell( "DVENCTO" 		):SetBlock( {|| dVencto } )
		oReport:Section( 1 ):Section( 1 ):Cell( "DBAIXA" 		):SetBlock( {|| dBaixa } )
		oReport:Section( 1 ):Section( 1 ):Cell( "NVLRTITULO" 	):SetBlock( {|| nVlrTitulo } )
		oReport:Section( 1 ):Section( 1 ):Cell( "NBASEPRT" 		):SetBlock( {|| nBasePrt } )
		oReport:Section( 1 ):Section( 1 ):Cell( "NCOMPRT" 		):SetBlock( {|| nComPrt } )
		oReport:Section( 1 ):Section( 1 ):Cell( "E3_BAIEMI" 	):SetBlock( {|| Substr( cTipo, 1, 1) } )
		oReport:Section( 1 ):Section( 1 ):Cell( "AJUSTE" 		):SetBlock( {|| IIf( ( cAjuste == "S" .AND. MV_PAR07 == 1 ), "AJUSTE", "" ) } )
		
		oReport:Section( 1 ):Section( 1 ):Section( 1 ):Cell( "E1_NUMLIQ" ):SetBlock({|| cLiquid  })
		oReport:Section( 1 ):Section( 1 ):Section( 1 ):Cell( "NVALLIQ1"  ):SetBlock({|| aValLiq[nI2][1] })
		oReport:Section( 1 ):Section( 1 ):Section( 1 ):Cell( "NVALLIQ2"  ):SetBlock({|| aValLiq[nI][2] })
		oReport:Section( 1 ):Section( 1 ):Section( 1 ):Cell( "NLIQPROP"  ):SetBlock({|| aLiqProp[nI2] })
	 	
		oReport:Section( 2 ):Cell( "TOTALIR"  ):SetBlock( {|| Iif( lRndIrrf, Round( nValIR, TamSX3( "E2_IRRF" )[2] ), NoRound( nValIR, TamSX3( "E2_IRRF" )[2] ) ) } )
		oReport:Section( 2 ):Cell( "TOTSEMIR" ):SetBlock( {|| nTotSemIR } )

		bVOrig := {|| cDocLiq := SE1->E1_NUMLIQ, nVlrTitulo := Iif( cTitulo <> ( _cAlias )->E3_PREFIXO + ( _cAlias )->E3_NUM + ( _cAlias )->E3_PARCELA+( _cAlias )->E3_TIPO + ( _cAlias )->E3_VEND + ( _cAlias )->E3_CODCLI + ( _cAlias )->E3_LOJA, nVlrTitulo, 0 ) }
    
		TRFunction():New( oDetalhe:Cell( "NVLRTITULO" )	,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,bVOrig 			,.T./*lEndSection*/ ,IIf( mv_par11 == 2 ,.T. ,.F. )/*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oDetalhe:Cell( "NBASEPRT"   ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/		,.T./*lEndSection*/ ,IIf( mv_par11 == 2 ,.T. ,.F. )/*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oDetalhe:Cell( "NCOMPRT"    ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/		,.T./*lEndSection*/ ,IIf( mv_par11 == 2 ,.T. ,.F. )/*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oDetalhe:Cell( "E3_PORC"    ) ,/* cID */ ,"ONPRINT" 	,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,{|| nTotPorc }	,.T./*lEndSection*/ ,IIf( mv_par11 == 2 ,.T. ,.F. )/*lEndReport*/ ,/*lEndPage*/ )
	
		If mv_par10 > 0
			
			TRFunction():New( oTotal:Cell( "TOTALIR" ) ,/* cID */ ,"SUM" ,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/, IIf( mv_par11 == 2 ,.T. ,.F. )/*lEndReport*/ ,/*lEndPage*/ )
			TRFunction():New( oTotal:Cell( "TOTSEMIR") ,/* cID */ ,"SUM" ,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/, IIf( mv_par11 == 2 ,.T. ,.F. )/*lEndReport*/ ,/*lEndPage*/ )
		
		EndIf

		cVend		:= ""
		dVencto 	:= CToD( "  /  /  " )
		dBaixa 		:= CToD( "  /  /  " )
		nVlrTitulo 	:= 0
		nBasePrt 	:= 0
		nComPrt 	:= 0
		cTipo 		:= ""
		cLiquid  	:= ""
		nValIR		:= 0
		nTotSemIR 	:= 0
	
	Else// Sintetico

		TRFunction():New( oComissaoS:Cell( "TOTALTIT" ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/ ,.T./*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oComissaoS:Cell( "E3_BASE"  ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/ ,.T./*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oComissaoS:Cell( "E3_PORC"  ) ,/* cID */ ,"ONPRINT" 	,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,{||nTotPorc },.F./*lEndSection*/ ,.T./*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oComissaoS:Cell( "E3_COMIS" ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/ ,.T./*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oComissaoS:Cell( "VALIR"    ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/ ,.T./*lEndReport*/ ,/*lEndPage*/ )
		TRFunction():New( oComissaoS:Cell( "TOTSEMIR" ) ,/* cID */ ,"SUM" 		,/*oBreak*/ ,/*cTitle*/ ,/*cPicture*/ ,/*uFormula*/ ,.F./*lEndSection*/ ,.T./*lEndReport*/ ,/*lEndPage*/ )
         
		oReport:Section( 1 ):Disable()
		oReport:Section( 1 ):Section( 1 ):Disable()
		oReport:Section( 1 ):Section( 1 ):Section( 1 ):Disable()
		
		nSection := 3
		

		
		oReport:Section( 3 ):Cell( "E3_VEND"  ):SetBlock( {||cVend } )
		oReport:Section( 3 ):Cell( "TOTALTIT" ):SetBlock( {||nAc3 } )
		oReport:Section( 3 ):Cell( "E3_BASE"  ):SetBlock( {||nAc1 } )
		oReport:Section( 3 ):Cell( "E3_PORC"  ):SetBlock( {||NoRound( ( nAc2 * 100 ) / nAc1, 2) } )
		oReport:Section( 3 ):Cell( "E3_COMIS" ):SetBlock( {||nAc2 } )
		oReport:Section( 3 ):Cell( "VALIR"    ):SetBlock( {||Iif( lRndIrrf, Round( nValIR ,TamSX3( "E2_IRRF" )[2] ), NoRound( nValIR, TamSX3( "E2_IRRF" )[2] ) ) } )
		oReport:Section( 3 ):Cell( "TOTSEMIR" ):SetBlock( {||nTotSemIR } )

		cVend		:= ""
		nAc1		:= 0
		nAc2		:= 0
		nAc3		:= 0
		nValIR		:= 0
		nTotSemIR	:= 0
	
	EndIf

	If Len( oReport:Section( 1 ):GetAdvplExp( "SE1" ) ) > 0

		cFilSE1 := oReport:Section( 1 ):GetAdvplExp( "SE1" )

	EndIf

	If Len( oReport:Section( 3 ):GetAdvplExp( "SE3" ) ) > 0

		cFilSE3 := oReport:Section( 3 ):GetAdvplExp( "SE3" )

	EndIf

	If Len( oReport:Section( 1 ):GetAdvplExp( "SA1" ) ) > 0

		cFilSA1 := oReport:Section( 1 ):GetAdvplExp( "SA1" )

	EndIf

	SE3->( dbSelectArea( "SE3" ) )
	
	If nOrdem == 1 // Ordem: por Titulo
		
		SE3->( dbSetOrder( 2 ) )
		
		cOrder := "%E3_FILIAL, E3_VEND, E3_PREFIXO, E3_NUM, E3_PARCELA%"
	
	Else // Ordem: por Cliente
	
		SE3->( dbSetOrder( 3 ) )
	
		cOrder := "%E3_FILIAL, E3_VEND, E3_CODCLI, E3_LOJA, E3_PREFIXO, E3_NUM, E3_PARCELA%"

	EndIf

	lQuery := .T.

	MakeSqlExpr( oReport:uParam )

	oReport:Section( nSection ):BeginQuery()
	
	cWhere :="%"
	
	If mv_par01 == 1
	
		cWhere += "AND E3_BAIEMI <> 'B'"  //Baseado pela emissao da NF
	
	Elseif mv_par01 == 2
	
		cWhere += "AND E3_BAIEMI =  'B'"  //Baseado pela baixa do titulo
	
	EndIf
	
	If mv_par06 == 1 		//Comissoes a pagar
	
		cWhere += "AND E3_DATA = '" + DToS( CToD( "" ) ) + "'"
	
	ElseIf mv_par06 == 2 //Comissoes pagas
	
		cWhere += "AND E3_DATA <> '" + DToS( CToD( "" ) ) + "'"
	
	Endif

	cWhere +="%"

	BeginSql Alias _cAliasQry 
		SELECT 
			SE3.E3_FILIAL,
			SE3.E3_BASE, 
			SE3.E3_COMIS,
			SE3.E3_VEND, 
			SE3.E3_PORC, 
			SA3.A3_NOME, 
			SE3.E3_PREFIXO,
			SE3.E3_NUM, 
			SE3.E3_PARCELA,
			SE3.E3_TIPO,
			SE3.E3_CODCLI,
			SE3.E3_LOJA,
			SE3.E3_AJUSTE,
			SE3.E3_BAIEMI,
			SE3.E3_EMISSAO,
			SE3.E3_DATA, 
			SE3.E3_PEDIDO,
			SE3.E3_MPMARGM,
			SE3.E3_MFATOR,
			SE3.E3_MBONUS			
		FROM %table:SE3% SE3
		LEFT JOIN %table:SA3% SA3
		ON SA3.A3_COD = SE3.E3_VEND
		WHERE SA3.A3_FILIAL = %xFilial:SA3%
		AND SE3.E3_FILIAL = %xFilial:SE3%
		AND	SE3.E3_EMISSAO >= %Exp:DToS( mv_par02 )%
		AND SE3.E3_EMISSAO <= %Exp:DToS( mv_par03 )%
		AND SE3.E3_VEND BETWEEN %Exp:MV_PAR04% AND %Exp:MV_PAR05%
		AND SA3.%NotDel%
		AND SE3.%Notdel%
		%Exp:cWhere%
		ORDER BY %Exp:cOrder%
	EndSql

	oReport:Section( nSection ):EndQuery()

	TRPosition():New( oReport:Section( nSection ), "SA3", 1, {|| xFilial( "SA3" ) + cVend } )

	If mv_par12 == 1
	
		TRPosition():New( oReport:Section( 1 ):Section( 1 ), "SA1", 1, {|| xFilial( "SA1" ) + ( _cAlias )->E3_CODCLI + ( _cAlias )->E3_LOJA } )
	
		TRPosition():New(oReport:Section( 1 ):Section( 1 ):Section( 1 ), "SA1", 1, {|| xFilial( "SA1" ) + SE1->E1_CLIENTE + SE1->E1_LOJA } )
	
	EndIf

	If mv_par12 == 2 .Or. mv_par12 == 1
		
		nTotBase	:= 0
		
		nTotComis	:= 0
	
	EndIf

	dbSelectArea( _cAlias )
	dbGoTop()
	
	nDecs := GetMv( "MV_CENT" + ( Iif( mv_par08 > 1 , STR( mv_par08, 1 ), "" ) ) ) 

	oReport:SetMeter( SE3->( LastRec() ) )
	
	dbSelectArea( _cAlias )
	
	While !oReport:Cancel() .And. !&( _cAlias )->( Eof() )		

		cVend := &( _cAlias )->( E3_VEND )
		nAc1 := 0
		nAc2 := 0
		nAc3 := 0
		nTotPerVen := 0
	
		oReport:Section( nSection ):Init()
		If mv_par12 == 1 .AND. Empty( cFilSE1 ) .AND. Empty( cFilSE3 ) .AND. Empty( cFilSA1 )
		
			oReport:Section( nSection ):PrintLine()
		
		EndIf

		lVend:= .T.
		lFirst := .T.
		
		While !Eof() .AND. xFilial( "SE3" ) == ( _cAlias )->E3_FILIAL .AND. ( _cAlias )->E3_VEND == cVend
			// -- DESCREVE BONIFICACAO 
	 		if empty(&( _cAlias )->( E3_NUM ))
	 			cCliente := "BONIFICACAO **"

	 			oReport:Section( 1 ):Section( 1 ):Cell( "E3_MPMARGM" ):show()
	 			oReport:Section( 1 ):Section( 1 ):Cell( "E3_MFATOR" ):show()
	 			oReport:Section( 1 ):Section( 1 ):Cell( "E3_MBONUS" ):show()
	 		else
	 			SA1->( MsSeek( xFilial( "SA1" ) + &( _cAlias )->( E3_CODCLI + E3_LOJA ) ) )
	 			cCliente := Substr( SA1->A1_NOME, 1, 30 )
	 			

	 			oReport:Section( 1 ):Section( 1 ):Cell( "E3_MPMARGM" ):hide()
	 			oReport:Section( 1 ):Section( 1 ):Cell( "E3_MFATOR" ):hide()
	 			oReport:Section( 1 ):Section( 1 ):Cell( "E3_MBONUS" ):hide()
	 			
	 		EndIf
			
			nBasePrt   := 0
			nComPrt    := 0
			nVlrTitulo := 0
			
			If mv_par12 == 1
			
				nTotBase	:= 0
			
				nTotComis	:= 0
			
			EndIf

			SE3->( dbSetOrder( 2 ) )
			SE3->( MsSeek( xFilial( "SE3" ) + cVend + &( _cAlias )->( E3_PREFIXO + E3_NUM + E3_PARCELA ) ) )
						
			SE1->( dbSetOrder( 1 ) )
			SE1->( MsSeek( xFilial( "SE1" ) + &( _cAlias )->( E3_PREFIXO + E3_NUM + E3_PARCELA + E3_TIPO ) ) )

			// Se nao imprime detalhes da origem, desconsidera titulos faturados
			If mv_par13 <> 1 .AND. !Empty( SE1->E1_FATURA ) .AND. SE1->E1_FATURA <> "NOTFAT"
			
				( _cAliasQry )->( dbSkip() )
			
				Loop
			
			EndIf

	   		// Verifica admin	filtro do usuario
			If !Empty( cFilSE1 ) .AND. !( &cFilSE1 )
			
				dbSelectArea( _cAliasQry )
			
				dbSkip()
			
				Loop
			
			ElseIf !Empty( cFilSE1 ) .AND. (&cFilSE1) .AND. lFirst
			
				oReport:Section( nSection ):PrintLine()
			
				lFirst := .F.
			
			EndIf
			
			If !Empty( cFilSE3 ) .AND. !( _cAliasQry )->( &cFilSE3 )
				
				dbSelectArea(_cAliasQry )
				
				dbSkip()
				
				Loop
			
			ElseIf !Empty( cFilSE3 ) .AND. ( _cAliasQry )->( &cFilSE3 ) .And. lVend
				
				If mv_par12 == 1
				
					oReport:Section( nSection ):PrintLine()
				
					lVend:= .F.
				
				EndIf
			
			EndIf
			
			If !Empty( cFilSA1 )
			
				SA1->( dbSetOrder( 1 ) )
			
				If SA1->( MsSeek( xFilial( "SA1" ) + &( _cAlias )->( E3_CODCLI + E3_LOJA ) ) )
					If !( SA1->&cFilSa1 )
						
						dbSelectArea(_cAliasQry )
						
						dbSkip()
						
						Loop
					
					ElseIf ( SA1->&cFilSA1 ) .AND. lVend
					
						oReport:Section( nSection ):PrintLine()
					
						lVend := .F.
					
					EndIf
				
				EndIf
			
			EndIf
			
			If nModulo == 12
			
				nVlrTitulo:= Round( xMoeda( ( _cAlias )->E3_BASE, SE1->E1_MOEDA, MV_PAR08, ( _cAlias)->E3_EMISSAO, nDecs + 1 ), nDecs )
			
			Else
			
				nVlrTitulo:= Round( xMoeda( SE1->E1_VALOR, SE1->E1_MOEDA, MV_PAR08, SE1->E1_EMISSAO, nDecs+1 ), nDecs )
			
			EndIf
			
			dEmissao  := SE1->E1_EMISSAO
			cLiquid   := ""
			cDocLiq   := SE1->E1_NUMLIQ
		
			If mv_par12 == 1
				
				dVencto   := SE1->E1_VENCTO
				aLiquid	  := {}
				aValLiq	  := {}
				aLiqProp  := {}
				nTotLiq	  := 0
				
				If mv_par13 == 1 .AND. !Empty( SE1->E1_NUMLIQ ) .AND. FindFunction( "FA440LIQSE1" )
					
					cLiquid := SE1->E1_NUMLIQ
					
					cDocLiq := SE1->E1_NUMLIQ
					
					// Obtem os registros que deram origem ao titulo gerado pela liquidacao
					Fa440LiqSe1( SE1->E1_NUMLIQ, @aLiquid, @aValLiq )
					
					For nY := 1 To Len( aValLiq )
						
						nTotLiq += aValLiq[nY][2]
						
					Next
					
					For nY := 1 To Len( aValLiq )
						
						AADD( aLiqProp, ( nVlrTitulo / nTotLiq ) * aValLiq[nY][2] )
					
					Next
					
				Endif
			
				If (_cAlias)->E3_BAIEMI == "B"
				
					dBaixa := ( _cAlias )->E3_EMISSAO
				
				Else
				
					dBaixa := SE1->E1_BAIXA
				
				Endif
				
			EndIf
		
			If Eof()

				SF1->( dbSetOrder( 1 ) )
				SF2->( dbSetorder( 1 ) )
			
				If AllTrim( ( _cAlias )->E3_TIPO ) == "NCC"
				
					SF1->( MsSeek( xFilial( "SF1" ) + (_cAlias)->( E3_NUM + E3_PREFIXO + E3_CODCLI + E3_LOJA, .T. ) ) )
				
					nVlrTitulo := Round( xMoeda( SF1->F1_VALMERC, SF1->F1_MOEDA, mv_par08, SF1->F1_DTDIGIT, nDecs + 1, SF1->F1_TXMOEDA ), nDecs )
				
					dEmissao   := SF1->F1_DTDIGIT
				
				Else
					
					dbSeek( xFilial() + ( _cAlias )->E3_NUM + ( _cAlias )->E3_PREFIXO )
					
					nVlrTitulo := Round( xMoeda( F2_VALFAT, SF2->F2_MOEDA, mv_par08, SF2->F2_EMISSAO, nDecs + 1, SF2->F2_TXMOEDA ), nDecs )
					
					dEmissao   := SF2->F2_EMISSAO
				
				EndIf
			
				If mv_par12 == 1
				
					dVencto    := CTOD( "" )
					dBaixa     := CTOD( "" )
				
				EndIf
			
				If Eof()
					
					nVlrTitulo := 0
					
					SE1->( dbSetOrder(1) )
					
					cFilialSE1 := xFilial( "SE1" )
					
					SE1->( MsSeek( cFilialSE1 + &(_cAlias)->( E3_PREFIXO + E3_NUM ) ) )
					
					While ( !SE1->( EOF() .AND. ( _cAlias )->E3_PREFIXO == SE1->E1_PREFIXO .AND. ( _cAlias )->E3_NUM == SE1->E1_NUM .AND. ( _cAlias )->E3_FILIAL == cFilialSE1 ) )
							
						If SE1->E1_TIPO == ( _cAlias )->E3_TIPO  .AND. ;
								SE1->E1_CLIENTE == ( _cAlias )->E3_CODCLI .AND. ;
								SE1->E1_LOJA == ( _cAlias )->E3_LOJA
							
							nVlrTitulo += Round( xMoeda( SE1->E1_VALOR, SE1->E1_MOEDA, MV_PAR08, SE1->E1_EMISSAO, nDecs + 1 ), nDecs )
						
							If mv_par12 == 1
							
								dVencto    := CTOD( "" )
							
								dBaixa     := CTOD( "" )
							
							EndIf
							
							If Empty( dEmissao )
								
								dEmissao := SE1->E1_EMISSAO
							
							EndIf
						
						EndIf
						
						dbSelectArea("SE1")
						SE1->( dbSkip() )
					
					End
				
				EndIf
				
			Endif
		
			If Empty( dEmissao )
				
				dEmissao := NIL
				
			EndIf
		
			nBasePrt :=	Round( xMoeda( ( _cAlias )->E3_BASE  ,1 ,MV_PAR08 ,dEmissao ,nDecs + 1 ) ,nDecs )
			nComPrt  :=	Round( xMoeda( ( _cAlias )->E3_COMIS ,1 ,MV_PAR08 ,dEmissao ,nDecs + 1 ) ,nDecs )
		
			If nBasePrt < 0 .AND. nComPrt < 0
		
				nVlrTitulo := nVlrTitulo * -1
		
			Endif
		
			If mv_par12 == 1
				cAjuste := ( _cAlias )->E3_AJUSTE
				cTipo   := ( _cAlias )->E3_BAIEMI
				dbSelectArea( _cAlias )
				
				oReport:Section( 1 ):Section( 1 ):Init()
				oReport:Section( 1 ):Section( 1 ):PrintLine()
				oReport:IncMeter()
			
				If mv_par13 == 1
					
					For nI := 1 To Len( aLiquid )
					
						nI2 := nI
						SE1->( MsGoTo( aLiquid[nI] ) )
						oReport:Section( 1 ):SetHeaderBreak( .T. )
						oReport:Section( 1 ):Section( 1 ):Section( 1 ):Init()
						oReport:Section( 1 ):Section( 1 ):Section( 1 ):PrintLine()
					
					Next
					
					If Len( aLiquid ) > 0
					
						oReport:Section( 1 ):Section( 1 ):Section( 1 ):Finish()
					
					EndIf
				
				Endif
			
			EndIf
		
			nAc1 += nBasePrt
			nAc2 += nComPrt
			nTotPerVen += ( nBasePrt * ( _cAlias )->E3_PORC ) / 100
			nTotPerGer += nTotPerVen
			
			If cTitulo <> ( _cAlias )->( E3_PREFIXO + E3_NUM + E3_PARCELA + E3_TIPO + E3_VEND + E3_CODCLI+ E3_LOJA )
				
				nAc3   += nVlrTitulo
				
				cTitulo:= (_cAlias)->( E3_PREFIXO + E3_NUM + E3_PARCELA + E3_TIPO + E3_VEND + E3_CODCLI + E3_LOJA )
				
				cDocLiq:= ""
			
			EndIf
		
			dbSelectArea( _cAlias )
			dbSkip()
			
		EndDo
	
		If mv_par12 == 1
			
			nTotBase 	+= nAc1
			nTotComis 	+= nAc2
			nTotPorc	:= NoRound( ( nTotComis / nTotBase ) * 100, 2 )
			nTotPerVen  := NoRound( ( nTotPerVen / nAc1 ) * 100, 2 )
			oReport:Section( 1 ):Section( 1 ):SetTotalText( "Total do Vendedor " + cVend )
			oReport:Section( 1 ):Section( 1 ):Finish()
			
		EndIf
	
		nValIR    := 0
		nTotSemIR := 0
		
		If mv_par10 > 0 .And. ( nAc2 * mv_par10 / 100) > GetMV( "MV_VLRETIR" ) //IR
			
			nValIR    := nAc2 * ( MV_PAR10 / 100 )
			nTotSemIR := nAc2 - ( nAc2 * ( MV_PAR10 / 100 ) )
		
		Else
		
			nTotSemIR := nAc2
		
		EndIf
	
		If mv_par12 == 2
			
			nTotBase 	+= nAc1
			nTotComis 	+= nAc2
			nTotPorc	:= NoRound( ( nTotComis / nTotBase ) * 100 , 2 )
			nTotPerVen  := NoRound( ( nTotPerVen / nAc1 ) * 100, 2 )
			oReport:Section( nSection ):Init()
			oReport:Section( nSection ):PrintLine()
			
		EndIf
	
		oReport:Section(nSection):Finish()
	
		If mv_par12 == 1 .And. mv_par10 > 0
			
			oReport:Section( 2 ):Init()
			oReport:Section( 2 ):PrintLine()
			oReport:Section( 2 ):Finish()
			
		EndIf
	
		If mv_par11 == 1
			
			oReport:Section( nSection ):SetPageBreak( .T. )
			
		EndIf
	
		If mv_par12 == 2
			
			oReport:IncMeter()
			
		EndIf
	
		nTGerBas    += nAc1
		nTGerCom    += nAc2
	
	EndDo

	nTotPorc := ( ( nTGerCom * 100 ) / nTGerBas )

	If mv_par11 == 1
		
		oGeral:SetPageBreak( .T. )
		oGeral:Cell( "TXTTOTAL" ):SetSize( 21 )
		oGeral:Cell( "GERAL"    ):SetBlock( { ||nTGerBas } )
		oGeral:Cell( "PERCENT"  ):SetBlock( { ||nTotPorc } )
		oGeral:Cell( "COMIS"    ):SetBlock( { ||nTGerCom } )
		oGeral:Init()
		oGeral:PrintLine()
		oGeral:Finish()
		oGeral:SetPageBreak( .T. )
		
	EndIf

	RetIndex("SE3")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Ana Paula N. Silva  º Data ³  20/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR540                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
	Local aHelpPor := {}
	Local aHelpEng := {}
	Local aHelpSpa := {}
	Local aAreaSX1 := GetArea()

	DbSelectArea("SX1")
	DbSetOrder(1)

	DbSeek(PadR("MTR540",Len(SX1->X1_GRUPO)) + "09")
	RecLock("SX1",.F.)
	Replace X1_PRESEL With 1
	Replace X1_DEF01 With "Não"
	Replace X1_DEFSPA1 With "No"
	Replace X1_DEFENG1 With "No"

	Replace X1_DEF02 With "Sim"
	Replace X1_DEFSPA2 With "Si"
	Replace X1_DEFENG2 With "Yes"

	aHelpPor := {}
	aHelpEng := {}
	aHelpSpa := {}
	AADD(aHelpPor,'Indica que não será impresso')
	AADD(aHelpPor,'comissões zeradas.')
	AADD(aHelpSpa,'Indica que no se imprimirán')
	AADD(aHelpSpa,'comisiones en cero.')
	AADD(aHelpEng,'Indicates the system will not')
	AADD(aHelpEng,'print commissions zeroed.')
                                                             

	PutSX1Help("P.MTR54009.",aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor := {}
	aHelpEng := {}
	aHelpSpa := {}
	AADD(aHelpPor,'Informe os códigos dos vendedores dos ')
	AADD(aHelpPor,'quais se deseja emitir a relação de ')
	AADD(aHelpPor,'comissões.')
	AADD(aHelpPor,'Tecla [F3] disponível para consultar ')
	AADD(aHelpPor,'o Cadastro de Vendedores.')
	AADD(aHelpEng,'Informe os códigos dos vendedores dos ')
	AADD(aHelpPor,'quais se deseja emitir a relação de ')
	AADD(aHelpPor,'comissões.')
	AADD(aHelpEng,'Tecla [F3] disponível para consultar ')
	AADD(aHelpEng,'o Cadastro de Vendedores.')
	AADD(aHelpSpa,'Informe os códigos dos vendedores dos ')
	AADD(aHelpPor,'quais se deseja emitir a relação de ')
	AADD(aHelpPor,'comissões.')
	AADD(aHelpSpa,'Tecla [F3] disponível para consultar ')
	AADD(aHelpSpa,'o Cadastro de Vendedores.')
	PutSX1Help("P.MTR540P9R104.",aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor := {}
	aHelpEng := {}
	aHelpSpa := {}
	AADD(aHelpPor,'Informe se saltará por vendedor.')
	AADD(aHelpSpa,'Informe se saltará por vendedor.')
	AADD(aHelpEng,'Informe se saltará por vendedor.')
	PutSX1Help("P.MTR540P9R109.",aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor := {}
	aHelpEng := {}
	aHelpSpa := {}
	AADD(aHelpPor,'Informe o código final do intervalo de ')
	AADD(aHelpPor,'códigos dos vendedores,os quais se ')
	AADD(aHelpPor,'deseja emitir a relação de comissões.')
	AADD(aHelpPor,'Tecla [F3] disponível para consultar o ')
	AADD(aHelpPor,'Cadastro de Vendedores.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')

	PutSX1Help("P.MTR54005.",aHelpPor,aHelpEng,aHelpSpa)

	SX1->(MsUnLock())
	RestArea(aAreaSX1)

Return

