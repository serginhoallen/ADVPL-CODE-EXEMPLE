#Include "Protheus.ch"

User Function MT650DC1()

//	Local aAreaSC2 := SC2->(GetArea())
//	Local aAreaSC1 := SC1->(GetArea())
//	Local aArea := GetArea()
//	Local cOp := AllTrim(SC2->(C2_NUM + C2_ITEM + C2_SEQUEN))
//
//	DbSelectArea("SC1")
//	DbSetOrder(4)
//	DbGoTop()
//	DbSeek(xFilial("SC1")+cOp)
//
//	While SC1->(!EoF()) .And. xFilial("SC1")+cOp == SC1->(C1_FILIAL + C1_OP)
//msgalert("mt650dc1")
		If FunName() <> "MATA650"
			U_C2COMA01(SC1->C1_PRODUTO,,.F.,SC1->C1_QUANT)
		EndIf

//		SC1->(DBSkip())
//
//	EndDo
//
//	RestArea(aAreaSC2)
//	RestArea(aAreaSC1)
//	RestArea(aArea)

Return