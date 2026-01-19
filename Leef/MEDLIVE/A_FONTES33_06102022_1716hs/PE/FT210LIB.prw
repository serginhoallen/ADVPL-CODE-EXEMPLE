#Include 'Protheus.ch'
//±±³Funcao    ³ FT210LIB  ³ Autor ³ Diógnes Barazzutti   ³ Data ³ Ago/2019 ³±±
//±±³Descricao ³ Este ponto de entrada é executado após a liberação do      ³±±
//±±³          ³ pedido de venda bloqueado por regra de negócio.            ³±±
//±±³          ³ Somente o pedido de venda esta posicionado no momento da   ³±±
//±±³          ³ execução do ponto de entrada e na mesma transação da       ³±±
//±±³          ³ operação do sistema                                        ³±±
//±±³Sintaxe   ³ U_FT210LIB()                                                ³±±
//±±³Parametros³ Apenas está posicionado na SC5                             ³±±
//±±³Retorno   ³ Nill                                                       ³±±
//±±³ Uso      ³ Específico para a MEDLIVE, motivo: devido ao stres de      ³±±
//±±³          ³ pedidos ao mesmo tempo. Necessita preparar o doc de saida  ³±±
//±±³          ³ logo apos a liberacao, pois os itens ficam liberados para  ³±±
//±±³          ³ a entrada de um novo pedido                                ³±±

/*/{Protheus.doc} FT210LIB
Este ponto de entrada é executado após a liberação do pedido de venda bloqueado por regra de negócio. 
Somente o pedido de venda esta posicionado no momento da execução do ponto de entrada e na mesma transação da operação do sistema.
@since 16/12/2016
@version 1.0
/*/
User Function FT210LIB() 
   Local aArea    	:= GetArea()
   fTracker()            
   RestArea(aArea)
   IF MsgNoYes ( "Prepara DOC ?", "FT210LIB")   // Leef - Machado - 08/09/19
      Ma410PvNfs()
   endif
	/*Chamado 1464*/
	//CONOUT('/*Chamado 1464*/')
	SC5->C5_DHLIBCO:=FWTimeStamp(1)
	/**************************************************/
   RestArea(aArea)
Return nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()          	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function fTracker() 
	Local aDados := {} 

	if GetMV("FB_ATTRACK") == "S"
		dbselectarea("SC6")
		SC6->(dbSetOrder(1))
		SC6->( MsSeek(xFilial("SC6") + SC5->C5_NUM ) )
		While !SC6->(EoF()) .AND. xFilial("SC6") +  SC5->C5_NUM  == SC6->(C6_FILIAL+C6_NUM)
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Liberacao de Regra", CUSERNAME, dDatabase, time() })
			SC6->(dbSkip())
		EndDo
		
		if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
			u_FB212FAT(aDados)
		endif
	endif

return
