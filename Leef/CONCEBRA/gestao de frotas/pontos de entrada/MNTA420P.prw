/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MNTA420P  ¦ Autor ¦ 			 ¦ Data ¦ 2019/07/30		  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Ordem de Serviço Corretiva								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao¦Chamado após a inclusão, alteração ou o cancelamento de uma¦¦¦
¦¦¦O.S. 																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MNTA420P
	local lRet := .T.
	local gwOpc := ParamIxb[1] //3 = Inclusão, 4 = Alteração ou 5 = Exclusão

	//Para Inclusao Alteracao
	If gwOpc == 3 .OR. gwOpc == 4

		fApvSC(gwOpc)

	endif

return lRet

static function fApvSC(gwOpc)
	local gwFilial := STJ->TJ_FILIAL
	local gwOrdem  := STJ->TJ_ORDEM
	local gwSolicit
	local gwItem
	local nOp
	local aArea := getArea()
	local aAreaSC1 := getArea("SC1")

	if gwOpc == 3
		nOp := 1
	else
		nOp := 0
	endif

	DbSelectArea("STL")
	STL->(DbSetOrder(1))//TL_FILIAL, TL_ORDEM, TL_PLANO, TL_TAREFA, TL_TIPOREG, TL_CODIGO, TL_SEQRELA, TL_SEQTARE, R_E_C_N_O_, D_E_L_E_T_
	STL->(DbGoTop())

	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_
	SC1->(DbGoTop())

	if STL->(DbSeek(gwFilial + gwOrdem))
		while !STL->(EoF()) .and. STL->(TL_FILIAL + TL_ORDEM) == (gwFilial + gwOrdem)
			gwSolicit := STL->TL_NUMSC
			gwItem :=  STL->TL_ITEMSC

			if SC1->(DbSeek(gwFilial+gwSolicit+gwItem))
				u_fAprSC(gwFilial,gwSolicit,nOp)
			endif
			STL->(DbSkip())
		enddo
	endif

	restArea(aAreaSC1)
	restArea(aArea)
return 