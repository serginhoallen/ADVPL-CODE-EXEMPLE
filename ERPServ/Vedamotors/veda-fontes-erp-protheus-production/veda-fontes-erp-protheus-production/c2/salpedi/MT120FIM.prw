#Include "Protheus.ch"

User Function MT120FIM()

	Local lContinua := PARAMIXB[3] > 0 .And. PARAMIXB[1] == 3
	Local cNumPC := PARAMIXB[2]
	Local aArea := GetArea()
	Local aAreaSC7 := SC7->(GetArea())
	Local nOpcPC:=PARAMIXB[1]

	If lContinua

		DbSelectArea("SC7")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("SC7")+cNumPC)

		While SC7->(!EoF()) .And. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7")+cNumPC

			If !Empty(SC7->C7_NUMSC) .And. !Empty(SC7->C7_ITEMSC)

				U_C2COMA01(SC7->C7_PRODUTO,,.F.,SC7->C7_QUANT)

			EndIf

			SC7->(DbSkip())

		EndDo

	EndIf
	
	If(nOpcPC=9)//Se for cópia de pedido
		AlCpsCopia(cNumPC)
	EndIf

	RestArea(aAreaSC7)
	RestArea(aArea)

Return


/*/{Protheus.doc} nomeStaticFunction
	(long_description)
	@type  Static Function
	@author user
	@since 09/06/2022
	@version version
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function AlCpsCopia(cPedido)
	
	DbSelectArea("SC7")
	DbSetOrder(1)
	DbSeek(xFilial("SC7")+cPedido)

	While(AllTrim(SC7->C7_NUM)==AllTRim(cPedido))
		
		Reclock("SC7" , .F.)

			SC7->C7_ENVIO:=0
	
		SC7->(MSUnlock())
		
		SC7->(DBSkip())
	
	EndDo

	SC7->(DbCloseArea())

Return
