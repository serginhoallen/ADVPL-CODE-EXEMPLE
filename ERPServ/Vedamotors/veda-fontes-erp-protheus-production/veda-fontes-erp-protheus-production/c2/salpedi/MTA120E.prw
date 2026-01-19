#Include "Protheus.ch"

User Function MTA120E()

	Local lContinua := PARAMIXB[1] > 0
	Local cNumPC := PARAMIXB[2]
	Local aArea := GetArea()
	Local aAreaSC7 := SC7->(GetArea())
//msgalert("mta120e")
	If lContinua

		DbSelectArea("SC7")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("SC7")+cNumPC)

		While SC7->(!EoF()) .And. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7")+cNumPC

			If !Empty(SC7->C7_NUMSC) .And. !Empty(SC7->C7_ITEMSC)

				U_C2COMA01(SC7->C7_PRODUTO,,.T.,SC7->C7_QUANT)

			EndIf

			SC7->(DbSkip())

		EndDo

	EndIf

	RestArea(aAreaSC7)
	RestArea(aArea)

Return