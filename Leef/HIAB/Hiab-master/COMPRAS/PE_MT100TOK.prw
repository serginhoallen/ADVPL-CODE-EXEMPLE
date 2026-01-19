//{IX} ================================================================================
//{IX} 000013 = User Function MT100TOK()
//{IX} ================================================================================
#include 'rwmake.ch'
#define  CRLF    (chr(13)+chr(10))
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ºPrograma  ³PE_Mt100TOk ºAutor ³Microsiga           º Data ³  05/11/13  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³PE para validação do Documento de Entrada                   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ MP 11                                                      º±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT100TOK()
   Local lRet  := .t.
   Local aArea  := GetArea()
   Local aAreaSF4 := SF4->(GetArea())
   Local aAreaSA2 := SA2->(GetArea())
   Local aAreaSC2 := SC2->(GetArea())
   Local aAreaSG1 := SG1->(GetArea())
   Local aAreaSB1 := SB1->(GetArea())
   Local nPosCod := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_COD' } )
   Local nPosLocal := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_LOCAL' } )
   Local nPosQuant := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_QUANT' } )
   Local nPosCF := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_CF' } )
   Local nPosTES := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_TES' } )
   Local nPosOP := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_OP' } )
   Local cOPBN  := ''
   Local cOPReq := ''
   Local nQtdReq := 0
   Local aQtdReq := {}
   Local cQuery
   Local xx      := 0
   Local i       := 0
   // Alterado por Expedito em 01/04/2019
   If Funname() != "MATA920"
      //Preciso testar se é uma NF de Retorno de Beneficamento.
      For i := 1 to Len( aCols )
         If !aCols[ i, Len( aHeader )+1 ]
            //Tarasconi em 17.02.2014 - tratamento para apagar a OP para nao gerar requisicao automática RE5
            SB1->( dbSetOrder( 1 ) )
            SB1->( dbSeek( xFilial( 'SB1' ) + aCols[i][nPosCod], .f. ) )
            If SB1->B1_TIPO <> 'BN' .and. !Empty(aCols[i][nPosOP])
               aCols[i][nPosOP] := Space(Len(SD1->D1_OP))
            EndIf
            //Tarasconi em 31.07.2014 - tratamento para validar tipo BN
            If SB1->B1_TIPO == 'BN' .and. Empty(aCols[i][nPosOP])
               ApMsgStop( 'Produto Tipo BN sem OP. É necessário ter OP para produtos tipo BN!', cCadastro )
               lRet := .f.
            EndIf
            If Alltrim(aCols[i][nPosCF]) $ "1903/2903/1902/2902/1925/2925" //Se for retorno de Beneficiamento, devemos trocar o local padrão para o do fornecedor. //JP adicionados CFOPs 1903/2903
               SF4->( dbSetOrder( 1 ) )
               SF4->( dbSeek( xFilial( 'SF4' ) + aCols[ i, nPosTES ], .f. ) )
               If SF4->F4_PODER3 <> 'D'
                  ApMsgStop( 'Retorno de Beneficiamento deve ter Poder de Terceiros com Devolução. Verifique a TES !', cCadastro )
                  lRet := .f.
               ElseIf SF4->F4_PODER3 == 'D'
                  if cTipo <>"D"        // 28/10/2019 11:45 - Incluído para ajustar chamado 44458
                     SA2->( dbSetOrder( 1 ) )                                       //28/10/2019  assis retirado 44458 - // Bloqueado por Assis em 10/10/2019 chamado 43240
                     SA2->( dbSeek( xFilial( 'SA2' ) + cA100For + cLoja, .T. ))
                     //incluido em 10/10/22 por JP almox entrando em branco
                     If !Empty(SA2->A2_LOCBN)
                     aCols[i][nPosLocal] := SA2->A2_LOCBN
                     ENDIF
                  endif
               EndIf
            Else
               SA2->( dbSetOrder( 1 ) )
               SA2->( dbSeek( xFilial( 'SA2' ) + cA100For + cLoja, .f. ) )
               If aCols[i][nPosLocal] $ SA2->A2_LOCBN
                  ApMsgStop( 'Local informado para o produto não pode ser igual ao local de Retorno de Beneficiamento. Verifique o Local !', cCadastro )
                  lRet := .f.
               EndIf
            EndIf
            If !Empty(aCols[i][nPosOP]) .and. Alltrim(aCols[i][nPosCF]) $ "1124/2124/1125/2125"
               SC2->( dbSetOrder( 1 ) )
               SC2->( dbSeek( xFilial( 'SC2' ) + aCols[ i, nPosOP ], .f. ) )
               If !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)
                  //verificar a Q de serviço e bater com a estrutura pois podemos ter NFs parciais de serviço.
                  SG1->( dbSetOrder(1) )
                  If SG1->( !dbSeek(xFilial('SG1')+SC2->C2_PRODUTO+"BN"+SC2->C2_PRODUTO,.f.) )
                     ApMsgStop( 'Serviço não informado no cadastro de estrutura: BN' + SC2->C2_PRODUTO , cCadastro )
                     lRet := .F.
                  EndIf
                  //tarasconi em 03.07.2014 - tratamento para o seguinte caso:    a fazer no futuro, quando a base teste estiver OK
                  //ao lançar a NF de beneficiamento, ele vai lanar o apontamento da OP
                  //ao lançar os itens ele pegou 1 quantidade de cada PC, com isso a rotina valida linha a linha, nao dando incosistencia
                  //If ( aCols[ i, nPosQuant ] > SC2->C2_QUANT )
                  //Soma Q do mesmo produto
                  nQSoma := 0
                  For xx := 1 to Len(aCols)
                     If !aCols[ xx, Len( aHeader )+1 ]
                        // alterado por Luciano Correa em 12/08/14...
                        //If aCols[ i, nPosCod ] == aCols[ xx, nPosCod ]
                        If aCols[ i, nPosCod ] == aCols[ xx, nPosCod ] .and. aCols[ i, nPosOP ] == aCols[ xx, nPosOP ]
                           nQSoma += aCols[ xx, nPosQuant ]
                           //Alert("Soma = "+str(nQSoma,2))
                        EndIf
                     EndIf
                  Next xx
                  //If ( aCols[ i, nPosQuant ] > SC2->C2_QUANT )
                  If ( nQSoma > SC2->C2_QUANT )
                     //ApMsgStop( 'OP: ' +aCols[ i, nPosOP ] + ' Quantidade digitada maior que a OP! Componente: ' + Alltrim(TB1->D4_COD) + ' / Armazem: ' + TB1->D4_LOCAL + ' / Quantidade Req: ' + AllTrim( Transform(nQtdReq, "@E 999,999.99") ) + ' / Empenho OPs: ' + AllTrim( Transform(TB1->D4_QUANT, "@E 999,999.99")), cCadastro )
                     ApMsgStop( 'OP: ' +aCols[ i, nPosOP ] + ' Quantidade digitada maior que o saldo da OP!', cCadastro )
                     lRet := .F.
                  EndIf
               EndIf
            EndIf
         EndIf
      Next i
      //Se for OP BN, então devo consistir se o saldo no armazem do fornecedor atende o apontamento de uma OP BN.
      For i := 1 to Len( aCols )
         If !aCols[ i, Len( aHeader )+1 ]
            // alterado por Luciano Correa em 31/01/2014, o teste deve ser o mesmo utilizado no PE_MT100AGR
            If !Empty(aCols[i][nPosOP]) .and. Alltrim(aCols[i][nPosCF]) $ "1124/2124/1125/2125"
               SC2->( dbSetOrder( 1 ) )
               SC2->( dbSeek( xFilial( 'SC2' ) + aCols[ i, nPosOP ], .f. ) )
               If !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)
                  cQuery := " SELECT D4_FILIAL, D4_COD, D4_LOCAL, SUM(D4_QUANT) D4_QUANT, count(*) NREGS" + CRLF
                  cQuery += " FROM  " + RetSqlName("SD4") + " SD4 (NOLOCK)"    + CRLF
                  cQuery += " WHERE  SD4.D4_FILIAL = '"+ xFilial("SD4") +"'"  + CRLF
                  cQuery += "  AND SD4.D4_OP  = '" +  aCols[ i, nPosOP ]  + "'" + CRLF
                  cQuery += "  AND SD4.D4_COD not like 'MOD%'"    + CRLF
                  //cQuery += "  AND SD4.D4_QUANT  > 0"      + CRLF //Alterado o filtro para buscar produtos sem controle de estoque e não dar mensagem de não existe empenho JP 24/03/21
                  cQuery += "  AND (SD4.D4_QUANT  > 0 OR SD4.D4_COD IN (SELECT B1_COD FROM SB1020 (NOLOCK) WHERE D_E_L_E_T_ <> '*' AND B1_CC = '122008')) " + CRLF
                  cQuery += "  AND SD4.D_E_L_E_T_  <> '*'"     + CRLF
                  cQuery += " GROUP BY D4_FILIAL, D4_COD, D4_LOCAL"   + CRLF
                  dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TB1", .F., .T.)
                  //TCSetField("TB1","D4_DTVALID","D",8,0)
                  While TB1->(!EOF())
                     // calcula a quantidade proporcional a ser requisitada...
                     //nQtdReq := TB1->D4_QUANT / SC2->C2_QUANT *  aCols[ i, nPosQuant ]   //nQSoma JP 12/12/2020
                     nQtdReq := (TB1->D4_QUANT / (SC2->C2_QUANT-SC2->C2_QUJE)) *  aCols[ i, nPosQuant ]   // JP 12/12/2020 alterado o calulo estava calculando a menor
                     //Alert("Req = "+str(nQtdReq,2))
                     If Empty( aQtdReq ) .or. ( nPos := aScan( aQtdReq, { | x | x[ 1 ] == TB1->D4_COD .and. x[ 2 ] == TB1->D4_LOCAL } ) ) <= 0
                        aAdd( aQtdReq, { TB1->D4_COD, TB1->D4_LOCAL, nQtdReq } ) //ja defini que nao tenho quantidade a requisitar acumulo no array
                     Else
                        aQtdReq[ nPos, 3 ] += nQtdReq
                     EndIf
                     TB1->( dbSkip() )
                  End
                  If Empty( aQtdReq )
                     MsgStop( "Não existem empenhos para a OP  " + aCols[i][nPosOP] ,"ATENCAO!" )
                     lRet := .f.
                  EndIf
                  TB1->( dbCloseArea() )
                  // relaciona OPs...
                  If At( aCols[ i, nPosOP ], cOPBN ) == 0
                     cOPBN += aCols[ i, nPosOP ] + "/"
                  EndIf
               EndIf
            EndIf
         EndIf
      Next i
      For i := 1 to Len( aQtdReq )
         //alert("acum req " + AllTrim( Transform(aQtdReq[ i, 3 ], "@E 999,999.99")))
         SB2->( dbSetOrder( 1 ) )
         SB2->( dbSeek( xFilial( 'SB2' ) + aQtdReq[ i, 1 ] + aQtdReq[ i, 2 ], .f. ) )
         If ( SB2->B2_QATU - SB2->B2_QACLASS - SB2->B2_RESERVA < aQtdReq[ i, 3 ] )
            cOPReq := ''
            cQuery := "select distinct D4_OP" + CRLF
            cQuery += " from " + RetSqlName("SD4") + " SD4" + CRLF
            cQuery += " where D4_FILIAL = '" + xFilial("SD4") + "'" + CRLF
            cQuery += " and D4_OP in " + FormatIn( Alltrim( cOPBN ) , '/' ) + CRLF
            cQuery += " and D4_COD = '" + aQtdReq[ i, 1 ] + "'" + CRLF
            cQuery += " and D4_LOCAL = '" + aQtdReq[ i, 2 ] + "'" + CRLF
            cQuery += " and D4_QUANT > 0" + CRLF
            cQuery += " and SD4.D_E_L_E_T_ = ' '" + CRLF
            dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TB1", .F., .T.)
            While TB1->(!EOF())
               cOPReq += '/' + AllTrim( TB1->D4_OP )
               TB1->( dbSkip() )
            End
            TB1->( dbCloseArea() )
            ApMsgStop( 'Saldo em estoque insuficiente para atender uma das seguintes OPs: ' + SubStr( cOPReq, 2 ) + ' / Componente: ' + Alltrim( aQtdReq[ i, 1 ] ) + ' / Armazem: ' + aQtdReq[ i, 2 ] + ' / Quantidade Est: ' + AllTrim( Transform(SB2->(B2_QATU-B2_QACLASS-B2_RESERVA), "@E 999,999.99") ) + ' / Quantidade Req: ' + AllTrim( Transform(aQtdReq[ i, 3 ], "@E 999,999.99")), cCadastro )
            lRet := .F.
         EndIf
      Next i
      RestArea(aArea)
      RestArea(aAreaSF4)
      RestArea(aAreaSA2)
      RestArea(aAreaSC2)
      RestArea(aAreaSG1)
      RestArea(aAreaSB1)
   Endif
Return( lRet )
