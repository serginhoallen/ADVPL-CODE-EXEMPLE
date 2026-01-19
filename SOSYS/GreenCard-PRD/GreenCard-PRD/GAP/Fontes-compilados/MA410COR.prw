
User Function MA410COR()
	Local aCores:=ParamIxb
	Local aRetorno:={}
	Local nInd

	If SC5->(FieldPos("C5_XGUIA"))>0
		AADD(aRetorno,{ "C5_BLQ == '1' .And. !Empty(C5_XGUIA) ",'BR_BRANCO','Pedido Bloqueado Reembolso'})	//C5_XGUIA e C5_XGUIA1
	EndIf

	For nInd:=1 To Len(aCores)
		AAdd(aRetorno,aClone(aCores[nInd]) )
	Next


Return aRetorno
