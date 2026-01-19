#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fNumPer  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para montar a numeracao das perdas	  	 			  ¦¦¦											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User function fNumPer(gwPrefixo,gwCliente,gwLoja,gwTipo,gwCCusto,gwDtCont)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local gwNum := ""
	local aArea := getArea()

	cQuery := "SELECT  SE1.E1_NUM,MAX(SE1.E1_PARCELA) AS PARCELA" + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'" + cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(gwDtCont)+"'" + cEoL
	cQuery += "AND SE1.E1_CLIENTE = '"+gwCliente+"' AND SE1.E1_LOJA = '"+gwLoja+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = '"+gwTipo+"'"
	cQuery += "GROUP BY SE1.E1_NUM" + cEoL

	u_GwLog("\openroad\fNumPer.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwNum := TMP->E1_NUM
		gwParc := PADL(cValtoChar(val(TMP->PARCELA )+ 1),3,'0')
	else
		gwNum := fProxNum(gwPrefixo,gwTipo)
		gwParc := '001'
	endif

return {gwNum,gwParc}

static function fProxNum(gwPrefixo,gwTipo)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local gwNum := ""
	local aArea := getArea()

	cQuery := "SELECT MAX(SE1.E1_NUM) AS NUMERO" + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = '"+gwTipo+"'"+ cEoL

	u_GwLog("\openroad\fProxNum.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP2") > 0
		TMP2->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP2"

	DbSelectArea("TMP2")
	if !TMP2->(EoF())
		gwNum := PADL(cValtoChar((val(TMP2->NUMERO) + 1)),9,'0')
	else
		gwNum := PADL("1",9,'0')
	endif

	restArea(aArea)
return gwNum