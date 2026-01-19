/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ FBTRS01VLD Autor ³ Álisson Rodrigues Teles    ³ Data ³ 08/01/2013  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FBTRS23                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 

User Function FBTRS01VLD(cCod,cUm,cLocal,cEnder,cCodDs,cUmDs,cLocalDs,cEnderDs,nQuantP,nQtdEtq,cNumSer,cLote,cFilGerB)
	Local cLoteDigi  := ""
	Local aAreaAnt   :=GetArea()
	Local lRet  := .T.

	//--> Verifica armazém destino não deverá ser igual ao de origem
	If(cCod  +  cUm  + cLocal + cEnder == cCodDs  +  cUmDs  +  cLocalDs + cEnderDS )
		_cMsgErro+="Mesmo Destino!" + " Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
		lRet:= .F.
	EndIf
	
	If lRet .And. Localiza(cCod)
		// Avalia qtd utilizada em movimentos com Numero de Serie
		If !MtAvlNSer(cCod,cNumSer,nQuantP,nQuantP)
			_cMsgErro+="Quantidade incorreta " + " Produto:" + cCod + "Número Série: " + cNumSer 
			lRet := .F.
		EndIf
		
		If lRet .And. Empty(cEnder + cNumSer)
		//Quando o produto utiliza controle de Endereço, deve ter preenchido no movimento o campo Endereço, Número deSérie ou os dois.
			_cMsgErro+="Endereço não Informado!" + " Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
			lRet := .F.
		EndIf
		/**
		If lRet .And. ((!Empty(cLocLzOrig) .Or. !Empty(_cNumSer)) .And. QtdComp(SaldoSBF(cLocOrig,cLoclzOrig,cCodOrig,_cNumSer,cLoteDigi,If(Rastro(cCodOrig, 'S'),cNumLote,''))) < QtdComp(nQuant260))
			Help(" ",1,"SALDOLOCLZ") //O produto não tem saldo Enderecado suficiente ou o Endereço selecionado não tem saldo suficiente.
			lRet := .F.
		EndIf
		**/
		
		lTst := .F.
		
		
		If lRet .And. ((!Empty(cEnder) .Or. !Empty(cNumSer)) .And. QtdComp(SaldoSBF(cLocal,cEnder,cCod,cNumSer,cLote,"")) < QtdComp(nQuantP))
		//O produto não tem saldo Enderecado suficiente ou o Endereço selecionado não tem saldo suficiente.
			_cMsgErro+="Quantidade Indisponível no endereço Informado!" +" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
			lRet := .F.
		EndIf
		
		// se produto e' o unico na localizacao
		If lRet .And. (!ProdLocali(cCodDs,cLocalDs,cEnderDs))
			_cMsgErro+="Produto incorreto" + " Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
			lRet := .F.
		EndIf
	EndIf


//--> se a quantidade de transferencia é 0, não sera finalizada
	If lRet .And. (nQuantP == 0)
		_cMsgErro+="Quantidade não pode ser igual a zero!"+" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
		lRet := .F.
	EndIf

//--> Verifica se o saldo do armz esta liberado
	If lRet .And. !(SldBlqSB2(cCod,cLocal))
		_cMsgErro+="Saldo do armazem não está liberado!"+" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
		lRet := .F.
	EndIf

//--> Verificação de FIFO Online
	If FindFunction("IsFifoOnLine") .And. IsFifoOnLine()
		If SaldoSBD("SD3",cCod,cLocal,Nil)[1] < nQuantP
			_cMsgErro+="Inconformidade FIFO!"+" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
			lRet := .F.
		EndIf
	EndIf

//--> Verifica parametros
	If lRet
		lEstNeg   := (GetMv('MV_ESTNEG')=='N')
		lRastro   := Rastro(cCod)
		lLocaliza := Localiza(cCod)
	EndIf

