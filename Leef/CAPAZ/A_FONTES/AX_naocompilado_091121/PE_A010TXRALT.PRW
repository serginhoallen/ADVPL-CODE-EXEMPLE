Function A010TxRAlt(cGrupo)

 


Local aArea        := GetArea()

Local aAreaSNG    := SNG->(GetArea())

Local lRet        := INCLUI

 



If lRet .and. !empty(cGrupo) .And. SNG->(FieldPos("NG_TAXAPAD")) > 0 
    
	dbSelectArea("SNG")
    
	SNG->(dbSetOrder(1))
    
	If SNG->(dbSeek(xFilial("SNG")+cGrupo))
        
		lRet := Empty(SNG->NG_TAXAPAD)
    
	EndIf

EndIf

 


RestArea(aAreaSNG)

RestArea(aArea)

 



Return lRet