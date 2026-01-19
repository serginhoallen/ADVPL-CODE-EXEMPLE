#include 'totvs.ch'
#Include 'topconn.ch'

/*/{Protheus.doc} FB110FAT
Rotina que faz a atualização dos valores de comissao no registros da SE3 gerados pelo PE M440COM, quando o Pedido de Vendo possuir adiantamentos.
Rotina chamada no PE M410STTS - Após a gravação do Pedido de Venda
@type function
@author bruno.silva
@since 22/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB110FAT()
/*
	
	Local cNumPed := SC5->C5_NUM
	Local cQry
	Local aAreaSE1 := SE1->(GetArea())
	Local aAreaSE3 := SE3->(GetArea())	
	Local nPerComis := 0
	
	
	// Busco Adiantamento vonculados ao Pedido de Venda
	cQry := " SELECT * "
	cQry += " FROM "+ RetSQLName("FIE") +" FIE "
	cQry += " WHERE FIE.D_E_L_E_T_ = '' "
	cQry += " AND FIE_FILIAL = '"+ xFilial("FIE") +"' "
	cQry += " AND FIE_PEDIDO = '"+ cNumPed +"' "
	cQry += " AND FIE_CART = 'R' "
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "_FIE", .F., .T.)
	
	dbSelectArea("SE1")
	SE1->(dbSetOrder(1)) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	dbSelectArea("SE3")
	SE3->(dbSetOrder(1)) // E3_FILIAL+E3_PREFIXO+E3_NUM+E3_PARCELA+E3_SEQ+E3_VEND  	
	
	dbSelectArea("_FIE")
	_FIE->(dbGoTop())
	While !_FIE->(EOF())
	 	If SE3->(dbSeek( xFilial("SE3") + _FIE->(FIE_PREFIX+FIE_NUM+FIE_PARCEL) ))
	 		While !SE3->(EOF()) .And. SE3->(E3_FILIAL + E3_NUM + E3_PREFIXO+ E3_PARCELA) == xFilial("SE3") + _FIE->(FIE_PREFIX + FIE_NUM + FIE_PARCEL)	 			
	 			If Empty(SE3->E3_DATA)
	 				nComissao := fRetComis(cNumPed,SE3->E3_VEND)
	 				RecLock("SE3",.F.)	 			
	 				SE3->E3_PORC  := nPerComis
					SE3->E3_COMIS := nPerComis * (SE3->E3_BASE/100)	 			
	 				MsUnlock()
	 			EndIf		 			
	 			SE3->(dbSkip())	 			
			EndDo
		EndIf
		_FIE->(dbSkip())
	EndDo
					
	_FIE->(dbCloseArea())			
		
	RestArea(aAreaSE1)
	RestArea(aAreaSE3)
*/
Return


/*/{Protheus.doc} fRetComis
Retorna o percentual de comissão do vendedor, buscando no Pedido de Venda passado por parametro.
@type function
@author Bruno Silva
@since 22/02/2017
@version 1.0
@param cNumPed, character, Numero do Pedido de Venda
@param cCodVend, character, Código do Vendedor
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fRetComis(cNumPed, cCodVend)
	Local aAreaSC6  := SC6->(GetArea())
	Local nPerComis := 0
	Local aComis := {}
		
	If SC5->C5_VEND1 == cCodVend
		cCpoSC6 := "SC6->C6_COMIS1"
	ElseIf SC5->C5_VEND2 == cCodVend
		cCpoSC6 := "SC6->C6_COMIS2"
	ElseIf SC5->C5_VEND3 == cCodVend
		cCpoSC6 := "SC6->C6_COMIS3"
	ElseIf SC5->C5_VEND4 == cCodVend
		cCpoSC6 := "SC6->C6_COMIS4"
	ElseIf SC5->C5_VEND5 == cCodVend
		cCpoSC6 := "SC6->C6_COMIS5"
	EndIf
	
	dbSelectArea("SC6")
	SC6->(dbSetOrder(1))
	 	
	If SC6->(dbSeek( xFilial( "SC6" ) + cNumPed))
		While !SC6->(EOF()) .And. SC6->(C6_FILIAL + C6_NUM) == xFilial("SC6") + cNumPed
			aAdd(aComis, &(cCpoSC6))
			SC6->(dbSkip())	
		EndDo
	EndIf	

	RestArea(aAreaSC6)	
Return nPerComis


