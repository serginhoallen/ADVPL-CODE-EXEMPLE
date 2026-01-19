#include 'totvs.ch'

// PE apos a gravacao do pedido de compra, executado na inlusao, alteracao e exclusao

/*/{Protheus.doc} MT120GOK
PE apos a gravacao do pedido de compra, executado na inlusao, alteracao e exclusao.
Utilizado para apagar as Solicitações de Compra que gerou o pedido, após a Analise da Cotação.
@type function
@author totvs
@since 29/04/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MT120GOK()

	Local aArea    := GetArea()
	Local cPedCom    :=  PARAMIXB[1] // Numero do Pedido
	Local lInclui    :=  PARAMIXB[2] // Inclusão
	Local lAltera    :=  PARAMIXB[3] // Alteração
	Local lExclusao  :=  PARAMIXB[4] // Exclusão
	Local cQry
	Local aItSCDel := {}
	
	dbSelectArea("SC7")
	SC7->(dbSetOrder(1))
	
	dbSelectArea("SC1")
	SC1->(dbSetOrder(1))
	
	// Atualiza campo C7_SURGENT
	If lInclui .Or. lAltera
		AtuUrgSC7(cPedCom)
	EndIf			
				
	// Verifico nos itens do pedido se foram selecionadas a partir de uma SC
	If lInclui .Or. lAltera
		
		If SC7->(dbSeek(xFilial("SC7") + cPedCom))
			While ! SC7->(EOF()) .And. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7") + cPedCom
				If ! Empty(SC7->(C7_NUMSC + C7_ITEMSC))					
					If SC1->(dbSeek(xFilial("SC1") + SC7->C7_NUMSC ))																	
						While ! SC1->(EOF()) .And. SC1->(C1_FILIAL + C1_NUM) == xFilial("SC1") + SC7->C7_NUMSC
							If Empty(SC1->(C1_PEDIDO + C1_ITEMPED))
								If fDelSC1(SC1->C1_NUM, SC1->C1_PRODUTO) .and. aScan(aItSCDel, SC1->(C1_NUM + C1_ITEM)) == 0
									//alert("APAGA: "+SC1->C1_NUM+' '+ SC1->C1_PRODUTO)
									aAdd(aItSCDel, SC1->(C1_NUM + C1_ITEM))
								EndIf	
							EndIf	
							SC1->(dbSkip())
						EndDo
					EndIf					
				EndIf
				SC7->(dbSkip())
			EndDo	
		EndIf
		
		If Len(aItSCDel) > 0
			//U_ShowArray(aItSCDel)
			U_AtuSC1(aItSCDel)
		EndIf		
	EndIf	
	
	RestArea(aArea)
	
Return

//-- Funcao que retorna se o item da Solictação de compra deve ou não ser excluido
Static Function fDelSC1(cNumSC1, cProd)
	Local lDel := .F.
	Local cQry
	Local aSC1
	Local cEnt := CHR(13) + CHR(10) 
	
	dbSelectArea("SB1")
	If SB1->(dbSeek(xFilial("SB1") + cProd))
	
		cQry := " SELECT C1_NUM, C1_ITEM " + cEnt
		cQry += " FROM "+ RetSQLName("SC1") +" SC1, "+ RetSQLName("SB1") +" SB1 " + cEnt
		cQry += " WHERE SC1.D_E_L_E_T_ = '' " + cEnt
		cQry += " AND SB1.D_E_L_E_T_ = '' " + cEnt
		cQry += " AND C1_PRODUTO = B1_COD "  + cEnt
		cQry += " AND C1_FILIAL = '"+ xFilial("SC1") +"' " + cEnt
		cQry += " AND C1_NUM = '"+ cNumSC1 +"' " + cEnt		
		cQry += " AND C1_PEDIDO = '"+ SC7->C7_NUM +"' " + cEnt
		cQry += " AND (C1_COTACAO = '' OR C1_COTACAO = 'XXXXXX') " + cEnt
		cQry += " AND B1_ZCODFAM = '"+ SB1->B1_ZCODFAM +"' " + cEnt
		cQry += " AND C1_PEDIDO + C1_ITEMPED <> '' " + cEnt + cEnt
		
		MemoWrite("C:\temp\MT120GOK.txt", cQry)
			
		aSC1 := {}
		aSC1 := U_QRY2Array(cQry)
		
		If Len(aSC1) > 0
			lDel := .T.
		EndIf		
	EndIf							
	
Return lDel


// -- Funcao que atualiza campo C7_SURGENT
Static Function AtuUrgSC7(cPedCom)

	Local aArea    := GetArea()

	dbSelectArea("SC7")
	SC7->(dbSetOrder(1))
	
	dbSelectArea("SC1")
	SC1->(dbSetOrder(1))
		
	If SC7->(dbSeek(xFilial("SC7") + cPedCom))
		While ! SC7->(EOF()) .And. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7") + cPedCom		
			If ! Empty(SC7->(C7_NUMSC + C7_ITEMSC))					
				If SC1->(dbSeek(xFilial("SC1") + SC7->(C7_NUMSC + C7_ITEMSC) ))
					If RecLock("SC7",.F.) .And. SC1->C1_SURGENT
						SC7->C7_SURGENT := SC1->C1_SURGENT
						MsUnlock()
					EndIf	
				EndIf
			EndIf		
			SC7->(dbSkip())
		EndDo
	EndIf	
						
	RestArea(aArea)
		
Return			