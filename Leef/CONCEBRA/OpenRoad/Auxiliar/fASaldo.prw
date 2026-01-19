#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fASaldo  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/01/23	 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para montar um array com os saldos de uma data 	  ¦¦¦ 
¦¦¦contabil													 			  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fASaldo(gwPrefixo,gwCliente,gwLoja)
	local aSaldos := {}
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	
	local gwData := ""
	local nPosData := 0
	local gwValor := 0
	
	
	cQuery := "SELECT SUM(SE1.E1_VALOR) AS E1_VALOR,SE1.E1_XDTMOV,SE1.E1_TIPO" + cEoL
	cQuery += "FROM " +RetSqlName("SE1")+ " SE1 " + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(gwDtCont)+"'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE1.E1_CLIENTE = '"+gwCliente+"' AND SE1.E1_LOJA = '"+gwLoja+"'" + cEoL
	cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'" + cEoL
	cQuery += "GROUP BY SE1.E1_XDTMOV,SE1.E1_TIPO" + cEoL

	u_GwLog("\openroad\fSaldoTit.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP6") > 0
		TMP6->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP6"

	DbSelectArea("SE1")

	DbSelectArea("TMP6")
	while !TMP6->(EoF())
		gwData := StoD(TMP6->E1_XDTMOV)
		nPosData := aScan(aSaldos,{|x| x[2] == gwData })
		
		if alltrim(TMP6->E1_TIPO) == 'DP'
			gwValor := TMP6->E1_VALOR
		elseif alltrim(TMP6->E1_TIPO) == 'NCC'
			gwValor := (-1)*TMP6->E1_VALOR
		endif
		
		if nPosData > 0
			aSaldos[nPosData][1] += gwValor
		else
			aAdd(aSaldos,{gwValor,gwData})
		endif
		
		TMP6->(DbSkip())
	enddo

return aSaldos