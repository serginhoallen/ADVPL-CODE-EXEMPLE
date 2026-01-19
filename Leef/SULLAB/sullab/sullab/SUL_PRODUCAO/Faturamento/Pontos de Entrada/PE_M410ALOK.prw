User Function M410ALOK
 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"
 Public SlbProd9     	:= {}
 Public SlbProd6     	:= {}
 //   RecLock("SC9",.F.)
 //      SC9->C9_BLEST := "2"
 //   MsUnlock("SC9")
  _carea := Getarea()
 DbSelectArea("SC9")
 DbSetOrder(1)
 If DbSeek(xFilial("SC9") + SC5->C5_NUM)
     do while SC9->(!Eof()) .and. (SC9->C9_PEDIDO=SC5->C5_NUM)
        aadd(SlbProd9,{SC9->C9_PRODUTO,SC9->C9_ITEM,SC9->C9_QTDLIB,SC6->C6_QTDVEN,SC9->C9_BLCRED,SC9->C9_BLEST})
       // alert ('(M410ALOK) ' + SC9->C9_PEDIDO+ ' SC9 -> ' + SC9->C9_ITEM + ' SC9 Prod:' + SC9->C9_PRODUTO + ' C9_BLEST=' + SC9->C9_BLEST + ' C9_BLCRED=' + SC9->C9_BLCRED)   
		SC9->( dbSkip() )
     end do
 else    
    alert ('PEDIDO ' + SC5->C5_NUM + ' Nao Foi Liberado ainda')
 endif
 DbSelectArea("SC6")
 DbSetOrder(1)
 If DbSeek(xFilial("SC6") + SC5->C5_NUM)
     do while SC6->(!Eof()) .and. (SC6->C6_NUM=SC5->C5_NUM)
        aadd(SlbProd6,{SC6->C6_PRODUTO,SC6->C6_PRODUTO,SC6->C6_QTDVEN})        
		SC6->( dbSkip() )
     end do
 Endif
 Restarea(_carea)
 return(.T.)