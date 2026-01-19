USER FUNCTION CFSC9()
Local cAreaAnt:=alias(),;
aAreaSA1:=SA1->(Getarea()),;
aAreaSA2:=SA2->(Getarea())
Local nNome
Local _nPed := SC9->C9_PEDIDO
DbSelectArea("SC5")                                   
SC5->(DbSetOrder(1))
SC5->(DbGotop())
If DbSeek(xFilial("SC5")+_nPed)
	IF SC5->C5_TIPO $ 'B\D'
		nNome:=POSICIONE("SA2",1,XFILIAL("SA2")+SC9->C9_CLIENTE,"A2_NREDUZ")
	Else
		nNome:=POSICIONE("SA1",1,XFILIAL("SA1")+SC9->C9_CLIENTE,"A1_NREDUZ")
	Endif
else
	nNome:=POSICIONE("SA1",1,XFILIAL("SA1")+SC9->C9_CLIENTE,"A1_NREDUZ")
Endif
// Restaura o ambiente
Restarea(aAreaSA1)
Restarea(aAreaSA2)
dbSelectArea(cAreaAnt) 
return (nNome)
