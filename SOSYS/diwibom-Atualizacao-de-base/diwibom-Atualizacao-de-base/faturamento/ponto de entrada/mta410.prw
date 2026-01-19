#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MTA410   º Autor ³ Eleandro Casagrandeº Data ³  Dez/2001   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao do pedido de venda (Retorna .T. ou .F.)          º±±
±±ºExecutado ³ Antes do MATA410 na confirmacao do pedido de venda         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para clientes microsiga                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±s±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MTA410()

	local _aArea    := GetArea()
	local lRet	    := .t.
	local nPosValor := aScan(aHeader, {|x| AllTrim(x[2])=="C6_VALOR"})
	local nPosTes   := aScan(aHeader, {|x| AllTrim(x[2])=="C6_TES"})
	local nPosCfo   := aScan(aHeader, {|x| AllTrim(x[2])=="C6_CF"})
	local _lbonif   := .T.   // INDICA SE TODOS OS TES SE REFERE A BONIFICACAO
	local _nSldBoni := 0
	local _lTrava   := .F.
	Local _sQuery := ""

	If !IsBlind()

		If FWCODEMP() == "03" .And. alltrim(UPPER(FunName())) == "RPC" //20201216 - Marchi - Importação Pedidos WMW Automático - Quando for executado via JOB, não deve executar
			Return (lRet)
		EndIf


		If Select("SX2") = 0 .And. ALTERA //Se veio por rotina automática e estão alterando (não incluindo), não valida
			If !(UPPER(UsrRetName(RetCodUsr()))  $ "ADMINISTRADOR/DIOGO")
				If !Empty(M->C5_B2BPDID) //20210909 - Marchi - Bloqueio de duplicação de pedido vindo do B2B - Solicitado em Agenda
					_sQuery := "  SELECT C5_NUM, C5_B2BPDID "
					_sQuery += " FROM "+RetSqlName("SC5")+" SC5 "
					_sQuery += " WHERE "+RetSqlCond("SC5")
					_sQuery += "  AND C5_B2BPDID = '"+M->C5_B2BPDID+"' "
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_TMP',.F.,.F.)
					If !Empty(SQL_TMP->C5_NUM)
						MsgAlert("Já existe um pedido com o mesmo ID vindo do B2B. Não será permitida a inclusão.","Inclusão Não Permitida")
						SQL_TMP->(DbCloseArea())
						Return (.F.)
					Endif
					SQL_TMP->(DbCloseArea())
				EndIf
			EndIf
		EndIf

//Se houver contrato de bonificacao
		For nLinha := 1 to Len(aCols)

			//Trata Somente Itens Nao Deletados
			If ! aCols[nLinha][Len(aHeader)+1]

				//VERIFICA SE O TES UTILIZADO É DE BONIFICACAO
				If fbuscacpo('SF4',1,xFilial('SF4') + aCols[nLinha][nPosTes],'F4_TPCONTA') == "53"
					_nSldBoni := _nSldBoni + aCols[nLinha][nPosValor]
				EndIf

				IF fbuscacpo('SF4',1,xFilial('SF4') + aCols[nLinha][nPosTes],'F4_TPCONTA') <> "53"
					_lbonif := .F.
				ENDIF

				// Verifica cfop de bonificacao
				if ALLTRIM(aCols[nLinha][nPosCfo]) == "5910" .and. Empty( m->c5_ctrboni )
					_lTrava := .T.
				endif

			endif
		next nLinha

// VERIFICA SE TES É DE BONIFICACAO PARA TODOS OS ITENS
		If _lbonif .and. Empty(m->c5_ctrboni)
			msginfo ("Todos os itens do pedido referem-se a Bonificacao - informe nro do contrato de bonificacao !", "Aviso" )
			lRet := .F.
		endif

// verifica se foi informado despesa para pedido referente a operacao de bonifificacao para todos os itens
		If lRet .and. _lbonif
			If m->c5_despesa > 0
				msginfo ("Todos os itens do pedido referem-se a Bonificacao e o valor da despesa deve ser zero !", "Aviso" )
				lRet := .T.
			EndIf
		EndIf

// verifica a existencia de cfop de bonificacao e que nao tenha contrato 

		If _lTrava .And. Empty(m->c5_ctrboni)
			msginfo ("Existe(m) Item(s) de Bonificacao, Obrigatorio Informar o Contrato !"+CHR(10)+CHR(13)+;
				"Pedido: "+ALLTRIM(M->C5_NUM)+" Cliente: "+ALLTRIM(M->C5_CLIENTE)+"-"+ALLTRIM(M->C5_NOMCLI), "Aviso" )
			lRet := .T.
		Endif

// consiste saldo do contrato de bonificacao para os itens bonificados
		If !empty(m->c5_ctrboni)

			//Apura o saldo do contrato
			_nSldCont := 0
			//DbSelectArea("SZR")
			//DbSetOrder(2)
			//If DbSeek(xFilial("SZR") + m->c5_cliente + m->c5_lojacli + m->c5_ctrboni )
			//fBuscaCpo("SZR",2,xFilial("SZR") + m->c5_cliente + m->c5_lojacli + m->c5_ctrboni,"ZR_SALDO")
			//_nSldCont := szr->zr_saldo
			//EndIf
			_nSldCont := fBuscaCpo("SZR",2,xFilial("SZR") + m->c5_cliente + m->c5_lojacli + m->c5_ctrboni,"ZR_SALDO")

			If (_nSldBoni - M->C5_DESCONT) > _nSldCont
				msgAlert("Valor do pedido (R$ "+ Alltrim(transform(_nSldBoni - M->C5_DESCONT,"@E 999,999.99"))+") MAIOR que o SALDO (R$ "+ Alltrim(transform(_nSldCont,"@E 999,999.99"))+") do contrato de bonificacao. Pedido:"+M->C5_NUM, "Atenção!!! Bonificacao a Maior" )
				lRet := .T.
			EndIf

		Endif

		If !Empty(M->C5_CONSERV) .And. Empty(M->C5_TRANSP) //se estiver informado conservadora, obriga digitação de transportadora
			MsgAlert("Ao selecionar a conservadora, informe a Transportadora !","Verifique!")
			lRet := .f.
		ElseIf !Empty(M->C5_CONSERV) .And. Empty(M->C5_CODMOVI)//atualiza a movimentacao com o codigo selecionado no pedido
			MsgAlert("Ao selecionar a conservadora, informar o codigo da movimentacao !","Verifique!")
			lRet := .f.
			//20150507
		ElseIf !Empty(M->C5_CODMOVI) .and. Empty(M->C5_CONSERV)  //valida ao contrario, se foi informado codigo de movimentação, tem que ter código da conservadora
			MsgAlert("Ao informar codigo de movimentacao, selecione a conservadora!","Verifique!")
			lRet := .f.

		ElseIf !Empty(M->C5_CONSERV) .And. !Empty(M->C5_CODMOVI)
			_aAreaSZK := GetArea()
			DbSelectArea("SZK")
			DbSetOrder(1)
			If DbSeek(xFilial("SZK")+M->C5_CODMOVI)
				RecLock("SZK",.F.)
				SZK->ZK_CODAFIX := M->C5_CONSERV
				MsUnlock("SZK")
			EndIf
			RestArea(_aAreaSZK)
		EndIf
	endif
	RestArea(_aArea)

Return(lRet)
