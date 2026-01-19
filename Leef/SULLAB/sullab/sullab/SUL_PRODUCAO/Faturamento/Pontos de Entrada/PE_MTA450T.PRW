 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 
User Function MTA450T()
 Local _PrgChm := FunName() 
 //  Alert ('PE MTA450T - C5  Pedido:' + SC5->C5_NUM + 'C5_OK = ' + SC5->C5_OK + ' Chamado por ' + _PrgChm )   
//   Alert ('PE MTA450T - C5_OK = ' + SC5->C5_OK + ' C9_BLEST= ' +SC9->C9_BLEST + ' e C9_BLCRED= ' + SC9->C9_BLCRED  )
   if (!Empty(SC9->C9_BLCRED))    
     RECLOCK("SC5",.F.)
     C5_OK := "F "
     MSUNLOCK()
   endif
Return

