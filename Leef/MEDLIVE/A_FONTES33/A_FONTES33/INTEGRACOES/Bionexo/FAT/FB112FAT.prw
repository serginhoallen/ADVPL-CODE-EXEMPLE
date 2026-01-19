//{IX} ================================================================================
//{IX} 000008 = User Function FB112FAT(nRot)
//{IX} ================================================================================
#Include 'Protheus.ch'
//±±³Programa  ³ FB112FAT ³ Autor ³Maurício C.Dani              ³ Data ³ 25/06/15  ³±±
//±±³Unidade   ³ TRS              ³Contato ³ mauricio.dani@totvs.com.br            ³±±
//±±³Descricao ³ Validação de Bloqueio de Produtos Controlados.                    ³±±
User Function FB112FAT(nRot)  // 21/12/21
   // chamada no X3_VLDUSER do C6_PRODUTO 1
   // chamada no X3_VLDUSER do UB_PRODUTO 2
   Local cProd  := ""
   Local cClient := ""
   Local cLoja  := ""
   Local cSegm  := ""
   Local lRet      := .T.
   Local cQuery  := ""
   Local cCRLF  := chr(13) + chr(10)
   Local _cAlias   := "TRB112"
   local _aArea    := getArea()
   local _cMsg  := ""
   _cMsg  += "Cliente sem permissao para adquirir produtos controlados (Portaria 344)" + cCRLF
   _cMsg  += "ou sujeito a controle especifico." + cCRLF
   _cMsg  += "Contatar o Setor de Responsabilidade Tecnica." + cCRLF
   If FWIsInCallStack( "U_FB501TMK" )
      Return .T.
   Endif
   If nRot = 1  // Pedido de Venda
      cProd   := M->C6_PRODUTO
      cClient   := M->C5_CLIENTE
      cLoja   := M->C5_LOJACLI
   ElseIf nRot = 2 // Call Center
      cProd   := M->UB_PRODUTO
      cClient   := M->UA_CLIENTE
      cLoja   := M->UA_LOJA
   Elseif nRot = 3 // Medição de Contratos - Produto
      cProd   := M->CNE_PRODUT
      cClient  := M->CND_CLIENT
      cLoja   := M->CND_LOJACL
   Elseif nRot = 4 // Medição de Contratos - Produto Substituto
      cProd   := M->CNE_MPRODS
      cClient   := M->CND_CLIENT
      cLoja   := M->CND_LOJACL
      // -- instrucoes adicionadas por Alisson R. Teles
   ElseIf nRot == 5 // Pedido de Venda com aCols
      cClient   := M->C5_CLIENTE
      cLoja   := M->C5_LOJACLI
      // -- nIndex é uma private chamada no ponto de entrada MT410OK
      nPosProd  := aScan( aHeader, { |x| x[02] == PADR( "C6_PRODUTO", 10, "" ) } )
      cProd   := aCols [_nIndex,nPosProd]
   ElseIf nRot == 6 // Call Center com aCols
      cClient   := M->UA_CLIENTE
      cLoja   := M->UA_LOJA
      // -- nIndex é uma private chamada no ponto de entrada TK271BOK
      nPosProd  := aScan( aHeader, { |x| x[02] == PADR( "UB_PRODUTO", 10, "" ) } )
      cProd   := aCols [_nIndex,nPosProd]
   EndIf
   SB1->(dbSetOrder(1))
   SB1->(MsSeek(xFilial("SB1")+cProd))
   If SB1->B1_MCONTRO == "1"
      SA1->(dbSetOrder(1))
      SA1->(MsSeek(xFilial("SA1")+cClient+cLoja))
      cSegm := SA1->A1_SATIV1
      cQuery += "SELECT * "+cCRLF
      cQuery += "FROM "+RetSqlTab("SZD")+cCRLF
      cQuery += "WHERE  "+cCRLF
      cQuery += " SZD.D_E_L_E_T_ <> '*' "+cCRLF
      cQuery += " AND ZD_FILIAL = '"+xFilial("SZD")+"' "+cCRLF
      cQuery += " AND ZD_PRODUTO = '"+cProd+"' "+cCRLF
      //MemoWrite("C:\temp\FB112FAT.txt", cQuery)
      If Select(_cAlias) <> 0
         DbSelectArea(_cAlias)
         (_cAlias)->(DbCloseArea())
      EndIf
      cQuery := ChangeQuery(cQuery)
      DbUseArea( .t., "TOPCONN", TcGenQry( ,,cQuery ), _cAlias, .f., .t. )
      If (_cAlias)->(EoF())
         Return lRet
      EndIf
      While !(_cAlias)->(EoF())
         If (((((_cAlias)->ZD_CLIENTE == cClient .AND. (_cAlias)->ZD_LOJA == cLoja) .or. (_cAlias)->ZD_CLIENTE == "XXXXXX" ) .AND. (_cAlias)->ZD_BLOQUEIO == 'R')   ;
            .OR. (((_cAlias)->ZD_SEGMENT == cSegm .or. (_cAlias)->ZD_SEGMENT == "XXXXXX" ).AND. (_cAlias)->ZD_BLOQUEIO == 'R');
            .OR. (( (_cAlias)->ZD_PRODUTO == "XXXXXX" ).AND. (_cAlias)->ZD_BLOQUEIO == 'R');
            )
            lRet := .F.
            Exit
         EndIf
         (_cAlias)->(DbSkip())
      End
      (_cAlias)->(dbGoTop())
      If !lRet
         While !(_cAlias)->(EoF())
            If (((((_cAlias)->ZD_CLIENTE == cClient .AND. (_cAlias)->ZD_LOJA == cLoja) .or. (_cAlias)->ZD_CLIENTE == "XXXXXX" )  .AND. (_cAlias)->ZD_BLOQUEIO == 'E') .OR. ;
               (((_cAlias)->ZD_SEGMENT == cSegm  .or. (_cAlias)->ZD_SEGMENT == "XXXXXX" ) .AND. (_cAlias)->ZD_BLOQUEIO == 'E') ;
               .OR. (( (_cAlias)->ZD_PRODUTO == "XXXXXX" ).AND. (_cAlias)->ZD_BLOQUEIO == 'E');
               )
               lRet := .T.
               Exit
            EndIf
            (_cAlias)->(DbSkip())
         End
      EndIf
      If !lRet
         // MsgAlert('Este produto não pode ser cadastrado para esse cliente,loja e/ou segmento.')
         MsAlert(_cMsg, "Produtos Controlados")
      EndIf
      (_cAlias)->(dBCloseArea())
   EndIf
   restArea(_aArea)
Return lRet
