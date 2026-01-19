#Include "Protheus.ch"

User Function M215SC()

local _nQuje := 0

//msgalert("m215sc")
if (SC1->C1_QUJE > 0)
	_nQuje := SC1->(C1_QUANT - C1_QUJE)
endif

U_C2COMA01(SC1->C1_PRODUTO,,.F.,_nQuje)

Return(.T.)