//--> Analisa se o tipo do armazem permite a movimentacao
	If lRet .And. FindFunction('AvalBlqLoc') .And. AvalBlqLoc(cCod,cLocal,Nil,,cCodDs, cLocalDs)
		_cMsgErro+="o Tipo do armazém nao permite a movimentação!"+" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
		lRet := .F.
	EndIf
	
	If lRet .And. (lEstNeg.Or.lRastro.Or.lLocaliza)
		//-- Valida Saldo em Estoque Negativo
		If lEstNeg
			dbSelectArea('SB2')
			aAreaSB2 := GetArea()
			SB2->(dbSetOrder(1))
			
			Pergunte("MTA260",.F.)

			If !SB2->(MsSeek(AllTrim(cFilGerB)+cCod+cLocal))
				_cMsgErro+="Inconformidade Saldo Atualizado! "+" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
				lRet := .F.
			//ElseIf QtdComp(SaldoMov(Nil, Nil, Nil,,Nil, Nil,Nil, If(lLocaliza, If((_cCod==_cCodDs.And._cLocal==_cLocalDs.And._cEnder#_cEnderDs ), .F., Nil), Nil),If(Type('_dData') == "D",_dData,_dData))) < QtdComp(_nQuantP)
			//ElseIf QtdComp(SaldoMov(Nil, Nil, dDataBase,,Nil, Nil,Nil,If(lLocaliza, If((_cCod==_cCodDs.And._cLocal==_cLocalDs.And._cEnder#_cEnderDs), .F., Nil), Nil),If(Type('_dData') == "D",_dData,_dData))) < QtdComp(_nQuantP)
			ElseIf QtdComp(SaldoMov(Nil, Nil, Nil,If(mv_par03==1,.F.,Nil), Nil,Nil, If(lLocaliza, If((cCod == cCodDs .And.cLocal == cLocalDs .And. cEnder # cEnderDs), .F., Nil), Nil),If(Type('_dData') == "D",_dData,dDataBase))) < QtdComp(nQuantP)
				_cMsgErro+="Inconformidade Saldo Atualizado!! "+" Produto: " + cCod + "Local: " + cLocal + "Endereço: " + cEnder
				lRet := .F.
			EndIf
			dbSetOrder(aAreaSB2[2])
			dbGoto(aAreaSB2[3])
		EndIf
		
		//-- Valida Saldo em Estoque ref. a Rastreabilidade
		If lRet .And. lRastro
			dbSelectArea('SB8')
			aAreaSB8 := GetArea()
			If	Rastro(cCod, 'S')
				SB8->(dbSetOrder(2))
				If SB8->(dbSeek(xFilial('SB8')+cNumLote+cLoteDigi+cCod+cLocal, .F.))
					If QtdComp(SB8Saldo(Nil,.T.,Nil,Nil,Nil,lEmpPrev,Nil,If(Type('_dData') == "D",_dData,dDataBase))) < QtdComp(nQuantP)
						_cMsgErro+="Inconformidade Saldo ref. Rastrabilidade! "+" Etiqueta:" + _cID
						lRet := .F.
					EndIf
				EndIf
			ElseIf QtdComp(SaldoLote(cCod,cLocal,cLoteDigi,Nil,Nil,Nil,Nil,If(Type('_dData') == "D",_dData,dDataBase))) < QtdComp(nQuantP)
				_cMsgErro += "Inconformidade Saldo em lote! "+" Etiqueta:" + _cID
				lRet := .F.
			EndIf
			dbSetOrder(aAreaSB8[2])
			dbGoto(aAreaSB8[3])
		EndIf
		
		//-- Valida Saldo em Estoque ref. a Localizacao
		If lRet .And. lLocaliza
			If lRet
				dbSelectArea('SBE')
				aAreaSBE := GetArea()
				SBE->(dbSetOrder(1))
				If SBE->(dbSeek(xFilial('SBE')+cLocalDs+cEnderDs, .F.))
					If QtdComp(BE_CAPACID)>QtdComp(0) .And. (QtdComp(BE_CAPACID)<QtdComp(nQuantP+QuantSBF(cLocalDs, cEnderDs)))
						_cMsgErro+="Inconformidade Saldo ref. Localização! "+" Etiqueta:" + _cID
						lRet := .F.
					EndIf
				EndIf
				If lRet .And. QtdComp(SaldoSBF(cLocal,cEnder,cCod,cNumSer,cLoteDigi,If(Rastro(cCod,'S'),cNumLote,'')))<QtdComp(nQuantP)
					_cMsgErro+="Inconformidade Saldo ref. Localização Física! "+" Etiqueta:" + _cID
					lRet := .F.
				EndIf
				dbSetOrder(aAreaSBE[2])
				dbGoto(aAreaSBE[3])
			EndIf
		EndIf
		RestArea(aAreaAnt)
	EndIf

Return lRet
