

/* 
Função que retorna a filial a débito na compensação do contas a pagar
*/

User Function VED102A()

nRecnoSE2	:= SE2->(Recno())
cTit	:= Substr(SE5->E5_DOCUMEN,1,13)
cFil	:= "  "
If ! SE5->E5_TIPO $ "PA /NDF"
	DbSelectArea("SE2")
	DbSetOrder(1)
	DbGoTop()
	If DbSeek("01"+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA,.T.)
		cFil := SE2->E2_FILIAL
	ElseIF DbSeek("02"+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA,.T.)
		cFil := SE2->E2_FILIAL
	EndIf
	DbSelectArea("SE2")
	DbGoTo(nRecnoSE2)
Else
	DbSelectArea("SE2")
	DbGoTop()
	If DbSeek("01"+cTit+SE5->E5_FORNADT+SE5->E5_LOJAADT,.T.)
		cFil	:= SE2->E2_FILIAL
	ElseIf DbSeek("02"+cTit+SE5->E5_FORNADT+SE5->E5_LOJAADT,.T.)
		cFil	:= SE2->E2_FILIAL
	EndIf
	DbSelectArea("SE2")
	DbGoTo(nRecnoSE2)
EndIf

Return(cFil)