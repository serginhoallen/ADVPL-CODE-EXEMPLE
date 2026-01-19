#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} TMSRZ001
Relatório de Emissões do TMS 
@author Fabio S. Assarice	
@since 15/11/2017
@version P11.8
@return N/A
@description - Relatório com dados de origem e destino dos Documentos emitidos no TMS para gerar DMA - Solicitado por Joice Zanini
/*/

Static lFWCodFil := FindFunction("FWCodFil")

user function TMSRZ001()
	Local 	oReport
	
	Private cPerg		:=	"TMSRZ001"
	Private aDocTMS		:=	{}

	AAdd( aDocTMS, { '1', "Ordem de Coleta"		}) 
	AAdd( aDocTMS, { '2', "CTRC"		}) 
	AAdd( aDocTMS, { '3', "AWB"		}) 
	AAdd( aDocTMS, { '4', "Docto.Bx.Estoque"		})
	AAdd( aDocTMS, { '5', "Nota Fiscal"		}) 
	AAdd( aDocTMS, { '6', "CTRC Devolucao"		}) 
	AAdd( aDocTMS, { '7', "CTRC Reentrega"		}) 
	AAdd( aDocTMS, { '8', "CTRC Complemento"		}) 
	AAdd( aDocTMS, { '9', "CTRC Retorno"		}) 
	AAdd( aDocTMS, { 'A', "CTRC Cortesia"		}) 
	AAdd( aDocTMS, { 'B', "Documento de Apoio 1"}) 
	AAdd( aDocTMS, { 'C', "Documento de Apoio 2" }) 
	AAdd( aDocTMS, { 'D', "Nota Fiscal Reentrega" }) 
	AAdd( aDocTMS, { 'E', "CTRC Armazenagem" }) 
	AAdd( aDocTMS, { 'F', "Nota Fiscal Armazenagem"	 }) 
	AAdd( aDocTMS, { 'G', "Nota Fiscal Complemento" }) 	
	AAdd( aDocTMS, { 'H', "Documento de Apoio 3" }) 	
	AAdd( aDocTMS, { 'I', "Documento de Apoio 4" }) 
	AAdd( aDocTMS, { 'J', "CRT"	 }) 
	AAdd( aDocTMS, { 'K', "Carregamento em Partes" }) 
	AAdd( aDocTMS, { 'L', "CRT Complemento" }) 
	AAdd( aDocTMS, { 'M', "CTRC Anulacao"	 }) 
	AAdd( aDocTMS, { 'N', "Documento de Apoio 5" }) 
	AAdd( aDocTMS, { 'O', "Documento de Apoio 6" }) 
	AAdd( aDocTMS, { 'P', "CTRC Substituicao"	}) 

	AjustaSX1(cPerg)

	oReport := ReportDef()
	oReport:PrintDialog()

return

//+-------------------------------------------
//|Função: ReportDef - Definicao do objeto do relatorio personalizavel e das secoes que serao utilizadas. 
//+-------------------------------------------
Static Function ReportDef()
	Local 	oReport
	Local 	oSection1
	Local 	oSection2
	Local 	oSection3
	Local 	cReport 		:= "TMSRZ001" 				// Nome do relatorio
	Local 	cDescri 		:= "Este programa tem a função de emitir os documentos do TMS emitidos conforme parametros informados" 
	Local 	cTitulo 		:= "Documentos Emitidos"
	 				

	Pergunte(cPerg,.F.)
	
	oReport := TReport():New(cReport, cTitulo, cPerg, {|oReport| ReportPrint(oReport)}, cDescri) 

	oReport:SetPortrait()	//Imprime o relatorio no formato retrato
	
	oSection1 := TRSection():New(oReport, "FILIAL" , {""})
	TRCell():New(oSection1, "FILCOD"	, "", "FILIAL" 						, "@!"	, TamSX3("DT6_FILIAL")[1]+3	,/*lPixel*/,{||(cAliasMov)->FILIAL })	
	TRCell():New(oSection1, "FILDESC"	, "", "DESCR. FILIAL"				, "@!"	, 70	,/*lPixel*/,{||AllTrim(FWFilialName("00",(cAliasMov)->FILIAL)) })	

	oSection2 := TRSection():New(oSection1, "DOCTMS" , {""})
	TRCell():New(oSection2, "DOCCOD"	, "", "COD. DOCUMENTO" 				, "@!"	, TamSX3("DT6_DOCTMS")[1]+3	,/*lPixel*/,{||(cAliasMov)->DOC_TMS })	
	TRCell():New(oSection2, "DOCDESC"	, "", "DESCR. DOCUMENTO"			, "@!"	, 70	,/*lPixel*/,{||AllTrim( fDocTMS((cAliasMov)->DOC_TMS) )})	

	
	oSection3 := TRSection():New(oSection2, "DOCS" , {"DT6"})
	TRCell():New(oSection3, "FILIAL", "DT6", "FILIAL" 						, PesqPict("DT6","DT6_FILDOC")	, TamSX3("DT6_FILDOC")[1]	,/*lPixel*/,{||(cAliasMov)->FILIAL }) 
	TRCell():New(oSection3, "DOC", "DT6", "DOC" 							, PesqPict("DT6","DT6_DOC")		, TamSX3("DT6_DOC")[1]		,/*lPixel*/,{||(cAliasMov)->DOC }) 
	TRCell():New(oSection3, "SERIE", "DT6", "SERIE" 						, PesqPict("DT6","DT6_SERIE")	, TamSX3("DT6_SERIE")[1]	,/*lPixel*/,{||(cAliasMov)->SERIE }) 
	TRCell():New(oSection3, "DATA_EMISSAO", "DT6", "DATA_EMISSAO" 			, PesqPict("DT6","DT6_DATEMI")	, TamSX3("DT6_DATEMI")[1]	,/*lPixel*/,{||DtoC(StoD((cAliasMov)->DATA_EMISSAO)) })
	TRCell():New(oSection3, "VALOR", "DT6", "VALOR" 						, PesqPict("DT6","DT6_VALTOT")	, TamSX3("DT6_VALTOT")[1]	,/*lPixel*/,{||(cAliasMov)->VALOR })	
	TRCell():New(oSection3, "DEVCOD", "SA1", "DEVCOD"						, PesqPict("DUY","DUY_DESCRI")	, TamSX3("DUY_DESCRI")[1]	,/*lPixel*/,{||(cAliasMov)->DEVCOD }) 
	TRCell():New(oSection3, "DEVLOJA", "SA1", "DEVLOJA"						, PesqPict("DUY","DUY_DESCRI")	, TamSX3("DUY_DESCRI")[1]	,/*lPixel*/,{||(cAliasMov)->DEVLOJA }) 
	TRCell():New(oSection3, "DEVNOME", "SA1", "DEVNOME"						, PesqPict("DUY","DUY_DESCRI")	, TamSX3("DUY_DESCRI")[1]	,/*lPixel*/,{||(cAliasMov)->DEVNOME })
	TRCell():New(oSection3, "DEVGIA", "SA1", "DEVGIA"						, PesqPict("DUY","DUY_DESCRI")	, TamSX3("DUY_DESCRI")[1]	,/*lPixel*/,{||(cAliasMov)->DEVGIA }) 
	TRCell():New(oSection3, "ORIGEM", "DUY", "ORIGEM" 						, PesqPict("DUY","DUY_DESCRI")	, TamSX3("DUY_DESCRI")[1]	,/*lPixel*/,{||(cAliasMov)->ORIGEM })
	TRCell():New(oSection3, "DESTINO", "DUY", "DESTINO" 					, PesqPict("DUY","DUY_DESCRI")	, TamSX3("DUY_DESCRI")[1]	,/*lPixel*/,{||(cAliasMov)->DESTINO })

	oBreak3 := TRBreak():New(oSection3, { || (cAliasMov)->FILIAL }, "TOTAL ..... ")

	oFunction2 := TRFunction():New(oSection3:Cell("VALOR"),,"SUM", oBreak3,,,,.F.,.F.)	

	oSection3:SetAutoSize(.T.)

	oSection1:SetHeaderSection(.T.)
	oSection2:SetHeaderSection(.T.)
	oSection3:SetHeaderSection(.T.)
	
	oSection1:SetTotalInLine (.F.)
	oSection2:SetTotalInLine (.T.)
	oSection3:SetTotalInLine (.T.)
	
	oSection1:SetHeaderBreak(.T.) 
	oSection2:SetHeaderBreak(.T.) 
	oSection3:SetHeaderBreak(.T.)   //Imprime o cabecalho das celulas apos a quebra
