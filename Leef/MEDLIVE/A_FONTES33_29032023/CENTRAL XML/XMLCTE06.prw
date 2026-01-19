
/*/{Protheus.doc} XMLCTE06
Ponto de Entrada Central XML - Adicionar campos no Pedido de compra
@type function
@version  
@author Marcelo Alberto Lauschner
@since 17/03/2021
@return return_type, return_description
/*/
User Function XMLCTE06()
//lRet := ExecBlock("XMLCTE06",.F.,.F.,{aCabec,aItens,oMulti:aCols})
	Local   lRet        := .F. // Atribui false para que seja gerado o pedido de compra pela Central XML mesmo
	Local   dDtPrv      :=  CONDORXML->XML_EMISSA   //C7_MDTFAT   previsão de faturamento
	Local   cNumNf      :=  cNumDoc                 //C7_MNF       nº da nota
	Local   nU

	// Percorre as linhas do Vetor de Itens do SC7 / Variável aItens está como Private disponível para uso
	For nU := 1 To Len(aItens)
		Aadd(aItens[nU],{"C7_MDTFAT"    ,dDtPrv							,Nil})
		Aadd(aItens[nU],{"C7_MNF"       ,cNumNf							,Nil})
	Next

	 

Return lRet // Retorno será .F. para que seja seguido o fluxo na Central - O PE aqui servirá só para adicionar campos nos itens da SC7
