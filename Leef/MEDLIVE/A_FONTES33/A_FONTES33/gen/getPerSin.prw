#Include 'Protheus.ch'

/*/{Protheus.doc} getPerSin
Rotina generica que calcula o percentual do frete conforme o valor total do pedido 
@type function
@author alisson.totvs
@since 18/10/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function getPerSin(cPedido,lMemo)
	Local aTRB	:= GetArea()
	Local nPerc := 0
	Local nTot  := 0
	
	Default lMemo   := .F.
	Default cPedido := ""
	
	if empty(cPedido)
		if lMemo
			cPedido := M->C5_NUM
		else
			cPedido := SC5->C5_NUM
		endif
	endif
	
	if !lMemo
		// -- posiciona no primeiro item da tabela
		dbSelectArea("SC6")
		dbSetOrder(1)
		dbGotop()
		
		SC6->(msSeek( xFilial("SC6") + SC5->(C5_NUM) ))
		
		// -- totaliza valor final dos produtos
		While !SC6->(EOF()) .and. SC6->(C6_FILIAL + C6_NUM) == xFilial("SC5") + cPedido
			nTot += SC6->C6_VALOR
			SC6->(dbSkip())
		EndDo
		
		// -- calcula percentual final 
		nPerc := SC5->C5_MSFRETE * 100 / nTot
	else 
		
		for _nIndex := 1 to len(aCols)
			nTot += gdFieldGet("C6_VALOR",_nIndex)
		next _nIndex
		
		// -- calcula percentual final 
		nPerc := M->C5_MSFRETE * 100 / nTot
	endif
	
	RestArea(aTRB)
Return nPerc
