#INCLUDE "PROTHEUS.CH" 
#INCLUDE "RWMAKE.CH"

/*/{Protheus.doc} SPDPIS07
Inclusão do ponto de entrada SPDPIS07, para possibilitar a geração do registro 0500 quando o código da conta contábil
é diferente do informado na nota fiscal.
@author Cleverson Moraes
@since 05/07/2021
@version P12
@version 1.0
@Chamado #69645 - 20210524624104
/*/

User Function SPDPIS07()

    Local	cFilial		:=	PARAMIXB[1]	//FT_FILIAL
    Local	cTpMov		:=	PARAMIXB[2]	//FT_TIPOMOV
    Local	cSerie		:=	PARAMIXB[3]	//FT_SERIE
    Local	cDoc		:=	PARAMIXB[4]	//FT_NFISCAL
    Local	cClieFor	:=	PARAMIXB[5]	//FT_CLIEFOR
    Local	cLoja		:=	PARAMIXB[6]	//FT_LOJA
    Local	cItem		:=	PARAMIXB[7]	//FT_ITEM
    Local	cProd		:=	PARAMIXB[8]	//FT_PRODUTO	 	
    Local	cConta		:=	""
    cConta	:=	POSICIONE("SB1",1,XFILIAL("SB1")+cProd,"B1_CONTA")

Return cConta
