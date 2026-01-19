#INCLUDE "PROTHEUS.CH"
///////////////////////////////////////////////////////////////////////////////////////////////////////////
//	FUNÇÕES ELABORADAS PARA TRATAMENTO DE INFORMAÇÕES NAS MOVIMENTAÇÕES INTERNAS DO ESTOQUE
//	NAS MOVIMENTAÇÕES MÚLTIPLAS OCORREU A NECESSIDADE DE SEMPRE INFORMAR CENTRO DE CUSTOS,
//	QUE PODEM SER INFORMADOS MANUALMENTE OU ORIUNDOS DA ORDEM DE SERVIÇO.
//	* INCLUÝDO CAMPO 'ORDEM' NO CABEÇALHO DA MOD.2 (U_MT241CAB()).
//	* NO SX3, INCLUÝDO VALIDAÇÃO DE USUÝRIO NO SD3->D3_COD (IIF(ALLTRIM(FUNNAME()) $ "MATA241",U_MT241VL1(cCC,""),.T.))
//	* VERIFICAÇÃO DO CONTEÚDO DO ACOLS AO TÉRMINO DA GRAVAÇÃO DOS REGISTROS (U_MT241GRV()).
//	* VALIDAÇÃO DA O.S. INFORMADA E REPLICAÇÃO DO CENTRO DE CUSTOS PARA A VARIÝVEL 'CCC' (U_MT241VL1)
//	* IDENTIFICA O BEM E O CENTRO DE CUSTOS DA O.S. (U_MT241CCO())
//	* REMOVE VALIDAÇÃO DE ESTRUTURA DE PRODUTOS (U_SD3VESR())
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/
{Protheus.doc} MT241CAB
description CRIA CAMPO 'ORDEM DE SERVICO' NO CABECALHO DA MODELO2 DE MOVIMENTOS INTERNOS (ESTOQUE - MATA241)
@type function
@version 
@author dario.junior
@since 20/11/2020
@return return_type, return_description
OBS: P.E. UTILIZADO EM CONJUNTO COM O P.E. MT241GRV()
/*/
User Function MT241CAB()
/*
	Local oNewDialog	:=	PARAMIXB[1]
	Local aCp			:=	Array(1,2)
	aCp[1][1]			:=	"D3_ORDEM"
	aCp[1][2]=	Space(TamSX3("D3_ORDEM")[1])
	//	Cria variáveis cOsServ,cDescCc e cDescRaiz na Função principal (MATA241).
	//  cOsServ - Esta variável será usada em gatilho para preencher o aCols
	IF	Type("cOsServ") == "U"
		_SetNamedPrvt( "cOsServ" , aCp[1][2] , "MATA241")
	ENDIF
	if	Type("cDescCc") == "U"
		_SetNamedPrvt( "cDescCc" , Space(TamSX3("CTT_DESC01")[1]) , "MATA241")
	endif	
	if SubStr(cFilAnt,1,2) = "02"
		if	Type("cDescRaiz") == "U"
			_SetNamedPrvt( "cDescRaiz" , Space(TamSX3("CTT_DESC01")[1]) , "MATA241")
		endif
	endif

	IF PARAMIXB[2]	==	3
		@0.4,46.5 SAY "O.S." OF oNewDialog
		@0.3,48.5 MSGET aCp[1][2] SIZE TamSX3("D3_ORDEM")[1],0 OF oNewDialog F3 "MNTSTJ" VALID U_MT241VL1(cCC,aCp[1][2])
		if SubStr(cFilAnt,1,2) = "02"
			@0.2,60.5 SAY ("Destino: " +  cDescRaiz) OF oNewDialog
		endif
		@0.8,60.5 SAY ("Desc.CC: " +  cDescCc) OF oNewDialog
	EndIf

	
return (aCp)
*/
return ()
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/
{Protheus.doc} MT241VL1
description EFETUA VALIDAÇÕES/AJUSTES NO CABEÇALHO DO MOVIMENTO INTERNO MOD 2 (MOV. MULTIPLAS)
@type function
@version 
@author dario.junior
@since 20/11/2020
@return return_type, return_description
OBS: FUNÇÃO UTILIZADA EM CONJUNTO COM O P.E. MT241CAB()
/*/
User Function MT241VL1(cCusto,cOrdem)
/*
Local lValid := .T.
Local aOsInfo:= {}
if 	Empty(cCusto) .And. Empty(cOrdem)
	MsgInfo("Para Prosseguir, deve informar a O.S ou o C.Custo deste movimento", "Falta Dados")
	lValid := .F.
endif

If !Empty(cOrdem)
	cOsServ := cOrdem
	aOsInfo	:=	U_MT241CCO(cOrdem)
	if !Empty(aOsInfo)
		cCC		:=	AllTrim(aOsInfo[1][1])
		cCodBem	:=	SubStr(aOsInfo[1][2],1,9)
		dbSelectArea("CTT")
		dbSetOrder(1)
		dbGoTop()
		if SubStr(cFilAnt,1,2) = "02"
			If dbSeek(xFilial("CTT") + SubStr(cCC,1,4))
				cDescRaiz	:=	CTT->CTT_DESC01
			EndIf
		endif
		dbGoTop()
		If dbSeek(xFilial("CTT") + cCC)
			cDescCc		:=	CTT->CTT_DESC01
		EndIf
		dbSelectArea("CTT")
		dbCloseArea()
	EndIf

	iF Empty(cCC)
		lValid := .F.
	EndIf
	If !Empty(	aCols[1, aScan(aHeader, {|X| X[2] = "D3_ORDEM"} ) ]) .And.;
				aCols[1, aScan(aHeader, {|X| X[2] = "D3_ORDEM"} ) ]	<>	cOrdem
		if MsgYesNo(	"Foi detectada alteracao no numero da O.S. Deseja considerar o novo numero?" + CHR(13) + CHR(10),"ATENCAO!! O.S. ALTERADA!")
			For nAc = 1 To Len(aCols)
				aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_ORDEM"} ) ]	:=	cOrdem
				aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_OP"} ) ]	:=	cOrdem + "OS001"
				if SubStr(cCodBem,1,2) <> "FR"
					aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_ZOBS"} ) ]	:=	"BEM: " + cCodBem +;
																				SubStr(aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_ZOBS"} ) ],14,TamSX3("D3_ORDEM")[1] - 14)
				else
					aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_ZOBS"} ) ]	:=	"FROTA: " + cCodBem +;
																				SubStr(aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_ZOBS"} ) ],16,TamSX3("D3_ORDEM")[1] - 16)
				endif
			Next nAc
		endif
	EndIf
EndIf

Return(lValid)
*/
Return()
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/
{Protheus.doc} MT241CCO
description BUSCA INFORMAÇÕES DE BEM E CENTRO DE CUSTOS DA ORDEM DE SERVIÇO INFORMADA.
@type function
@version 
@author dario.junior
@since 20/11/2020
@return return_type, return_description
OBS: FUNÇÃO UTILIZADA EM CONJUNTO COM O P.E. MT241GRV() E USER FUNCTION MT241VL1() - ESTA VINCULADA AO P.E. MT241CAB()
/*/
User Function MT241CCO(cOrdem)
/*
Local	cQry	:=	""
Local	aArray	:=	{}
		cQry	:=	"	SELECT	TJ_CCUSTO,TJ_CODBEM	"
		cQry	+=	"	FROM	"	+	RetSqlName("STJ")
		cQry	+=	"	WHERE	TJ_FILIAL	=	'"	+	xFilial("STJ")	+	"'	"
		cQry	+=	"	AND		TJ_ORDEM		=	'"	+	AllTrim(cOrdem)	+	"'	"
		cQry	+=	"	AND		"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=	''	"
		aArray	:=	{}
		aArray	:=	U_Qry2Array(cQry)
		if Empty(aArray)
			MsgStop("Verificar o numero da O.S. informado.","O.S. NAO FOI LOCALIZADA")
		endif
Return(aArray)
*/
Return()
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA MT241GRV()
//	LOCALIZADO NA FUNÇÃO A241GRAVA()
//	RESPONSAVEL ATUALIZAR ALGUM ARQUIVO OU CAMPO
//	AQUI AJUSTA CAMPOS NA SD3, CASO NECESSÝRIO
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/
{Protheus.doc} MT241GRV
description AJUSTA REGISTROS CONFORME O CONTEÚDO INFORMADO NO CAMPO CRIADO NO P.E. MT241CAB()
@type function
@version 
@author dario.junior
@since 20/11/2020
@return return_type, return_description
OBS: P.E. UTILIZADO EM CONJUNTO COM O P.E. MT241CAB()
/*/
User Function MT241GRV()
/*
	Local aCab		:=	PARAMIXB[2]
	Local cCCusto	:=	""
	For nAc = 1 To Len(aCols)
		If Len(aCab)	>	0
			aOsInfo	:=	U_MT241CCO(aCab[1,2])
			if !Empty(aOsInfo)
				cCCusto	:=	AllTrim(aOsInfo[1][1])
			EndIf
			If	SD3->D3_COD	<>	aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_COD"} ) ]
				dbSelectArea("SD3")
				dbSetOrder(2)
				dbGoTop()
				If dbSeek(xFilial("SD3") + PARAMIXB[1] + aCols[nAc, aScan(aHeader, {|X| X[2] = "D3_COD"} ) ] )
					if SD3->D3_ORDEM	<>	AllTrim(aCab[1,2])
						RECLOCK("SD3",.F.)
						SD3->D3_ORDEM	:=	AllTrim(aCab[1,2])
						MSUNLOCK()
					endif
					if SD3->D3_CC	<>	cCCusto
						RECLOCK("SD3",.F.)
						SD3->D3_CC	:=	cCCusto
						MSUNLOCK()
					endif
				EndIf
			EndIf
		EndIf
	Next nAc
*/
RETURN
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA SD3VESR()
//	LOCALIZADO NA FUNÇÃO A240Alert()
//	RESPONSAVEL POR VERIFICAR SE O PRODUTO DIGITADO NÃO FAZ PARTE DA ESTRUTURA DA OP.
//	AQUI RETORNA FALSO, PARA NÃO VERIFICAR.
///////////////////////////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION	SD3VESR()	
Local lRet	:=	.F.
RETURN(lRet)
///////////////////////////////////////////////////////////////////////////////////////////////////////////


