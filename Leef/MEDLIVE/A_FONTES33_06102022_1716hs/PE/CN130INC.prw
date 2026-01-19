#Include 'Protheus.ch'

User Function CN130Inc()
	Local aExp1 := PARAMIXB[1]
	Local aExp2 := PARAMIXB[2]
	Local aExp3 := PARAMIXB[3]
	Local aExp4 := PARAMIXB[4]
	Local cErro := ""
	
	// -- carregar dados do CN9 PARA CND
	M->CND_MAVISO  := CN9->CN9_MAVISO
	M->CND_MAVISF  := CN9->CN9_MAVISF
	
	nPosDt	 := aScan(aExp1,{|x| x[2] == "CNE_MVIGEN"})
	nPosItem := aScan(aExp1,{|x| x[2] == "CNE_ITEM  "})
	nPosDesc := aScan(aExp1,{|x| x[2] == "CNE_DESCRI"})
	nPosProd := aScan(aExp1,{|x| x[2] == "CNE_PRODUT"})
	nPosQtde := aScan(aExp1,{|x| x[2] == "CNE_QUANT "})
	//nPosQLib := aScan(aExp1,{|x| x[2] == "CNE_MQTDLI"})

	
	dbSelectArea("CNB")
	CNB->(dbSetOrder(1))
	CNB->(DbSeek(xFilial("CNB") + M->CND_CONTRA + M->CND_REVISA + M->CND_NUMERO))
			
	While CNB->CNB_FILIAL == xFilial("CNB") .And. CNB->CNB_CONTRA == M->CND_CONTRA .And. CNB->CNB_REVISA == M->CND_REVISA .And. CNB->CNB_NUMERO == M->CND_NUMERO
		for _i := 1 to len(aExp2)
			if aExp2[_i, nPosProd] == CNB->CNB_PRODUT .and. aExp2[_i,nPosItem] == CNB->CNB_ITEM
				aExp2[_i,nPosDt] := CNB->CNB_MVIGENT
				If empty(CNB->CNB_MVIGENT) .or. (!empty(CNB->CNB_MVIGENT) .and. CNB->CNB_MVIGENT > dDataBase)
					aExp2[_i,nPosQtde] := 0
					//aExp2[_i,nPosQLib] := 0
					cErro += aExp2[_i,nPosItem] + " - " + Alltrim(aExp2[_i, nPosProd]) + " - " + Alltrim(aExp2[_i, nPosDesc]) + CHR(13) + CHR(10)
				endif
			endif
		next _i
		
		CNB->(DbSkip())
	enddo
	
	IF !Empty(cErro)
		MsgAlert("O(s) Produto(s) abaixo não se encontra(m) vigente(s): " + CHR(13)+ CHR(10) + cErro)
	Endif
	
	
Return {aExp1,aExp2,aExp3,aExp4}




User Function ValidVG()
	Local _lret := .t.

	If empty(GDFIELDGET("CNE_MVIGEN")) .or. (!empty(GDFIELDGET("CNE_MVIGEN")) .and. GDFIELDGET("CNE_MVIGEN") > dDataBase)
		_lret := .f.
	endif

	IF !_lret 
		MsgAlert("Produto não está vigente.")
	Endif

return _lret



