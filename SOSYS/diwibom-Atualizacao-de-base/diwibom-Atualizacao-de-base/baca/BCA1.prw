User Function BCA1

If MsgYesNo("Confirmar processamento?")
	Processa({|| Roda()})
EndIf

Return

Static Function Roda()
Local nCount:= 0
dbSelectArea("SA1")
dbSetOrder(1)

Count To nCount
ProcRegua(nCount)
SA1->(dbGoTop())

Do While !SA1->(EOF())
	IncProc(SA1->A1_COD+'-'+SA1->A1_LOJA)
	If SA1->A1_MSBLQL == '2'
		U_FB115FAT(SA1->A1_COD, SA1->A1_LOJA)
	EndIf
	dbSkip()
EndDo

Return