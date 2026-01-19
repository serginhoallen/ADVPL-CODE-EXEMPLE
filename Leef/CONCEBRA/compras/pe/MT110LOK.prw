/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110LOK  ¦ Autor ¦      ¦ Data ¦ 2019/03/22 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦responsável pela validação de cada linha da GetDados da 	  ¦¦¦
¦¦¦Solicitação de Compras	  											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MT110LOK
	local lRet := .T.
	lRet := fAprItem()

return lRet

static function fAprItem
	local lRet := .T.
	local nPosCC := aScan(aHeader,{|x| AllTrim(x[2])=="C1_CC" })
	local nPosApr := aScan(aHeader,{|x| AllTrim(x[2])=="C1_XAPSC" })
	local nPosItem := aScan(aHeader,{|x| AllTrim(x[2])=="C1_ITEM" })
	local nPosCCAp := aScan(aHeader,{|x| AllTrim(x[2])=="C1_XCCSC" })

	local gwApr := ""
	local gwItem := 99999
	local xCount := 1
	local aArea := GetArea()
	local gwAprov := ""
	
	//Para os itens deletados
	if aCols[n][len(aCols[xCount])]
		restArea(aArea)
		return .T.
	endif
	
	DbSelectArea("CTT")
	CTT->(DbSetOrder(1))//CTT_FILIAL, CTT_CUSTO, R_E_C_N_O_, D_E_L_E_T_

	for xCount := 1 to len(aCols)
		//Verifica se o item nao esta deletado
		if !aCols[xCount][len(aCols[xCount])]
			if val(aCols[xCount][nPosItem]) < gwItem
				gwItem := val(aCols[xCount][nPosItem])
				if CTT->(DbSeek(xFilial("CTT") + aCols[xCount][nPosCCAp]))
					gwApr := CTT_XAPSC
				endif
			endif
		endif
	next xCount

	gwCCApr := aCols[n][nPosCCAp]

	if CTT->(DbSeek(xFilial("CTT") + gwCCApr))
		gwAprov := CTT_XAPSC
	endif

	if gwAprov <> gwApr
		MsgInfo("Aprovador do centro de custo diferente do aprovador da primeira linha nao deletada: "+PADL(cValtoChar(gwItem),4,'0')+", nao e possivel incluir um item com centro de custo com aprovador diferente.","Aprovador SC errado (fAprItem)")
		restArea(aArea)
		return .F.
	endif

	restArea(aArea)
return lRet