#Include 'Protheus.ch'

// -- autor: Alisson R. Teles Data: 21 de abril de 2015
User Function MTA416PV()
	Local aTRB := GetArea()
	Private aHeader := _aHeader 
	Private aCols   := _aCols

	// -- ordena itens de cotacao
	SZ8->(dbSetOrder(1))
	SZ7->(dbSetOrder(3))
	SA1->(dbSetorder(1))
	SZ7->(msSeek(xFilial('SZ7') + SCJ->CJ_IDBION))
	SA1->(msSeek(xFilial('SA1') + SCJ->(CJ_CLIENTE + CJ_LOJA)))

	// -- campos de integracao bionexo
	M->C5_IDBION := SCJ->CJ_IDBION
	M->C5_TPFRETE:= SZ7->Z7_FRETE
	M->C5_CLIENTE:= SA1->A1_COD
	M->C5_LOJA   := SA1->A1_LOJA
	M->C5_MNOME  := SA1->A1_NOME
	
	
	//M->C5_TPFRETE:= SZ7->Z7_FRETE
	
	if !EMPTY(M->C5_IDBION)
		SA3->(msSeek(xFilial('SA3') + SCJ->CJ_VEND1))
		M->C5_NATUREZ := '11101'
		M->C5_MNVEND  := SA3->A3_NOME
	endif
	

	// -- VALIDA MARGEM PARA PEDIDO DE VENDA
	IF SZ8->(msSeek(xFilial('SZ8') + SCK->(CK_COTBION + CK_ITBION)))
	
		// -- faz validacao de margem de lucro - trs
		nTamMax := len (aCols)
		nTot    := SZ8->Z8_MPLUCRO
		// -- atualiza com margem calculada de cotacao em pedido
		gdFieldPut('C6_MPLUCRO',nTot,nTamMax)
		
		GDFIELDPUT( "C6_MPERCS", SZ8->Z8_MPERCS, nTamMax )//everson, 28/08/2015	
	
	endif	
	
	RestArea(aTRB)
Return

