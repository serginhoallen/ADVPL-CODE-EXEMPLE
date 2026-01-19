/*
Ponto de Entrada : A010TOK
Objetivo         : Ponto de entrada para validação do cadastro de produto.
Retorno          : .T. - Dados consistentes.
                   .F. - Dados não consistentes
Autor            : Alexsander Martins dos Santos
Data             : 27/08/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function A010TOK()

Local aGetArea := GetArea()
Local lRet     := .F.
Local cSQL

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "99"
      lRet := .T.
      Break
   EndIf

   /*
   Consistencia para o campo Lote de Produção.
   */   
   If Empty(M->B1_LP) .and. (M->B1_TIPO == "PA" .or. M->B1_TIPO == "PI")
      MsgStop("O campo 'Lote Producao' na pasta Mrp/Suplimentos deve ser informado para produtos do tipo 'PA'.", "Atenção")
      Break
   EndIf

   /*
   Exclusão dos registros da SZ1
   */
   SZ1->(dbSeek(xFilial()+M->B1_COD))

   While SZ1->(!Eof() .and. Z1_FILIAL == xFilial() .and. Z1_CODPRO == M->B1_COD)

      SZ1->(RecLock("SZ1", .F.))
      SZ1->(dbDelete())
      SZ1->(MsUnLock())

      SZ1->(dbSkip())

   End

   /*
   Gravação da WorkSZ1 na SZ1.
   */
   WorkSZ1->(dbGoTop())

   While WorkSZ1->(!Eof())

      If Empty(WorkSZ1->Z1_FLAG)
         WorkSZ1->(dbSkip())
         Loop
      EndIf

      SZ1->(RecLock("SZ1", .T.))

      SZ1->Z1_FILIAL := xFilial("SZ1")
      SZ1->Z1_CODPRO := M->B1_COD
      SZ1->Z1_CODMET := WorkSZ1->Z1_CODMET
      SZ1->Z1_MI     := WorkSZ1->Z1_MI
      SZ1->Z1_MF     := WorkSZ1->Z1_MF
      SZ1->Z1_UM     := WorkSZ1->Z1_UM
      SZ1->Z1_FLAG   := .T.

      SZ1->(MsUnLock())

      WorkSZ1->(dbSkip())

   End

   lRet := .T.

End Sequence

RestArea(aGetArea)

Return(lRet)