#include "totvs.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MNTB4351    ºAutor  ³ Diego Bueno          º Data ³  17/08/17º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Complementa campos de Custo no Ret. Os. Mod.2              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MNTB4351()
Local aArea 	:= getArea()
Local aAreaSC1 	:= SC1->(getArea())
Local aAreaSC7 	:= SC7->(getArea())
Local nPosCusto := aScan(aHoBrw6,{|x| Trim(Upper(x[2])) == "TL_CUSTO"   })
Local nPosQuant := aScan(aHoBrw6,{|x| Trim(Upper(x[2])) == "TL_QUANTID" }) //MsgInfo("MNTB4351")
Local nPosProd  := aScan(aHoBrw6,{|x| Trim(Upper(x[2])) == "TL_CODIGO"  })
Local nPosObs   := aScan(aHoBrw6,{|x| Trim(Upper(x[2])) == "TL_OBSERVA" })

For nGw := 1 to Len(aCoBrw6)

	dbSelectArea("SC1")
	SC1->(dbSetOrder(4)) //C1_FILIAL+C1_OP+C1_NUM+C1_ITEM

	If SC1->(dbSeek( xFilial("SC1") + cOrdemTJ + "OS001")) .And. nPosCusto > 0 .And. nPosQuant > 0 .And. nPosProd > 0

		While ! SC1->(Eof()) .And. SC1->C1_FILIAL == xFilial("SC1") .And. Alltrim(SC1->C1_OP) == cOrdemTJ + "OS001"
                
			If SC1->C1_PRODUTO == aCoBrw6[nGw,nPosProd] 
	
				dbSelectArea("SC7")
				SC7->(dbSetOrder(1))
			
				if SC7->(dbSeek( xFilial("SC1") + SC1->C1_PEDIDO + SC1->C1_ITEMPED  ) )
					aCoBrw6[nGw,nPosCusto] := Round( ( SC7->C7_PRECO * aCoBrw6[nGw,nPosQuant] ) - SC7->C7_VLDESC , TamSX3("TL_CUSTO")[2])				
					aCoBrw6[nGw,nPosObs] += "Pedido " + SC7->C7_FILIAL + "/" + SC7->C7_NUM + " Item " + SC7->C7_ITEM + " Valor Desconto no item " + Transform(SC7->C7_VLDESC,"@E 999.999.999,99")
					//exit
				endif 
			endif   

			dbSelectArea("SC1")     				
			SC1->(DbSkip())
    	End  
    EndIf
    
Next

RestArea(aAreaSC1)
RestArea(aAreaSC7)
RestArea(aArea)
Return(NIl)