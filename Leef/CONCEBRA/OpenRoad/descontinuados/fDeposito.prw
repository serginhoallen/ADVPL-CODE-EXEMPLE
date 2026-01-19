#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fDeposito  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para escrever os movimentos bancarios referente aos  ¦¦¦
¦¦¦depositos do Open Road   	              		  			          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fDeposito(oJson)
	local lRet := .T.
	local oDeposito := Nil
	local gwDoc := ""
	local lAjuste := .F.
	local gwHist := ""
	/*Escrita do Log Principal*/
	u_GwLog("\openroad\OP001.log","Inicio do fDeposito")

	oDeposito := oJson:DEPOSITO[1]

	if val(StrTran(oDeposito:CEDULA,',','.')) <> 0

		gwPrefixo := 'DCE' //Deposito de Cedulas 
		gwValor := val(StrTran(oDeposito:CEDULA,',','.'))

		gwHist  := 'DEPOSITO CEDULA '+DtoC(gwDtCont)
		gwNatuOri := '101101' //Arrecadacao Dinheiro


		//Pegar o banco de acordo com a praca para fazer a saida da conta da praca
		DbSelectArea("SA6")
		SA6->(DbSetOrder(1))//A6_FILIAL, A6_COD, A6_AGENCIA, A6_NUMCON, R_E_C_N_O_, D_E_L_E_T_

		if SA6->(DbSeek('  '+PADR(gwCodPrc,TamSX3("A6_COD")[1], ' ')+PADR(gwCodPrc,TamSX3("A6_AGENCIA")[1], ' ')+PADR(gwCodPrc,TamSX3("A6_NUMCON")[1], ' ')))
			gwBcoOrig := SA6->A6_COD
			gwAgOrig  := SA6->A6_AGENCIA
			gwCtOrig  := SA6->A6_NUMCON

		else
			cEvento := '993'
			cError := "Conta da Praca:" + alltrim(gwCodPrc)+" nao encontrada"
			cAssunto := "Erro no conta de origem nao encontrada"
			U_fEmail(cAssunto,cError,,cEvento)
			SetRestFault(200, cError,.T.) 
			u_GwLog("\openroad\OP001.log",cEvento + cError)
			u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
			return .F.
		endif

		gwSaldo := u_fSaldoMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig)

		if gwSaldo <> 0
			lAjuste := .T.
		endif

		//Necessario multiplicar por menos 1 pois essa operacao funciona de forma inversa as demais
		gwTotal := gwValor - (gwSaldo)*(-1)

		if gwTotal < 0
			lEstorno := .T.
			gwValor := gwTotal * (-1)
			gwHist  := 'AJUSTE DEP CEDULA ' +DtoC(gwDtCont)
		else
			lEstorno := .F.
			gwValor := gwTotal
			if lAjuste
				gwHist  := 'AJUSTE DEP CEDULA ' +DtoC(gwDtCont)
			endif
		endif

		if gwTotal == 0 /*Caso total esteja zerado nao e necessario grava outro titulo*/
			u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Prefixo: "+alltrim(gwPrefixo)+" deposito da praca: "+gwCodPrc+" nao teve modificacao")
		else

			if lEstorno
				gwDoc := U_fNumMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig)
				lRet := u_fEscMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig,gwNatuOri,gwHist,gwValor,gwDoc,4)
			else
				gwDoc := U_fNumMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig)
				lRet := u_fEscMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig,gwNatuOri,gwHist,gwValor,gwDoc,3)
			endif

			if !lRet
				u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
				return .F.
			endif

			aRet := fBcoDest("CED") 

			if Empty(aRet)
				return .F.
			endif

			gwBcoDes  := aRet[1]
			gwAgDes   := aRet[2]
			gwCtDes   := aRet[3]
			gwNatDes  := '101101' //Arrecadacao dinheiro

			if lEstorno
				lRet := u_fEscMov(gwPrefixo,gwBcoDes,gwAgDes,gwCtDes,gwNatDes,gwHist,gwValor,gwDoc,3)
			else
				lRet := u_fEscMov(gwPrefixo,gwBcoDes,gwAgDes,gwCtDes,gwNatDes,gwHist,gwValor,gwDoc,4)
			endif

			if !lRet
				u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
				return .F.
			endif
		endif
	endif

	if val(StrTran(oDeposito:MOEDA,',','.')) <> 0
		gwPrefixo := 'DMO' //Deposito de Cedulas 
		gwValor := val(StrTran(oDeposito:MOEDA,',','.'))
		gwHist  := 'DEPOSITO MOEDA '+DtoC(gwDtCont)
		gwNatuOri := '101111' //Arrecadacao moeda



		gwSaldo := u_fSaldoMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig)

		if gwSaldo <> 0
			lAjuste := .T.
		endif

		gwTotal := gwValor - (gwSaldo)*(-1)

		if gwTotal < 0
			lEstorno := .T.
			gwValor := gwTotal * (-1)
			gwHist  := 'AJUSTE DEP MOEDA ' +DtoC(gwDtCont)
		else
			lEstorno := .F.
			gwValor := gwTotal
			if lAjuste
				gwHist  := 'AJUSTE DEP MOEDA ' +DtoC(gwDtCont)
			endif
		endif

		if gwTotal == 0 /*Caso total esteja zerado nao e necessario grava outro titulo*/
			u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Prefixo: "+alltrim(gwPrefixo)+" deposito da praca: "+gwCodPrc+" nao teve modificacao")
		else


			if lEstorno
				gwDoc := U_fNumMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig)
				lRet := u_fEscMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig,gwNatuOri,gwHist,gwValor,gwDoc,4)
			else
				gwDoc := U_fNumMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig)
				lRet := u_fEscMov(gwPrefixo,gwBcoOrig,gwAgOrig,gwCtOrig,gwNatuOri,gwHist,gwValor,gwDoc,3)
			endif

			if !lRet
				u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
				return .F.
			endif

			aRet := fBcoDest("MOEDA") 

			if Empty(aRet)
				u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
				return .F.
			endif

			gwBcoDes  := aRet[1]
			gwAgDes   := aRet[2]
			gwCtDes   := aRet[3]
			gwNatDes  := '101111' //Arrecadacao moeda
			if lEstorno
				lRet := u_fEscMov(gwPrefixo,gwBcoDes,gwAgDes,gwCtDes,gwNatDes,gwHist,gwValor,gwDoc,3)
			else
				lRet := u_fEscMov(gwPrefixo,gwBcoDes,gwAgDes,gwCtDes,gwNatDes,gwHist,gwValor,gwDoc,4)
			endif
			if !lRet
				u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
				return .F.
			endif
		endif
	endif
	
	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fDeposito com sucesso!")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fDeposito com erro")
	endif
	
