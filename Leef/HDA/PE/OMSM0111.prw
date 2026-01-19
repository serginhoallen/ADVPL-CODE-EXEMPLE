#include 'totvs.ch'

/*/{Protheus.doc} OMSM0111
Possibilidade de converter o código do tipo de frete da nota fiscal de saída na integração com o SIGAGFE.
@type function
@author Bruno Silva
@since 05/12/2016
@version 1.0
@param PARAMIXB[1], Caracter, Tipo de frete da Nota Fiscal de Saída 
@param PARAMIXB[2], Caracter, Momento em que o ponto é executado, sendo: "1" - Frete do cabeçalho do documento de carga (GW1_TPFRET) ou "2" - Trecho do Redespacho (GWU_PAGAR)
@param PARAMIXB[3], Caracter, Número da sequência do trecho 
@param PARAMIXB[4], Caracter, Código do tipo de frete do documento de carga, enviado do ERP.
@return cRet, Caracter, Tipo de frete do Documento de Carga com código convertido para o SIGAGFE.
@example
(examples)
@see (links_or_references)
/*/
User Function OMSM0111()		
	Local cFrete  := PARAMIXB[1] // Caracter --> Tipo de frete da Nota Fiscal de Saída 
	Local cTipo   := PARAMIXB[2] // Caracter --> Momento em que o ponto é executado, sendo: "1" - Frete do cabeçalho do documento de carga (GW1_TPFRET) ou "2" - Trecho do Redespacho (GWU_PAGAR) 
	Local nSeq    := PARAMIXB[3] // Numérico --> Número da sequência do trecho 
	Local cTransp := PARAMIXB[4] // Caracter --> Código do Transportador Principal ou do Redespacho
	Local cRedFrete := ""
	Local cRet := ""
	Local cPedVen := ""	
	Local aAreaSD2 := SD2->(GetArea())
	Local aAreaSC5 := SC5->(GetArea())
	
	dbSelectArea("SD2")
	SD2->(dbSetOrder(3))
	
	dbSelectArea("SC5")
	SC5->(dbSetOrder(1))
	
	//U_ShowArray(PARAMIXB)
	
	// Busca o pedido de venda correspondente	
	If SD2->(dbSeek(xFilial("SD2") + SF2->(F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA) ))
		While ! SD2->(EOF()) .And. ;
				SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE + D2_LOJA) == xFilial("SD2") + SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) .And.;
				Empty(cPedVen)  			
			cPedVen := SD2->D2_PEDIDO			
			SD2->(dbSkip())
		EndDo
	EndIf	
	
	If SC5->(dbSeek(xFilial("SC5") + cPedVen ))			
		If ! Empty(SC5->C5_TPFRRED)	
			cRedFrete := SC5->C5_TPFRRED
		EndIf
	EndIf				 	
	
	// Atualiza Campo GW1_TPFRET
	If cTipo == "1" 	
		cRet := cFrete
	 				
	// Atualiza campo GWU_PAGAR		
	ElseIf cTipo == "2"
		If nSeq == 1 .And. cFrete == "C"
			cRet := "C"						
		ElseIf nSeq == 1 .And. cFrete == "F"
			cRet := "F"
		ElseIf nSeq == 2 .And. cRedFrete == "C"
			cRet := "C"
		ElseIf nSeq == 2 .And. cRedFrete == "F"
			cRet := "F"	
		EndIf				
	EndIf				
	
	RestArea(aAreaSD2)
	RestArea(aAreaSC5)
	
Return cRet