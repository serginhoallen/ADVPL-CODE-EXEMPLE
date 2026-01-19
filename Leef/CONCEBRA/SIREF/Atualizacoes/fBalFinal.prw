
#INCLUDE "TOPCONN.CH"

User Function fBalFinal(cAno)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local nAtual := 0
	local nTotal := 0
	local cSinal := ""

	cQuery := "SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT1.CT1_CLASSE,CT1.CT1_NORMAL,CT1_GRUPO" + cEoL
	cQuery += "FROM "+RetSqlName("CT1") + " CT1 " + cEoL
	cQuery += "WHERE CT1.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND CT1.CT1_XSIREF = '1'"+ cEoL
	cQuery += "AND SUBSTRING(CT1.CT1_DTEXIS,1,4) <= '"+alltrim(cAno)+"' AND SUBSTRING(IIF(CT1.CT1_DTEXSF<>'',CT1.CT1_DTEXSF,'299912'),1,6) >= '"+alltrim(cAno)+"'"+ cEoL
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


		u_fBalAno(cAno,cConta,cDesc,cClasse,cTipo,cSinal)
		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		XCT1->(DbSkip())
	enddo

return


user function fBalAno(cAno,cConta,cDesc,cClasse,cTipo,cSinal)
	local aArea := GetArea()
	local aRet := {}
	local nDebito := 0
	local nCredito := 0
	local nSldAnt := 0
	local cNatOp := iif(cTipo == '1','D','C')

	aRet := fSldFin(cAno,cConta,cClasse,cTipo,cSinal)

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
		nSldAnt := (-1)*nSldAnt
endif*/

	DbSelectArea("ZZN")
	DbSetOrder(1)//

if !(ZZN->(DbSeek(xFilial("ZZN") + cAno + cConta  )))

		recLock("ZZN",.T.)
		ZZN->ZZN_FILIAL := xFilial("ZZN")
		ZZN->ZZN_ANO := cAno
		ZZN->ZZN_CONTA := cConta
		ZZN->ZZN_VERSAO := '001'
		ZZN->ZZN_DESC := cDesc
		ZZN->ZZN_SLDANT := nSldAnt
		ZZN->ZZN_DEBITO := nDebito
		ZZN->ZZN_CREDIT := nCredito
		ZZN->ZZN_NATOP := cNatOp
		ZZN->ZZN_TIPO := cTipo
		ZZN->ZZN_STATUS := '1'
		ZZN->ZZN_SINAL := cSinal
		MsUnlock()
else

		cVersao := fGetVersao(cAno,cConta)
	if !Empty(cVersao)
			recLock("ZZN",.T.)
			ZZN->ZZN_FILIAL := xFilial("ZZN")
			ZZN->ZZN_ANO := cAno
			ZZN->ZZN_CONTA := cConta
			ZZN->ZZN_VERSAO := cVersao
			ZZN->ZZN_DESC := cDesc
			ZZN->ZZN_SLDANT := nSldAnt
			ZZN->ZZN_DEBITO := nDebito
			ZZN->ZZN_CREDIT := nCredito
			ZZN->ZZN_NATOP := cNatOp
			ZZN->ZZN_TIPO := cTipo
			ZZN->ZZN_STATUS := '1'
			ZZN->ZZN_SINAL := cSinal
			MsUnlock()
	endif
endif

	u_fAtuAno(cAno)

	restArea(aArea)
return


