#Include 'Protheus.ch'


#Include 'Protheus.ch'
/*/{Protheus.doc} MTA450I
Ponto de entrada executado após a gravação de todas as liberações do pedido de vendas (Liberação Manual) tabela SC9.
@since 19/12/2016
@version 1.0
/*/

User Function MTA450I()
	Local aArea    := GetArea()
	
	fTracker()
	
	RestArea(aArea)
Return



Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()          	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Analise de Credito do Pedido", CUSERNAME, dDatabase, time() })
			SC6->(dbSkip())
		EndDo
		
		if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
			u_FB212FAT(aDados)
		endif
	endif

	//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
	if SuperGetMV("MV_SPARK",.F.)

		U_PE_mta440c9() // integração SPARK
	endif

return
