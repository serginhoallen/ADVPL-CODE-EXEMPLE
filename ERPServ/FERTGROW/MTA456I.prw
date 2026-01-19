#include "rwmake.ch"
#include "totvs.ch"


USER FUNCTION MTA456P()

	Local aArea 	:= GetArea()
	Local cC9Prod   := SC9->C9_PRODUTO

	If SC9->C9_BLEST == "02"

		dbselectarea("SB2")
		dbsetorder(1)
		if dbseek(xFilial("SB2")+Alltrim(cC9Prod))
			if SB2->B2_QATU <= 0
				FWAlertError("O produto "+alltrim(cC9Prod)+" não possui saldo em estoque!", "Sem saldo!")
				Return .F.
			Endif
		endif

	EndIf

	RestArea(aArea)

Return Nil

USER FUNCTION MTA455P()

	Local aArea 	:= GetArea()
	Local cC9Prod   := SC9->C9_PRODUTO

	If SC9->C9_BLEST == "02"

		dbselectarea("SB2")
		dbsetorder(1)
		if dbseek(xFilial("SB2")+Alltrim(cC9Prod))
			if SB2->B2_QATU <= 0
				FWAlertError("O produto "+alltrim(cC9Prod)+" não possui saldo em estoque!", "Sem saldo!")
				Return .F.
			Endif
		endif

	EndIf

	RestArea(aArea)

Return .T.
