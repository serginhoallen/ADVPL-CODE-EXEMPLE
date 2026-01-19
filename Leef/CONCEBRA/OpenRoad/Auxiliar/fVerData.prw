#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVerData  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Verificar a data do JSON para nao permitir escrever 		  ¦¦¦
¦¦¦requisicoes anteriores a maior ja escrita       	              		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fVerData(gwDtCont,gwDtGeracao,gwHrGeracao)
	local lRet := .T.
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local gwDt := ""
	local gwHr := ""

	u_GwLog("\openroad\OP001.log","Inicia fVerData")

	/*Verifica data dos titulos*/
	cQuery := "SELECT MAX(SE1.E1_XDTGER + SE1.E1_XHRGER) AS DATAHORA" + cEoL
	cQuery += "FROM " +RetSqlName("SE1")+ " SE1 " + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' " + cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+ DtoS(gwDtCont) +"'" + cEoL
	cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'"+ cEoL

	u_GwLog("\openroad\fVerData.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwDt := SubStr(TMP->DATAHORA,1,8)
		gwHr := SubStr(TMP->DATAHORA,9,8)
		if DtoS(gwDtGeracao)+gwHrGeracao <= gwDt+gwHr
			u_GwLog("\openroad\DataInferior.log","Gravacao do lote de Data de Geracao:"+DtoC(gwDtGeracao) +" Hora: " +gwHrGeracao+" infeior a ultima data de geracao: "+DtoC(StoD(gwDt))+" hora "+gwHr+" para o centro de custo: "+ alltrim(gwCCusto)+" e data contabil: "+DtoC(gwDtCont)+".")
			cEvento := "001"
			cError := "Generation date lower than last recorded date"
			u_GwLog("\openroad\OP001.log","Finalizado com erro fVerData")
			return .F.
		endif
	else
		u_GwLog("\openroad\OP001.log","Finalizado com sucesso fVerData")
		return .T.
	endif
	/*
	//Verifica data dos Movimentos
	cQuery := "SELECT MAX(SE5.E5_XDTGER + SE5.E5_XHRGER) AS DATAHORA" + cEoL
	cQuery += "FROM " +RetSqlName("SE5")+ " SE5 " + cEoL
	cQuery += "WHERE SE5.D_E_L_E_T_ <> '*' " + cEoL
	cQuery += "AND SE5.E5_XDTCON = '"+ DtoS(gwDtCont) +"'" + cEoL
	cQuery += "AND SE5.E5_BANCO = '"+gwBcoOrig+"' AND SE5.E5_AGENCIA = '"+gwAgOrig+"' AND SE5.E5_CONTA = '"+gwCtOrig+"'"+ cEoL
	
	u_GwLog("\openroad\fVerData.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwDt := SubStr(TMP->DATAHORA,1,8)
		gwHr := SubStr(TMP->DATAHORA,9,8)
		if DtoS(gwDtGeracao)+gwHrGeracao <= gwDt+gwHr
			u_GwLog("\openroad\DataInferior.log","Gravacao do lote de Data de Geracao:"+DtoC(gwDtGeracao) +" Hora: " +gwHrGeracao+" infeior a ultima data de geracao: "+DtoC(StoD(gwDt))+" hora "+gwHr+" para o banco: "+ alltrim(gwBcoOrig)+" agencia: "+alltrim(gwAgOrig)+" e conta: "+alltrim(gwCtOrig)+".")
			cEvento := "001"
			cError := "Generation date lower than last recorded date"
			u_GwLog("\openroad\OP001.log","Finalizado com erro fVerData")
			return .F.
		endif
	else
		u_GwLog("\openroad\OP001.log","Finalizado com sucesso fVerData")
		return .T.
	endif
	*/


return lRet