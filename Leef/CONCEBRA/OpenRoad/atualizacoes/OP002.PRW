
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ OP002  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que realiza as operacoes de escrita em ordem:		  ¦¦¦
¦¦¦1.Validacao de campos JSON (fValidJson)								  ¦¦¦
¦¦¦2.Valida Data (fVerData)												  ¦¦¦
¦¦¦3.Excluir Provisorios (fExcProv) - SE1								  ¦¦¦
¦¦¦4.Escreve os novos Titulos no Fincaneiro (fEscTran) - SE1/SE5		  ¦¦¦
¦¦¦5.Escreve os Movimentos Bancarios de Deposito (fDeposito) - SE5		  ¦¦¦
¦¦¦6.Escreve os Movimentos Bancarios de Quebra de Caixa (fQbrCxa) - SE5	  ¦¦¦
¦¦¦7.Escreve os Movimentos Bancarios de Fundo Fixo (fFundoFix) - SE5	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function OP002(oJson)
local lRet := .T.
		/*
		//Carrega Banco Origem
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
			u_GwLog("\openroad\OP001.log",cEvento + cError)
			return .F.
		endif
		*/
		
		/*Comeca a transacao do banco*/
		Begin Transaction

			/*Exclusao dos titulos provisorios antes da inclusao dos novos titulos Data Contabil + Praca (Centro de Custo)*/
			lRet := u_fExcProv(gwDtCont,gwCCusto) 

			if !lRet

				/*Escrita do Log Principal*/
				u_GwLog("\openroad\OP001.log",cEvento + cError)

				/*Disarma a transacao*/
				DisarmTransaction()
				return .F.
			endif

			/*Escrever as transacoes no contas a receber*/
			lRet := u_fEscTran(oJson)

			if !lRet
				/*Escrita do Log Principal*/
				u_GwLog("\openroad\OP001.log",cEvento + cError)

				/*Disarma a transacao*/
				DisarmTransaction()
				return .F.
			endif

			/*Escrever os Movimentos Bancarios
			//lRet := u_fDeposito(oJson)

			if !lRet

				//Escrita do Log Principal
				u_GwLog("\openroad\OP001.log",cEvento + cError)

				//Disarma a transacao
				DisarmTransaction()
				return .F.
			endif
			*/
			
			/*Escrever os Quebra de Caixa
			//lRet := u_fQbrCxa(oJson)

			if !lRet

				//Escrita do Log Principal
				u_GwLog("\openroad\OP001.log",cEvento + cError)

				//Disarma a transacao
				DisarmTransaction()
				return .F.
			endif
			*/
			
			/*Escrever os Fundo Fixo
			//lRet := u_fFundoFix(oJson)

			if !lRet

				//Escrita do Log Principal
				u_GwLog("\openroad\OP001.log",cEvento + cError)

				//Disarma a transacao
				DisarmTransaction()
				return .F.
			endif
			*/
			
			/*Termina a transacao*/
		End Transaction
		/*Erro para o caso de nao conseguir realizar o parser*/	


	
return lRet