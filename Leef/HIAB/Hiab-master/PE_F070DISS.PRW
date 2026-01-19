#include "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³ SE5FI070 ºAutor  ³ Marcelo Tarasconi  º Data ³  12/04/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada para alteração do SE1 SE5 nas baixas      º±±
±±º          ³ de titulos do contas a receber.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function F070DISS()

Local aArea    := GetArea()
Local aAreaSE1 := SE1->(GetArea())
Local aAreaSE5 := SE5->(GetArea())

If SE5->E5_TIPO == "RA " .and. SE5->E5_RECPAG == "P"
	dbSelectArea("SE5")
	RecLock("SE5",.F.)
	SE5->E5_NATUREZ := GetMv("ES_NATESRA") 
	MsUnlock()              
EndIf
/*
If SE1->E1_TIPO == "RA "
	dbSelectArea("SE1")
	RecLock("SE1",.F.)
	SE1->E1_NATUREZ := GetMv("ES_NATESRA") 
	MsUnlock()              
EndIf
*/
RestArea(aAreaSE5)
RestArea(aAreaSE1)
RestArea(aArea)
Return  