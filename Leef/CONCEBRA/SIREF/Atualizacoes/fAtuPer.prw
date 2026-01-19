
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAtuPer	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para realizar atualizacao do status do browser do 	  ¦¦¦
¦¦¦periodo (ZZJ)												  		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fAtuPer(cPeriodo)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
    local cStatus := '2'
    local aArea := getArea()

	DbSelectArea("ZZJ")
	ZZJ->(DbSetOrder(1))

	if ZZJ->(DbSeek(xFilial("ZZJ")+cPeriodo))


		cQuery := "SELECT ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA,ZZK.ZZK_VERSAO,ZZK.ZZK_DESC,ZZK.ZZK_SLDANT,ZZK.ZZK_DEBITO,ZZK.ZZK_CREDIT,ZZK.ZZK_NATOP, ZZK.ZZK_TIPO,ZZK.ZZK_STATUS,ZZK.R_E_C_N_O_ "+ cEoL
		cQuery += "FROM "+RetSqlName("ZZK")+" ZZK" + cEoL
		cQuery += "INNER JOIN ("+ cEoL
		cQuery += "     SELECT ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA, MAX(ZZK.ZZK_VERSAO) ZZK_VERSAO"+ cEoL
		cQuery += "     FROM "+RetSqlName("ZZK")+" ZZK" + cEoL
		cQuery += "     WHERE ZZK.D_E_L_E_T_ <> '*'"+ cEoL
		cQuery += "     AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+ cEoL
		cQuery += "     AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
		cQuery += "     GROUP BY ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA"+ cEoL
		cQuery += "     ) MAX ON ZZK.ZZK_FILIAL = MAX.ZZK_FILIAL AND ZZK.ZZK_PERIOD = MAX.ZZK_PERIOD AND ZZK.ZZK_CONTA = MAX.ZZK_CONTA AND ZZK.ZZK_VERSAO = MAX.ZZK_VERSAO"+ cEoL
		cQuery += "WHERE ZZK.D_E_L_E_T_ <> '*'"+ cEoL
		cQuery += "AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+ cEoL
		cQuery += "AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
		cQuery += "AND ZZK.ZZK_STATUS <> '0'"+ cEoL
		cQuery += "ORDER BY ZZK.ZZK_CONTA"+ cEoL

		MemoWrite("C:\temp\fEnvMes.txt",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XVER") > 0
			XVER->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XVER"

		XVER->(DbGoTop())


		if !XVER->(EoF())
			cStatus := '1'
		endif

		RecLock("ZZJ",.F.)
		ZZJ->ZZJ_STATUS := cStatus
		MsUnlock()
	else
        restArea(aArea)
		return
	endif
     restArea(aArea)
return
