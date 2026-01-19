//{IX} ================================================================================
//{IX} 000015 = User Function PE01NFeSefaz()
//{IX} 000145 = Static Function VldIE(cInsc,lContr)
//{IX} ================================================================================
#include 'rwmake.ch'
///*___________________________________________________________________________
//|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
//||-------------------------------------------------------------------------||
//|| Função: PE01NFeSefaz || Autor: Luciano Correa        || Data: 14/08/13  ||
//||-------------------------------------------------------------------------||
//|| Descrição: PE para tratamento de dados do XML da NF-e (NFeSefaz.prw)    ||
//||-------------------------------------------------------------------------||
//|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
//¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function PE01NFeSefaz()
   Local aProd     := ParamIXB[ 01 ]
   Local cMensCli  := ParamIXB[ 02 ]
   Local cMensFis  := ParamIXB[ 03 ]
   Local aDest     := ParamIXB[ 04 ]
   Local aNota     := ParamIXB[ 05 ]
   Local aInfoItem := ParamIXB[ 06 ]
   Local aDupl     := ParamIXB[ 07 ]
   Local aTransp   := ParamIXB[ 08 ]
   Local aEntrega  := ParamIXB[ 09 ]
   Local aRetirada := ParamIXB[ 10 ]
   Local aVeiculo  := ParamIXB[ 11 ]
   Local aReboque  := ParamIXB[ 12 ]
   Local aNfVincRur:= ParamIXB[ 13 ]
   Local aEspVol   := aParam[14]
   Local aNfVinc   := aParam[15]   
   Local aDI       := ParamIXB[ 16 ]  // sao bento
   Local aDetPag   := aParam[17]
   Local aObsCont  := aParam[18]
   Local cTipo  := aNota[ 04 ]
   Local aTes      := {}
   Local cPedido := ''
   Local aArea     := GetArea()
   If cTipo = '1' // Notas de Saída...
      SD2->( dbSetOrder( 3 ) ) // D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
      SC6->( dbSetOrder( 1 ) ) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
      SF4->( dbSetOrder( 1 ) )
      For nI := 1 to Len( aInfoItem )  // aInfoItem tem o mesmo tamanho do aProd...
         SD2->( dbSeek( SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA + aProd[ nI, 02 ] + aInfoItem[ nI, 04 ], .f. ) )
         Dbselectarea("SF4")
         SF4->( dbSeek( xFilial( 'SF4' ) + SD2->D2_TES, .f. ) )
         If SF4->( FieldPos( 'F4_FORM1' ) ) > 0 .and. !Empty( SF4->F4_FORM1 ) .and. aScan( aTes, SF4->F4_FORM1) == 0
            aAdd( aTes, SF4->F4_FORM1 )
            cMensFis += "  " + Formula( SF4->F4_FORM1 )
         End
         If SF4->( FieldPos( 'F4_FORM2' ) ) > 0 .and. !Empty( SF4->F4_FORM2 ) .and. aScan( aTes, SF4->F4_FORM2) == 0
            aAdd( aTes, SF4->F4_FORM2 )
            cMensFis += "  " + Formula( SF4->F4_FORM2 )
         End
         If SF4->( FieldPos( 'F4_FORM3' ) ) > 0 .and. !Empty( SF4->F4_FORM3 ) .and. aScan( aTes, SF4->F4_FORM3) == 0
            aAdd( aTes, SF4->F4_FORM3 )
            cMensFis += "  " + Formula( SF4->F4_FORM3 )
         End
         If !Empty( aInfoItem[ nI, 1 ] ) .and. !( aInfoItem[ nI, 1 ] $ cPedido )
            cPedido += '/' + aInfoItem[ nI, 1 ]
         EndIf
         If !Empty( aProd[ nI, 19 ] )
            aProd[ nI, 04 ] := AllTrim( aProd[ nI, 04 ] ) + ' - Lote: ' + AllTrim( aProd[ nI, 19 ] )
         EndIf
      Next nI
      If !Empty( cPedido )
         cMensCli += PadR( ' Nosso Pedido: ' + SubStr( cPedido, 2 ), 78 )
      EndIf
      If Empty( aNfVincRur ) .and. AllTrim( SD2->D2_CF ) $ GetMV( 'ES_CFNFVIN' ) // parâmetro que contém os codigos dos CFOPs que devem enviar no XML a nota fiscal de produtor vinculada...
         SD1->( dbSetOrder( 1 ) ) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
         SD1->( dbSeek( SD2->D2_FILIAL + SD2->D2_NFORI + SD2->D2_SERIORI, .f. ) )
         SF1->( dbSetOrder( 1 ) ) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
         SF1->( dbSeek( SD2->D2_FILIAL + SD2->D2_NFORI + SD2->D2_SERIORI, .f. ) )
         SA2->( dbSetOrder( 1 ) )
         SA2->( dbSeek( xFilial( 'SA2' ) + SD1->D1_FORNECE + SD1->D1_LOJA, .F. ) )
         If !Empty( SD2->D2_NFORI )
            If !SF1->F1_TIPO $ 'DB'
               If !Empty( SA2->A2_INSCR )
                  aAdd( aNfVincRur, { SD1->D1_EMISSAO, SD1->D1_SERIE, SD1->D1_DOC, 'NFP', SA2->A2_CGC, SA2->A2_EST, VldIE( SA2->A2_INSCR ) } )
               EndIf
            Else
               If !Empty( SA1->A1_INSCR )
                  aAdd( aNfVincRur, { SD1->D1_EMISSAO, SD1->D1_SERIE, SD1->D1_DOC, 'NFP', SA1->A1_CGC, SA1->A1_EST, VldIE( SA1->A1_INSCR ) } )
               EndIf
            EndIf
         EndIf
      EndIf
   Else // Notas de Entrada
      If !SF1->F1_TIPO $ 'DB'
         SA2->( dbSetOrder( 1 ) )
         SA2->( dbSeek( xFilial( 'SA2' ) + SF1->F1_FORNECE + SF1->F1_LOJA, .F. ) )
      Else
         SA1->( dbSetOrder( 1 ) )
         SA1->( dbSeek( xFilial( 'SA1' ) + SF1->F1_FORNECE + SF1->F1_LOJA, .F. ) )
      EndIf
      SD1->( dbSetOrder( 1 ) ) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
      SD1->( dbSeek( SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA + aProd[ 01, 02 ] + aInfoItem[ 01, 04 ], .f. ) )
      Z61->( dbSetOrder( 1 ) ) // Z61_FILIAL+Z61_NUM
      Z61->( dbSeek( xFilial( 'Z61' ) + SD1->D1_NUMBOR, .f. ) )
      If Empty( aNfVincRur ) .and. AllTrim( SD1->D1_CF ) $ GetMV( 'ES_CFNFVIN' ) // parâmetro que contém os codigos dos CFOPs que devem enviar no XML a nota fiscal de produtor vinculada...
         If !Empty( SD1->D1_NFP ) .and. !Empty( SD1->D1_NUMBOR )
            If !SF1->F1_TIPO $ 'DB'
               If !Empty( SA2->A2_INSCR )
                  aAdd( aNfVincRur, { SD1->D1_EMISSAO, Z61->Z61_SERNFP, SD1->D1_NFP, 'NFP', SA2->A2_CGC, SA2->A2_EST, VldIE( SA2->A2_INSCR ) } )
               EndIf
            Else
               If !Empty( SA1->A1_INSCR )
                  aAdd( aNfVincRur, { SD1->D1_EMISSAO, Z61->Z61_SERNFP, SD1->D1_NFP, 'NFP', SA1->A1_CGC, SA1->A1_EST, VldIE( SA1->A1_INSCR ) } )
               EndIf
            EndIf
         ElseIf !Empty( SD1->D1_NFORI )
            If !SF1->F1_TIPO $ 'DB'
               If !Empty( SA2->A2_INSCR )
                  aAdd( aNfVincRur, { SD1->D1_EMISSAO, SD1->D1_SERIORI, SD1->D1_NFORI, 'NFP', SA2->A2_CGC, SA2->A2_EST, VldIE( SA2->A2_INSCR ) } )
               EndIf
            Else
               If !Empty( SA1->A1_INSCR )
                  aAdd( aNfVincRur, { SD1->D1_EMISSAO, SD1->D1_SERIORI, SD1->D1_NFORI, 'NFP', SA1->A1_CGC, SA1->A1_EST, VldIE( SA1->A1_INSCR ) } )
               EndIf
            EndIf
         EndIf
      EndIf
   EndIf
   RestArea( aArea )           
   //      1      2        3      4      5      6        7      8      9          10       11      12       13       14        15      16     17         18
Return( {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol, aNfVinc, aDI, aDetPag, aObsCont} )
Static Function VldIE(cInsc,lContr)
   Local cRet := ""
   Local nI := 1
   lContr  :=      .T.
   For nI:=1 To Len(cInsc)
      If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
         cRet+=Subs(cInsc,nI,1)
      Endif
   Next
   cRet := AllTrim(cRet)
   If "ISENT"$Upper(cRet)
      cRet := ""
   EndIf
   If lContr .And. Empty(cRet)
      cRet := "ISENTO"
   EndIf
   If !lContr
      cRet := ""
   EndIf
Return(cRet)
