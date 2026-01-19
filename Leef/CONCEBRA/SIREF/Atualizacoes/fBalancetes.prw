
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ fBalancetes	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao criar os balancetes mensais e preencher tabela (ZZK) ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
User Function fBalancetes(cPeriodo)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local nAtual := 0
	local nTotal := 0
	local cSinal := ""
	local nDiferenca := 0

	cQuery := "SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT1.CT1_CLASSE,CT1.CT1_NORMAL,CT1.CT1_GRUPO" + cEoL
	cQuery += "FROM "+RetSqlName("CT1") + " CT1 " + cEoL
	cQuery += "WHERE CT1.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND CT1.CT1_XSIREF = '1'"+ cEoL
	cQuery += "AND SUBSTRING(CT1.CT1_DTEXIS,1,6) <= '"+alltrim(cPeriodo)+"' AND SUBSTRING(IIF(CT1.CT1_DTEXSF<>'',CT1.CT1_DTEXSF,'299912'),1,6) >= '"+alltrim(cPeriodo)+"'"+ cEoL
	MemoWrite("C:\temp\fBalancetes.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XCT1") > 0
		XCT1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XCT1"

	Count To nTotal
	ProcRegua(nTotal)

	XCT1->(DbGoTop())
	While !XCT1->(EoF())


		cConta  := alltrim(XCT1->CT1_CONTA)
		cDesc   := alltrim(XCT1->CT1_DESC01)
		cClasse := XCT1->CT1_CLASSE //1-Sintetica,2-Analitica
		cTipo   := XCT1->CT1_NORMAL //1-Devedora,2-Credora
		cGrupo := ALLTRIM(XCT1->CT1_GRUPO) //01 Ativo, 02 Passivo, 03 Receitas, 04 Custos, 05 Despesas

		//cSinal 1 Devedora, 2 Credora
		do case
		case cGrupo == '01' // Ativo
			cSinal := '1' // Devedora
		case cGrupo == '02' // Passivo
			cSinal := '2' //Credora
		case cGrupo == '03' //Receitas
			cSinal := '2' //Credora
		case cGrupo == '04' // Custos
			cSinal := '1' // Devedora
		case cGrupo == '05' // Despesas
			cSinal := '1' // Devedora
		otherwise
			cSinal := cTipo
		EndCase

		u_fGeraBal(cPeriodo,cConta,cDesc,cClasse,cTipo,cSinal)

		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		XCT1->(DbSkip())
	enddo

	cQuery := "SELECT SUM(ZZK_CREDIT) CREDITO,SUM(ZZK_DEBITO) DEBITO "+ cEoL
	cQuery += "FROM "+RetSqlName("ZZK") + " ZZK " + cEoL
	cQuery += "WHERE D_E_L_E_T_ <> '*' and ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL

	MemoWrite("C:\temp\VerificarBal.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZK") > 0
		XZZK->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZK"

	if !XZZK->(EoF())
		nDiferenca := ROUND(XZZK->CREDITO - XZZK->DEBITO,2)
	endif

	if (nDiferenca == 0.01) .OR. (nDiferenca == -0.01)
		cQuery := "SELECT TOP 1 R_E_C_N_O_,ZZK_CONTA "
		cQuery += "FROM "+RetSqlName("ZZK") + " ZZK " + cEoL
		cQuery += "WHERE D_E_L_E_T_ <> '*' and ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
		cQuery += "AND ZZK_CREDIT <> '0'"+ cEoL
		cQuery += "Order by ZZK_CONTA"

		cQuery := ChangeQuery(cQuery)

		if Select("ZZKD") > 0
			ZZKD->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "ZZKD"

		if !ZZKD->(EoF())
			aArea := GetArea()


			RecNoZZK := ZZKD->R_E_C_N_O_
			ContaZZK := ZZKD->ZZK_CONTA

			DbSelectArea("ZZK")
			ZZK->(DbGoTo(RecNoZZK))

			Reclock("ZZK",.F.)
			ZZK->ZZK_CREDIT += nDiferenca*(-1)
			msUnlock()

			cQuery := "SELECT TOP 1 CQ0_CONTA,R_E_C_N_O_"+ cEoL
			cQuery += "FROM "+RetSqlName("CQ0") + " CQ0 "+ cEoL
			cQuery += "WHERE D_E_L_E_T_ <> '*' and SUBSTRING(CQ0_DATA,1,6) = '"+cPeriodo+"'"+ cEoL
			cQuery += "AND CQ0_CREDIT <> '0'"+ cEoL
			cQuery += "and CQ0_LP = 'N'"+ cEoL
			cQuery += "ORDER BY CQ0_CONTA"+ cEoL

			cQuery := ChangeQuery(cQuery)

			if Select("XCQ0") > 0
				XCQ0->(DbCloseArea())
			endif

			TcQuery cQuery New Alias "XCQ0"

			if !XCQ0->(EoF())
				RecNoCQ0 := XCQ0->R_E_C_N_O_

				DbSelectArea("CQ0")
				CQ0->(DbGoTo(RecNoCQ0))

				Reclock("CQ0",.F.)
				CQ0->CQ0_CREDIT += nDiferenca*(-1)
				msUnlock()

			endif

			restArea(aArea)
		endif
	endif
