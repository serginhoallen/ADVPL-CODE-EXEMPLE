/*
Função    : RsnLotes
Objetivo  : Geração de Lotes na Order de Produção.
Parametro : Nil
Retorno   : .T. = Ok
            .F. = Cancel
Autor     : Alexsander Martins dos Santos
Data      : 29/08/2007
Empresa   : Rust Engenharia/Resinar
*/

#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TopConn.ch"

User Function RsnLotes()

Local oDlg
Local nOpc        := 0
Local lRet        := .F.

Local aGetArea    := GetArea()
Local aGetAreaSB1 := SB1->(GetArea())

Private aHeader   := {}
Private aCols     := {}
Private oGetDados

Private aRotina := { {"Pesquisar",  "AxPesqui", 0, 1},;
                     {"Visualizar", "AxVisual", 0, 2},;
                     {"Incluir",    "AxInclui", 0, 3},;
                     {"Alterar",    "AxAltera", 0, 4},;
                     {"Excluir",    "AxDeleta", 0, 5} }

Begin Sequence

   If !Inclui .and. !Altera
      RegToMemory("SC2", Inclui, .T., !Inclui)
   EndIf

   If M->C2_QUANT = 0
      MsgAlert("Não existem lotes para esta ordem de produção. Os lotes são gerados automaticamente após informar a qtde. na ordem de produção.", "Atenção")
      Break
   EndIf

   SB1->(dbSetOrder(1))
   SB1->(dbSeek(xFilial()+M->C2_PRODUTO))

   Processa({|| aColsLoad()}, "Aguarde", "Carregando Lotes", .F.)

   aHeader := {{"Número",     "Z2_LOTE",    "@!",              13, 00, "", "", "C", "", "" },;
               {"Quantidade", "Z2_QUANT",   "@E 999999999.99", 12, 02, "", "", "N", "", "" }}


   Define MsDialog oDlg Title "Lotes" From 00, 00 To 335, 320 Of oMainWnd Pixel

   @ 03, 03 To 143, 159 Prompt "Lotes" Of oDlg Pixel

   oGetDados := MsNewGetDados():New(009, 006, 140, 156, GD_INSERT+GD_DELETE+GD_UPDATE,,,,, 1, 99,,,, oDlg, aHeader, aCols)
   oGetDados:lInsert := Inclui .or. Altera
   oGetDados:lDelete := Inclui .or. Altera
   oGetDados:lUpdate := Inclui .or. Altera
   oGetDados:Cargo   := "oGDLotes"
   oGetDados:oBrowse:bSetGet := {|| LoadChange(oGetDados:nAT)}
   oGetDados:bLinhaOk := {|| LoadLinhaOk(oGetDados:nAT)}

   Define SButton From 152, 05 Type 1 Enable OnStop "Confima" Action (nOpc := 1, If(VldTudoOk(),oDlg:End(),)) Of oDlg Pixel
   Define SButton From 152, 37 Type 2 Enable OnStop "Cancela" Action (nOpc := 0, oDlg:End()) Of oDlg Pixel

   Activate MsDialog oDlg Centered

   Do Case

      Case nOpc = 1
         Processa({|| WorkUpdate()}, "Atenção", "Atualizando Lotes", .F.)
         lRet := .T.

   End Case

End Sequence

RestArea(aGetAreaSB1)
RestArea(aGetArea)

Return(lRet)

