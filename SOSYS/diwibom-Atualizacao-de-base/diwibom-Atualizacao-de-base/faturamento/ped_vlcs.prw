#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PED_VLCS ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jul/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida digitacao da conservadora para cliente INATIVO      ³±±
±±³          ³ na digitacao do pedido de venda                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PED_VLCS()

local _aArea := getarea()
local _lRet  := .t.

If !(M->C5_TIPO$("B/D"))
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI)
	   If !Empty(M->C5_CONSERV) .And. (SA1->A1_POSFREG=="N" .OR. !Empty(SA1->A1_DTCANC))
	      MSGALERT("Cliente INATIVO nao pode haver envio de conservadora", "Aviso")
	      _lRet:=.f.
	   EndIf
	Endif
Else
   DbSelectArea("SA2")
	DbSetOrder(1)
	If DbSeek(xFilial("SA2")+M->C5_CLIENTE+M->C5_LOJACLI)
	   If !Empty(M->C5_CONSERV) .And. (SA2->A2_MSBLQL == "1" )
	      MSGALERT("Fornecedor INATIVO nao pode haver envio de conservadora", "Aviso")
	      _lRet:=.f.
	   EndIf
	EndIf
EndIf

DbSelectArea("ST9")
DbSetOrder(1)
If DbSeek(xFilial("ST9")+M->C5_CONSERV)
   If ST9->T9_CLIENTE == "001839"
      _lRet:=.t.
   Else
      _lRet:=.f.
      msgalert ("Conservadora nao esta na Divibom ou esta em cliente !", "Aviso" )   
   EndIf
Else
   _lRet:=.f.
   MSGALERT("Conservadora nao existe !!!","Aviso")      
EndIf

RestArea(_aArea)

Return(_lRet)