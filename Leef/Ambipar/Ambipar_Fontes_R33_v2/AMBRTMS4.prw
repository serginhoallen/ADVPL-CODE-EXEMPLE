#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWPrintSetup.ch"

/*/{Protheus.doc} AMBRTMS4
Relatório de Faturamento Modelo Getel
@author Fabio S. Assarice	
@since 14/06/2017
@version P11.8
@return N/A
@description - Demonstra o faturamento conforme parametros do usuário e filtra por Mês ou por Ano, usando o modelo de classificação da Getel
/*/

Static lFWCodFil := FindFunction("FWCodFil")

user function AMBRTMS4()
	Local 	oReport
	
	Private cPerg		:=	"AMBRTMS4"

	AjustaSX1(cPerg)

	oReport := ReportDef()
	oReport:PrintDialog()
return

//+-------------------------------------------
//|Função: ReportDef - Definicao do objeto do relatorio personalizavel e das secoes que serao utilizadas. 
//+-------------------------------------------
Static Function ReportDef()
	Local 	oReport
	Local 	oSection0
	Local 	oSection1
	Local 	oSection2
	Local 	oSection3
	Local 	cReport 		:= "AMBRTMS4" 				// Nome do relatorio
	Local 	cDescri 		:= "Este programa tem a função de emitir o faturamento baseado no modelo Getel" 
	Local 	cTitulo 		:= "Faturamento"
	 				

	Pergunte(cPerg,.F.)
	
	If Empty(MV_PAR01)
		cTitulo := cTitulo + " - " + MV_PAR02
	Else
		cTitulo := cTitulo + " - " + MV_PAR01 + "/" + MV_PAR02
	EndIf	
	
	oReport := TReport():New(cReport, cTitulo, cPerg, {|oReport| ReportPrint(oReport)}, cDescri) 

	oReport:SetPortrait()	//Imprime o relatorio no formato retrato

	oSection0 := TRSection():New(oReport, "GERAL" , {""})
	TRCell():New(oSection0, "TOTAL_GERAL"	, "", "Total Geral"			, "@!"							, 70	,/*lPixel*/,)	
	
	oSection1 := TRSection():New(oSection0, "DOCUMENTO" , {""})
	TRCell():New(oSection1, "TIPO_DOC"	, "", "Tipo do Documento"			, "@!"							, 70	,/*lPixel*/,{||(cAliasMov)->ESPECIE})	

	
	oSection2 := TRSection():New(oSection1, "FILIAL" , {""})
	TRCell():New(oSection2, "FILIAL"	, "", "Filial" 						, "@!"							, TamSX3("A1_FILIAL")[1]+3	,/*lPixel*/,{||(cAliasMov)->FILIAL })	
	TRCell():New(oSection2, "FIL_NOME"	, "", "Nome" 						, "@!"							, TamSX3("A1_NREDUZ")[1]*2	,/*lPixel*/,{||AllTrim(FWFilialName("00",(cAliasMov)->FILIAL)) })	
	
	
	oSection3 := TRSection():New(oSection2, "CLIENTES" , {""})
	TRCell():New(oSection3, "CLIENTE"	, "", "Cliente"						, "@!"							, TamSX3("A1_NREDUZ")[1]*2	,/*lPixel*/,{||(cAliasMov)->CLIENTE })
	TRCell():New(oSection3, "FATURADO"	, "", "Faturado"					, PesqPict("SE1","E1_VALOR")	, TamSX3("E1_VALOR")[1]		,/*lPixel*/,{||(cAliasMov)->VALOR })

	oBreak0 := TRBreak():New(oSection0, { || (cAliasMov)->ESPECIE }, "TOTAL GERAL..... ", .F.)
	oFunction0 := TRFunction():New(oSection3:Cell("FATURADO"),"TOTALGERAL","SUM", oBreak0,,,,.F.,.F.)	

	oBreak1 := TRBreak():New(oSection1, { || (cAliasMov)->ESPECIE }, "TOTAL ESPECIE..... ", .F.)
	oFunction1 := TRFunction():New(oSection3:Cell("FATURADO"),"TOTALESPECIE","SUM", oBreak1,,,,.F.,.F.)	
	
	oBreak2 := TRBreak():New(oSection2, { || (cAliasMov)->FILIAL }, "TOTAL FILIAL..... ", .F.)
	oFunction2 := TRFunction():New(oSection3:Cell("FATURADO"),"TOTALFIL","SUM",oBreak2,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

	oSection3:SetAutoSize(.F.)

	oSection1:SetHeaderSection(.T.)
	oSection2:SetHeaderSection(.T.)
	oSection3:SetHeaderSection(.T.)
	
	oSection1:SetTotalInLine (.T.)
	oSection2:SetTotalInLine (.T.)
	oSection3:SetTotalInLine (.T.)
	
	oSection1:SetHeaderBreak(.F.) 
	oSection2:SetHeaderBreak(.F.) 
	oSection3:SetHeaderBreak(.T.)   //Imprime o cabecalho das celulas apos a quebra
	
return oReport

//+-------------------------------------------
//|Função: ReportPrint - Imprime o objeto oReport definido na funcao ReportDef.
//+-------------------------------------------
Static Function ReportPrint(oReport)
	Local 	oSection0 		:= 	oReport:Section(1) 
	Local 	oSection1 		:= 	oReport:Section(1):Section(1)
	Local 	oSection2 		:= 	oReport:Section(1):Section(1):Section(1)
	Local 	oSection3 		:= 	oReport:Section(1):Section(1):Section(1):Section(1)
	Local	cDataDe			:=	""
	Local	cDateAte		:=	""
	Local	nTotalGeral		:=	0
	Local	nTotalEspec		:=	0
	Local	nTotalFilial	:=	0
	Local	cEspecAnt		:=	""
	Local	cFilialAnt		:=	""
	
	Private	cAliasMov		:=	GetNextAlias()
	
	If Empty(MV_PAR01)
		cDataDe	:=	MV_PAR02 + "0101"
		cDateAte :=	MV_PAR02 + "1231"	
	Else
		cDataDe	:=	MV_PAR02 + MV_PAR01 + "01"
		cDateAte :=	MV_PAR02 + MV_PAR01 + "31"	
	EndIf
	
	oSection0:BeginQuery()  	
	BeginSql Alias cAliasMov
		SELECT FILIAL, CLIENTE, ESPECIE, MOEDA, SUM(CASE MOEDA WHEN 2 THEN DOLAR ELSE VALOREAL END) AS VALOR FROM ( 
			SELECT 
				F2_FILIAL AS FILIAL, 
				A1_NREDUZ AS CLIENTE ,
				CASE F2_ESPECIE 
					WHEN ' ' THEN 'FATURA' 
					WHEN 'CTE' THEN 'TRANSPORTE' 
					WHEN 'RPS' THEN 'TRANSPORTE'
					WHEN 'CTR' THEN 'INTERNACIONAL' 
					ELSE F2_ESPECIE END AS ESPECIE, 
				F2_MOEDA AS MOEDA, 
				SUM(F2_VALBRUT) AS VALOREAL, 
				SUM(F2_VALBRUT*DT6_TXMOED) AS DOLAR
			FROM %TABLE:SF2% AS SF2
				INNER JOIN %TABLE:SA1% AS SA1 ON SA1.%NOTDEL% AND A1_FILIAL = SUBSTRING(F2_FILIAL,1,2) AND A1_COD = F2_CLIENTE AND A1_LOJA = F2_LOJA
				LEFT JOIN %TABLE:DT6% AS DT6 ON DT6.%NOTDEL% AND DT6_FILDOC = F2_FILIAL AND DT6_DOC = F2_DOC AND DT6_SERIE = F2_SERIE AND DT6_CLIDEV = F2_CLIENTE AND DT6_LOJDEV = F2_LOJA
			WHERE 
				SF2.%NOTDEL%
				AND F2_ESPECIE IN ('RPS','CTE','CTR','  ')
				AND F2_FILIAL BETWEEN %EXP:MV_PAR03% AND %EXP:MV_PAR04%
				AND F2_EMISSAO BETWEEN %EXP:cDataDe% AND %EXP:cDateAte%
				AND F2_TIPO IN ('N','I','C')			
			GROUP BY F2_FILIAL, A1_NREDUZ, F2_ESPECIE, F2_MOEDA
			
			UNION ALL

			SELECT 
				E1_FILIAL AS FILIAL,
				E1_NOMCLI AS CLIENTE,
				'NOTA DE DEBITO' AS ESPECIE,
				E1_MOEDA AS MOEDA,
				E1_VLCRUZ VALOREAL,
				E1_VLCRUZ AS DOLAR
			FROM SE1000 AS SE1
			WHERE 
				SE1.D_E_L_E_T_ = ''
				AND E1_FILIAL BETWEEN %EXP:MV_PAR03% AND %EXP:MV_PAR04%
				AND E1_EMISSAO BETWEEN %EXP:cDataDe% AND %EXP:cDateAte%
				AND E1_TIPO = 'NDE'
			) AS TMP
		GROUP BY FILIAL, CLIENTE, ESPECIE, MOEDA
		ORDER BY ESPECIE, FILIAL, CLIENTE
	EndSql
	oSection0:EndQuery()

	oSection1:SetParentQuery()
		
	oSection2:SetParentQuery()
	oSection2:SetParentFilter({|cParam| (cAliasMov)->ESPECIE == cParam}, {|| (cAliasMov)->ESPECIE })
		
	oSection3:SetParentQuery()		
	oSection3:SetParentFilter({|cParam| (cAliasMov)->ESPECIE + (cAliasMov)->FILIAL == cParam}, {|| (cAliasMov)->ESPECIE + (cAliasMov)->FILIAL })	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao.						 								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection0:SetLineBreak()
	oSection0:Print()	
	
/*
	oSection0:init()
	oSection0:PrintLine()
	oSection1:init()
	oSection1:PrintLine()
	oSection2:init()
	oSection2:PrintLine()
	oSection3:Init()
	While .T.
		
		nTotalGeral += (cAliasMov)->VALOR
		nTotalEspec += (cAliasMov)->VALOR
		nTotalFilial += (cAliasMov)->VALOR
		oSection3:PrintLine()
		
		(cAliasMov)->(dbSkip()) 
		If (cAliasMov)->(EOF()) .or. cEspecAnt != (cAliasMov)->ESPECIE			
			oSection1:SetTotalText("T O T A I S  :" + cEspecAnt)
			oSection1:Finish()
			nTotalEspec := 0
			cEspecAnt := If((cAliasMov)->(EOF()),"",(cAliasMov)->ESPECIE)
			oSection1:init()
			oSection1:PrintLine()
		EndIf
		If (cAliasMov)->(EOF()) .or. cFilialAnt != (cAliasMov)->FILIAL			
			oSection2:SetTotalText("T O T A I S  :" + cFilialAnt + " - " + AllTrim(FWFilialName("00",cFilialAnt)))
			cTotFilial := "T O T A I S  :" + cFilialAnt + " - " + AllTrim(FWFilialName("00",cFilialAnt))
			oSection3:Finish()
			oSection2:Finish()			
			nTotalFilial := 0 
			cFilialAnt := If ((cAliasMov)->(EOF()),"",(cAliasMov)->FILIAL)
			oSection2:init()
			oSection2:PrintLine()
			oSection3:Init()
		EndIf
		If (cAliasMov)->(EOF())
			Exit
		EndIf
	EndDo
	oSection0:Finish()
*/	
return

//+-------------------------------------------
//|Função: AjustaSX1 - Configura Grupo de Perguntas
//+-------------------------------------------
static function AjustaSX1(cPerg)
	Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "F2_FILIAL" )[1] )  
	/*
	Parâmetros/Elementos
	Nome	Tipo	Descrição	Obrigatório	Referência
	cGrupo	Caracter	Nome do grupo de pergunta	 X
	cOrdem	Caracter	Ordem de apresentação das perguntas na tela	 X
	cPergunt	Caracter	Texto da pergunta a ser apresentado na tela	 X
	cPergSpa	Caracter	Texto em espanhol da pergunta a ser apresentado na tela.	 X
	cPergEng	Caracter	Texto em inglês da pergunta a ser apresentado na tela.	 X
	cVar	Caracter	Variável do item	 X
	cTipo	Caracter	Tipo do conteúdo de resposta da pergunta.	 X
	nTamanho	Numérico	Tamanho do campo para resposta	 X
	nDecimal	Numérico	Número de casas decimais da resposta, se houver
	nPreSel	Numérico	Valor que define qual o item do combo estará selecionado na apresentação da tela. Este parâmetro somente deverá ser preenchido quando o parâmetro cGSC for preenchido com "C".
	cGSC	Caracter	Estilo de apresentação da pergunta na tela: - "G" - formato que permite editar o conteúdo da pergunta. - "S" - formato de texto que não permite alteração. - "C" - formato que permite a seleção de dados para a pergunta.	 X
	cValid	Caracter	Validação do item de pergunta
	cF3	Caracter	Nome da consulta F3 que poderá ser acionada pela pergunta.
	cGrpSXG	Caracter	Código do grupo de campos relacionado a pergunta.
	cPyme	Caracter	Define se a pergunta poderá ser apresentada em aplicações do tipo Express.
	cVar01	Caracter	Nome do MV_PAR para a utilização nos programas.	 X
	cDef01	Caracter	Conteúdo em português do primeiro item do objeto, caso seja do tipo Combo.
	cDefSpa1	Caracter	Conteúdo em espanhol do primeiro item do objeto, caso seja do tipo Combo.
	cDefEng1	Caracter	Conteúdo em inglês do primeiro item do objeto, caso seja do tipo Combo.
	cCnt01	Caracter	Conteúdo padrão da pergunta.
	cDef02	Caracter	Conteúdo em português do segundo item do objeto, caso seja do tipo Combo.
	cDefSpa2	Caracter	Conteúdo em espanhol do segundo item do objeto, caso seja do tipo Combo.
	cDefEng2	Caracter	Conteúdo em inglês do segundo item do objeto, caso seja do tipo Combo.
	cDef03	Caracter	Conteúdo em português do terceiro item do objeto, caso seja do tipo Combo.
	cDefSpa3	Caracter	Conteúdo em espanhol do terceiro item do objeto, caso seja do tipo Combo.
	cDefEng3	Caracter	Conteúdo em inglês do terceiro item do objeto, caso seja do tipo Combo.
	cDef04	Caracter	Conteúdo em português do quarto item do objeto, caso seja do tipo Combo.
	cDefSpa4	Caracter	Conteúdo em espanhol do quarto item do objeto, caso seja do tipo Combo.
	cDefEng4	Caracter	Conteúdo em inglês do quarto item do objeto, caso seja do tipo Combo.
	cDef05	Caracter	Conteúdo em português do quinto item do objeto, caso seja do tipo Combo.
	cDefSpa5	Caracter	Conteúdo em espanhol do quinto item do objeto, caso seja do tipo Combo.
	cDefEng5	Caracter	Conteúdo em inglês do quinto item do objeto, caso seja do tipo Combo.
	aHelpPor	Vetor	Help descritivo da pergunta em Português.
	aHelpEng	Vetor	Help descritivo da pergunta em Inglês.
	aHelpSpa	Vetor	Help descritivo da pergunta em Espanhol.
	cHelp	Caracter	Nome do help equivalente, caso já exista um no sistema.
	*/

	PutSX1(cPerg/*cGrupo*/,'01'/*cOrdem*/,"Mes?		:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH01"/*cVar*/,'C'/*cTipo*/,2/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,''/*cValid*/,/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR01"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe o mês de faturamento que deseja ou deixe em branco para imprimir o ano todo'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ )  	
	PutSX1(cPerg/*cGrupo*/,'02'/*cOrdem*/,"Ano? 	:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH02"/*cVar*/,'C'/*cTipo*/,4/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,'naovazio'/*cValid*/,/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR02"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe o ano de faturamento que deseja.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ )  	
	PutSX1(cPerg/*cGrupo*/,'03'/*cOrdem*/,"Filial de?:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH03"/*cVar*/,'C'/*cTipo*/,nTamFilial/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,''/*cValid*/,'SM0'/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR03"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe o código da filial.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ ) 
	PutSX1(cPerg/*cGrupo*/,'04'/*cOrdem*/,"Filial ate?:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH04"/*cVar*/,'C'/*cTipo*/,nTamFilial/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,'naovazio'/*cValid*/,'SM0'/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR04"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe o código da filial.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ ) 
RETURN()     
