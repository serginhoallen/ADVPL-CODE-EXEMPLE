
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fFundoFix  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que escreve os movimentos bancarios referente ao 	  ¦¦¦
¦¦¦fundo fixo												    	      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fFundoFix(oJson)
	local lRet := .T.
	local oFundoFixo := nil
	local gwBcoFF := ""
	local lAjuste := .F.
	
	local gwHist := ""
	
	u_GwLog("\openroad\OP001.log","Inicio fFundoFix")
	
	gwAgFF := 'FF'+substr(gwCodPrc,2,2)
	gwCtaFF := gwAgFF

	oFundoFixo := oJson:FUNDOFIXO[1]

	gwPrefixo := 'FFX'
	gwNaturez := '101101'
	gwHist := "MOV F FIXO "+DtoC(gwDtCont)
	
	//Consolidar Cedula e Moedas
	gwValor := val(StrTran(oFundoFixo:CEDULA,',','.'))  + val(StrTran(oFundoFixo:MOEDA,',','.'))

	//Pegar o banco de acordo com a praca para fazer a saida da conta da praca
	DbSelectArea("SA6")
	SA6->(DbSetOrder(1))//A6_FILIAL, A6_COD, A6_AGENCIA, A6_NUMCON, R_E_C_N_O_, D_E_L_E_T_

	if SA6->(DbSeek('  '+PADR(gwCodPrc,TamSX3("A6_COD")[1], ' ')+PADR(gwCodPrc,TamSX3("A6_AGENCIA")[1], ' ')+PADR(gwCodPrc,TamSX3("A6_NUMCON")[1], ' ')))
		gwBco := SA6->A6_COD
		gwAg  := SA6->A6_AGENCIA
		gwCt  := SA6->A6_NUMCON
	else
		cEvento := '993'
		cError := "Conta da Praca:" + alltrim(gwCodPrc)+" nao encontrada"
		cAssunto := "Erro no conta de origem nao encontrada"
		U_fEmail(cAssunto,cError,,cEvento)
		SetRestFault(200, cError,.T.) 
		u_GwLog("\openroad\OP001.log",cEvento + cError)
		u_GwLog("\openroad\OP001.log","Finalizado fFundoFix com erro")
		return .F.
	endif

	//Pegar o banco Fundo Fixo para realizar os movimentos
	SA6->(DbGoTop())
	if SA6->(DbSeek('  '+PADR(gwCodPrc,TamSX3("A6_COD")[1], ' ')+PADR(gwAgFF,TamSX3("A6_AGENCIA")[1], ' ')+PADR(gwCtaFF,TamSX3("A6_NUMCON")[1], ' ')))
		gwBcoFF := SA6->A6_COD
		gwAgFF  := SA6->A6_AGENCIA
		gwCtaFF  := SA6->A6_NUMCON
	else
		cEvento := '993'
		cError := "Conta da Fundo Fixo:" + alltrim(gwCodPrc)+" nao encontrada"
		cAssunto := "Erro no conta Fundo Fixo nao encontrada"
		U_fEmail(cAssunto,cError,,cEvento)
		SetRestFault(200, cError,.T.) 
		u_GwLog("\openroad\OP001.log",cEvento + cError)
		u_GwLog("\openroad\OP001.log","Finalizado fFundoFix com erro")
		return .F.
	endif

	gwSaldo := u_fSaldoMov(gwPrefixo,gwBco,gwAg,gwCt)

	if gwSaldo <> 0
		lAjuste := .T.
	endif

	gwTotal := gwValor - gwSaldo

	if gwTotal < 0
		lEstorno := .T.
		gwValor := gwTotal * (-1)
		gwHist  := 'AJUSTE F FIXO ' +DtoC(gwDtCont)
	else
		lEstorno := .F.
		gwValor := gwTotal
		if lAjuste
			gwHist  := 'AJUSTE F FIXO ' +DtoC(gwDtCont)
		endif
	endif

	if gwTotal == 0 /*Caso total esteja zerado nao e necessario grava outro titulo*/
		u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Prefixo: "+alltrim(gwPrefixo)+" movimento fundo fixo da praca: "+gwCodPrc+" nao teve modificacao")
	else
		/*Movimento Praca*/
		if lEstorno
			//Movimento a Pagar
			gwDoc := U_fNumMov(gwPrefixo,gwBco,gwAgOrig,gwCtOrig)
			lRet := u_fEscMov(gwPrefixo,gwBco,gwAg,gwCt,gwNaturez,gwHist,gwValor,gwDoc,3)
		else
			//Movimento a Receber
			gwDoc := U_fNumMov(gwPrefixo,gwBco,gwAg,gwCt)
			lRet := u_fEscMov(gwPrefixo,gwBco,gwAg,gwCt,gwNaturez,gwHist,gwValor,gwDoc,4)
		endif

		if !lRet
			u_GwLog("\openroad\OP001.log","Finalizado fFundoFix com erro")
			return .F.
		endif

		/*Movimento Fundo Fixo*/
		if lEstorno
			//Movimento a Receber
			lRet := u_fEscMov(gwPrefixo,gwBcoFF,gwAgFF,gwCtaFF,gwNaturez,gwHist,gwValor,gwDoc,4)
		else
			//Movimento a Pagar
			lRet := u_fEscMov(gwPrefixo,gwBcoFF,gwAgFF,gwCtaFF,gwNaturez,gwHist,gwValor,gwDoc,3)
		endif

		if !lRet
			u_GwLog("\openroad\OP001.log","Finalizado fFundoFix com erro")
			return .F.
		endif
	endif
	
	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fFundoFix com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fFundoFix com erro")
	endif

return lRet