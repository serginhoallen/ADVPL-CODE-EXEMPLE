#include 'totvs.ch'
User function MT150DEL()     
If SC1->(dbSeek(xFilial("SC1") + SC8->(C8_NUMSC + C8_ITEMSC)))
    RecLock("SC1",.F.)
    SC1->C1_IDENT := ''
    SC1->C1_COTACAO := ''
    MsUnlock()
EndIf 
Return 
