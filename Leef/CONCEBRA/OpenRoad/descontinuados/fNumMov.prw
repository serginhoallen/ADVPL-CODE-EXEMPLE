#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fNumMov  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para montar a numeracao do movimento bancario		  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fNumMov(gwPrefixo,gwBco,gwAge,gwCto)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local gwNum := ""
	local aArea := getArea()


	cQuery := "SELECT SE5.E5_PREFIXO,SE5.E5_XDTCON , MAX(SE5.E5_NUMERO) AS NUMERO"+ cEoL
	cQuery += "FROM " +RetSqlName("SE5")+" SE5" + cEoL
	cQuery += "WHERE SE5.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE5.E5_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE5.E5_XDTCON = '"+DtoS(gwDtCont)+"'" + cEoL
	cQuery += "AND SE5.E5_BANCO = '"+gwBco+"' AND SE5.E5_AGENCIA = '"+gwAge+"' AND SE5.E5_CONTA = '"+gwCto+"'"+ cEoL
	cQuery += "GROUP BY SE5.E5_PREFIXO,SE5.E5_XDTCON "  + cEoL
	
	u_GwLog("\openroad\fNumMov.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwNum := PADL(cValtoChar((val(TMP->NUMERO) + 1)),9,'0')
	else
		gwNum := PADL("1",9,'0')
	endif
return gwNum