#Include "Protheus.ch"

user function C2COMA01(cProduto, cLocal, lInclui, nQuant)

	Local aAreaSB2 := SB2->(GetArea())
	local nNrSc := SC1->C1_NUM

	Default cLocal := Posicione("SB1",1,xFilial("SB1")+cProduto, "B1_LOCPAD")
	DbSelectArea("SB2")
	DbSetOrder(1)

	If DbSeek(xFilial("SB2")+cProduto+cLocal)

		Reclock("SB2",.F.)

		If lInclui
			SB2->B2_SALPEDI := SB2->B2_SALPEDI - nQuant //inclusão
		Else
			SB2->B2_SALPEDI := SB2->B2_SALPEDI + nQuant //Exclusão
		EndIf

		MsUnLock()

	EndIf

	RestArea(aAreaSB2)

Return



//Criação - LUIZ CARLOS JASKIW JUNIOR - 31/03/2014
