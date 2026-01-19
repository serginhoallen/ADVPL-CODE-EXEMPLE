#Include "Protheus.ch"
#Include "Rwmake.ch"
/*/{Protheus.doc} CN9VIGE
Função que retorna as parcelas/competencias do Contrato que não tem cronograma Financeiro. 
@type function
@version 1.0
@author Daniel Assis
@since 1/4/2024
@param cContrato, character, Numero do contrato (CN9_NUMERO)
@param cRevisa, character, Numero da Revisão do Contrato.
@return variant, Retorna Array com as competencias (data inicial, data final e valor)
/*/
User Function CN9VIGE(cContrato,cRevisa)
	Local aArea:=GetArea()
	Local nkk := 0
	Local dDtaINIC := Nil
	Local dDtaFimC := Nil
	Local nValorCnt:= Nil
	Local aRetCN9  := {}
	Local nPer := 0
	local aCmpt := {}
	CN9->(Dbsetorder(1))
	if CN9->(DbseekxFilial("CN9")+cContrato+cRevisa)
		dDtaINIC := CN9->CN9_DTINIC
		dDtaFimC := CN9->CN9_DTFIM
		nValorCnt:= CN9->CN9_VLATU
		aCmpt:=CtrCompets()
		if Empty(dDtaFimC)
			CNA->(dbsetORder(1))
			CNA->(dbGotop())
			if (CNA->(dbSeek(xFilial("CNA")+cContrato+cRevisao)))
				dDtaINIC	:=CNA->CNA_DTINI
				dDtaFimC	:=CNA->CNA_DTFIM
				nValorCnt   :=CNA->CNA_SALDO
			endif
		endif
		nPer    := DateDiffMonth( dDtaINIC , dDtaFimC )
		nVlrPer := (nValorCnt/nPer)
		aRetCN9  := {}
		dDia    := dDtaINIC
		for nkk:=1 to nPer
			dIni := MonthSum(dDia,nKK)
			dFim := MonthSum(dDia,nKK+1)
			aadd(aRetCN9,{dIni,dFim,nVlrPer})
		next
	endif

	restarea(aArea)
return(aRetCN9)
