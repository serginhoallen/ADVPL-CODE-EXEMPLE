#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSaldoMov  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para calcular o saldo dos movimentos bancarios		  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fSaldoMov(gwPrefixo,gwBco,gwAge,gwCto)
	local gwSaldo := 0
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	
	cQuery := "SELECT SE5.E5_PREFIXO, SE5.E5_VALOR, SE5.E5_RECPAG"
	cQuery += "FROM " +RetSqlName("SE5")+ " SE5 "
	cQuery += "WHERE SE5.D_E_L_E_T_ <> '*' "
	cQuery += "AND SE5.E5_XDTCON = '"+DtoS(gwDtCont)+"'"
	cQuery += "AND SE5.E5_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE5.E5_BANCO = '"+gwBco+"' AND SE5.E5_AGENCIA = '"+gwAge+"' AND SE5.E5_CONTA = '"+gwCto+"'"+ cEoL
	
		u_GwLog("\openroad\fSaldoMov.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP4") > 0
		TMP4->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP4"

	

	DbSelectArea("TMP4")
	while !TMP4->(EoF())

		if alltrim(TMP4->E5_RECPAG) == 'R'
			gwSaldo += TMP4->E5_VALOR
		elseif alltrim(TMP4->E5_RECPAG) == 'P'
			gwSaldo -= TMP4->E5_VALOR
		endif

		TMP4->(DbSkip())
	enddo
	
	
return gwSaldo