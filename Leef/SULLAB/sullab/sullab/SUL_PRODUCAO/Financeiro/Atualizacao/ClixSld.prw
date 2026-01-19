User Function ClixSld()

    Local aArea    := GetArea()
    Local aSA1     := SA1->(getArea())
    Local aSC5     := SC5->(getArea())
    Local cCliente := PARAMIXB[1]
    
	If Funname() == "MATA410"
		dbSelectArea('SA1')
		dbSetOrder(1)
		if dbSeek(xFilial('SA1')+cCliente)
			if SA1->A1_SALDUP > 0
				Help(NIL, NIL, "Saldo Duplicatas", NIL, "Cliente com duplicatas em aberto", 1, 0,;
					 NIL, NIL, NIL, NIL, NIL, {""})
			endIf
		endIf
	EndIf

    RestArea(aArea)
    RestArea(aSA1)
    RestArea(aSC5)

Return .T.
