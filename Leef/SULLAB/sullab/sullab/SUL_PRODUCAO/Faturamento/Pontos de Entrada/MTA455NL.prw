 #include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 09/03/01
 #include "TOPCONN.CH"

User Function MTA455NL()
Local aArea := GetArea()
Local _nPed := SC9->C9_PEDIDO                                   
Local nTotPed := 0
/////////////////////////////////////////
// MsgInfo("MTA455NL - APOS BT OK NOVA LIB Chamada por :" + FunName() + chr(13) + chr(10) + " USADO APOS ATUALIZAOÇÂO DAS TABELAS " + chr(13) + chr(10) + " Pedido:" + SC9->C9_PEDIDO + " C9_BLEST = " + SC9->C9_BLEST , "MTA455NL")
////////////////////////////
DbGoTop()
dbSetOrder(1)
dbSeek(xFilial("SC9")+_nPed)
While (SC9->(!Eof())) .and.  (SC9->C9_PEDIDO = _nPed)
      if (SC9->C9_NFISCAL = '         ') 
          nTotPed ++
      endif   
      SC9->(dBskip())
EndDo
if nTotPed =0 
   DbSelectArea("SC5")      
   DbSetOrder(1)            
   If DbSeek(xFilial("SC5")  + _nPed)
     RECLOCK("SC5",.F.)
     C5_OK := "  "
     MSUNLOCK()
   endif 
endif
DbGoTop()
dbSetOrder(1)
dbSeek(xFilial("SC9")+_nPed)
RestArea( aArea )
Return