static function fSldFin(cAno,cConta,cClasse,cTipo,cSinal)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()
	local nDebito := 0
	local nCredito := 0
	local nSldAnt := 0
	local aRet := {}

	local nCreditoF := 0
	local nDebitoF := 0
	local nSalAntF := 0
	
	local nConta := 1
	local cAnoAnt := cValtoChar(Val(cAno)- 1)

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
		
	if cAno = '2014'
		nTamanho := len(aContas[nConta])
	cQuery := "SELECT SUM(CT7_DEBITO) DEBITO,SUM(CT7_CREDIT) CREDITO" + cEoL
	cQuery += "FROM "+RetSqlName("CT7") + " CT7 " + cEoL
	cQuery += "WHERE CT7.D_E_L_E_T_ <> '*'"+ cEoL

			if cClasse == '1' //Sintetica
		cQuery += "AND SUBSTRING(CT7.CT7_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
		cQuery += "AND CT7.CT7_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

	cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,6) = '"+cAno+"12'"+cEoL
	cQuery += "AND CT7.CT7_TPSALD = '1'"+ cEoL
	cQuery += "AND CT7.CT7_LP  = 'Z'"+ cEoL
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

			if cClasse == '1' //Sintetica
		cQuery += "AND SUBSTRING(CT7.CT7_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
		cQuery += "AND CT7.CT7_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

	cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,6) <= '"+cAno+"12'"+cEoL
	cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,4) = '"+cAno+"'"+cEoL
	cQuery += "AND CT7.CT7_TPSALD = '1'"+ cEoL
	cQuery += "AND CT7.CT7_LP <> 'Z'"+ cEoL
	cQuery += "GROUP BY SUBSTRING(CT7.CT7_CONTA,1,3)"+ cEoL

	MemoWrite("C:\temp\fSldBal2.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	cQuery := ChangeQuery(cQuery)

			if Select("SLDANTANO") > 0
				SLDANTANO->(DbCloseArea())
			endif

	TcQuery cQuery New Alias "SLDANTANO"

	SLDANTANO->(DbGoTop())
			if !SLDANTANO->(EoF())
				if cSinal == '1'
			nSldAnt := SLDANTANO->DEBITO - SLDANTANO->CREDITO
				else
			nSldAnt := SLDANTANO->CREDITO - SLDANTANO->DEBITO
				endif
			endif

	nSalAntF += nSldAnt
	nSldAnt := 0

	cQuery := "SELECT SUM(CT7_DEBITO) DEBITO,SUM(CT7_CREDIT) CREDITO" + cEoL
	cQuery += "FROM "+RetSqlName("CT7") + " CT7 " + cEoL
	cQuery += "WHERE CT7.D_E_L_E_T_ <> '*'"+ cEoL

			if cClasse == '1' //Sintetica
		cQuery += "AND SUBSTRING(CT7.CT7_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
		cQuery += "AND CT7.CT7_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

	cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,6) <= '"+cAnoAnt+"12'"+cEoL
	//cQuery += "AND SUBSTRING(CT7.CT7_DATA,1,4) = '"+cAno+"'"+cEoL
	cQuery += "AND CT7.CT7_TPSALD = '1'"+ cEoL
	//cQuery += "AND CT7.CT7_LP <> 'Z'"+ cEoL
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

			if cClasse == '1' //Sintetica
		cQuery += "AND SUBSTRING(CQ0.CQ0_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
		cQuery += "AND CQ0.CQ0_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

	cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,6) = '"+cAno+"12'"+cEoL
	cQuery += "AND CQ0.CQ0_TPSALD = '1'"+ cEoL
	cQuery += "AND CQ0.CQ0_LP = 'Z'"+ cEoL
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

			if cClasse == '1' //Sintetica
		cQuery += "AND SUBSTRING(CQ0.CQ0_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
		cQuery += "AND CQ0.CQ0_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

	cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,6) <= '"+cAno+"12'"+cEoL
	cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,4) = '"+cAno+"'"+cEoL
	cQuery += "AND CQ0.CQ0_TPSALD = '1'"+ cEoL
	cQuery += "AND CQ0.CQ0_LP <> 'Z'"+ cEoL
	cQuery += "GROUP BY SUBSTRING(CQ0.CQ0_CONTA,1,3)"+ cEoL

	MemoWrite("C:\temp\fSldANTANO.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

			if Select("SLDANTANO") > 0
				SLDANTANO->(DbCloseArea())
			endif

	TcQuery cQuery New Alias "SLDANTANO"

	SLDANTANO->(DbGoTop())
			if !SLDANTANO->(EoF())
				if cSinal == '1'
			nSldAnt := SLDANTANO->DEBITO - SLDANTANO->CREDITO
				else
			nSldAnt := SLDANTANO->CREDITO - SLDANTANO->DEBITO
				endif
			endif

	nSalAntF += nSldAnt
	nSldAnt := 0

		cQuery := "SELECT SUM(CQ0_DEBITO) DEBITO,SUM(CQ0_CREDIT) CREDITO" + cEoL
	cQuery += "FROM "+RetSqlName("CQ0") + " CQ0 " + cEoL
	cQuery += "WHERE CQ0.D_E_L_E_T_ <> '*'"+ cEoL

			if cClasse == '1' //Sintetica
		cQuery += "AND SUBSTRING(CQ0.CQ0_CONTA,1,"+cValToChar(nTamanho)+") = '"+aContas[nConta]+"'" + cEoL
			else
		cQuery += "AND CQ0.CQ0_CONTA = '"+aContas[nConta]+"'" + cEoL
			endif

	cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,6) <= '"+cAnoAnt+"12'"+cEoL
	//cQuery += "AND SUBSTRING(CQ0.CQ0_DATA,1,4) = '"+cAno+"'"+cEoL
	cQuery += "AND CQ0.CQ0_TPSALD = '1'"+ cEoL
	//cQuery += "AND CQ0.CQ0_LP <> 'Z'"+ cEoL
	cQuery += "GROUP BY SUBSTRING(CQ0.CQ0_CONTA,1,3)"+ cEoL

	MemoWrite("C:\temp\fSldANT.txt",cQuery)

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

static function fGetVersao(cAno,cConta)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()
	local cVersao := ""

	cQuery := "SELECT MAX(ZZN_VERSAO) ZZN_VERSAO" +cEoL
	cQuery += "FROM " +RetSqlName("ZZN")+ " ZZN "+cEoL
	cQuery += "WHERE ZZN.D_E_L_E_T_ <> '*'"+cEoL
	cQuery += "AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+cEoL
	cQuery += "AND ZZN.ZZN_ANO = '"+cAno+"'"+cEoL
	cQuery += "AND ZZN.ZZN_CONTA = '"+cConta+"'"+cEoL

	MemoWrite("C:\temp\fGetVersao.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZN") > 0
		XZZN->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZN"

	XZZN->(DbGoTop())
	if !XZZN->(EoF())
		cVersao := StrZero( val(XZZN->ZZN_VERSAO) + 1, 3 )
	endif
	restArea(aArea)
return cVersao