return


user function fGeraBal(cPeriodo,cConta,cDesc,cClasse,cTipo,cSinal)
	local aArea := GetArea()
	local aRet := {}
	local nDebito := 0
	local nCredito := 0
	local nSldAnt := 0
	local cNatOp := iif(cTipo == '1','D','C')

	aRet := fSldBal(cPeriodo,cConta,cClasse,cTipo,cSinal)

	if len(aRet) == 1 .and. aRet[1] == -1
		restArea(aArea)
		return
	endif

	if !Empty(aRet)
		nSldAnt := aRet[1]
		nDebito := aRet[2]
		nCredito := aRet[3]
	endif

	if cTipo == '1' .and. nSldAnt < 0
		cNatOp := 'C'
	elseif cTipo == '2' .and. nSldAnt < 0
		cNatOp := 'D'
	endif

	/*if nSldAnt < 0
		nSldAnt := (-1) * nSldAnt
endif*/

	DbSelectArea("ZZK")
	DbSetOrder(1)//

if !(ZZK->(DbSeek(xFilial("ZZK") + cPeriodo + cConta  )))

		recLock("ZZK",.T.)
		ZZK->ZZK_FILIAL := xFilial("ZZK")
		ZZK->ZZK_PERIOD := cPeriodo
		ZZK->ZZK_CONTA := cConta
		ZZK->ZZK_VERSAO := '001'
		ZZK->ZZK_DESC := cDesc
		ZZK->ZZK_SLDANT := nSldAnt
		ZZK->ZZK_DEBITO := nDebito
		ZZK->ZZK_CREDIT := nCredito
		ZZK->ZZK_NATOP := cNatOp
		ZZK->ZZK_TIPO := cTipo
		ZZK->ZZK_STATUS := '1'
		ZZK->ZZK_SINAL := cSinal
		MsUnlock()
else

	cVersao := fGetVersao(cPeriodo,cConta)
	if !Empty(cVersao)
			recLock("ZZK",.T.)
			ZZK->ZZK_FILIAL := xFilial("ZZK")
			ZZK->ZZK_PERIOD := cPeriodo
			ZZK->ZZK_CONTA := cConta
			ZZK->ZZK_VERSAO := cVersao
			ZZK->ZZK_DESC := cDescF
			ZZK->ZZK_SLDANT := nSldAnt
			ZZK->ZZK_DEBITO := nDebito
			ZZK->ZZK_CREDIT := nCredito
			ZZK->ZZK_NATOP := cNatOp
			ZZK->ZZK_TIPO := cTipo
			ZZK->ZZK_STATUS := '1'
			ZZK->ZZK_SINAL := cSinal
			MsUnlock()
	endif
endif

	U_fAtuPer(cPeriodo)

	restArea(aArea)
return


