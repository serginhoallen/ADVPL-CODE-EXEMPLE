#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSaldoPer  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para calcular o saldo das perdas		 			  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fSaldoPer(gwPrefixo,gwCliente,gwLoja,gwValor,gwNaturez,gwFormPgt,gwTpProv)

	local gwSaldo := 0
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	default gwNaturez := ""

	cQuery := "SELECT SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_TIPO, SE1.E1_PARCELA,SE1.E1_VALOR, SE1.R_E_C_N_O_"+ cEoL
	cQuery += "FROM " +RetSqlName("SE1")+ " SE1 "+ cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(gwDtCont)+"'"+ cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE1.E1_CLIENTE = '"+gwCliente+"' AND SE1.E1_LOJA = '"+gwLoja+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = 'PR'" + cEoL
	cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'" + cEoL
	cQuery += "AND SE1.E1_XPGTOP = '"+gwFormPgt+"'"+ cEoL
	cQuery += "AND SE1.E1_XTPPR = '"+gwTpProv+"'" + cEoL
	cQuery += "AND SE1.E1_SALDO = '0'"
	cQuery += iif(Empty(gwNaturez),"","AND SE1.E1_NATUREZ = '"+gwNaturez+"'" + cEoL)

	u_GwLog("\openroad\fSaldoPer.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP4") > 0
		TMP4->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP4"

	DbSelectArea("TMP4")
	while !TMP4->(EoF())
		gwSaldo += TMP4->E1_VALOR		TMP4->(DbSkip())
	enddo

return gwSaldo

