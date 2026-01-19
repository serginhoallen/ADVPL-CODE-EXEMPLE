#Include "Protheus.ch"
#Include "rwmake.ch"

User Function CODCAMR()

Local cRef:= ""

If SA2->A2_BANCO <> "033"
	if EMPTY(SE2->E2_CODBAR)
		if SE2->E2_SALDO >=5000
			cRef:="018"
		else
			cRef:="700"
		Endif
	EndIf
ElseIf SA2->A2_BANCO == "033"
	cRef:="000"
EndIf

Return(cRef)
