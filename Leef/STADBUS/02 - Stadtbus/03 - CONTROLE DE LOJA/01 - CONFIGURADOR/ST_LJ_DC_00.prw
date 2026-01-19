#include "TopConn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ST_LJ_DC_00      º Autor ³ Dario Jr    º Data ³  01/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³FUNÇÕES UTILIZADAS PARA INTERVENÇÕES NO DICIONÁRIO 		  º±±
±±º          ³NO MÓDULO CONTROLE DE LOJAS								  º±±
±±º          ³          									              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS11 - STADTBUS                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±0±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/***************************************************************************/
/*	GATILHOS	************************************************************/
/***************************************************************************/

/*/{Protheus.doc} STLJX700
FUNÇÕES UTILIZADAS PARA INTERVENÇÕES NO DICIONÁRIO NO MÓDULO CONTROLE DE LOJAS
@author Stadtbus
@since 01/02/2014
@version 1.0
@param cFuncao, character, Nome da Função 
@param xPar02, variável, Parametro 2
@param xPar03, variável, Parametro 3
@table SZL
/*/USER FUNCTION STLJX700(cFuncao,xPar02,xPar03)

DO CASE
	/***************************************************************************/
	/* FUNCAO	: GERA_SER_SZL - ELABORADO POR: DARIO JR - 14/03/2014	********/
	/* OBJETIVO	: MONTAGEM DA SÉRIE INTERMUNICIPAL						********/
	/*			: A PARTIR DE CAMPOS PERSONALIZADOS						********/
	/***************************************************************************/
	Case cFuncao	=	'GERA_COD_SZL'
		Private cProxSeq	:=	''
		Private cQuery		:=	''
		Private cCodigo		:=	''
		cQuery	:=	"	SELECT	TOP 1	ZL_SERIESI	"
		cQuery	+=	"	FROM	" + RetSqlName('SZL') + " "
		cQuery	+=	"	WHERE	ZL_FILIAL	=	'" +xFilial("SZL")+ "'
		cQuery	+=	"	AND		ZL_SERIESI	LIKE	'" + (xPar02+Alltrim(cValToChar(Val(xPar03)))) + "%'	"
		cQuery	+=	"	AND		" + RetSqlName('SZL') + ".D_E_L_E_T_	=	''	"
		cQuery	+=	"	ORDER	BY	ZL_SERIESI	DESC	"
		If Select('TRBSZL')	>	0
			dbSelectArea('TRBSZL')
			dbCloseArea()
		EndIf
		TCQUERY cQuery NEW ALIAS 'TRBSZL'
		dbSelectArea('TRBSZL')
		dbGoTop()
		If !EOF('TRBSZL')
			cProxSeq	:=	Soma1(Substr(TRBSZL->ZL_SERIESI,3,1))
		Else
			cProxSeq	:=	Soma1("0")
		Endif
		cCodigo	:=	Alltrim(xPar02) + Alltrim(cValToChar(Val(xPar03))) + cProxSeq

		If Select('TRBSZL')	>	0
			dbSelectArea('TRBSZL')
			dbCloseArea()
		EndIf

		Return(cCodigo)
END CASE

RETURN()