return oReport

//+-------------------------------------------
//|Função: ReportPrint - Imprime o objeto oReport definido na funcao ReportDef.
//+-------------------------------------------
Static Function ReportPrint(oReport)
	Local 	oSection1 		:= 	oReport:Section(1) 
	Local 	oSection2 		:= 	oReport:Section(1):Section(1)
	Local 	oSection3 		:= 	oReport:Section(1):Section(1):Section(1)
	
	Private	cAliasMov		:=	GetNextAlias()
	
	oSection1:BeginQuery()  	
	BeginSql Alias cAliasMov
	
		SELECT 
			DT6_FILDOC AS FILIAL, 
			DT6_DOC AS DOC, 
			DT6_SERIE AS SERIE, 
			DT6_DOCTMS AS DOC_TMS, 
			DT6_DATEMI AS DATA_EMISSAO, 
			DT6_VALTOT AS VALOR, 
			A1_NOVAGIA AS DEVGIA, 
			A1_COD AS DEVCOD, 
			A1_LOJA AS DEVLOJA, 
			A1_NOME AS DEVNOME, 
			ORI.DUY_DESCRI AS ORIGEM, 
			DES.DUY_DESCRI AS DESTINO
		FROM %TABLE:DT6% AS DT6
			INNER JOIN %TABLE:DUY% AS ORI ON ORI.%NOTDEL%  AND ORI.DUY_GRPVEN = DT6_CDRORI AND ORI.DUY_FILIAL=%XFILIAL:DUY%
			INNER JOIN %TABLE:DUY% AS DES ON DES.%NOTDEL%  AND DES.DUY_GRPVEN = DT6_CDRDES AND DES.DUY_FILIAL=%XFILIAL:DUY%
			INNER JOIN %TABLE:SA1% AS DEV ON DEV.%NOTDEL%  AND DT6_CLIDEV=DEV.A1_COD AND DT6_LOJDEV=DEV.A1_LOJA AND DEV.A1_FILIAL=DT6_FILIAL
		WHERE DT6.%NOTDEL% 
			AND DT6_DOCTMS <> '1'
			AND ( DT6_FILDOC >= %EXP:MV_PAR01% AND DT6_FILDOC <= %EXP:MV_PAR02%)
			AND ( DT6_DATEMI >= %EXP:DtoS(MV_PAR03)% AND DT6_DATEMI <= %EXP:DtoS(MV_PAR04)%)

		ORDER BY
			DT6_FILDOC, DT6_DOCTMS, DT6_DOC, DT6_SERIE
	EndSql
	oSection1:EndQuery()
	
	oSection2:SetParentQuery()
	oSection2:SetParentFilter({|cParam| (cAliasMov)->DOC_TMS == cParam}, {|| (cAliasMov)->DOC_TMS })

	oSection3:SetParentQuery()		
	oSection3:SetParentFilter({|cParam| (cAliasMov)->FILIAL + (cAliasMov)->DOC_TMS == cParam}, {|| (cAliasMov)->FILIAL + (cAliasMov)->DOC_TMS })	

		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao.						 								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1:SetLineBreak()
	oSection1:Print()	
