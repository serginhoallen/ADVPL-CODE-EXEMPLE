#include "protheus.ch"


User Function M460RAT()
***********************
Local aValor  := paramixb
Local nFrete  := 0
Local nTotVlr := 0
Local aPedidos := {}
Local i
//Adiciona pedidos distintos e soma valor total da nota para o rateio

For i:=1 to len(aValor)
	
	If 	(aScan(aPedidos,{|x| x[1] == aValor[i][1]})) == 0
		aADD(aPedidos, {aValor[i][1]})
	EndIf
	
	dbSelectArea("SC6")
	dbSetOrder(1)
	If dbSeek(xFilial("SC6")+aValor[i][1]+aValor[i][2])
		nTotVlr += SC6->C6_VALOR
	EndIf
Next i

//Soma valor do frete de todos os pedidos faturados.

For i:=1 to Len(aPedidos)
	dbSelectArea("SC5")
	dbSetOrder(1)
	If dbSeek(xFilial("SC5")+aPedidos[i][1])
		nFrete += SC5->C5_FRETE
	EndIf
Next i

//Realiza o rateio do valor do frete para cada item da nota.

For i:=1 to len(aValor)
	dbSelectArea("SC6")
	dbSetOrder(1)
	If dbSeek(xFilial("SC6")+aValor[i][1]+aValor[i][2])
		aValor[i][4]:=(nFrete*SC6->C6_VALOR)/nTotVlr
	EndIf
Next i

Return aValor
