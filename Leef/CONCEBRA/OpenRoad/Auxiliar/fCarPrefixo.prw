#INCLUDE 'TOTVS.CH'

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCarPrefixo  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/05/02  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para carregar o prefixo de acordo com a forma de     ¦¦¦
¦¦¦pagamento no cadastro ZZC   											  ¦¦¦	  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ Somente um dos parametros deve estar preenchido 			  ¦¦¦
¦¦¦	gwFormPgm(CODIGO) ou gwSFormPgt(SIGLA) NAO AMBOS 					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

//Somente um dos parametros deve estar preenchido gwFormPgm(CODIGO) ou gwSFormPgt(SIGLA) NAO AMBOS 
user function fCarPrefixo(gwFormPgm,gwSFormPgt)
	local aArea := getArea()
	local gwPrefixo := ""
	local gwNature := ""
	local gwAtivo := ""
	local gwTpVen := ""
	default gwFormPgm := ""
	default gwSFormPgt := ""

	DbSelectArea("ZZC")                                                                        

	if !Empty(gwFormPgm)

		if ZZC->(DbOrderNickname("IDFORMA"))
			if ZZC->(DbSeek(gwFormPgm,.F.))

				gwFormPgt := ZZC->ZZC_COD
				gwPrefixo := ZZC->ZZC_PREFIX
				gwNature := ZZC->ZZC_NATURE
				gwAtivo := ZZC->ZZC_ATIVO
				gwCliente := ZZC->ZZC_CLIENT
				gwLoja := ZZC->ZZC_LOJA
				gwTpVen := ZZC->ZZC_TPVEN

			else	//Erro centro de custo nao encontrado
				cEvento := '993'
				cError := "Forma de pagamento: " + alltrim(gwFormPgm)+" nao cadatrada como forma de pagamento"
				cAssunto := "Erro forma nao cadastrada (CODIGO)"

				U_fEmail(cAssunto,cError,,cEvento)
				restArea(aArea)
				return {}
			endif
		else //Erro nickname do indice nao encontrado
			cEvento := '994'
			cError := "Indice IDFORMA nao existe na SIX"
			cAssunto := "Erro no indice da tabela ZZC"
			U_fEmail(cAssunto,cError,,cEvento)
			restArea(aArea)
			return {}
		endif

	elseif !Empty(gwSFormPgt)
		if ZZC->(DbOrderNickname("SIGLA"))
			if ZZC->(DbSeek(gwSFormPgt,.F.))


				gwFormPgt := ZZC->ZZC_COD
				gwPrefixo := ZZC->ZZC_PREFIX
				gwNature := ZZC->ZZC_NATURE
				gwAtivo := ZZC->ZZC_ATIVO
				gwCliente := ZZC->ZZC_CLIENT
				gwLoja := ZZC->ZZC_LOJA
				gwTpVen := ZZC->ZZC_TPVEN

			else	//Erro centro de custo nao encontrado
				cEvento := '993'
				cError := "Sigla: " +alltrim(gwSFormPgt)+" nao cadatrada como forma de pagamento"
				cAssunto := "Erro forma nao cadastrada (SIGLA)"
				u_GwLog("\openroad\warning.log",cError)
				//U_fEmail(cAssunto,cError,,cEvento)
				restArea(aArea)
				return {}
			endif
		else //Erro nickname do indice nao encontrado
			cEvento := '994'
			cError := "Indice SIGLA nao existe na SIX"
			cAssunto := "Erro no indice da tabela ZZC"
			U_fEmail(cAssunto,cError,,cEvento)
			restArea(aArea)
			return {}
		endif
	else
		cEvento := '993'
		cError := "Forma de pagamento nao informada!"
		cAssunto := "Erro forma nao informada!"
		U_fEmail(cAssunto,cError,,cEvento)
		restArea(aArea)
	endif
	restArea(aArea)
return {gwPrefixo,gwNature,/*gwAceito,*/gwCliente,gwLoja,gwFormPgt,gwAtivo,gwTpVen}