/*
Função    : aColsLoad
Objetivo  : Carregamento do array aCols com os lotes da WorkSZ2.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function aColsLoad()

Begin Sequence

   ProcRegua(WorkSZ2->(RecCount()))

   WorkSZ2->(dbGoTop())

   While WorkSZ2->(!Eof())

      IncProc()

      aAdd( aCols, { WorkSZ2->Z2_LOTE,;
                     WorkSZ2->Z2_QUANT,;
                     .F. } )
      WorkSZ2->(dbSkip())

   End

End Sequence

Return(Nil)


/*
Função    : GeraLote
Objetivo  : Geração de lotes para ordem de produção.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 29/08/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function GeraLote()

Local aGetArea    := GetArea()
Local aGetAreaSB1 := SB1->(GetArea())
Local cLote
Local nLote       := 0
Local nLotes      := 0

Begin Sequence

   If SM0->M0_CODIGO <> "02"  .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"		// George - Resinar e Ananse
      Break
   EndIf

   If M->C2_TPOP <> "F"
      Break
   EndIf

   If WorkSZ2->(RecCount()) = 0

      cLote := UltimoLote()
      SB1->(dbSetOrder(1))
      SB1->(dbSeek(xFilial()+M->C2_PRODUTO))
      nLotes := Int(M->C2_QUANT/SB1->B1_LP)
      For nLote := 1 To nLotes
         WorkSZ2->(dbAppend())

         cLote := ProximoLote(cLote)

         WorkSZ2->Z2_LOTE  := cLote
         WorkSZ2->Z2_QUANT := SB1->B1_LP
      Next

      If M->C2_QUANT%SB1->B1_LP > 0

         WorkSZ2->(dbAppend())

         cLote := ProximoLote(cLote)

         WorkSZ2->Z2_LOTE  := cLote
         WorkSZ2->Z2_QUANT := (M->C2_QUANT%SB1->B1_LP)
      EndIf

      If MsgYesNo("Foram gerados "+LTrim(Str(WorkSZ2->(RecCount())))+" lotes para esta produção. Deseja visulizá-los?", "Atenção")
         U_RsnLotes()
      EndIf

   EndIf

End Sequence

RestArea(aGetAreaSB1)
RestArea(aGetArea)

Return(M->C2_QUANT)


/*
Função    : vld_C2_QUANT()
Objetivo  : Função imposta no X3_VALID do campo C2_QUANT.
Parametro : Nil
Retorno   : .T. - Dados consistentes.
            .F. - Dados inconsistentes.
Autor     : Alexsander Martins dos Santos
Data      : 03/09/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function vld_C2_QUANT()

Local lRet      := .F.
Local lOk       := .F.
Local nTotQuant := 0

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"   // George - Resinar e Ananse E YAN 17/11/16
      Break
   EndIf

   If M->C2_QUANT > 0 .and. Empty(M->C2_PRODUTO)
      MsgStop("Código do produto não informado. O código do produto deve ser informado, para "+;
              "que sejam gerados os lotes de acordo com o lote de produção.", "Atenção")
      Break
   EndIf

   If WorkSZ2->(RecCount()) > 0

      If M->C2_QUANT = 0
         If MsgYesNo("Existem lotes criados para esta ordem de produção. Deseja eliminar os lotes existentes?", "Atenção")
            WorkSZ2->(__dbZap())
         Else
            Break
         EndIf
      EndIf

      WorkSZ2->(dbGoTop())

      While WorkSZ2->(!Eof())
         nTotQuant += WorkSZ2->Z2_QUANT
         WorkSZ2->(dbSkip())
      End

      If M->C2_QUANT <> nTotQuant

         If MsgYesNo("Existem lotes criados para esta ordem de produção, onde a quantidade total "+;
                     "desses lotes é diferente da quantidade informada para produção. Os lotes "+;
                     "devem ser ajustados para que a quantidade total seja igual a quantidade a ser "+; 
                     "produzida. Deseja ajustar os lotes agora?", "Atenção")
                     
            lOk := U_RsnLotes()

            If !lOk
               Break
            EndIf

         Else

            Break

         EndIf

      EndIf

   EndIf

   lRet := .T.

End Sequence

Return(lRet)


/*
Função    : vld_C2_TPOP
Objetivo  : Validação imposta no X3_VALID do campo C2_TPOP.
Parametro : Nil
Retorno   : .T. - Dados consistentes.
            .F. - Dados inconsistentes.
Autor     : Alexsander Martins dos Santos
Data      : 05/09/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function vld_C2_TPOP()

Local lRet := .F.

Begin Sequence

   If SM0->M0_CODIGO <> "02"  .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"  // George - Resinar e Ananse
      Break
   EndIf

   If M->C2_TPOP == "F"
      Break
   EndIf

   If WorkSZ2->(RecCount()) > 0
      If MsgYesNo("Esta OP possui lotes gerados para o tipo da OP como 'Fixo'. Com esta alteração "+;
                  "os lotes devem ser eliminados. Deseja eliminar os lotes existentes?", "Atenção")
         WorkSZ2->(__dbZap())
      Else
         Break
      EndIf
   EndIf

   lRet := .T.

End Sequence

Return(lRet)


/*
Função    : LoadChange
Objetivo  : Função chamada após a confirmação de um valor no GetDados.
Parametro : nAT = Posição.
Retorno   : .T. - Dados consistentes.
            .F. - Dados inconsistentes.
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function LoadChange(nAT)

Local lRet := .F.

Begin Sequence

   If nAT > Len(oGetDados:aCols)
      Break
   EndIf

   If oGetDados:aCols[nAT][2] < 0
      MsgStop("Quantida para o lote não pode ser negativa.")
      Break
   EndIf

   If oGetDados:aCols[nAT][2] > SB1->B1_LP
      MsgStop("Quantidade para o lote é maior que o lote de produção. Informe uma quantidade menor "+;
              "ou igual ao lote de produção de "+LTrim(Transform(SB1->B1_LP, X3Picture("B1_LP")))+".", "Atenção")
      Break
   EndIf

   lRet := .T.

End Sequence

Return(lRet)


/*
Função    : LoadLinhaOk
Objetivo  : Função chamada após a mudança de linha do GetDados.
Parametro : nAT = Posição.
Retorno   : .T. - Dados consistentes.
            .F. - Dados inconsistentes.
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function LoadLinhaOk(nAT)

Local lRet := .F.

Begin Sequence

   If Empty(oGetDados:aCols[nAT][1]) .or. Empty(oGetDados:aCols[nAT][2])
      Break
   EndIf
   
   If oGetDados:aCols[nAT][2] < 0
      Break
   EndIf

   If oGetDados:aCols[nAT][2] > SB1->B1_LP
      Break
   EndIf

   lRet := .T.

End Sequence

Return(lRet)


/*
Função    : VldTudoOk
Objetivo  : Validação dos lotes no pressionamento do botão Ok.
Parametro : Nil
Retorno   : .T. - Dados consistentes.
            .F. - Dados inconsistentes.
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function VldTudoOk()

Local lRet   := .F.
Local nPos   := 0
Local nTotal := 0

Begin Sequence

   For nPos := 1 To Len(oGetDados:aCols)
      If oGetDados:aCols[nPos][3] = .F.
         nTotal += oGetDados:aCols[nPos][2]
      EndIf
   Next

   If nTotal > M->C2_QUANT
      MsgStop("A quantidade total dos lotes é maior que a quantidade a ser produzida. Ajuste os "+;
              "lotes para que o total seja igual a quantidade a ser produzida.", "Atenção")
      Break
   EndIf

   If nTotal < M->C2_QUANT
      MsgStop("A quantidade total dos lotes é menor que a quantidade a ser produzida. Ajuste os "+;
              "lotes para que o total seja igual a quantidade a ser produzida.", "Atenção")
      Break
   EndIf

   lRet := .T.

End Sequence

Return(lRet)


/*
Função    : UltimoLote
Objetivo  : Retorna o ultimo lote usado.
Parametro : Nil
Retorno   : cRet
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function UltimoLote()

Local cRet
Local cSQL
Local nLote

Begin Sequence

   cSQL := "SELECT "
   cSQL += "TOP 1 "
   cSQL += "SZ2.Z2_LOTE  "

   cSQL += "FROM "
   cSQL += RetSQLName("SZ2") + " AS SZ2 "

   cSQL += "WHERE "
   cSQL += "SZ2.Z2_FILIAL = '"+xFilial("SZ2")+"' AND "
   cSQL += "SZ2.D_E_L_E_T_ <> '*' "

   cSQL += "ORDER BY "
   cSQL += "SUBSTRING(SZ2.Z2_LOTE,4,5) DESC"

   TCQuery cSQL Alias "RecordSet" New

   cRet := RecordSet->Z2_LOTE

   RecordSet->(dbCloseArea())

End Sequence

Return(cRet)


/*
Função    : ProximoLote
Objetivo  : Retorna o proximo lote com base no parametro passado.
Parametro : cLote
Retorno   : cRet
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function ProximoLote(cLote)

Local nSeq      := 0
Local sDataBase := DtoS(dDataBase)

Begin Sequence

   nSeq := Val(SubStr(cLote, 4, 5))

   cRet := SubStr(sDataBase, 4, 1)+SubStr(sDataBase, 3, 1)+;
           Space(1)+StrZero(nSeq+1, 5)+Space(1)+;
           SubStr(sDataBase, 6, 1)+SubStr(sDataBase, 5, 1)+SubStr(sDataBase, 8, 1)+SubStr(sDataBase, 7, 1)

End Sequence

Return(cRet)


/*
Função    : WorkUpdate
Objetivo  : Atualização da Work com os dados do aCols
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function WorkUpdate()

Local nPos := 0

Begin Sequence

   /*
   Elimina os registros da Work.
   */
   WorkSZ2->(__dbZap())

   /*
   Atualiza a Work com o aCols.
   */
   ProcRegua(Len(oGetDados:aCols))
   
   For nPos := 1 To Len(oGetDados:aCols)
   
      If oGetDados:aCols[nPos][3] == .F.

         IncProc()

         WorkSZ2->(dbAppend())
         WorkSZ2->Z2_LOTE  		:= oGetDados:aCols[nPos][1]
         WorkSZ2->Z2_QUANT 		:= oGetDados:aCols[nPos][2]

      EndIf

   Next                     

End Sequence

Return(Nil)