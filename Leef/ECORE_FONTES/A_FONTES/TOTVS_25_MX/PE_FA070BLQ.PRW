#include 'TOTVS.CH'
#Include 'PROTHEUS.CH'
User function FA070BLQ()
    Local lRet := .T.
    if (FindFunction("U_ShwMnd"))
       U_ShwMnd()
    endif  
Return lRet
