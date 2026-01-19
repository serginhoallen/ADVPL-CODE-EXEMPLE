/*
Funcao		==	CpCodCli
Autor		==	Alexandre Antunes de Lima
Data		==	07.11.03
Descricao	==	Programa carrega tabela de preco no pedido de vendas.
*/

#Include "RwMake.Ch"

USER Function AjustComis

@ 200,001 To 400,450 Dialog oDlg Title "Acerta Comissao"
@ 003,018 TO 110,215
@ 012,023 SAY "Data do Pgto?"
_dDeData:=dDataBase
xcq_flag	:= .f.
@ 12,100 get _dDeData	PICTURE "@D"   Object _oGet
ObjectMethod(_oGet,"Refresh()")
@ 85,25 BMPBUTTON TYPE 01 ACTION Altera()
@ 85,65 BMPBUTTON TYPE 02 ACTION Cancela()
Activate Dialog oDlg Centered
If xcq_flag
	Return(Nil)
EndIf

Return(Nil)

Static Function Bo()

Alert("Executando")
ObjectMethod(_oGet,"Refresh()")
Return .F.

Return(Nil)

Static Function Cancela()

xcq_flag := .t.
Close(oDlg)

return


Static Function Altera()

dbSelectArea("SE3")
dbGotop()
ProcRegua(LastRec())

While !Eof()

	If DTOS(SE3->E3_DATA) == DTOS(_dDeData)
		dbSelectArea("SE1")
		dbSetOrder(1)
		dbSeek(xFilial("SE1")+SE3->E3_PREFIXO+SE3->E3_NUM+SE3->E3_PARCELA)
	
		If !Eof()
			If SE1->E1_VALOR == SE3->E3_BASE
				dbSelectArea("SD2")
				dbSetOrder(3)
				dbSeek(xFilial("SD2")+SE3->E3_NUM+SE3->E3_PREFIXO+SE3->E3_CODCLI+SE3->E3_LOJA)
		
				If !Eof()
					dbSelectArea("SE3")
					RecLock("SE3",.F.)
						If SD2->D2_IPI <> 0
							SE3->E3_BASE:=(SE1->E1_VALOR-((SE1->E1_VALOR*SD2->D2_IPI)/100))
						EndIf
						If SD2->D2_PICM <> 0
							SE3->E3_BASE:=(SE1->E1_VALOR-((SE1->E1_VALOR*SD2->D2_PICM)/100))
						EndIf
						SE3->E3_COMIS:=(SE3->E3_BASE*SE3->E3_PORC)/100
					MsUnLock()
				EndIf
			EndIf
		EndIf
	EndIf
	dbSelectArea("SE3")
	dbSkip()
	IncProc()
End	

xcq_flag := .t.

Close(oDlg)

Return