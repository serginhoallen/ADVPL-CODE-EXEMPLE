#include 'protheus.ch'

/*/{Protheus.doc} acumPCBN
Programa responsavel por gravar os dados na tabela ZC7
Tabela ZC7 responsavel por armazenar os produtos que devem gerar o pedido de compras de beneficiamento

@type function
@author Jan Ravier

@param aBenefic, array contendo os produtos do beneficiamento
@param cFornG2, codigo do fornecedor
@param cLojaG2, loja do fornecedor
@param cOp, Numero da OP (para fins de exclusao caso seja necessrio)
@param cItem, Item da OP (para fins de exclusao caso seja necessrio)
@param cSeq, Sequencia da OP (para fins de exclusao caso seja necessrio)

/*/
user function acumPCBN(aBenefic, cFornG2, cLojaG2, cOp, xcItem, cSeq)

	local nBen   := 0
	local aPreco := 0
	local aArea  := getArea()
	local aRet   := {.T.,'',''}
    if len(alltrim(xcItem)) = 0
	   Alert("função acumPCBN recebeu a OP "+ cOp + ", mas está sem Item da OP" )
	endif 
	for nBen := 1 to len(aBenefic)

		aPreco := locPreco(cFornG2,cLojaG2,aBenefic[nBen][1])

		dbSelectarea('ZC7')
		recLock('ZC7',.T.)

		ZC7->ZC7_FILIAL := xFilial('ZC7')
		ZC7->ZC7_FORNEC := cFornG2
		ZC7->ZC7_LOJA   := cLojaG2
		ZC7->ZC7_PROD   := aBenefic[nBen][1]
		ZC7->ZC7_QUANT  := aBenefic[nBen][2]
		ZC7->ZC7_COND   := if(empty(posicione('SA2',1,xFilial('SA2') + cFornG2 + cLojaG2,'A2_COND')),'001', posicione('SA2',1,xFilial('SA2') + cFornG2 + cLojaG2,'A2_COND'))
		ZC7->ZC7_PRECO  := aPreco[1]
		ZC7->ZC7_TAB    := aPreco[2]
		ZC7->ZC7_OPER   := getMv('LT_OPERBN',,'60')
		ZC7->ZC7_OP     := cOp
		ZC7->ZC7_ITEM   := xcItem
		ZC7->ZC7_SEQUEN := cSeq	
		ZC7->ZC7_OPBN   := cOp+xcItem+cSeq

		msUnlock()

		aRet[1] := .T.
		aRet[2] := 'PC'
		if  aPreco[1] = 0.01

			aRet[3] := 'Pedido acumulado corretamente ' + aBenefic[nBen][1]
		else
			aRet[3] := 'Pedido acumulado sem tabela de preço! ' + aBenefic[nBen][1]
		endif

	next nBen

	restArea(aArea)

return aRet

/*/{Protheus.doc} locPreco
Funcao responsavel por buscar o preco do produto na tabela de precos
Tabela ZC7 responsavel por armazenar os produtos que devem gerar o pedido de compras de beneficiamento

@type function
@author Jan Ravier

@param cFornG2, codigo do fornecedor
@param cLojaG2, loja do fornecedor
@param cProd, codigo do produto

@return nRet, preco de compras baseado na tabela de precos padrao

/*/
static function locPreco(cForn,cLoja,cProd)

	local aRet   := {0,''}
	local aQuery := {}
	local cQuery := ''	
	
	beginSql alias 'TMPAIB'

		select  AIB_PRCCOM, AIB_CODTAB

		from %table:AIB% AIB (NOLOCK)

		where AIB_FILIAL = %xFilial:AIB%
		and AIB_CODFOR = %exp:cForn%
		and AIB_LOJFOR = %exp:cLoja%
		and AIB_CODPRO = %exp:cProd%
		and AIB.%notdel%
		AND AIB.AIB_CODTAB = (SELECT SA5.A5_CODTAB FROM %table:SA5% SA5 (NOLOCK) WHERE SA5.%notdel% AND SA5.A5_FORNECE = AIB.AIB_CODFOR AND SA5.A5_LOJA = AIB.AIB_LOJFOR AND SA5.A5_FILIAL = %xFilial:SA5% AND AIB.AIB_CODTAB = SA5.A5_CODTAB AND AIB.AIB_CODPRO = SA5.A5_PRODUTO)

	endSql

	aQuery := getLastQuery()
	cQuery := aQuery[2]

	dbSelectArea('TMPAIB')

	if !TMPAIB->(eof())

		if TMPAIB->AIB_PRCCOM = 0

			nPreco  := 0.01
			cTabela := ''

		else

			nPreco  := TMPAIB->AIB_PRCCOM
			cTabela := TMPAIB->AIB_CODTAB 

		endif

	else

		nPreco  := 0.01
		cTabela := ''

	endif

	dbSelectArea('TMPAIB')
	dbCloseArea()

	aRet[1] := nPreco
	aRet[2] := cTabela

return aRet
