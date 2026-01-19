#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMA200AL  ºAutor  ³Microsiga           º Data ³  06/21/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava código do projeto no produto                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

PMS200A2 -> Alteração cadastro apenas

*/

User Function PMA200AL()
************************
Local aArea
Local lInclui:=PARAMIXB[1]
Local lAltera:=PARAMIXB[2]
Local lVisual:=PARAMIXB[3]
Local lExclui:=PARAMIXB[4]

If !lVisual
	
	
	If lInclui.or.(lAltera .and. !Empty(AF8->AF8_PRODUT).and.!lExclui) /// Inclusão ou alteração informando o produto 
		If !Empty(AF8->AF8_PRODUT)
			aArea:=SB1->(GetArea())
			SB1->(DbSetorder(1))
			If SB1->(DBSeek(xFilial("SB1")+AF8->AF8_PRODUT)).and.SB1->B1_PROJPMS<>AF8->AF8_PROJET
				RecLock("SB1",.f.)
				SB1->B1_PROJPMS:=AF8->AF8_PROJET
				SB1->(MSUnlock())
			Endif
			RestArea(aArea)
		Endif
	ElseIf lExclui      /// Exclusão do projeto
		If !Empty(AF8->AF8_PRODUT)
			aArea:=SB1->(GetArea())
			SB1->(DbSetorder(1))
			If SB1->(DBSeek(xFilial("SB1")+AF8->AF8_PRODUT))
				RecLock("SB1",.f.)
				SB1->B1_PROJPMS:=CriaVar("B1_PROJPMS",.F.)
				SB1->(MSUnlock())
			Endif
			RestArea(aArea)
		Endif
	ElseIf lAltera .and. Empty(AF8->AF8_PRODUT) /// Caso usuário limpe o produto no projeto
			aArea:=SB1->(GetArea())
			SB1->(DBOrderNickName("SB1VD01"))
			While SB1->(DBSeek(xFilial("SB1")+AF8->AF8_PROJET))
				RecLock("SB1",.f.)
				SB1->B1_PROJPMS:=CriaVar("B1_PROJPMS",.F.)
				SB1->(MSUnlock())
			End
			RestArea(aArea)
	Endif
	
Endif

Return