static function fSldBal(cPeriodo,cConta,cClasse,cTipo,cSinal)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()
	local nDebito := 0
	local nCredito := 0
	local nSldAnt := 0

	local nCreditoF := 0
	local nDebitoF := 0
	local nSalAntF := 0
	
	local nConta := 1

	local aRet := {}


	aContas := fGetCorrecao(cConta)

	if Empty(aContas)
		aRet := {-1}
		restArea(aArea)
		return aRet
	endif

	for nConta := 1 to len(aContas)

		nDebito := 0
		nCredito := 0
		nSldAnt := 0
		if cPeriodo == '201412'
			nTamanho := len(aContas[nConta])
			cQuery := "SELECT SUM(CT7_DEBITO) DEBITO,SUM(CT7_CREDIT) CREDITO" + cEoL
			cQuery += "FROM "+RetSqlName("CT7") + " CT7 " + cEoL
			cQuery += "WHERE CT7.D_E_L_E_T_ <> '*'"+ cEoL
			cQuery += "AND CT7_CONTA <> '' AND CT7_TPSALD = '1'"+ cEoL
			
			if cClasse == '1' //Sintetica
				cQuery += "AND SUBSTRING(CT7.CT7_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
				cQuery += "AND CT7.CT7_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

			cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,6) = '"+cPeriodo+"'"+cEoL
			cQuery += "AND CT7.CT7_TPSALD = '1'"+ cEoL
			cQuery += "AND CT7.CT7_LP <> 'Z'"+ cEoL
			cQuery += "GROUP BY SUBSTRING(CT7.CT7_CONTA,1,3)"+ cEoL

			MemoWrite("C:\temp\fSldBal1.txt",cQuery)

			cQuery := ChangeQuery(cQuery)

			if Select("XCT7") > 0
				XCT7->(DbCloseArea())
			endif

			TcQuery cQuery New Alias "XCT7"

			XCT7->(DbGoTop())
			if !XCT7->(EoF())
				nDebito := XCT7->DEBITO
				nCredito := XCT7->CREDITO
			endif

			cQuery := "SELECT SUM(CT7_DEBITO) DEBITO,SUM(CT7_CREDIT) CREDITO" + cEoL
			cQuery += "FROM "+RetSqlName("CT7") + " CT7 " + cEoL
			cQuery += "WHERE CT7.D_E_L_E_T_ <> '*'"+ cEoL
			cQuery += "AND CT7_CONTA <> '' AND CT7_TPSALD = '1'"+ cEoL
			if cClasse == '1' //Sintetica
				cQuery += "AND SUBSTRING(CT7.CT7_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
				cQuery += "AND CT7.CT7_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

			cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,6) < '"+cPeriodo+"'"+cEoL
			cQuery += "AND CT7.CT7_TPSALD = '1'"+ cEoL
			cQuery += "GROUP BY SUBSTRING(CT7.CT7_CONTA,1,3)"+ cEoL

			MemoWrite("C:\temp\fSldBal2.txt",cQuery)

			cQuery := ChangeQuery(cQuery)

			if Select("SLDANT") > 0
				SLDANT->(DbCloseArea())
			endif

			TcQuery cQuery New Alias "SLDANT"

			SLDANT->(DbGoTop())
			if !SLDANT->(EoF())
				if cSinal == '1'
					nSldAnt := SLDANT->DEBITO - SLDANT->CREDITO
				else
					nSldAnt := SLDANT->CREDITO - SLDANT->DEBITO
				endif
			endif
			
			nCreditoF += nCredito
			nDebitoF	+= nDebito
			nSalAntF += nSldAnt

		else
			nTamanho := len(aContas[nConta])
			cQuery := "SELECT SUM(CQ0_DEBITO) DEBITO,SUM(CQ0_CREDIT) CREDITO" + cEoL
			cQuery += "FROM "+RetSqlName("CQ0") + " CQ0 " + cEoL
			cQuery += "WHERE CQ0.D_E_L_E_T_ <> '*'"+ cEoL
			cQuery += "AND CQ0_CONTA <> '' AND CQ0_TPSALD = '1'"+ cEoL
			
			if cClasse == '1' //Sintetica
				cQuery += "AND SUBSTRING(CQ0.CQ0_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
				cQuery += "AND CQ0.CQ0_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

			cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,6) = '"+cPeriodo+"'"+cEoL
			cQuery += "AND CQ0.CQ0_TPSALD = '1'"+ cEoL
			cQuery += "AND CQ0.CQ0_LP <> 'Z'"+ cEoL
			cQuery += "GROUP BY SUBSTRING(CQ0.CQ0_CONTA,1,3)"+ cEoL

			MemoWrite("C:\temp\fSldBal1.txt",cQuery)

			cQuery := ChangeQuery(cQuery)

			if Select("XCQ0") > 0
				XCQ0->(DbCloseArea())
			endif

			TcQuery cQuery New Alias "XCQ0"

			XCQ0->(DbGoTop())
			if !XCQ0->(EoF())
				nDebito := XCQ0->DEBITO
				nCredito := XCQ0->CREDITO
			endif

			cQuery := "SELECT SUM(CQ0_DEBITO) DEBITO,SUM(CQ0_CREDIT) CREDITO" + cEoL
			cQuery += "FROM "+RetSqlName("CQ0") + " CQ0 " + cEoL
			cQuery += "WHERE CQ0.D_E_L_E_T_ <> '*'"+ cEoL
			cQuery += "AND CQ0_CONTA <> '' AND CQ0_TPSALD = '1'"+ cEoL
			if cClasse == '1' //Sintetica
				cQuery += "AND SUBSTRING(CQ0.CQ0_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
				cQuery += "AND CQ0.CQ0_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

			cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,6) < '"+cPeriodo+"'"+cEoL
			cQuery += "AND CQ0.CQ0_TPSALD = '1'"+ cEoL
			cQuery += "GROUP BY SUBSTRING(CQ0.CQ0_CONTA,1,3)"+ cEoL

			MemoWrite("C:\temp\fSldBal2.txt",cQuery)

			cQuery := ChangeQuery(cQuery)

			if Select("SLDANT") > 0
				SLDANT->(DbCloseArea())
			endif

			TcQuery cQuery New Alias "SLDANT"

			SLDANT->(DbGoTop())
			if !SLDANT->(EoF())
				if cSinal == '1'
					nSldAnt := SLDANT->DEBITO - SLDANT->CREDITO
				else
					nSldAnt := SLDANT->CREDITO - SLDANT->DEBITO
				endif
			endif
			
			nCreditoF += nCredito
			nDebitoF	+= nDebito
			nSalAntF += nSldAnt

		endif
	next nConta

	aRet := {nSalAntF,nDebitoF,nCreditoF}

	restArea(aArea)
