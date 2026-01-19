

/* 
Função que retorna a conta contábil a debito filial a débito na compensação do contas a pagar
*/

User Function VED101C()
cConta	:= ""
cNaturez:= "" 

IF !SE5->E5_TIPO $ "PA /NDF"
	DbSelectArea("SE2")
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(SE5->E5_FILIAL+SUBSTR(SE5->E5_DOCUMENT,1,13),.T.)
		cNaturez	:= SE2->E2_NATUREZ
	EndIf
Else
	cNaturez	:= SE2->E2_NATUREZ
EndIf

If Alltrim(cNaturez) == "6004"
	cCOnta	:= "1110250005"
ElseIf Alltrim(cNaturez) =="6903"
	cConta	:= "1301200001"
Else
	cConta	:= "1110300001"
EndIF

Return(cConta)