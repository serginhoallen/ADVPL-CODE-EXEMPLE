#include 'totvs.ch'

/*/{Protheus.doc} FB906FAT
Atualiza os valores dos campos Desconto, Valor Desconto e Preço Unitátio e Total.
No aCols do Pedido de Venda e Orçamento de Venda.
@type function
@author Bruno Silva
@since 23/11/2016
@version 1.0
@param cRotina, character, Nome da Rotina que fez a chamada. "MATA410" ou "MATA415". 
@param nPercDesc, numérico, Valor do Perc. de desconto
@param nVlrDesc, numérico, Valor do desconto
@param nValTab, numérico, Valor de tabela de produto.
@param nQuant, numérico, Quantidade da linha do pedido ou orçamento.
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB907FAT(cRotina,nPercDesc,nVlrDesc,nValTab,nQuant)
	
	Local nPrcVen
	Local nValor
	Local nValDesc	
	
	nPrcVen  := Round(nValTab - (nValTab * (nPercDesc/100)),2) 
	nValor   := Round(nPrcVen * nQuant , 2)
	nValDesc := Round(nValTab - nPrcVen,2)
	nValDesc := IIF(nValDesc < 0, 0, nValDesc) // Valor do desconto não pode ser negativo
	nPercDesc := IIF(nPercDesc < 0, 0, nPercDesc) // Perc de desconto não pode ser negativo
	
	If cRotina == "MATA410"
		GDFIELDPUT("C6_PRCVEN", nPrcVen , N )		
		GDFIELDPUT("C6_VALOR", nValor , N )
		If nVlrDesc == 0 
			GDFIELDPUT("C6_VALDESC", nValDesc  , N )
		EndIf	
		GDFIELDPUT("C6_DESCONT", nPercDesc  , N )	
	ElseIf cRotina == "MATA415"
		TMP1->CK_PRCVEN  := nPrcVen
		TMP1->CK_VALOR   := nValor
		If nVlrDesc == 0
			TMP1->CK_VALDESC := nValDesc
		EndIf
		TMP1->CK_DESCONT := nPercDesc	
	EndIf

Return Nil