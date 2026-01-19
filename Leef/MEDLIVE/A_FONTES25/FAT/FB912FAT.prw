//{IX} ================================================================================
//{IX} 000029 = User Function FB912FAT(cTab, cAtu)
//{IX} 000731 = Static Function _getQtdVol(nVolTot)
//{IX} 000794 = Static Function _getCabec()
//{IX} ================================================================================
#Include 'TopConn.ch'
#Include 'Protheus.ch'

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB912FAT ³ Autor ³Felipe S. Raota             ³ Data ³ 22/12/2015 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Rotina de geração de informações para cotação no SimFrete.        ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB912FAT(cTab, cAtu)

   Local aArea := GetArea()

   Local aDados := {}
   Local aItens := {}

   Local aRetWS := {}

   Local nPeso := 0
   Local nVolume := 0

   Local aEmb := {}

   Local nTotIt := 0

   Local cMsgErroP := ""
   Local lErrMsgP := .F.

   Local cMsgErroV := ""
   Local lErrMsgV := .F.
   lOCAL nX:=0
   // Adicionado por Rhyan Macedo da Silva - 15/09/2016
   Local nQuantCNE := 0 // Quantidade dos itens do contrato
   Local nItComQua := 0 // Numero de itens com quantidade informada

   Local nQuantSZ7 := 0
   Local nItProdPr := 0 // Numero de itens da cotacao com produto medlive e preco unitario informados
   Local aOrcArea  := {}
   Local aDadosSCK := {}
   Local lT5A      := .f.
   //
   If FWIsInCallStack( "U_M440SC9I" )

      Return

   Endif

   lT5A:=FWIsInCallStack("U_T5A")   // chamada do callcenter novo - Leef - Machado - 11/04/19

   dbSelectArea("SA1")
   SA1->(dbSetOrder(1)) // A1_FILIAL+A1_COD+A1_LOJA

   dbSelectArea("SB1")
   SB1->(dbSetOrder(1)) // B1_FILIAL+B1_COD

   dbSelectArea("SB5")
   SB5->(dbSetOrder(1)) // B5_FILIAL+B5_COD
   if cTab=="SUACC"
      // chamada da nova rotina de callcenter // leef - fevereiro 2019
      // SA1, SUA e SUB estão posicionados.
      If !SA1->(MsSeek( xFilial("SA1") + M->UA_CLIENTE + M->UA_LOJA ))
         Return
      Endif
      aDados := _getCabec()
      aADD(aItens, {})
      // usa tabela temporaria SUB5 no lugar de acols.
      dbselectarea("SUB5")
      dbgotop()
      do while !eof()
         IF !EMPTY(SUB5->OK)
            nTotIt += SUB5->UBVLRITEM
            dbselectarea("SB1")
            If MsSeek( xFilial("SB1") + SUB5->UBPRODUTO)
               DBSELECTAREA("SB5")
               If MsSeek( xFilial("SB5") + SUB5->UBPRODUTO)
                  If SB1->B1_PESBRU == 0
                     //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem peso informado.")
                  Else
                     nPeso += (SB1->B1_PESBRU * SUB5->UBQUANT)
                  Endif
                  If nPeso == 0
                     lErrMsgP := .T.
                     cMsgErroP += Alltrim(SB1->B1_COD) + ", "
                  Endif
                  If SB5->B5_MVOLUME <> 0
                     nVolume += ((SB5->B5_MVOLUME/SB1->B1_CONV) * SUB5->UBQUANT)
                  Else
                     nVolume += 0
                  Endif
                  If nVolume == 0
                     lErrMsgV := .T.
                     cMsgErroV += Alltrim(SB1->B1_COD) + ", "
                  Endif
               Endif
            Endif
         ENDIF
         dbselectarea("SUB5")
         DBSKIP()
      ENDDO
      aEmb := _getQtdVol(nVolume)
      aADD(aItens[len(aItens)], "999999999")
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // nfEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // nfValor
      aADD(aItens[len(aItens)], "")              // ctcNumero
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // ctcEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // ctcValor
      aADD(aItens[len(aItens)], Alltrim(Str(nPeso)))         // peso
      aADD(aItens[len(aItens)], Alltrim(Str(nVolume)))       // volumem3
      aADD(aItens[len(aItens)], "0")             // paletes
      aADD(aItens[len(aItens)], Alltrim(Str(len(aEmb)))) // qtdVolumes
      If lErrMsgP
         cMsgErroP := Left(cMsgErroP, len(cMsgErroP) - 2)
         Aviso("Aviso","Verifique o Peso nos Produtos: " + cMsgErroP, { "Fechar" }, 1)
      Endif
      If lErrMsgV
         cMsgErroV := Left(cMsgErroV, len(cMsgErroV) - 2)
         Aviso("Aviso","Verifique o Volume nos Produtos: " + cMsgErroV, { "Fechar" }, 1)
      Endif
      MsAguarde({|| aRetWS := U_FB909FAT(aDados, aItens, aEmb) }, "Executando consulta ao SimFrete...")
      //-- retorno de webservice para analise
      //U_ShowArray(aRetWS)
      IF (Empty(aRetWS))
         aRetWS := {}
      EndIf
      If Len(aRetWS) > 0 .AND. cAtu == "S"
         M->UA_TRANSP  := aRetWS[1]
         PutGlbVars("UA_TRANSP", M->UA_TRANSP)
         // Alert(M->UA_TRANSP)
         M->UA_FRETE   := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))
         M->UA_MJUSFRT := aRetWS[3]
         M->UA_MMELFRT := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))
         M->UA_MMELTRA := aRetWS[5]
         M->UA_MSDIF := M->UA_FRETE - M->UA_MMELFRT
         //M->UA_MSFDIF  := abs(Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))-Val(StrTran(StrTran(aRetWS[4],'.',''),',','.')))
         M->UA_MSFRETE := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))
      endif
   ElseIf cTab == "SUA"

      If !SA1->(MsSeek( xFilial("SA1") + M->UA_CLIENTE + M->UA_LOJA ))
         Return
      Endif

      aDados := _getCabec()

      aADD(aItens, {})

      For nX:=1 to len(aCols)

         nTotIt += GdFieldGet( "UB_VLRITEM", nX, .T. )

         If SB1->(MsSeek( xFilial("SB1") + GdFieldGet( "UB_PRODUTO", nX, .T. ) ))

            If SB5->(MsSeek( xFilial("SB5") + GdFieldGet( "UB_PRODUTO", nX, .T. ) ))

               If SB1->B1_PESBRU == 0
                  //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem peso informado.")
               Else
                  nPeso += (SB1->B1_PESBRU * GdFieldGet( "UB_QUANT", nX, .T. ))
               Endif

               If nPeso == 0
                  lErrMsgP := .T.
                  cMsgErroP += Alltrim(SB1->B1_COD) + ", "
               Endif

               If SB5->B5_MVOLUME <> 0
                  nVolume += ((SB5->B5_MVOLUME/SB1->B1_CONV) * GdFieldGet( "UB_QUANT", nX, .T. ))
               Else

                  nVolume += 0

               Endif

               If nVolume == 0
                  lErrMsgV := .T.
                  cMsgErroV += Alltrim(SB1->B1_COD) + ", "
               Endif

            Endif

         Endif

      Next

      aEmb := _getQtdVol(nVolume)

      aADD(aItens[len(aItens)], "999999999")
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // nfEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // nfValor
      aADD(aItens[len(aItens)], "")              // ctcNumero
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // ctcEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // ctcValor
      aADD(aItens[len(aItens)], Alltrim(Str(nPeso)))         // peso
      aADD(aItens[len(aItens)], Alltrim(Str(nVolume)))       // volumem3
      aADD(aItens[len(aItens)], "0")             // paletes
      aADD(aItens[len(aItens)], Alltrim(Str(len(aEmb)))) // qtdVolumes

      If lErrMsgP
         cMsgErroP := Left(cMsgErroP, len(cMsgErroP) - 2)
         Aviso("Aviso","Verifique o Peso nos Produtos: " + cMsgErroP, { "Fechar" }, 1)
      Endif
      If lErrMsgV
         cMsgErroV := Left(cMsgErroV, len(cMsgErroV) - 2)
         Aviso("Aviso","Verifique o Volume nos Produtos: " + cMsgErroV, { "Fechar" }, 1)
      Endif

      MsAguarde({|| aRetWS := U_FB909FAT(aDados, aItens, aEmb) }, "Executando consulta ao SimFrete...")

      //-- retorno de webservice para analise
      //U_ShowArray(aRetWS)

      IF (Empty(aRetWS))
         aRetWS := {}
      EndIf

      If Len(aRetWS) > 0 .AND. cAtu == "S"

         M->UA_TRANSP  := aRetWS[1]
         PutGlbVars("UA_TRANSP", M->UA_TRANSP)
         // Alert(M->UA_TRANSP)
         M->UA_FRETE   := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

         M->UA_MJUSFRT := aRetWS[3]
         M->UA_MMELFRT := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))
         M->UA_MMELTRA := aRetWS[5]

         M->UA_MSDIF := M->UA_FRETE - M->UA_MMELFRT
         //M->UA_MSFDIF  := abs(Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))-Val(StrTran(StrTran(aRetWS[4],'.',''),',','.')))
         M->UA_MSFRETE := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

      EndIf

   ElseIf cTab == "SC5" .and. !lT5A   //evita que entre 2x (uma pelo T15 outra pelo pedido)

      If !SA1->(MsSeek( xFilial("SA1") + M->C5_CLIENTE + M->C5_LOJACLI ))

         Return

      Endif

      aDados := _getCabec()

      aADD(aItens, {})

      For nX:=1 to len(aCols)

         // Alert( cValToChar(GdFieldGet( "C6_QTDVEN", nX, .T. )) )

         nTotIt += GdFieldGet( "C6_VALOR", nX, .T. )

         If SB1->(MsSeek( xFilial("SB1") + GdFieldGet( "C6_PRODUTO", nX, .T. ) ))

            If SB5->(MsSeek( xFilial("SB5") + GdFieldGet( "C6_PRODUTO", nX, .T. ) ))

               If SB1->B1_PESBRU == 0
                  //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem peso informado.")
               Else
                  nPeso += (SB1->B1_PESBRU/*B1_PESO*/ * GdFieldGet( "C6_QTDVEN", nX, .T. ))
               Endif

               If nPeso == 0
                  lErrMsgP := .T.
                  cMsgErroP += Alltrim(SB1->B1_COD) + ", "
               Endif

               If SB5->B5_MVOLUME <> 0
                  nVolume += ((SB5->B5_MVOLUME/SB1->B1_CONV) * GdFieldGet( "C6_QTDVEN", nX, .T. ))
               Else
                  //nVolume += 0

                  If SB5->B5_MVOLUME == 0
                     //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem volume informado.")
                  Else
                     nVolume += (SB5->B5_VOLUME * GdFieldGet( "C6_QTDVEN", nX, .T. ))
                  Endif

               Endif

               If nVolume == 0
                  lErrMsgV := .T.
                  cMsgErroV += Alltrim(SB1->B1_COD) + ", "
               Endif

            Endif

         Endif

      Next

      aEmb := _getQtdVol(nVolume)

      aADD(aItens[len(aItens)], "999999999")
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // nfEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // nfValor
      aADD(aItens[len(aItens)], "")              // ctcNumero
      aADD(aItens[len(aItens)], DtoS(dDataBase))   // ctcEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // ctcValor
      aADD(aItens[len(aItens)], Alltrim(Str(nPeso)))         // peso
      aADD(aItens[len(aItens)], Alltrim(Str(nVolume)))       // volumem3
      aADD(aItens[len(aItens)], "0")             // paletes
      aADD(aItens[len(aItens)], Alltrim(Str(len(aEmb)))) // qtdVolumes

      If lErrMsgP
         cMsgErroP := Left(cMsgErroP, len(cMsgErroP) - 2)
         Aviso("Aviso","Verifique o Peso nos Produtos: " + cMsgErroP, { "Fechar" }, 1)
      Endif
      If lErrMsgV
         cMsgErroV := Left(cMsgErroV, len(cMsgErroV) - 2)
         Aviso("Aviso","Verifique o Volume nos Produtos: " + cMsgErroV, { "Fechar" }, 1)
      Endif

      MsAguarde({|| aRetWS := U_FB909FAT(aDados, aItens, aEmb) }, "Executando consulta ao SimFrete...")

      //-- retorno de webservice para analise
      //U_ShowArray(aRetWS)

      If ValType(aRetWS) == "U"
         aRetWS := {}
      EndIf

      If len(aRetWS) > 0 .AND. cAtu == "S"

         M->C5_TRANSP  := aRetWS[1]            // -- trara transp selecionada pelo usuario
         M->C5_FRETE   := Iif( M->C5_TPFRETE == "F", M->C5_FRETE, 0 )  //Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

         M->C5_MJUSFRT := aRetWS[3]
         M->C5_MMELFRT := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))
         M->C5_MMELTRA := aRetWS[5]

         M->C5_MSFDIF  := abs(Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))-Val(StrTran(StrTran(aRetWS[4],'.',''),',','.')))
         M->C5_MSFRETE := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

      EndIf

   ElseIf cTab == "SCJ"

      // Pegar dados da TRB - Declarada no fonte MATA415
      aOrcArea := GetArea()

      // U_ShowTRB('TMP1')
      TMP1->(dbGoTop())

      While (!TMP1->(eOf()))

         AADD(aDadosSCK, {TMP1->CK_PRODUTO, TMP1->CK_VALOR, TMP1->CK_QTDVEN})
         TMP1->(dbSkip())

      End
      //

      RestArea(aOrcArea)

      // U_ShowArray(aDadosSCK)

      If !SA1->(MsSeek( xFilial("SA1") + M->CJ_CLIENTE + M->CJ_LOJA ))

         Return

      EndIf

      aDados := _getCabec()

      aADD(aItens, {})

      For nX:=1 to len(aDadosSCK)

         // Alert( cValToChar(GdFieldGet( "C6_QTDVEN", nX, .T. )) )

         nTotIt += aDadosSCK[nX, 2]

         If SB1->(MsSeek( xFilial("SB1") + aDadosSCK[nX, 1] ))

            If SB5->(MsSeek( xFilial("SB5") + aDadosSCK[nX, 1] ))

               If SB1->B1_PESBRU == 0

                  //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem peso informado.")
               Else

                  nPeso += (SB1->B1_PESBRU/*B1_PESO*/ * aDadosSCK[nX, 3])

               Endif

               If nPeso == 0

                  lErrMsgP := .T.
                  cMsgErroP += Alltrim(SB1->B1_COD) + ", "

               Endif

               If SB5->B5_MVOLUME <> 0

                  nVolume += ((SB5->B5_MVOLUME/SB1->B1_CONV) * aDadosSCK[nX, 3])

               Else

                  //nVolume += 0

                  If SB5->B5_MVOLUME == 0

                     //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem volume informado.")

                  Else

                     nVolume += (SB5->B5_VOLUME * aDadosSCK[nX, 3])

                  EndIf

               EndIf

               If nVolume == 0

                  lErrMsgV := .T.
                  cMsgErroV += Alltrim(SB1->B1_COD) + ", "

               EndIf

            Endif

         EndIf

      Next

      aEmb := _getQtdVol(nVolume)

      aADD(aItens[len(aItens)], "999999999")
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // nfEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // nfValor
      aADD(aItens[len(aItens)], "")              // ctcNumero
      aADD(aItens[len(aItens)], DtoS(dDataBase))   // ctcEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // ctcValor
      aADD(aItens[len(aItens)], Alltrim(Str(nPeso)))         // peso
      aADD(aItens[len(aItens)], Alltrim(Str(nVolume)))       // volumem3
      aADD(aItens[len(aItens)], "0")             // paletes
      aADD(aItens[len(aItens)], Alltrim(Str(len(aEmb)))) // qtdVolumes

      If lErrMsgP
         cMsgErroP := Left(cMsgErroP, len(cMsgErroP) - 2)
         Aviso("Aviso","Verifique o Peso nos Produtos: " + cMsgErroP, { "Fechar" }, 1)
      EndIf
      If lErrMsgV
         cMsgErroV := Left(cMsgErroV, len(cMsgErroV) - 2)
         Aviso("Aviso","Verifique o Volume nos Produtos: " + cMsgErroV, { "Fechar" }, 1)
      EndIf

      MsAguarde({|| aRetWS := U_FB909FAT(aDados, aItens, aEmb) }, "Executando consulta ao SimFrete...")

      //-- retorno de webservice para analise
      //U_ShowArray(aRetWS)

      If ValType(aRetWS) == "U"
         aRetWS := {}
      EndIf

      If Len(aRetWS) > 0 .AND. cAtu == "S"

         M->CJ_TRANSP  := aRetWS[1]
         M->CJ_FRETE   := 0

         M->CJ_MJUSFRT := aRetWS[3]
         M->CJ_MMELFRT := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))
         M->CJ_MMELTRA := aRetWS[5]

         M->CJ_MSFDIF  := Abs(Val(StrTran(StrTran(aRetWS[2],'.',''),',','.')) - Val(StrTran(StrTran(aRetWS[4],'.',''),',','.')))
         M->CJ_MSFRETE := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

      EndIf

   ElseIf cTab == "COT"

      If !SA1->(MsSeek( xFilial("SA1") + M->Z7_CLIENTE + M->Z7_LOJA ))

         MsgInfo('Cliente não cadastrado na base!')
         Return

      Endif

      aDados := _getCabec()

      aADD(aItens, {})

      // U_ShowArray(oGridIt:aCols)
      nItProdPr := 0

      For nX:=1 to len(oGridIt:aCols)

         nQuantSZ7 := oGridIt:aCols[nx, gdFieldPos('Z8_QUANT', oGridIt:aHeader)]
         // Alert(cValToChar(nQuantSZ7))

         N := nX

         // Checa se tem o produto Medlive e o preco preenchido
         If !Empty(GdFieldGet( "Z8_PROD", nX, .T., aHeadIt, oGridIt:aCols )) .AND. !Empty(GdFieldGet( "Z8_PRCUNIT", nX, .T., aHeadIt, oGridIt:aCols ))

            nItProdPr++
            nTotIt += GdFieldGet( "Z8_TOTAL", nX, .T., aHeadIt, oGridIt:aCols )

            If SB1->(MsSeek( xFilial("SB1") + GdFieldGet( "Z8_PROD", nX, .T., aHeadIt, oGridIt:aCols ) ))

               If SB5->(MsSeek( xFilial("SB5") + GdFieldGet( "Z8_PROD", nX, .T., aHeadIt, oGridIt:aCols ) ))

                  If SB1->B1_PESBRU == 0

                     // MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem peso informado.")

                  Else

                     nPeso += (SB1->B1_PESBRU * nQuantSZ7)

                  Endif

                  If SB5->B5_MVOLUME <> 0

                     nVolume += (SB5->B5_MVOLUME * nQuantSZ7)

                  Else

                     nVolume += 0

                  Endif

               Endif

            Endif

         Else

            // Alert('Jump')
            Loop

         Endif

      Next

      aEmb := _getQtdVol(nVolume)

      aADD(aItens[len(aItens)], "999999999")
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // nfEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // nfValor
      aADD(aItens[len(aItens)], "")              // ctcNumero
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // ctcEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // ctcValor
      aADD(aItens[len(aItens)], Alltrim(Str(nPeso)))         // peso
      aADD(aItens[len(aItens)], Alltrim(Str(nVolume)))       // volumem3
      aADD(aItens[len(aItens)], "0")             // paletes
      aADD(aItens[len(aItens)], Alltrim(Str(len(aEmb)))) // qtdVolumes

      If (nItProdPr == 0)

         MsgInfo('Pelo menos um dos itens deve ter um preço unitário e um produto associados, para a cotação do frete!')
         Return

      EndIf

      MsAguarde({|| aRetWS := U_FB909FAT(aDados, aItens, aEmb) }, "Executando consulta ao SimFrete...")

      //-- retorno de webservice para analise
      //U_ShowArray(aRetWS)

      If ValType(aRetWS) == "U"

         aRetWS := {}

      EndIf

      // If Len(aRetWS) > 0 .AND. cAtu == "S"

      // M->C5_TRANSP  := aRetWS[1]
      // M->C5_FRETE   := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))
      // M->C5_MJUSFRT := aRetWS[3]
      // M->C5_MMELFRT := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))

      // EndIf

   ElseIf cTab == "CND"

      If !SA1->(MsSeek( xFilial("SA1") + M->CND_CLIENT + M->CND_LOJACL ))

         Return

      Endif

      aDados := _getCabec()

      aADD(aItens, {})

      nItComQua := 0 // Reseta contador

      For nX:=1 to len(aCols)

         oGetDados:Refresh()
         nQuantCNE := oGetDados:aCols[nx, gdFieldPos('CNE_QUANT', oGetDados:aHeader)]

         // Adicionado por Rhyan Macedo da Silva - 15/09/2016
         // Nao ha necessidade de verificar os dados dos itens sem quantidade no caso dos contratos
         If nQuantCNE <= 0

            Loop

         Else

            nItComQua++

         EndIf
         //

         // Alert( cValToChar( nQuantCNE ) )

         n := nX
         // nTotIt += GdFieldGet( "CNE_VLTOT", nX, .T. )
         // nTotIt += GdFieldGet( "CNE_QUANT", nX, .T. ) * GdFieldGet( "CNE_VLUNIT", nX, .F. )
         nTotIt := CND_VLTOT

         // Alert( 'COM F = ' + cValToChar( GdFieldGet( "CNE_QUANT", nX, .F. ) ) )
         // Alert( 'COM T = ' + cValToChar( GdFieldGet( "CNE_QUANT", nX, .T. ) ) )

         If SB1->(MsSeek( xFilial("SB1") + GdFieldGet( "CNE_PRODUT", nX, .T. ) ))

            If SB5->(MsSeek( xFilial("SB5") + GdFieldGet( "CNE_PRODUT", nX, .T. ) ))

               If SB1->B1_PESBRU == 0
                  //MsgInfo("Produto: " + Alltrim(SB1->B1_COD) + " - Sem peso informado.")
               Else
                  nPeso += (SB1->B1_PESBRU * nQuantCNE)
               Endif

               If nPeso == 0
                  lErrMsgP := .T.
                  cMsgErroP += Alltrim(SB1->B1_COD) + ", "
               Endif

               If SB5->B5_MVOLUME <> 0
                  nVolume += ((SB5->B5_MVOLUME/SB1->B1_CONV) * nQuantCNE)
               Else

                  nVolume += 0

               Endif

               If nVolume == 0
                  lErrMsgV := .T.
                  cMsgErroV += Alltrim(SB1->B1_COD) + ", "
               Endif

            Endif

         Endif

      Next

      aEmb := _getQtdVol(nVolume)

      aADD(aItens[len(aItens)], "999999999")
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // nfEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // nfValor
      aADD(aItens[len(aItens)], "")              // ctcNumero
      aADD(aItens[len(aItens)], DtoS(dDataBase)) // ctcEmissao
      aADD(aItens[len(aItens)], Alltrim(Str(nTotIt))) // ctcValor
      aADD(aItens[len(aItens)], Alltrim(Str(nPeso)))         // peso
      aADD(aItens[len(aItens)], Alltrim(Str(nVolume)))       // volumem3
      aADD(aItens[len(aItens)], "0")             // paletes
      aADD(aItens[len(aItens)], Alltrim(Str(len(aEmb)))) // qtdVolumes

      If lErrMsgP
         cMsgErroP := Left(cMsgErroP, len(cMsgErroP) - 2)
         Aviso("Aviso","Verifique o Peso nos Produtos: " + cMsgErroP, { "Fechar" }, 1)
      Endif
      If lErrMsgV
         cMsgErroV := Left(cMsgErroV, len(cMsgErroV) - 2)
         Aviso("Aviso","Verifique o Volume nos Produtos: " + cMsgErroV, { "Fechar" }, 1)
      Endif
      If (nItComQua == 0)

         MsgInfo('Pelo menos um dos itens deve ter sua quantidade informada para a cotação do frete!')
         Return

      EndIf

      MsAguarde({|| aRetWS := U_FB909FAT(aDados, aItens, aEmb) }, "Executando consulta ao SimFrete...")

      //-- retorno de webservice para analise
      //U_ShowArray(aRetWS)

      IF (Empty(aRetWS))
         aRetWS := {}
      EndIf

      If len(aRetWS) > 0 .AND. cAtu == "S"

         M->CND_MTRANS := aRetWS[1]
         M->CND_MFRT   := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

         M->CND_MJUSFR := aRetWS[3]
         M->CND_MMELFR := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))
         M->CND_MMELTR := aRetWS[5]

         M->CND_MSDIF := M->CND_MFRT - M->CND_MMELFR
         M->CND_MSFRET := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))

      Endif

   Endif

   restArea(aArea)

