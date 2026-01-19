#INCLUDE "protheus.ch"
/*/{Protheus.doc} FFOR001

Pick-List - Centro de Trabalho x OP's

@author TSC679 - CHARLES REITZ   
@since 19/08/2014
@version 1.0
/*/
User Function  VEDR001()
	Local oReportIf
	Private cAlias	:=	GetNextAlias()
	Private cPerg	:=	ProcName()
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

/*/{Protheus.doc} ReportDef

ReportDef

@author TSC679 - CHARLES REITZ
@since 19/08/2014
@version 1.0
/*/
Static Function ReportDef()
	Local oReport
	Local oSection1
	Local cDescT	:=	"Prioridade jogos Embalagens"
		
	oReport := TReport():New(cPerg,cDescT,cPerg,{|oReport| PrintReport(oReport)},cDescT)
	AjustaSX1(cPerg)
	Pergunte(cPerg,.F.)
	oReport:oPage:nPaperSize := 10
	//oReport:SetLandScape()
	oReport:lParamPage := .F.
	//oReport:cFontBody := "Arial"actvs
	//oReport:nFontBody := 11
	//oReport:SetColSpace(1)
	oReport:SetLeftMargin(0)
	oReport:SetTotalInLine(.T.)
	//oReport:SetLineHeight(40)
	//oReport:lEdit	:=	.F.
		
	
	                       //New(oParent,cTitle                    ,,,,,,,,,,,,,nColSpace,lAutoSize,cCharSeparator,nLinesBefore,n Cols,nClrBack,nClrFore,nPercentage)
	oSection1 := TRSection():New(oReport,"Ops")
	TRCell():New(oSection1,"D4_OP"			,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"C2_PRODUTO"	,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"C2_QUANT"		,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"D4_COD"			,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"B1_DESC"		,cAlias,/*Descricao*/,/*Picture*/,20/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"B2_QATU"		,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"B2_QEMP"		,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"B2_QATU"		,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"DISPONIVEL"	,cAlias,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

	oSection1:Cell("B1_DESC"):SetLineBreak(.T.)	
	
	
	//oSection1:SetLinesBefore(0)
	//oSection1:SetEdit(.F.)
	
Return oReport

/*/{Protheus.doc} PrintReport

Processa relatorio

@author TSC679 - CHARLES REITZ
@since 19/08/2014
@version 1.0
/*/
Static	Function PrintReport(oReport)
	Local oSection1  := oReport:Section(1)
	Local nCount	:=	0
	
	oReport:SetMeter(0)
	oReport:IncMeter()
	
	MakeSqlExp(cPerg)
	oSection1:BeginQuery()
	BeginSql alias cAlias
		SELECT
		SD4010.D4_OP,
		SC2010.C2_PRODUTO,
		SC2010.C2_QUANT,
		SD4010.D4_COD,
		SB1010_1.B1_DESC,
		SUM(SB2010.B2_QATU) AS B2_QATU,
		SUM(SB2010.B2_QEMP) AS B2_QEMP, 
		SUM(B2_QATU - B2_QEMP) AS DISPONIVEL
		FROM %table:SC2%
		INNER JOIN %table:SD4% SD4010 
		ON C2_NUM+C2_ITEM+C2_SEQUEN = SD4010.D4_OP
		INNER JOIN %table:SB1% SB1010 
		ON C2_PRODUTO 			= SB1010.B1_COD
		INNER JOIN %table:SB1% SB1010_1 
		ON SD4010.D4_COD 			= SB1010_1.B1_COD
		INNER JOIN %table:SB2% SB2010 
		ON	SD4010.D4_COD			= SB2010.B2_COD
		WHERE	SB1010.D_E_L_E_T_ = ' ' 
		AND SC2010.D_E_L_E_T_ 	= ' ' 
		AND SD4010.D_E_L_E_T_ 	= ' ' 
		AND SB2010.D_E_L_E_T_ 	= ' ' 
		AND SB1010_1.B1_FILIAL 	= %xFilial:SB1%
		AND SB1010.B1_FILIAL 	= %xFilial:SB1%
		AND C2_FILIAL 			= %xFilial:SC2%
		AND D4_FILIAL 			= %xFilial:SD4%
		AND B2_FILIAL 			= %xFilial:SB2%
		AND C2_DATRF 				= '' 
		/*C2_SIT <> 'U'AND*/
		AND D4_COD <> 'MOD01' 
		AND C2_UM IN ('JG','UN','PR')
		/*AND SB2010.B2_QATU - SB2010.B2_QEMP < 0 */
		AND SD4010.D4_OP >= %EXP:MV_PAR01% AND SD4010.D4_OP <= %EXP:MV_PAR02%
		GROUP BY D4_OP, C2_PRODUTO, C2_QUANT, D4_COD, SB1010_1.B1_DESC
		HAVING SUM(B2_QATU - B2_QEMP) <0
		ORDER BY C2_PRODUTO ASC,D4_OP ASC
	EndSql
	MemoWrite('VEDR001.sql', GetLastQuery()[2])
	
	oSection1:EndQuery()
	Count to nCount
	(cAlias)->(dbgotop())
	
	oReport:SetMeter(nCount)
	oReport:IncMeter()
	
	oSection1:Init()
	While !(cAlias)->(Eof())
		oSection1:PrintLine()
		
		oReport:IncMeter()
		
		If oReport:Cancel()
			oReport:PrintText("Cancelado pelo Usuário...")
			Return
		EndIf
		(cAlias)->(dbSkip())	
	EndDo
	oSection1:Finish()
	(cAlias)->(DbCloseArea())

Return NIL

/*/{Protheus.doc} AjustaSx1

Ajusta perguntas do relatório

@author TSC679 - CHARLES REITZ
@since 18/07/2014
@version 1.0
/*/
Static Function AjustaSx1(cPerg)
	aHelpPor	:=	{}
	//PutSx1(cGrupo ,cOrdem,cPergunt,cPerSpa,cPerEng  	,cVar    ,cTipo,nTam,nDec,nPres,cGSC,cValid		,cF3	, cGrpSxg,cPyme	,cVar01		,cDef01						,cDefSpa1,cDefEng1,cCnt01, cDef02					 ,cDefSpa2,cDefEng2,cDef03				,cDefSpa3	,cDefEng3 	, cDef04					,cDefSpa4	,cDefEng4, cDef05		,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp)

	aHelpPor	:=	{"Ordem de producao"}
	PutSx1(cPerg,"01","OP De","","" ,"mv_ch1","C",TamSx3("H8_OP")[1],0,0,"G",""		,"SC2Q" ,""	 ,""	,"MV_PAR01"	,""	   ,""		,""		 ,/*cCnt01*/""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,aHelpPor,{""},{""})
	PutSx1(cPerg,"02","OP Ate","","" ,"mv_ch2","C",TamSx3("H8_OP")[1],0,0,"G","naovazio","SC2Q" ,""	 ,""	,"MV_PAR02"	,""	   ,""		,""		 ,/*cCnt01*/""	,""		,""		 ,""	  ,""	 		,""	  	 ,""		,""			,""		,""			,""			,""		 ,""		,aHelpPor,{""},{""})
	
Return