#include 'protheus.ch'
user function MT120BRW()  

local _aArea := getarea()

aAdd(	aRotina,{"VEDAMOTORS","U_VED186()", 0, 6, 0, Nil }) //"VEDAMOTORS" 
AAdd( 	aRotina, { "Integrar Pedido X Narwal"                , "u_NWLSELPED", 0, 6 } )

restarea(_aArea)

return
