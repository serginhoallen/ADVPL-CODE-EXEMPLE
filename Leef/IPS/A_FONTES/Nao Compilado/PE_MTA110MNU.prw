User Function MTA110MNU()
Local aTRB := GetArea()
aadd(aRotina,{'Impressao(MATR140-Sol.Compra)','U_MATR140("SC1",SC1->(RECNO()),2)' , 0 , 3,0,NIL})
RestArea(aTRB)
Return
