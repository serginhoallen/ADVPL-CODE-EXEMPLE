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

user function fNumAgl(cPrefixo,gwParcela,gwTipo)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local gwNum := ""
	local aArea := getArea()
	
	cQuery := "SELECT  MAX(SE1.E1_NUM) AS NUMERO" + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+cPrefixo+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = '"+gwTipo+"'" + cEoL
	cQuery += "AND SE1.E1_PARCELA = '"+gwParcela+"'" + cEoL
	MemoWrite("C:\temp\fNumAgl.TXT",cQuery)
	
	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwNum := PADL(cValtoChar((val(TMP->NUMERO) + 1)),9,'0')
	else
		gwNum := "000000001"
	endif
	
	restArea(aArea)
	
return gwNum


