#INCLUDE "PROTHEUS.CH"
User Function FI040ROT() 
Local aRotRet := AClone(PARAMIXB)
aAdd( aRotRet,{"Novo Menu", "u_Fteste()", 0, 7})
Return aRotRet