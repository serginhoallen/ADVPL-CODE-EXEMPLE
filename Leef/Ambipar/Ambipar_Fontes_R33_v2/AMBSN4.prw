#include 'protheus.ch'
#include 'parmtype.ch'

user function AMBSN4A()
	Local	aArea		:=	GetArea()
	Local	aAreaSN3	:=	SN3->(GetArea())
	Local	aAreaSN4	:=	SN4->(GetArea())
	Local	nRet		:=	0
	Local	nValor		:=	SN4->N4_VLROC1
	Local	nValor01	:=	0
	Local	nValor10	:=	0
	Local	cTipo		:=	SN4->N4_TIPO
	//Local	cBaseCpl	:=	SN4->(N4_FILIAL+N4_CBASE+N4_ITEM)+DtoS(SN4->N4_DATA)
	Local	cAliasQry	:=	GetNextAlias()
	Local	lTipo01		:=	.F.
	Local	lTipo10		:=	.F.
	
	BeginSQL Alias cAliasQry
		SELECT
			N4_TIPO, N4_VLROC1
		FROM 
			%TABLE:SN4% AS SN4
		WHERE
			SN4.%NOTDEL%
			AND N4_FILIAL = %EXP:SN4->N4_FILIAL%
			AND N4_CBASE = %EXP:SN4->N4_CBASE%
			AND N4_ITEM = %EXP:SN4->N4_ITEM%
			AND N4_DATA = %EXP:DtoS(SN4->N4_DATA)%
			AND N4_TIPO IN ('01','10')
			AND N4_TIPOCNT = '4'
	EndSQL

	While ! (cAliasQry)->(EOF())
		If (cAliasQry)->N4_TIPO == '01'
			nValor01 := (cAliasQry)->N4_VLROC1
			lTipo01 := .T.
		Else
			nValor10 := (cAliasQry)->N4_VLROC1
			lTipo10 := .T.
		EndIf 
		(cAliasQry)->(dbSkip())
	EndDo

	(cAliasQry)->(dbCloseArea())
	//nValor01 := RETFIELD("SN3", 1, cBaseCpl + "01", "N3_VRDMES1")
	//nValor10 := RETFIELD("SN3", 1, cBaseCpl + "10", "N3_VRDMES1")
	
	IF SN4->N4_TIPOCNT == "4" .and. ( ( cTipo == "01" .and. !lTipo10) .or. cTipo == "10")  // N4_TIPOCNT="4"  Para não duplicar o lançamento "orientação Totvs"
	
		nRet := nValor10 - nValor01	                                                                    
	
	EndIf
	
	RestArea(aAreaSN3)
	RestArea(aAreaSN4)
	RestArea(aArea)
return(nRet)