#include 'protheus.ch'
#include 'parmtype.ch'

User Function SPDPIS07()

	Local   cFilial		:=	PARAMIXB[1]	//FT_FILIAL
	Local	cTpMov		:=	PARAMIXB[2]	//FT_TIPOMOV
	Local	cSerie		:=	PARAMIXB[3]	//FT_SERIE
	Local	cDoc		:=	PARAMIXB[4]	//FT_NFISCAL
	Local	cClieFor	:=	PARAMIXB[5]	//FT_CLIEFOR
	Local	cLoja		:=	PARAMIXB[6]	//FT_LOJA
	Local	cItem		:=	PARAMIXB[7]	//FT_ITEM
	Local	cProd		:=	PARAMIXB[8]	//FT_PRODUTO		
	Local	cConta		:=	""

	_aArea := GetArea()

	SFT->(DbSetOrder(1))
	SFT->(MsSeek(cFilial+cTpMov+cSerie+cDoc+cClieFor+cLoja+cItem+cProd))


	cConta := IIf(Empty(SFT->FT_CONTA),POSICIONE("SDE",1,xFilial("SDE")+cDoc+cSerie+cClieFor+cLoja+cItem+"01","DE_CONTA"),SFT->FT_CONTA)

	RestArea(_aArea)

Return cConta