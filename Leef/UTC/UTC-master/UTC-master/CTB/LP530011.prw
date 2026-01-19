
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LP530011  ºAutor  ³Maira Wagner        º Data ³  10/01/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição para retornar o número do cheque na liquidação   º±±
±±º          ³ de Contas a Pagar.                                         º±± 
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#Include "Totvs.ch"
#Include "RwMake.ch"
#Include "Protheus.ch"

User Function LP530011()

Local cNumCheq  := ""

DbSelectArea("SE2")
cRecnoSE2 := Recno()
DbSelectArea("SE5")
cRecnoSE5 := Recno()
 
If Alltrim(SE5->E5_MOTBX)=="LIQ"
	cNumCheq := ""
	DbSelectArea("SE2")
	DbSetOrder(6)
	DbSeek(xFilial("SE2")+SE5->(E5_CLIFOR+E5_LOJA),.T.)
	Do While !Eof() .and. SE5->(E5_CLIFOR+E5_LOJA)==SE2->(E2_FORNECE+E2_LOJA)
		If Alltrim(SE2->E2_TIPO)=="CH" .and. Alltrim(SE2->E2_NUMLIQ)==Alltrim(SE5->E5_DOCUMEN)
			cNumCheq := Alltrim(SE2->E2_NUM)
			Exit
		EndIf
		DbSkip()
	EndDo
EndIf

DbSelectArea("SE2")
Go cRecnoSE2

DbSelectArea("SE5")
Go cRecnoSE5



Return cNumCheq
