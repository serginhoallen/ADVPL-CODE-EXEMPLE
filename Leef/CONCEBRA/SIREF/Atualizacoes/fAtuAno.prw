
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAtuAno	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para realizar atualizacao do status do browser do 	  ¦¦¦
¦¦¦balancete anual (ZZM)												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fAtuAno(cAno)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
    local cStatus := '2'
    local aArea := getArea()

	DbSelectArea("ZZM")
	ZZM->(DbSetOrder(1))

	if ZZM->(DbSeek(xFilial("ZZM")+cAno))


		cQuery := "SELECT ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA,ZZN.ZZN_VERSAO,ZZN.ZZN_DESC,ZZN.ZZN_SLDANT,ZZN.ZZN_DEBITO,ZZN.ZZN_CREDIT,ZZN.ZZN_NATOP, ZZN.ZZN_TIPO,ZZN.ZZN_STATUS,ZZN.R_E_C_N_O_ "+ cEoL
		cQuery += "FROM "+RetSqlName("ZZN")+" ZZN" + cEoL
		cQuery += "INNER JOIN ("+ cEoL
		cQuery += "     SELECT ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA, MAX(ZZN.ZZN_VERSAO) ZZN_VERSAO"+ cEoL
		cQuery += "     FROM "+RetSqlName("ZZN")+" ZZN" + cEoL
		cQuery += "     WHERE ZZN.D_E_L_E_T_ <> '*'"+ cEoL
		cQuery += "     AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+ cEoL
		cQuery += "     AND ZZN.ZZN_ANO = '"+cAno+"'"+ cEoL
		cQuery += "     GROUP BY ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA"+ cEoL
		cQuery += "     ) MAX ON ZZN.ZZN_FILIAL = MAX.ZZN_FILIAL AND ZZN.ZZN_ANO = MAX.ZZN_ANO AND ZZN.ZZN_CONTA = MAX.ZZN_CONTA AND ZZN.ZZN_VERSAO = MAX.ZZN_VERSAO"+ cEoL
		cQuery += "WHERE ZZN.D_E_L_E_T_ <> '*'"+ cEoL
		cQuery += "AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+ cEoL
		cQuery += "AND ZZN.ZZN_ANO = '"+cAno+"'"+ cEoL
		cQuery += "AND ZZN.ZZN_STATUS <> '0'"+ cEoL
		cQuery += "ORDER BY ZZN.ZZN_CONTA"+ cEoL

		MemoWrite("C:\temp\fAtuAno.txt",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XVER") > 0
			XVER->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XVER"

		XVER->(DbGoTop())


		if !XVER->(EoF())
			cStatus := '1'
		endif

		RecLock("ZZM",.F.)
		ZZM->ZZM_STATUS := cStatus
		MsUnlock()
	else
        restArea(aArea)
		return
	endif
     restArea(aArea)
return
