#Include 'Protheus.ch'
/*/{Protheus.doc} MTA456L
Ponto de entrada executado após a gravação de todas as liberações do pedido de vendas 
(Liberação Manual) tabela SC9.
@since 19/12/2016
@version 1.0
/*/

User Function MTA456L()
   Local aArea    := GetArea()
   if ParamIXB [1] == 1.or. ParamIXB [1]== 3 .or. ParamIXB [1]== 4
      fTracker()
   endif
   RestArea(aArea)
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Chamada da funcao fTracker()
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static function fTracker()
	Local aDados := {}

	if GetMV("FB_ATTRACK") == "S"
	
		dbselectarea("SC5")
		SC5->(dbSetOrder(1))
		SC5->( MsSeek(xFilial("SC5") + SC9->C9_PEDIDO) )
			
		dbselectarea("SC6")
		SC6->(dbSetOrder(1))
		SC6->( MsSeek(xFilial("SC6") + SC9->C9_PEDIDO + SC9->C9_ITEM ) )
		While !SC6->(EoF()) .AND. xFilial("SC6") +  SC9->C9_PEDIDO+ SC9->C9_ITEM  == SC6->(C6_FILIAL+C6_NUM+C6_ITEM)
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Liberacao Credito/Estoque Automatica", CUSERNAME, dDatabase, time() })
			SC6->(dbSkip())
		EndDo
		
		if Len(aDados)> 0 .AND. ExistBlock("FB212FAT")
			u_FB212FAT(aDados)
		endif
	endif

return
