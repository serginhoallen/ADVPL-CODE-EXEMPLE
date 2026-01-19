#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSaldoTit  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para calcular o saldo dos titulos		 			  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fSaldoTit(gwPrefixo,gwCliente,gwLoja,gwValor,gwNaturez,gwFormPgt,gwOPKey)
	local gwSaldo := 0
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	default gwOPKey := ''
	default gwNaturez := ""

	if !Empty(gwOPKey) 
		cQuery := "SELECT SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_TIPO, SE1.E1_PARCELA,SE1.E1_VALOR, SE1.R_E_C_N_O_"
		cQuery += "FROM " +RetSqlName("SE1")+ " SE1 "
		cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' "
		cQuery += "AND SE1.E1_XOPKEY = '"+alltrim(gwOPKey)+"'"


		u_GwLog("\openroad\fSaldoTit.log",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("TMP4") > 0
			TMP4->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "TMP4"

		DbSelectArea("SE1")

		DbSelectArea("TMP4")
		while !TMP4->(EoF())

			if alltrim(TMP4->E1_TIPO) == 'DP'
				gwSaldo += TMP4->E1_VALOR
			elseif alltrim(TMP4->E1_TIPO) == 'NCC'
				gwSaldo -= TMP4->E1_VALOR
			endif

			TMP4->(DbSkip())
		enddo
	else


		cQuery := "SELECT SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_TIPO, SE1.E1_PARCELA,SE1.E1_VALOR, SE1.R_E_C_N_O_"
		cQuery += "FROM " +RetSqlName("SE1")+ " SE1 "
		cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' "
		cQuery += "AND SE1.E1_XDTCON = '"+DtoS(gwDtCont)+"'"
		cQuery += "AND SE1.E1_PREFIXO = '"+gwPrefixo+"'" + cEoL
		cQuery += "AND SE1.E1_CLIENTE = '"+gwCliente+"' AND SE1.E1_LOJA = '"+gwLoja+"'" + cEoL
		cQuery += "AND SE1.E1_TIPO <> 'PR'" + cEoL
		cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'" + cEoL
		cQuery += "AND SE1.E1_XPGTOP = '"+gwFormPgt+"'"+ cEoL
		cQuery += iif(Empty(gwNaturez),"","AND SE1.E1_NATUREZ = '"+gwNaturez+"'" + cEoL)

		u_GwLog("\openroad\fSaldoTit.log",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("TMP4") > 0
			TMP4->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "TMP4"

		DbSelectArea("SE1")

		DbSelectArea("TMP4")
		while !TMP4->(EoF())

			if alltrim(TMP4->E1_TIPO) == 'DP'
				gwSaldo += TMP4->E1_VALOR
			elseif alltrim(TMP4->E1_TIPO) == 'NCC'
				gwSaldo -= TMP4->E1_VALOR
			endif

			TMP4->(DbSkip())
		enddo
	endif
return gwSaldo