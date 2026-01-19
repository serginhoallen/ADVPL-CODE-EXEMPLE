/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVApSC  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para validar o campo da Aprovador da Solicitacao e    ¦¦¦ 
¦¦¦verifica se a solicitacao esta rejeitada nao liberando a alteracao     ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fVApSC()
	Local nPosCC   := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_XCCSC'})
	Local nPosItem := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_ITEM'})	
	Local nPosStatus := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_XSTAP'})	
	local lRet := .T.
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)

	if	!lRAprSC
		return lRet
	endif
	
	
	for xCount := 1 to Len(aCols)

		if Empty(aCols[xCount][nPosCC]) .and. !aCols[xCount][len(aCols[xCount])]
			Aviso( "Centro de Custo Aprovacao Vazio!", "O campo de centro de custo do item "+alltrim(aCols[xCount][nPosItem])+" para aprovacao esta vazio, por favor gatilhe centro de custo no primeiro item da solicictacao!", { "Ok" }, 2 )
			return .F.
		endif

		if aCols[xCount][nPosStatus] == '2'
			Aviso( "Solicitacao Rejeitada!", "Solicitacao rejeitada por favor crie uma nova solicitacao ou faca uma copia da atual!", { "Ok" }, 2 )
			return .F.			
		endif
	next xCount

return  lRet