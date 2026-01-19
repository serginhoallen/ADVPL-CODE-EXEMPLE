User Function PNA280ROT()
Local aArea 	:= GetArea()
Local aRotina 	:= ParamixB[1]
//Alert("Passou pelo PE PNA280ROT)
aAdd(aRotina, { "Periodo de Apontamento","U_UTC_PON001", 0 , 5, ,.F.})
RestArea(aArea)
Return (aRotina)