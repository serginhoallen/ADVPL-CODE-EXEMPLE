#Include "Rwmake.ch"
#Include "Protheus.ch"
#Include "TbiConn.ch"
#Include "FileIo.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: GTCOMI01 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: RELAÇÃO DE PEDIDOS PENDENTES DE APROVAÇÃO
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Dario Jr  			DATA:  29/11/2017                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// OBJETIVO: GERAR ARQUIVO COM INFORMAÇÕES DE PEDIDOS DE COMPRAS PENDENTES                            																			
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
USER FUNCTION	GTCOMI01()

Local cQuery	:=	""
Local cLog	 	:=	""
Local cEnter	:=	CHR(13) + CHR(10)
Local aLog		:=	{}
Local cArqLog	:=	"C:\TOTVS\ERP\Protheus11\Protheus_Data\cProva"
//Local LArqOk	:=	.F.
Local n1		:=	1

Alert("Início")
//	Cabeçalho do arquivo

cLog	:=	"*************************************************************"	+	cEnter
cLog	+=	"          Pedidos Pendentes de Aprovação			          "	+	cEnter
cLog	+=	"*************************************************************"	+	cEnter
cLog	+=	"   Data: " + DToC(MsDate()) + "       Hora: " + Time()        	+	cEnter
cLog	+=	"*************************************************************"	+	cEnter


//	Alimenta o Array

cQuery	:=	"	SELECT	C7_FILIAL				AS	'FILIAL'			,	"
cQuery	+=	"			AL_DESC					AS	'GRUPO APROV.'		,	"
cQuery	+=	"			AL_NIVEL				AS	'NIVEL APROV.'		,	"
cQuery	+=	"			AL_NOME					AS	'APROV. ORIG.'		,	"
cQuery	+=	"			AK_NOME					AS	'APROV. PENDENTE'	,	"
cQuery	+=	"			C7_NUM					AS	'NUM. PEDIDO'		,	"
cQuery	+=	"			C7_ITEM					AS	'ITEM'				,	"
cQuery	+=	"			C7_OBS					AS	'OBSERVAÇÕES'		,	"
cQuery	+=	"			C7_DESCRI				AS	'DESCR. PROD.'		,	"
cQuery	+=	"			C7_QUANT				AS	'QUANTIDADE'		,	"
cQuery	+=	"			C7_TOTAL				AS	'TOTAL'				,	"
cQuery	+=	"			A2_NREDUZ				AS	'FORNECEDOR'		,	"
cQuery	+=	"			Y1_NOME					AS	'SOLICITANTE'		,	"
cQuery	+=	"			C7_EMISSAO				AS	'EMISSAO'			,	"
cQuery	+=	"			E4_DESCRI				AS	'COD. PAGTO'			"
cQuery	+=	"	FROM		"	+	RetSqlName("SC7")
cQuery	+=	"	INNER JOIN	"	+	RetSqlName("SY1")
cQuery	+=	"	ON			Y1_FILIAL			=	SUBSTRING(C7_FILIAL,1,4)	"
cQuery	+=	"	AND			Y1_USER				=	C7_USER	"
cQuery	+=	"	INNER JOIN	"	+	RetSqlName("SA2")
cQuery	+=	"	ON			A2_COD				=	C7_FORNECE	"
cQuery	+=	"	AND			A2_LOJA				=	C7_LOJA	"
cQuery	+=	"	INNER JOIN	"	+	RetSqlName("SE4")
cQuery	+=	"	ON			E4_CODIGO			=	C7_COND	"
cQuery	+=	"	INNER JOIN	"	+	RetSqlName("SCR")
cQuery	+=	"	ON			CR_FILIAL			=	C7_FILIAL	"
cQuery	+=	"	AND			CR_NUM				=	C7_NUM	"
cQuery	+=	"	INNER JOIN	"	+	RetSqlName("SAK")
cQuery	+=	"	ON			AK_FILIAL			=	CR_FILIAL	"
cQuery	+=	"	AND			AK_USER				=	CR_USER	"
cQuery	+=	"	INNER JOIN	"	+	RetSqlName("SAL")
cQuery	+=	"	ON			AL_FILIAL			=	CR_FILIAL	"
cQuery	+=	"	AND			(AL_USER				=	CR_USER	OR	AL_USER				=	CR_USERORI)	"
cQuery	+=	"	AND			AL_NIVEL			=	CR_NIVEL	"
cQuery	+=	"	WHERE		C7_FILIAL			BETWEEN	'      '	AND	'ZZZZZZ'	"
cQuery	+=	"	AND			C7_EMISSAO			BETWEEN	'20171001'	AND	'"	+	DToS(MsDate())	+	"'	"
cQuery	+=	"	AND			C7_QUJE				<	C7_QUANT	"
cQuery	+=	"	AND			C7_CONAPRO			=	'B'	"
cQuery	+=	"	AND			CR_DATALIB			=	''	"
cQuery	+=	"	AND			"	+	RetSqlName("SCR")	+	".D_E_L_E_T_	=	''	"
cQuery	+=	"	AND			"	+	RetSqlName("SAK")	+	".D_E_L_E_T_	=	''	"
cQuery	+=	"	AND			"	+	RetSqlName("SAL")	+	".D_E_L_E_T_	=	''	"
cQuery	+=	"	AND			"	+	RetSqlName("SC7")	+	".D_E_L_E_T_	=	''	"

aLog := U_Qry2Array(cQuery)

Alert("Len - 1 - cLog: " + StrZero(Len(cLog),4))

Alert("Len aLog: " + StrZero(Len(aLog),4))

//	Insere Itens do arquivo	
For	n1	= 1	to	Len(aLog)
	cLog	+=	AllTrim( aLog[n1])	+	cEnter
Next

Alert("Len - 2 - cLog: " + StrZero(Len(cLog),4))

//	Gravação do arquivo
MemoWrite(cArqLog	+	DToS(MsDate())	+	"_PEDIDOS_PENDENTES.log",cLog)

Alert("Fim")

RETURN