return

//+-------------------------------------------
//|Função: AjustaSX1 - Configura Grupo de Perguntas
//+-------------------------------------------
static function AjustaSX1(cPerg)
	Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "SEA_FILIAL" )[1] )  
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

	PutSX1(cPerg/*cGrupo*/,'01'/*cOrdem*/,"Filial de?	:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH01"/*cVar*/,'C'/*cTipo*/,TamSx3("DT6_FILIAL")[1]/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,''/*cValid*/,'SM0'/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR01"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe a Filial inicial.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ )  	
	PutSX1(cPerg/*cGrupo*/,'02'/*cOrdem*/,"Filial ate? 	:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH02"/*cVar*/,'C'/*cTipo*/,TamSx3("DT6_FILIAL")[1]/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,'naovazio'/*cValid*/,'SM0'/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR02"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe a Filial final.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ )  	
	PutSX1(cPerg/*cGrupo*/,'03'/*cOrdem*/,"Emissao de?	:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH03"/*cVar*/,'D'/*cTipo*/,8/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,''/*cValid*/,''/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR03"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe a data de emissao do documento.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ ) 
	PutSX1(cPerg/*cGrupo*/,'04'/*cOrdem*/,"Emissao ate?	:"/*cPergunt*/,""/*cPergSpa*/,"?"/*cPergEng*/,"MV_CH04"/*cVar*/,'D'/*cTipo*/,8/*nTamanho*/,0/*nDecimal*/,0/*nPreSel*/,'G'/*cGSC*/,'naovazio'/*cValid*/,''/*cF3*/,/*cGrpSXG*/,/*cPyme*/,"MV_PAR04"/*cVar01*/,/*cDef01*/,/*cDefSpa1*/,/*cDefEng1*/,/*cCnt01*/,/*cDef02*/,/*cDefSpa2*/,/*cDefEng2*/,/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,{'Informe a data de emissao do documento.'}/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,/*cHelp*/ ) 
RETURN()     

static function fDocTMS(cCodDoc)
	Local	cRet		:=	""
	Local	nPos		:=	0
	
	nPos := aScan(aDocTMS,{|x| x[1] == cCodDoc})
	if nPos > 0
		cRet:= aDocTMS[nPos][2]
	else
		cRet := "Doc. Não Identificado - " + cCodDoc
	endif
	
return(cRet) 