Return (Len(aRetWS) > 0)

Static Function _getQtdVol(nVolTot)

   Local nSaldo := nVolTot
   Local nVolumes := 0
   Local aVols := {}
   Local aEmb := {}

   dbSelectArea("CB3")

   //CB3_FILIAL + CB3_VOLUME
   CB3->(dbSetOrder(2))

   CB3->(dbGoTop())

   While !CB3->(EoF())

      If CB3->CB3_VOLUME > 0
         aADD(aVols, {CB3->CB3_CODEMB, CB3->CB3_VOLUME})
      Endif

      CB3->(dbSkip())
   Enddo

   nAux := 1
   nStop := 0
   If Len( aVols ) > 0

      While nSaldo > 0

         If nSaldo <= aVols[nAux,2]

            nVolumes++
            aADD(aEmb, { aVols[nAux,1], nSaldo })
            nSaldo := 0

         ElseIf nAux == len(aVols)

            nVolumes++
            aADD(aEmb, { aVols[nAux,1], aVols[nAux,2] })
            nSaldo -= aVols[nAux,2]

         Endif

         nAux++
         If nAux > len(aVols)
            nAux := 1
         Endif

      Enddo
   Endif

Return aEmb

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ FB912FAT ³ Autor ³Felipe S. Raota             ³ Data ³ 03/02/2016 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Gera cabeçalho para envio ao SimFrete.                            ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±³ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß³±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _getCabec()

   Local cLocOrig := ""
   Local cLocDest := ""

   Local aDados := {}

   cLocOrig := Alltrim(SM0->M0_CIDCOB) + "/" + Alltrim(SM0->M0_ESTCOB)
   cLocDest := Alltrim(SA1->A1_MUN) + "/" + Alltrim(SA1->A1_EST)

   aADD(aDados, SA1->A1_CGC)   // Desinatario
   aADD(aDados, SM0->M0_CGC)   // Remetente
   aADD(aDados, "")            // Consignatário
   aADD(aDados, "0")           // identificadorPagador
   aADD(aDados, cLocOrig)      // localidadeOrigem
   aADD(aDados, cLocDest)      // localidadeDestino
   aADD(aDados, "0")           // distanciaKm
   aADD(aDados, "")            // bairroDestino
   aADD(aDados, "true")        // modalRodoviario
   aADD(aDados, "true")        // modalAereo
   aADD(aDados, "true")        // modalFerroviario
   aADD(aDados, "true")        // modalFluvialMaritmo
   aADD(aDados, "0")           // tipoTabelaRodoviario
   aADD(aDados, "false")       // comColetaAereo
   aADD(aDados, "false")       // comEntregaAereo
   aADD(aDados, "0")           // naturezaTransporte
   //aADD(aDados, "0")           // tipoOperacao

Return aDados


