#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'

User function avisaSol(pcFilial, pcNum, pcemail)  // aviso para solicitante sobre aprovacao
   local oProcess
   Local cEmail    := pcemail  // emails dos aprovadores
   Local cMailSolic:= ""       // emails do solicitantes e compradores
   Local cNum      := pcNum
   local filsa2    := xfilial("SA2")
   local filsc1    := xfilial("SC1")
   local filsb1    := xfilial("SB1")
   dbSelectArea('SC7')
   dbSetOrder(1)
   dbSeek(pcfilial+cNum)
   oProcess := TWFProcess():New( "WfPedApr", "Resposta da Aprovação")
   oProcess:NewTask( "Aprovacao de Pedido", "\WORKFLOW\Compras\WFSOLFeedback.HTM" )
   oHTML := oProcess:oHTML
   ///*** Preenche os dados do cabecalho ***/
   oHtml:ValByName( "FILIAL"        , SC7->C7_FILIAL )
   oHtml:ValByName( "NUMERO"        , SC7->C7_NUM )
   oHtml:ValByName( "SOLICITANTE"   , SC7->C7_SSOLICI )
   oHtml:ValByName( "COD_FORNECEDOR", SC7->C7_FORNECE )
   //
   dbSelectArea('SA2')
   dbSetOrder(1)
   dbSeek(filsa2+SC7->C7_FORNECE)
   oHtml:ValByName( "FORNECEDOR", SA2->A2_NOME )
   nTotal := 0
   //
   if empty(SC7->C7_NUMSC)
      cMailSolic := Lower(Alltrim(UsrRetMail(SC7->C7_USER)))
   else
      dbselectarea('SC1')
      DBSetorder(1)
      if dbSeek(filsc1 + SC7->C7_NUMSC)
         cMailSolic := Alltrim(UsrRetMail(SC1->C1_USER))+";"+Lower(Alltrim(UsrRetMail(SC7->C7_USER)))
      EndIf
   endif
   dbSelectArea('SC7')
   dbSetOrder(1)
   dbSeek(pcfilial+cNum)
   // Alimenta a grid de itens
   While !SC7->(Eof()) .and. SC7->C7_NUM == cNum
      nTotal := nTotal + SC7->C7_TOTAL
      AAdd((oHtml:ValByName("t1.cItem"  )),SC7->C7_ITEM  )
      AAdd((oHtml:ValByName("t1.STATUS" )),IIF(SC7->C7_CONAPRO=="L",'APROVADO','REPROVADO') )
      AAdd((oHtml:ValByName("t1.cCodPro"  )),SC7->C7_PRODUTO  )
      dbSelectArea('SB1')
      dbSetOrder(1)
      dbSeek(filsb1+SC7->C7_PRODUTO)
      dbSelectArea('SC7')
      AAdd((oHtml:ValByName("t1.cDescPro" )),SB1->B1_DESC  )
      AAdd((oHtml:ValByName("t1.nQuant"  )),TRANSFORM( SC7->C7_QUANT,'@E 999,999.99' )  )
      AAdd((oHtml:ValByName("t1.nVlUnit"  )),TRANSFORM( SC7->C7_PRECO,'@E 999,999.99' )  )
      AAdd((oHtml:ValByName("t1.nVlTot"  )),TRANSFORM( SC7->C7_TOTAL,'@E 999,999.99' )  )
      dbSkip()
   Enddo
   dbSelectArea('SC7')
   dbSetOrder(1)
   dbSeek(pcfilial+cNum)
   oHtml:ValByName( "nTotalSel" ,TRANSFORM(nTotal,'@E 999,999.99'))
   oHtml:ValByName( "nTotal" ,TRANSFORM(nTotal,'@E 999,999.99'))
   oProcess:cSubject  := "Resposta da aprovação do Pedido de Compra " + cNum+"."
   oProcess:cFromName  := "WF"
   cEmail:= cEmail+iif(alltrim(cMailSolic)<>'',alltrim(cMailSolic)+";",'')
   oProcess:cTo := cEmail
   oProcess:Start()
   oProcess:Finish()
return .t.
//**********************************************************
