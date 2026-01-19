/*
Ponto de Entrada : MTA650E
Objetivo         : Ponto de entrada na exclusão de uma ordem de produção.
Retorno          : .T.
                   .F.
Autor            : Alexsander Martins dos Santos
Data             : 05/09/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function MTA650E()

Local lRet        := .F.
Local aGetArea    := GetArea()
Local aGetAreaSZ2 := SZ2->(GetArea())

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05" // George - Resinar e Ananse   YAN 17/11/16
      Break
   EndIf

   SZ2->(dbSetOrder(1))
   SZ2->(dbSeek(xFilial()+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN+SC2->C2_PRODUTO))

   While SZ2->(!Eof() .and. Z2_FILIAL == xFilial() .and.;
                            Z2_NUM == SC2->C2_NUM .and.;
                            Z2_ITEM == SC2->C2_ITEM .and.;
                            Z2_SEQUEN == SC2->C2_SEQUEN .and.;
                            Z2_PRODUTO == SC2->C2_PRODUTO)

      SZ2->(RecLock("SZ2", .F.))
      SZ2->(dbDelete())
      SZ2->(MsUnLock())

      SZ2->(dbSkip())

   End

   lRet := .T.

End Sequence

RestArea(aGetAreaSZ2)
RestArea(aGetArea)

Return(lRet)