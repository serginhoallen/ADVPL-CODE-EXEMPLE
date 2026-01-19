#include "rwmake.ch"

User Function AL_VEN1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AL_VEN1  ³ Autor ³ Evandro Mugnol        ³ Data ³ 02.01.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rdmake que efetua alteracao do vendedor no SE1             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Agrocaxias                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_cDtComis := SE1->E1_EMISSAO
_cDbaixa  := SE1->E1_BAIXA
_cNumero  := SE1->E1_NUM
_cTipo	 := SE1->E1_TIPO
_nComiss  := SE1->E1_COMIS1 
_cClient  := SE1->E1_CLIENTE
_cVende   := SE1->E1_VEND1      
_cParce   := SE1->E1_PARCELA

@ 200,001 TO 360,600 DIALOG oDlg1 TITLE OemToAnsi("Alteracao do Vendedor")
@ 010,005 Say "Emissao:"
@ 010,100 Say "Cod. Cliente:"
@ 010,162 Say "Comissao:"
@ 022,005 Say "Numero:  "
@ 033,005 Say "Baixa:"
@ 046,005 Say "Vendedor:"

@ 010,050 Get _cDtComis  When .F. SIZE 50, 6
@ 010,132 Get _cClient   When .F.
@ 010,189 Get _nComiss	 Picture "999.99" 
@ 022,050 Get _cNumero   When .F.
@ 022,078 Get _cTipo     When .F.
@ 022,105 Get _cParce    When .F. 
@ 033,050 Get _cDbaixa   When .F. SIZE 50, 6
@ 046,050 Get _cVende    Picture "@!" Valid .T. SIZE 50, 11

@ 060,220 BMPBUTTON TYPE 01 ACTION Grava()
@ 060,255 BMPBUTTON TYPE 02 ACTION Close(oDlg1)
Activate Dialog oDlg1 Centered

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua Gravacao da Alteracao da vendedor                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Grava()
DbSelectArea("SE1")
RecLock("SE1",.F.)
SE1->E1_VEND1  := _cVende
MsUnlock()
Close(oDlg1)

Return
