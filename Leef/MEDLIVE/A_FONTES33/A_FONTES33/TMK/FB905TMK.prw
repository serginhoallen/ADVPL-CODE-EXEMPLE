//{IX} ================================================================================
//{IX} 000022 = User Function FB905TMK( cTabela, cCampo )
//{IX} 000155 = static fucntion new905
//{IX} ================================================================================
#Include "TopConn.ch"
#Include "Protheus.ch"
///*/{Protheus.doc} FB905TMK
//Multiplos e Qtd Liberada - Calculo da regra de multiplos da B1_QE
//@type function
//@author Everson da Costa Almeida
//@since 20/02/2017
//@version 1.0
//@param cTabela, character, identifica a tabela que está chamando a validação
//@param cCampo, character, identifica o campo que está chamando a tabela
//@return lRet, Retorno da validação
//@obs
//Everson 20/02/2017 - Alterado rotina para desconsiderar o campo quantidade liberada. Passa somente a considerar o campo quantidade.
//Everson 20/02/2017 - Valida quantidade de ambalagem X saldo em estoque, não permite continuar sem validar
//Everson 20/02/2017 - Valida quantidade vendida X saldo em estoque, não permite continuar sem validar
//Everson 13/03/2017 - Removida a validação por saldo quando for medição.
///*/
User Function FB905TMK( cTabela, cCampo )
   Local nPosProd := 0
   Local nPosQtd := 0
   Local nPosSub := 0
   Local aArea := GetArea()
   Local nLinha
   Local nQtd := 0
   Local cTexto := ""
   Local lRet := .T.
   Local nSaldo := 0
   Local nPosLocal := 0
   Local cCpoLoc := ""
   Local lSldVirtual := .F.
   Local cNumPed := ""
   Local cNumItem := ""
   Default cCampo := ""
   If FWIsInCallStack( "U_FB501TMK" ) .OR. FWIsInCallStack( "U_T5A" )
      Return .T.
   Endif
   //-----------------------------------------
   if cTabela=="CNE"
      // leef - machado  - 18/04/22
      // modificado para trabalhar com a nova CNTA121 (MVC).
      lRet:=new905()
      Return lRet
   else
      nLinha := N
   endif
   //-----------------------------------------
   If cTabela == "SC6"
      cCpoProd := "C6_PRODUTO"
      cCpoQtd  := "C6_QTDVEN"
      cCpoLoc := "C6_LOCAL"
   ElseIf cTabela == "SUB"
      cCpoProd := "UB_PRODUTO"
      cCpoQtd := IIF( Empty( cCampo ), "UB_QUANT", cCampo )
      cCpoLoc := "UB_LOCAL"
      lSldVirtual := .T.
      cNumPed := M->UA_NUM
      cNumItem:= GdFieldGet("UB_ITEM")
   ElseIf cTabela == "CNB"
      cCpoProd := "CNB_PRODUT"
      cCpoQtd := "CNB_QUANT"
      cCpoLoc := ""
   ElseIf cTabela == "CNE"
      cCpoProd := "CNE_PRODUT"
      cCpoQtd := "CNE_QUANT"
      nPosSub  := aScan( aHeader, { |x| AllTrim(x[02]) == "CNE_MPRODS"} )
      cCpoLoc := ""
   ElseIf cTabela == "SD1"
      cCpoProd := "D1_COD"
      cCpoQtd := "D1_QUANT"
      cCpoLoc := ""
   Endif
   //cC7_PRODUTO:= acols[N][aScan(aHeader,{|x| cC7_PRODUTO:= acols[N][aScan(aHeader,{|x| ALLTRIM(x[02]) == "C7_PRODUTO"}) ](x[02]) == "C7_PRODUTO"}) ]
   nPosProd := aScan( aHeader, { |x| ALLTRIM(x[02]) == cCpoProd } )
   If !Empty( cCpoLoc )
      nPosLocal := aScan( aHeader, { |x| AllTrim(x[02]) == cCpoLoc } )
   Endif
   If  nPosSub > 0
      If !Empty( aCols[nLinha][nPosSub] )
         nPosProd := aScan( aHeader, { |x| AllTrim(x[02])== "CNE_MPRODS" } )
      Endif
   Endif
   nPosQtd  := aScan( aHeader, { |x| AllTrim(x[02]) ==  cCpoQtd } )
   dbSelectArea( "SB1" )
   SB1->( dbSetOrder( 1 ) )
   If SB1->( MsSeek( xFilial( "SB1" ) + aCols[nLinha][nPosProd] ) )
      cLocal := Iif( !Empty( cCpoLoc ), aCols[nLinha][nPosLocal], SB1->B1_LOCPAD )
      dbSelectArea("SB2")
      SB2->( dbSetOrder( 1 ) )
      If SB2->( MsSeek( xFilial( "SB2" ) + SB1->B1_COD + cLocal) )
         nSaldo := SALDOSB2()
      Endif
   Endif
   //Adicionado Por Tiago Spadetto - Verificar o Saldo do Lote Produtos Promocionais  ao adicionar um orçamento ----------------
   If cTabela == "SUB" .and. !Empty(GDFIELDGET("UB_LOTE")) .And. M->UA_OPER == "2"
      dbselectarea("SB8")
      SB8->(dbsetOrder(5))
      SB8->(msSeek(xFilial("SB8") + GDFIELDGET("UB_PRODUTO")+GDFIELDGET("UB_LOTE")))
      If SB8->B8_SALDO < GDFIELDGET( cCpoQtd, nLinha, .T. )
         MsgStop( "Saldo do lote é insuficiente para essa quantidade", "Saldo do Lote" )
         lRet:= .F.
      EndIf
   EndIf
   //---------------------------------------------------------------------------------------------------------------------------------
   If cTabela <> "SD1"// .AND. cTabela <> "CNE"
      If Empty( SC5->C5_MDCONTR )
         If nSaldo < GDFIELDGET( cCpoQtd, nLinha, .T. )
            MsgStop( "Saldo em estoque insuficiente!!" + CRLF + "Saldo: " + Transform( nSaldo, X3PICTURE( "B1_QE" ) ), "Saldo em Estoque" )
            //adicionado por Everson 20/02/2017 - Caso não tenha saldo, não deverá validar a quantidade
            //removido por Everson em 24/04/2017 - a pedido do cliente
            //Return .F.
         Endif
      Endif
   Endif
   If SB1->B1_QE > 0
      If GDFIELDGET( cCpoQtd, nLinha, .T. ) % SB1->B1_QE <> 0
         lRet := .F.
         nQtd := int(GDFIELDGET( cCpoQtd, nLinha, .T. ))
         While .T.
            If nQtd < 0
               cTexto += " 0"
               Exit
            Endif
            If nQtd % SB1->B1_QE <> 0
               nQtd --
            Else
               cTexto += " " + cValToChar( nQtd )
               Exit
            Endif
         End
         nQtd := int(GDFIELDGET( cCpoQtd, nLinha, .T. ))
         While .T.
            If nQtd < 0
               Exit
            Endif
            If nQtd % SB1->B1_QE <> 0
               nQtd ++
            Else
               cTexto += " e " + cValToChar( nQtd )
               Exit
            Endif
         End
         MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + cTexto, "Atenção!!![FB905TMK]" )
      Endif
   Endif
   RestArea( aArea )
