#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄ   ³ Data ³ 24/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ "Filtro " de s‚ries de Nota Fiscal                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Prepara‡ao da Nota Fiscal  (MATA460)                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
juliana fergutz 30112018 leef chamado 35799   
Leef - Machado - ch 62928 - 30/01/23
*/
User Function SX5Nota()
   Local lRet
   If     SM0->M0_CodFil == "01" .and. alltrim(x5_chave)=="1"	
      lret := .t.
   ElseIf SM0->M0_CodFil == "02" .and. alltrim(x5_chave)=="3"   
      lret := .t.
   ElseIf SM0->M0_CodFil == "04" .and. alltrim(x5_chave)=="4"
      lret := .t.
   ElseIf SM0->M0_CodFil == "05" .AND. .NOT. alltrim(x5_chave)$"1/3/4"
      lret := .t.
   ElseIf SM0->M0_CodFil == "06" .AND. .NOT. alltrim(x5_chave)$"1/3/4"
      lret := .t.
   ElseIf SM0->M0_CodFil == "07" .AND. .NOT. alltrim(x5_chave)$"1/3/4"
      lret := .t.	  
   Else
      //MsgAlert("Filial não localizada no PE_SX5NOTA.PRW","Solicite Suporte")
      lret := .f.
   EndIf
Return(lRet)