return aRet

static function fGetCorrecao(cConta)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()
	local aContas := {cConta}


	cQuery := "SELECT *" + cEoL
	cQuery += "FROM "+RetSqlName("ZZQ") + " ZZQ " + cEoL
	cQuery += "WHERE ZZQ_DE = '"+cConta+"'"+ cEoL


	cQuery := ChangeQuery(cQuery)	

	if Select("XDE") > 0
		XDE->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XDE"

	if !XDE->(EoF())
		aContas := {}
		u_GwLog("fBalancetes.log","Conta "+alltrim(cConta)+" tranferida para "+ alltrim(XDE->ZZQ_PARA))
		restArea(aArea)
		RETURN aContas
	endif


	cQuery := "SELECT *" + cEoL
	cQuery += "FROM "+RetSqlName("ZZQ") + " ZZQ " + cEoL
	cQuery += "WHERE ZZQ_PARA = '"+cConta+"'"+ cEoL


	cQuery := ChangeQuery(cQuery)	

	if Select("XPARA") > 0
		XPARA->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XPARA"

	While !XPARA->(EoF())
		aAdd(aContas,alltrim(XPARA->ZZQ_DE))
		XPARA->(DbSkip())
	enddo

	restArea(aArea)
return aContas


static function fGetVersao(cPeriodo,cConta)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()
	local cVersao := ""

	cQuery := "SELECT MAX(ZZK_VERSAO) ZZK_VERSAO" +cEoL
	cQuery += "FROM " +RetSqlName("ZZK")+ " ZZK "+cEoL
	cQuery += "WHERE ZZK.D_E_L_E_T_ <> '*'"+cEoL
	cQuery += "AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+cEoL
	cQuery += "AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+cEoL
	cQuery += "AND ZZK.ZZK_CONTA = '"+cConta+"'"+cEoL

	MemoWrite("C:\temp\fGetVersao.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZK") > 0
		XZZK->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZK"

	XZZK->(DbGoTop())
	if !XZZK->(EoF())
		cVersao := StrZero( val(XZZK->ZZK_VERSAO) + 1, 3 )
	endif
	restArea(aArea)
return cVersao

