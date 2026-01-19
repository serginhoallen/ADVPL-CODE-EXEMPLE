#INCLUDE "rwmake.ch"

User Function VED801

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºDescricao ³ ATUALIZACAO DO CAMPO ESPECIAL DO SF2                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cNF := Space(06)
nValor := 0.00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface com o usuario...                           		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*@ 10,015 TO 250,450 DIALOG oJanela TITLE "Atualiza NF"

@ 10 , 20 SAY OemToAnsi("Nota Fiscal") Size 80,8
@ 50 , 20 SAY OemToAnsi("Valor ") Size 80,8

@ 20 , 20 GET cNF Valid(NFValida()) Size 40,8
@ 60 , 20 GET nVAlor Picture "@E 999,999.99"  Size 40,8

@ 102,150 BMPBUTTON TYPE 1 ACTION AlteraNF()
@ 102,180 BMPBUTTON TYPE 2 ACTION Close(oJanela)

ACTIVATE DIALOG oJanela CENTERED

Return

Static Function NFValida()

dbSelectArea("SF2")
dbSetOrder(1)
dbGoTop()
//VERIFICA A VALIDADE DA NOTA E SOLICITA CONFIRMACAO DA INFORMACAO
If !dbSeek(xFilial("SF2")+cNF,.T.)
	MsgBox("Nota Fiscal invalida.","Atencao","STOP")
	Return(.F.)
  Else

	//@ 35,020  SAY SB1->B1_Desc Size 180,8 Color 12345677
	//oJanela:Refresh()
Endif
//
Return(.T.)

Static Function AlteraNF()

If Empty(cNF)
	MsgBox("Voce nao informou a NF!","Atencao","STOP")
	Return(.F.)
Endif

dbSelectArea("SA1")
dbSetOrder(1)
dbGoTop()
dbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,.T.)
if !MsgBox("Nota: " + cNF + " Cliente: " + SA1->A1_NOME + chr(13) + "Confirma Alteracao?","Atencao","YESNO")
	Return(.T.)
Endif

Processa({|| FunAlter()})
Return(.T.)

Static Function FunAlter()

dbSelectArea("SF2")
DbSetOrder(1)
if DbSeek(xFilial("SF2")+cNF)
	RecLock("SF2",.F.)
	SF2->F2_VALOR2 := nValor
	MsUnLock("SF2")
endif

Close(oJanela)

MsgBox("Processo Finalizado com Sucesso.","VEDA","INFO")
*/
Return(.T.)