//{IX} ================================================================================
//{IX} 000010 = User Function CN121PED()
//{IX} 000098 = Static Function C5AddField( aCab , aItem )
//{IX} ================================================================================
#Include 'Protheus.ch'
#Include 'Totvs.ch'
#Include 'Topconn.ch'
#INCLUDE 'FWBROWSE.CH'
//******************************************************.
User Function CN121PED()
   // Tratamento especifico antes da geração do Pedido de Compra ou de Venda
   Local aArea  := GetArea()
   Local aCNDArea := CND->( GetArea() )
   Local aCNEArea := CNE->( GetArea() )
   Local aCab  := Paramixb[1]
   Local aItem  := Paramixb[2]
   Local lSC5  := .F.
   Local aAux := {}
   Local nPosPreco := 0
   Local nPosMargm := 0
   Local nPosDesc := 0
   Local nPreco := 0
   Local cProduto := ""
   Local nPosCod := 0
   Local nPosTES := 0
   Local nPosQtd := 0
   Local cOper := ""
   Local nValor := 0
   Local nValorDesc := 0
   Local nQuant := 0
   //------------------------------
   Local __cCliente:=cnd->CND_CLIENT
   Local __cLoja   :=cnd->CND_LOJACL
   //------------------------------
   // TRECHO ORIGINARIO DO CN120ITM
   dbSelectArea( "CNB" )
   CNB->( dbSetOrder( 1 ) )
   dbSelectArea( "CNQ" )
   CNQ->( dbSetOrder( 1 ) )
   cQuery := "SELECT * FROM CNE010 CNE WHERE CNE.D_E_L_E_T_ = '' AND CNE.CNE_FILIAL = '" + xFilial( "CNE" ) + "' AND CNE.CNE_NUMMED = '" + CNE->CNE_NUMMED + "' AND CNE.CNE_QUANT > 0"
   aAux := U_QRY2ARRAY( cQuery )
   If CNQ->( MsSeek( xFilial( "CNQ" ) + CNE->CNE_NUMMED ) )
      nValor := 0
      While !CNQ->( EOF() ) .AND. CNQ->( CNQ_FILIAL + CNQ_NUMMED ) ==  xFilial( "CNQ" ) + CNE->CNE_NUMMED
         nValor += CNQ->CNQ_MVALOR
         CNQ->( dbSkip() )
      End
   Endif
   If nValor > 0
      nValorDesc := nValor / Len( aAux )
   Endif
   IF len(aItem) >0
      nPosCod   := aScan(aItem[len(aItem)],{|x| x[1] == "C6_PRODUTO"})
      nPosPreco := aScan(aItem[len(aItem)],{|x| x[1] == "C6_PRCVEN"})
      nPosDesc := aScan( aItem[Len( aItem )], {|x| x[1] == "C6_DESCRI" } )
      nPosTES := aScan( aItem[Len( aItem )], {|x| x[1] == "C6_TES" } )
      nPosQTD := aScan( aItem[Len( aItem )], {|x| x[1] == "C6_QTDVEN" } )
      nPosValor := aScan( aItem[Len( aItem )], {|x| x[1] == "C6_VALOR" } )
      if CNE->CNE_PRODUT == aItem[len(aItem),nPosCod,2]
         //aAdd(aItem[len(aItem)],{"C6_SERVIC",CNE->CNE_SERVIC,Nil})
         aAdd(aItem[len(aItem)],{"C6_ENDPAD",CNE->CNE_ENDPAD,Nil})
         AADD( aItem[Len( aItem )], { "C6_MPLUCRO", 0, Nil } )
         if !empty(CNE->CNE_MPRODS)
            aItem[len(aItem),nPosCod,2] := CNE->CNE_MPRODS
            aItem[len(aItem),nPosDesc,2] := FBUSCACPO( "SB1", 1, XFILIAL( "SB1" ) + CNE->CNE_MPRODS, "B1_DESC")
         endif
         nPosMargm := aScan( aItem[Len( aItem )], {|x| x[1] == "C6_MPLUCRO" } )
         nPreco := aItem[Len( aItem ), nPosPreco, 2]
         cProduto := aItem[Len( aItem ), nPosCod, 2]
         nQuant := aItem[Len( aItem ), nPosQTD, 2]
         cOper := "01"
         If CNB->( MsSeek( xFilial( "CNB" ) + CNE->CNE_CONTRA ) )
            While !CNB->( EOF() ) .AND. CNB->( CNB_FILIAL + CNB_CONTRA ) == xFilial( "CNB" ) + CNE->CNE_CONTRA
               If cProduto == CNB->CNB_PRODUT
                  cOper := CNB->CNB_OPER
                  Exit
               Endif
               CNB->( dbSkip() )
            End
         Endif
         aItem[Len( aItem ), nPosTES, 2] := MaTesInt( 2, cOper, __cCliente, __cLoja, "C", cProduto )
         aItem[Len( aItem ), nPosMargm, 2] := U_FB904TMK( "CN120PED", "1", 1, cProduto, nPreco, nQuant, NIL, MsDate(), __cCliente, __cCliente )
      endIf
      aItem[len(aItem)] := FWVetByDic( aItem[len(aItem)], "SC6" )
   ENDIF
   //------------------------------
   // TRECHO ORIGINARIO DO CN120PED
   lSC5 := ( aScan( aCab , { |aElem| ( "C5_" $ aElem[1] ) } ) > 0 )
   IF ( lSC5 )
      C5AddField( @aCab , @aItem )
   EndIF
   //------------------------------
   RestArea( aCNEArea )
   RestArea( aCNDArea )
   RestArea( aArea )
Return {aCab,aItem}
//******************************************************
Static Function C5AddField( aCab , aItem )
   Local aSC5Area := SC5->( GetArea() )
   Local aSC6Area := SC6->( GetArea() )
   Local aArea  := GetArea()
//   aAdd( aCab ,{"C5_MAVISO" , u_LimpaCE(CND->CND_MAVISO)  , Nil  })
   aAdd( aCab ,{"C5_MAVISO" , u_LimpaCE(CND->CND_MAVISO)  , Nil  })
   aAdd( aCab ,{"C5_MAVISOF" , u_LimpaCE(CND->CND_MAVISF)  , Nil  })
   aAdd( aCab ,{"C5_EMPENH" , CND->CND_EMPENH  , NIL  })
   aAdd( aCab ,{"C5_MENNOTA" , u_LimpaCE(CND->CND_MENOTA)  , NIL  })
   aAdd( aCab ,{"C5_MENNOT1" , u_LimpaCE(CND->CND_MENOT1)  , NIL  })
   aAdd( aCab ,{"C5_TRANSP" , CND->CND_MTRANS  , '.T.'  })
   dbSelectArea("CN9")
   CN9->(dbSetOrder(1)) // CN9_FILIAL+CN9_NUMERO+CN9_REVISA
   If CN9->(MsSeek( xFilial("CN9") + CNA->CNA_CONTRA ))
      aAdd( aCab , {"C5_NATUREZ" , CN9->CN9_NATUREZ  , NIL } )
      aAdd( aCab , {"C5_BANCO" , CN9->CN9_NBANCO  , NIL } )
      aAdd( aCab , {"C5_TPFRETE" , CN9->CN9_TPFRET  , NIL } )
   Endif
   RestArea( aSC6Area )
   RestArea( aSC5Area )
   RestArea(aArea)
Return( NIL )
//******************************************************
