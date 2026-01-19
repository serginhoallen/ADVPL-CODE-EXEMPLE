/*
	PE MT241TOK()
		CHAMADO NA CONFIRMAÇÃO DE INCLUSÃO DO MOVIMENTO INTERNO DE ESTOQUE (MATA241.PRW).
		EFETUA VALIDAÇÕES NOS REGISTROS INSERIDOS.
*/
#DEFINE CRLF Chr(13)+Chr(10)
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
//	VALIDAÇÃO DA MOVIMENTAÇÃO COMPLETA
///////////////////////////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION	MT241TOK()
Local	lRet	:=	.T.
/*
Local	cOrdem	:=	""
Local	cQry	:=	""
Local	aArray	:=	{}
Local	cEol	:=	chr(13)	+	chr(10)
Local	cCCusto1:=	""


For n = 1 To	Len(aCols)

	cOrdem	:=	""

	If !Empty(D3_ORDEM)
		aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "D3_ORDEM" })] := D3_ORDEM
	EndIf
	

	cOrdem	:= aCols[n,aScan(aHeader,{|x| Alltrim(x[02]) == "D3_ORDEM" })]
	If	n = 1
		cCCusto1	:=	cCC
	EndIf
	Do case
		Case	Empty(cCC) .And.	Empty(cOrdem)
			MsgStop("Centro de Custos ou Ordem de Serviço (Item: " + StrZero( n,4 ) +	") Não informado!","Atenção!")
			lRet	:=	.F.
			exit
		Case	Empty(cCC) .And.	!Empty(cOrdem)
			cQry	:=	"	SELECT	TJ_CCUSTO	"
			cQry	+=	"	FROM	"	+	RetSqlName("STJ")
			cQry	+=	"	WHERE	TJ_FILIAL	=	'"	+	xFilial("STJ")	+	"'	"
			cQry	+=	"	AND		TJ_ORDEM		=	'"	+	cOrdem	+	"'	"
			cQry	+=	"	AND		"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=	''	"
			aArray	:=	{}
			aArray	:=	U_Qry2Array(cQry)
			If	!Empty(aArray)
				cCC	:=	AllTrim(aArray[1,1])
			EndIf
		Case	!Empty(cCC) .And.	Empty(cOrdem)
			If	!MsgYesNo(	"Ordem de Serviço não informada no item: " + StrZero( n,4 ) +	")"	+	cEol	+	;
							"Este movimento não atualizará nenhuma Ordem de Serviço de Manutenção"	+	cEol	+	;
							"Confirma a movimentação dessa forma?"	+	cEol	+	;
							"Esta informação será gravada para possíveis auditorias." , "Atenção!")
				lRet	:=	.F.
				exit
			Else
				SD3->D3_ZLOG1	:=	"Em " + DtoC(dDataBase) + SUBSTR(TIME(), 1, 2) + ", " + cUserName + " confirmou a inclusão deste registro sem informar a O.S."
			EndIf
	EndCase
	If	n > 1
		cQry	:=	"	SELECT	TJ_CCUSTO	"
		cQry	+=	"	FROM	"	+	RetSqlName("STJ")
		cQry	+=	"	WHERE	TJ_FILIAL	=	'"	+	xFilial("STJ")	+	"'	"
		cQry	+=	"	AND		TJ_ORDEM		=	'"	+	aCols[n,aScan(aHeader,{|x| x[2] = "D3_ORDEM"})]	+	"'	"
		cQry	+=	"	AND		"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=	''	"
		cQry	+=	"	UNION	"
		cQry	+=	"	SELECT	TJ_CCUSTO	"
		cQry	+=	"	FROM	"	+	RetSqlName("STJ")
		cQry	+=	"	WHERE	TJ_FILIAL	=	'"	+	xFilial("STJ")	+	"'	"
		cQry	+=	"	AND		TJ_ORDEM		=	'"	+	aCols[(n-1),aScan(aHeader,{|x| x[2] = "D3_ORDEM"})]	+	"'	"
		cQry	+=	"	AND		"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=	''	"
		aArray	:=	{}
		aArray	:=	U_Qry2Array(cQry)
		If	!Empty(aArray)
			cCcA1	:=	aArray[1][1]
			For nA	= 1	To Len(aArray)
				If aArray[nA,1]	<>	cCcA1
					MsgStop("Centro de Custos do item " + StrZero( n,4 ) + " diferente dos demais itens!" + CRLF + "Utilize um novo lançamento.","Atenção!")
					lRet	:=	.F.
					exit
				EndIf
			Next nA
		EndIf
	EndIf
Next
*/
RETURN	lRet
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
