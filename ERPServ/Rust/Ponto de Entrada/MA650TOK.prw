/*
Ponto de Entrada : MA650TOK
Objetivo         : Ponto de entrada na confirmação do botão Ok da abertura da ordem de produção.
Retorno          : .T.
                   .F.
Autor            : Alexsander Martins dos Santos
Data             : 29/08/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function MA650TOK()

Local lRet        := .F.
Local aGetArea    := GetArea()
Local aGetAreaSZ2 := SZ2->(GetArea())

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"        // GEORGE 30/05/12 --   17/11/16
       Break
   EndIf

   /*
   Elimina os lotes existentes.
   */
   SZ2->(dbSetOrder(1))
   SZ2->(dbSeek(xFilial()+M->C2_NUM+M->C2_ITEM+M->C2_SEQUEN+M->C2_PRODUTO))

   While SZ2->(!Eof() .and. Z2_FILIAL == xFilial() .and.;
                            Z2_NUM == M->C2_NUM .and.;
                            Z2_ITEM == M->C2_ITEM .and.;
                            Z2_SEQUEN == M->C2_SEQUEN .and.;
                            Z2_PRODUTO == M->C2_PRODUTO)

      SZ2->(RecLock("SZ2", .F.))
      SZ2->(dbDelete())
      SZ2->(MsUnLock())

      SZ2->(dbSkip())

   End

   /*
   Grava os lotes da WorkSZ2 na tabela SZ2.
   */
   WorkSZ2->(dbGoTop())

   While WorkSZ2->(!Eof())

	  SB1->(dbSetOrder(1))
	  SB1->(DBSEEK(XFILIAL("SB1")+M->C2_PRODUTO))

      SZ2->(RecLock("SZ2", .T.))
      SZ2->Z2_FILIAL  := xFilial("SZ2")
      SZ2->Z2_NUM     := M->C2_NUM
      SZ2->Z2_ITEM    := M->C2_ITEM
      SZ2->Z2_SEQUEN  := M->C2_SEQUEN
      SZ2->Z2_PRODUTO := M->C2_PRODUTO
      SZ2->Z2_LOTE    := WorkSZ2->Z2_LOTE
      SZ2->Z2_QUANT   := WorkSZ2->Z2_QUANT

      DATADOLOTE := CTOD(SUBSTR(WorkSZ2->Z2_LOTE,13,1)+SUBSTR(WorkSZ2->Z2_LOTE,12,1)+"/"+SUBSTR(WorkSZ2->Z2_LOTE,11,1)+SUBSTR(WorkSZ2->Z2_LOTE,10,1)+"/"+SUBSTR(WorkSZ2->Z2_LOTE,2,1)+SUBSTR(WorkSZ2->Z2_LOTE,1,1))
      IF SM0->M0_CODIGO = "02"                                       // george 18/07/2012
      	SZ2->Z2_VALIDAD := DATADOLOTE + (SB1->B1_PRVALID * 4)
	  ELSE 
	   	SZ2->Z2_VALIDAD := DATADOLOTE + (SB1->B1_PRVALID)
  	  ENDIF
      SZ2->(MsUnLock())
      WorkSZ2->(dbSkip())

   End

   /*
   Elimina os registos da WorkSZ2
   */
   WorkSZ2->(__dbZap())

   lRet := .T.

End Sequence

RestArea(aGetAreaSZ2)
RestArea(aGetArea)

Return(lRet)