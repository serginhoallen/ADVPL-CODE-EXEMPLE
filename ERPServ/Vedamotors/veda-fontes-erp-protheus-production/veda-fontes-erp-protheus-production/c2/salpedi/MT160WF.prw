#Include "Protheus.ch"

User Function MT160WF()

	Local cNumSC8 := PARAMIXB[1]
	Local aArea := GetArea()
	Local aAreaSC8 := SC8->(GetArea())
//msgalert("mt160wf")
	DbSelectArea("SC8")
	DbSetOrder(1)
	DbSeek(xFilial("SC8")+cNumSC8)

	While SC8->(!EoF()) .And. SC8->(C8_FILIAL + C8_NUM) == xFilial("SC8")+cNumSC8

		If !Empty(SC8->C8_NUMPED) .And. SC8->C8_NUMPED != Replicate("X", Len(SC8->C8_NUMPED))

			U_C2COMA01(SC8->C8_PRODUTO,,.F.,SC8->C8_QUANT)

		EndIf

		SC8->(DbSkip())

	EndDo

	RestArea(aAreaSC8)
	RestArea(aArea)

Return