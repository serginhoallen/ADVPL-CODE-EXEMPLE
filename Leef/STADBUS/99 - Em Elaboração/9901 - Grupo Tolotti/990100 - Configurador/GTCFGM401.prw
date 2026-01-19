/*
	COMPLEMENTO PARA FÓRMULAS DA TABELA SM4
*/
USER FUNCTION	GTCFGM401(cFormula,nProc)
Local	cRet	:=	""
Local	cQry	:=	""
Local	aArray	:=	{}

Do Case
	Case	cFormula	==	'013'		//	Formula 013 - Mensagem para NF de Devolução
		If	nProc	=	1	//	Retorna data de emissão da NF Original
			cQry	:=	"	SELECT	F1_EMISSAO	"
			cQry	+=	"	FROM	"	+	RetSqlName("SF1")
			cQry	+=	"	WHERE	F1_FILIAL	=	'"	+	xFilial("SF1")	+	"'	"
			cQry	+=	"	AND		F1_FORNECE	=	'"	+	SC6->C6_CLI	+	"'
			cQry	+=	"	AND		F1_LOJA		=	'"	+	SC6->C6_LOJA	+	"'
			cQry	+=	"	AND		F1_SERIE	=	'"	+	SC6->C6_SERIORI	+	"'
			cQry	+=	"	AND		F1_DOC		=	'"	+	SC6->C6_NFORI	+	"'
			cQry	+=	"	AND		"	+	RetSqlName("SF1")	+	".D_E_L_E_T_	=	''	"
			aArray	:=	{}
			aArray	:=	U_Qry2Array(cQry)
			If	!Empty(aArray)
				cRet	:=	DtoC(aArray[1,1])	
			EndIf
		EndIf
		If	nProc	=	2	//	Retorna o nome do Fornecedor
			cQry	:=	"	SELECT	A2_CGC,A2_NOME	"
			cQry	+=	"	FROM	"	+	RetSqlName("SA2")
			cQry	+=	"	WHERE	A2_FILIAL	=	'"	+	xFilial("SA2")	+	"'	"
			cQry	+=	"	AND		A2_COD		=	'"	+	SC6->C6_CLI	+	"'
			cQry	+=	"	AND		A2_LOJA		=	'"	+	SC6->C6_LOJA	+	"'
			cQry	+=	"	AND		"	+	RetSqlName("SA2")	+	".D_E_L_E_T_	=	''	"
			aArray	:=	{}
			aArray	:=	U_Qry2Array(cQry)
			If	!Empty(aArray)
				cRet	:=	AllTrim(aArray[1,1])	+ " - " + AllTrim(aArray[1,2])
			EndIf
		EndIf
EndCase

RETURN(cRet)