#include 'protheus.ch'
#include 'parmtype.ch'

user function MT103LDV()
	Local	aRet		:=	PARAMIXB[1] //aLinha original
	Local	cAliasD2_	:=	PARAMIXB[2]

	AAdd( aRet, { "D1_ITEMCTA", (cAliasD2_)->D2_ITEMCC, Nil } )
	AAdd( aRet, { "D1_CLVL", (cAliasD2_)->D2_CLVL, Nil } )
	
	__cCCusto := (cAliasD2_)->D2_CCUSTO 
	__cItemCta := (cAliasD2_)->D2_ITEMCC
return(aRet)