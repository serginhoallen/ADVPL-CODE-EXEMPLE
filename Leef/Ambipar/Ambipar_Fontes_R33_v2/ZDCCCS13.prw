#include 'protheus.ch'
#include 'parmtype.ch'

user function ZDCCCS13(dDataIni,dDataFin,aWizard)
	Local cAliasSE1	:= "SE1"
	Local cCampos	:= ""
	Local lTop		:= .F.
	Local aCampos	:= {}

	//Array com campo da tabela temporária
	aadd(aCampos,{"TPESSOA"		,'C'	,02	,0})
	aadd(aCampos,{"CGC"		  	,'C'	,14	,0})
	aadd(aCampos,{"NFISCAL"		,'C'	,09	,0})
	aadd(aCampos,{"SERIE"		,'C'	,03	,0})
	aadd(aCampos,{"EMISSAO"		,'C'	,08	,0})
	aadd(aCampos,{"VALBRUT"		,'N'	,14	,2})
	aadd(aCampos,{"VALRET"		,'N'	,14	,2})
	aadd(aCampos,{"ANO"		  	,'C'	,04	,0})
	aadd(aCampos,{"MES"			,'C'	,02	,0})
	aadd(aCampos,{"CODREC"		,'C'	,04	,0})

	//CRIA TABELA TEMPORARIA E INDICE
	cArqTrab :=CriaTrab(aCampos,.T.)
	dbUseArea(.T.,,cArqTrab,"S13",.F.,.F.)
	IndRegua( "S13", cArqTrab,"CGC")
	dbSelectArea("S13")

	cCampos += "SE1.E1_NUM,SE1.E1_PREFIXO,SE1.E1_EMISSAO,SE1.E1_VALOR,SE1.E1_INSS,"
	cCampos += "SA1.A1_TPESSOA,SA1.A1_CGC"
	cCampos := "%" + cCampos + "%"

	cAliasSE1 := GetNextAlias()
	BeginSql Alias cAliasSE1
		SELECT
		%Exp:cCampos%
		FROM
		%TABLE:SE1% SE1, %TABLE:SA1% SA1
		WHERE
		SE1.E1_FILIAL=%XFILIAL:SE1% AND
		SA1.A1_FILIAL=%XFILIAL:SA1% AND
		SE1.E1_CLIENTE=SA1.A1_COD AND
		SE1.E1_LOJA=SA1.A1_LOJA AND
		SE1.E1_CLIENTE BETWEEN %exp:aWizard[1,3]% AND %exp:aWizard[1,5]% AND
		SE1.E1_LOJA    BETWEEN %exp:aWizard[1,4]% AND %exp:aWizard[1,6]% AND
		SE1.E1_INSS > 0 AND
		SE1.E1_EMISSAO between %exp:mv_par01% AND %exp:mv_par02% AND
		SE1.E1_EMISSAO <= %exp:dDataBase% AND
		SE1.%NotDel% AND
		SA1.%NotDel%
		ORDER BY SA1.A1_CGC
	EndSql
	DbSelectArea(cAliasSE1)
	(cAliasSE1)->(DbGoTop())

	ProcRegua((cAliasSE1)->(RecCount()))
	(cAliasSE1)->(DbGoTop())
	dbSelectArea("S13")
	DbSetOrder(1)
	DO While !(cAliasSE1)->(EOF())
		IncProc("Verificando Documentos: ")
		RecLock("S13",.T.)
		S13->TPESSOA	:=	(cAliasSE1)->A1_TPESSOA
		S13->CGC	 	:=  (cAliasSE1)->A1_CGC
		S13->NFISCAL	:=	(cAliasSE1)->E1_NUM
		S13->SERIE 		:=	(cAliasSE1)->E1_PREFIXO
		S13->EMISSAO	:=  SubStr((cAliasSE1)->E1_EMISSAO,7,2)+SubStr((cAliasSE1)->E1_EMISSAO,5,2)+SubStr((cAliasSE1)->E1_EMISSAO,1,4)
		S13->VALBRUT	:=	(cAliasSE1)->E1_VALOR
		S13->VALRET		:=	(cAliasSE1)->E1_INSS
		S13->ANO		:=	aWizard[1,1]
		S13->MES		:=	aWizard[1,2]
		S13->CODREC		:=	aWizard[1,7]
		IncProc("Processando Documentos")
		(cAliasSE1)->(DbSkip())
	EndDo

	DbSelectArea (cAliasSE1)
	(cAliasSE1)->(DbCloseArea())

Return