Return lRet
//******************************************************
static function new905
   local lRet:=.T.
   local oModel
   local oModelCNE
   local cLocal:=""
   local nSaldo:=0
   local nQtd  :=0
   local cTexto:=""
   oModel   := FWModelActive()
   oModelCNE:= oModel:GetModel( 'CNEDETAIL' )
   cneprodut:= oModelCNE:GetValue("CNE_PRODUT")
   cnequant := oModelCNE:GetValue("CNE_QUANT")
   dbSelectArea( "SB1" )
   dbSetOrder( 1 )
   dbSeek( xFilial( "SB1" ) + cneprodut ) 
   cLocal := SB1->B1_LOCPAD
   dbSelectArea("SB2")
   dbSetOrder( 1 ) 
   DBSeek( xFilial( "SB2" ) + SB1->B1_COD + cLocal) 
   nSaldo := SALDOSB2()
   If SB1->B1_QE > 0
      If cnequant % SB1->B1_QE <> 0
         lRet := .F.
         nQtd := int(cnequant)
         While .T.
            If nQtd < 0
               cTexto += " 0"
               Exit
            Endif
            If nQtd % SB1->B1_QE <> 0
               nQtd --
            Else
               cTexto += " " + cValToChar( nQtd )
               Exit
            Endif
         End
         nQtd := int(cnequant)
         While .T.
            If nQtd < 0
               Exit
            Endif
            If nQtd % SB1->B1_QE <> 0
               nQtd ++
            Else
               cTexto += " e " + cValToChar( nQtd )
               Exit
            Endif
         End
         MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + cTexto, "Atenção!!![new905] - "+SB1->B1_COD )
      Endif
   Endif
return lRet
//******************************************************
