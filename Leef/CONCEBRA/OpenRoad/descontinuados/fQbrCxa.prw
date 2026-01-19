/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fQbrCxa  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que escreve os movimentos bancarios referente as 	  ¦¦¦
¦¦¦quebras de caixa												    	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fQbrCxa(oJson)
	local lRet := .T.
	local oQuebraCxa := Nil
	
	u_GwLog("\openroad\OP001.log","Inicio fQbrCxa")
	
	oQuebraCxa := oJson:AJUSTECAIXA[1]

	gwPrefixo := 'QBR'
	gwNature := '101101' //Arrecadacao Dinheiro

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
		u_GwLog("\openroad\OP001.log","Finalizado fExcProv com erro")
		return .F.
	endif

	gwSobrante := val(StrTran(oQuebraCxa:SOBRANTE,',','.'))
	gwFaltante := val(StrTran(oQuebraCxa:FALTANTE,',','.')) 

	//Saldo da quebra de caixa
	gwSaldo := gwSobrante + gwFaltante

	//Saldo ja salvo no protheus
	gwSaldoMv := u_fSaldoMov(gwPrefixo,gwBco,gwAg,gwCt)

	gwTotal := gwSaldo - gwSaldoMv

	gwDoc := U_fNumMov(gwPrefixo,gwBco,gwAg,gwCt)

	/*Caso o saldo fique negativo necessario movento a pagar, caso fique positivo movimento de entrada*/
	if gwTotal < 0
		lFaltante := .T.
		gwValor := gwTotal * (-1)
		gwHist  := 'QBRA CXA NEGATIVO '+DtoC(gwDtCont)
	else
		lFaltante := .F.
		gwValor := gwTotal
		gwHist  := 'QBRA CXA POSITIVO '+DtoC(gwDtCont)
	endif
	
	if gwTotal == 0
		u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Prefixo: "+alltrim(gwPrefixo)+" movimento quebra de caixa: "+gwCodPrc+" nao teve modificacao")
	else
		if lFaltante
			//Movimento a Pagar
			lRet := u_fEscMov(gwPrefixo,gwBco,gwAg,gwCt,gwNature,gwHist,gwValor,gwDoc,3)
		else
			//Movimento a Receber
			lRet := u_fEscMov(gwPrefixo,gwBco,gwAg,gwCt,gwNature,gwHist,gwValor,gwDoc,4)
		endif
	endif
	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fQbrCxa com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fQbrCxa com erro")
	endif
return lRet