return lRet


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fBcoDest  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para retornar o banco de destino da movimentacao     ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fBcoDest(gwTipo)
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	local gwBcoDes  := ""
	local gwAgDes   := ""
	local gwCtDes   := ""

	cQuery := "SELECT A6_COD,A6_AGENCIA,A6_NUMCON" + cEoL
	cQuery += "FROM " +RetSqlName("SA6")+ " SA6 " + cEoL
	cQuery += "WHERE SA6.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SA6.A6_AGENCIA = '"+alltrim(gwTipo)+"'" + cEoL
	cQuery += "AND SA6.A6_XPRCS LIKE '%"+alltrim(gwCodPrc)+"%'" + cEoL

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwBcoDes  := TMP->A6_COD
		gwAgDes   := TMP->A6_AGENCIA
		gwCtDes   := TMP->A6_NUMCON
	else
		cEvento := '993'
		cError := "Conta de Custodia da Praca:" + alltrim(gwCodPrc)+" nao encontrada"
		cAssunto := "Erro no conta de custodia nao encontrada"
		U_fEmail(cAssunto,cError,,cEvento)
		SetRestFault(200, cError,.T.) 
		u_GwLog("\openroad\OP001.log",cEvento + cError)
		return {}
	endif

return {gwBcoDes,gwAgDes,gwCtDes}