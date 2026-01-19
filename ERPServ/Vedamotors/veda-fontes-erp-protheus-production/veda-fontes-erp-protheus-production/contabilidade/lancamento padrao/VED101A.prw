

/* 
Função que retorna a filial a débito na compensação do contas a receber
*/

User Function VED101A()

cTit	:= Substr(SE5->E5_DOCUMEN,1,13)
cFil	:= "  "
If SE5->E5_TIPO $ "RA /NCC" //quando seleciona a NF
	DbSelectArea("SE1")
	DbSetOrder(1)
	DbGoTop()
	If DbSeek("01"+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO,.T.)
		cFil := SE1->E1_FILORIG
		DbSelectArea("SE1")
		DbGoTop()
	ElseIF DbSeek("02"+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO,.T.)
		cFil := SE1->E1_FILORIG
	EndIf
Else
	DbSelectArea("SE1")
	DbGoTop()
	If DbSeek("01"+cTit,.T.)
		cFil	:= SE1->E1_FILORIG
		DbSelectArea("SE1")
		DbGoTop()
	ElseIf DbSeek("02"+cTit,.T.)
		cFil	:= SE1->E1_FILORIG
	EndIf
EndIf

Return(cFil)