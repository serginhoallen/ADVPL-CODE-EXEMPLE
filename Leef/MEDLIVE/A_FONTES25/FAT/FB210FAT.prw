//{IX} ================================================================================
//{IX} 000006 = User Function FB210FAT( nLucro, nSocial, nSocial2, nJf )
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "TopConn.ch"
User Function FB210FAT( nLucro, nSocial, nSocial2, nJf )
   Default nLucro  := 0
   Default nSocial := 0
   Default nSocial2:= 0
   default nJf     := 0  // margem sem fator (B1_FATOR) // machado/leef renata/ml 09/09/19
   //
   dbselectarea("SC6")
   RecLock( "SC6", .F. )
   SC6->C6_MPLUCRO  := nLucro
   SC6->C6_MPERCS   := nSocial
   SC6->C6_MPERCS2  := nSocial2
   SC6->C6_MPERCS3  := nJf
   MsUnlock()
   //
   dbselectarea("SUB")
   dbSetOrder( 3 )
   If dbSeek( xFilial( "SUB" ) + SC6->C6_NUM + SC6->C6_ITEM )
      RecLock( "SUB", .F. )
      SUB->UB_MPLUCRO := nLucro
      SUB->UB_MPERCS  := nSocial
      SUB->UB_MPERCS2 := nSocial2
      MsUnlock()
   Endif
   //
   dbselectarea("CNE")
   dbOrderNickName( "TRSCNE001" )
   If dbSeek( xFilial( "CNE" ) + SC6->C6_NUM + SC6->C6_ITEMED )
      RecLock( "CNE", .F. )
      CNE->CNE_MPLUCR := nLucro
      CNE->CNE_MPERCS := nSocial
      CNE->CNE_MPERC2 := nSocial2
      MsUnlock()
      dbselectarea("CND")
      dbSetOrder( 4 )
      dbSeek( xFilial( "CND" ) + CNE->CNE_NUMMED )
      dbselectarea("CNB")
      dbSetOrder( 1 )
      dbSeek( xFilial( "CNB" ) + CND->CND_CONTRA + CND->CND_REVISA + CNE->CNE_NUMERO + CNE->CNE_ITEM  )
      RecLock( "CNB", .F. )
      CNB->CNB_MPLUCR := nLucro
      CNB->CNB_MPERCS := nSocial
      CNB->CNB_MPERC2 := nSocial2
      MsUnlock()
   Endif
   //
   dbselectarea("SCK")
   dbOrderNickName( "TRS001SCK" )
   If dbSeek( xFilial( "SCK" ) + SC6->C6_NUM + SC6->C6_ITEM )
      dbselectarea("SZ8")
      dbSetOrder( 1 )
      If dbSeek( xFilial( "SZ8" ) + SCK->CK_COTBION + SCK->CK_ITBION )
         RecLock( "SZ8", .F. )
         SZ8->Z8_MPLUCRO := nLucro
         SZ8->Z8_MPERCS  := nSocial
         SZ8->Z8_MPERCS2 := nSocial2
         MsUnlock()
      Endif
   Endif
Return
