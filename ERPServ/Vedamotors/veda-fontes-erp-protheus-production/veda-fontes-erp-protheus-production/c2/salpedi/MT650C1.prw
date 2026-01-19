#Include "Protheus.ch"

User Function MT650C1()
//msgalert("mt650c1")
		If FunName() <> "MATA650"
			U_C2COMA01(SC1->C1_PRODUTO,,.T.,SC1->C1_QUANT)
		EndIf

Return
 