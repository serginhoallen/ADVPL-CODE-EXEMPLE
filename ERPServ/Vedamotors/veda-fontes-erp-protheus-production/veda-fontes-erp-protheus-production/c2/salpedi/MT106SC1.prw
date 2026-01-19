#Include "Protheus.ch"

User Function MT106SC1()

local _aSolic := paramixb

//msgalert("mt106sc1")
U_C2COMA01(SC1->C1_PRODUTO,,.T.,SC1->C1_QUANT)

//função que é responsável pelo disparo do m-Messenger
MEnviaMail("035",{_aSolic[2]})

Return()

