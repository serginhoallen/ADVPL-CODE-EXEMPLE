#INCLUDE "PROTHEUS.CH"
#INCLUDE "APVT100.CH"
#Include "topconn.ch"
#Include "Totvs.ch"

// Considera a quantidade retornada pelo código de barras do produto
Static __lHasLot   := SuperGetMV("MV_WMSLOTE",.F.,.T.)
Static __lCodBar   := SuperGetMV("MV_WMSQCBV",.F.,.F.)
Static __lCBRETEAN := ExistBlock("CBRETEAN")

User Function KLLV081()

	Local aTela := {}

	aTela := VtSave()
	VTClear()

    If !Empty(__cUserID)
        If VtLastKey() != 27
			MntVolume(2)
        EndIf
    Else
		WMSVTAviso("Operador","Operador não cadastrado")
		VtKeyboard(Chr(20))
    EndIf

	VtRestore(,,,,aTela)

Return


Static Function MntVolume(nOpc)

	Local nQtde    := 0
	Local nProxLin := 1
	Local cVolume  := ""
	Local cCodMnt  := ""
	Local cCarga   := ""
	Local cPedido  := ""
	Local cCodBar  := ""
	Local cProduto := ""
	Local cLoteCtl := ""
	Local lQtdDig  := .T.
	Local lSair    := .F.
	Local lFimEmb  := .F.
	Local aTela    := VTSave()
	Local bkey09   := VTSetKey(09) // Ctrl+I
	Local bkey24   := VTSetKey(24) // Ctrl+X
	Local cKey09   := VtDescKey(09)
	Local cKey24   := VtDescKey(24)

	While !lSair

		VTCLear()
		VTClearBuffer()
		VTSetKey(09,Nil) // Ctrl+I
		VTSetKey(24,Nil) // Ctrl+X
		nProxLin := 2

		// Inicializa variaveis
		cVolume  := Space(TamSx3("DCU_CODVOL")[1])
		cCodMnt  := Space(TamSx3("DCU_CODMNT")[1])
		cCarga   := Space(TamSx3("DCS_CARGA") [1])
		cPedido  := Space(TamSx3("DCS_PEDIDO")[1])

		WMSVTCabec("Montagem Volume", .F., .F., .T.) // Montagem Volume
			@ nProxLin++, 00 VTSay PadR("Pedido", VTMaxCol()) // Pedido
			@ nProxLin++, 00 VTGet cPedido Valid !Empty(cPedido) .And. ValPed(cPedido)
			@ nProxLin++, 00 VTSay PadR("Volume", VTMaxCol()) // Volume
			@ nProxLin++, 00 VTGet cVolume Valid !Empty(cVolume) .And. ValVol(cVolume, @cCodMnt, cPedido)
		VTRead()

		// Ativa teclas de atalho
		VTSetKey(09,{|| KLLV081Inf(cPedido,cVolume,cCodMnt) }, "Informações")  // Ctrl+I // Informações
		VTSetKey(24,{|| KLLV081Fec(cPedido,cVolume,cCodMnt) }, "Fecha Volume") // Ctrl+V // Fecha Volume

        If VtLastKey() == 27
			If VTYesNo("Deseja parar a montagem, sem prejuizo ao que já está realizado?","Atencao")
				lSair := .T.
			EndIf
        EndIf

		// Verifica se foram criados registros na DCT e elimina os mesmos (fora do padrão KLL)
		LimpaDCT(cPedido)

		While !lSair .And. !lFimEmb

			VtClear()
			nProxLin := 1
			cCodBar  := Space(128)
			cProduto := Space(TamSx3("DCV_CODPRO")[1])
			cLoteCtl := Space(TamSx3("DCT_LOTE")[1])

			WMSVTCabec( "Montagem Volume" , .F., .F., .T.) // Montagem Volume
			@ nProxLin++,00 VTSay PadR( "Volume" + ': ' + cVolume,VTMaxCol()) // Volume
			@ nProxLin++,00 VTSay PadR( "Cod.Mont." + ': ' + cCodMnt,VTMaxCol())
			@ nProxLin++,00 VTSay "Produto"
			@ nProxLin++,00 VtGet cCodBar Pict "@!" Valid ValPrdLot(@cProduto,@cLoteCtl,@nQtde,@cCodBar,cPedido,cVolume,cCodMnt)
			VtRead()

			If VtLastKey() == 27
				Exit
			EndIf

			//Tratamento para verificação do Rastro
			DBSelectArea("SB1")
			DBSetOrder(1)
			DBSeek(xFilial("SB1") + cProduto)

			_lRastro := SB1->B1_RASTRO == "L" .or. SB1->B1_RASTRO == "S"

			If __lHasLot .And. _lRastro
				@ nProxLin,   00 VTSay PadR("Lote:", VTMaxCol())
				@ nProxLin++, 06 VTGet cLoteCtl Picture "@!" When VTLastKey()==05 .Or. Empty(cLoteCtl) Valid ValLoteCtl(cCodMnt, cCarga, cPedido, cProduto, cLoteCtl)
			EndIf

			If VtLastKey() == 27
				Exit
			EndIf

			While .T.

				lQtdDig := Empty(nQtde) // Indicador de que a quantidade foi digitada pelo usuário

				@ nProxLin++,00 VTSay "Qtde"
				@ nProxLin++,00 VTGet nQtde Pict "@E 99,999,999.99" When VTLastKey()==05 .Or. Empty(nQtde) Valid !Empty(nQtde)
				VTRead()

				If VTLastKey() == 27
					Exit // Volta para o inicio do produto
				EndIf

				If !ValQtdEmb(nQtde,cCarga,cPedido,cCodMnt,cProduto,cLoteCtl)

					nQtde    := 0
					nProxLin -= 2

					// Caso a quantidade não tenha sido digitada pelo usuário, volta para o produto
					If !lQtdDig
						Exit
					Else
						Loop
					EndIf

				Else

					// Atualiza a DCS para saber se todo o código de montagem já foi embalado
					dbSelectArea("DCS")
					dbSetOrder(1)
					DCS->(DBGotop())
					If dbSeek( xFilial("DCS") + cCodMnt + cCarga + cPedido )
						DCS->( RecLock("DCS",.F.) )
							DCS->DCS_QTEMBA += nQtde
							If DCS->DCS_QTEMBA >= DCS->DCS_QTORIG // Indicativo que tudo já foi embalado
								DCS->DCS_STATUS := "3"
								lFimEmb := .T.
							Else // Se não alcançou a quantidade total, está em andamento
								DCS->DCS_STATUS := "2"
							EndIf
						DCS->( MsUnLock() )
					EndIf

					// Atualiza a DCT para saber quanto falta ou se acabou a embalagem de determinado produto
					dbSelectArea("DCT")
					dbSetOrder(1)
					DCT->(DBGotop())
					If dbSeek( xFilial("DCT") + cCodMnt + cCarga + cPedido + cProduto + cProduto + cLoteCtl )
						DCT->( RecLock("DCT",.F.) )
							DCT->DCT_QTEMBA += nQtde
							If DCT->DCT_QTEMBA >= DCT->DCT_QTORIG
								DCT->DCT_STATUS := "3"
							Else
								DCT->DCT_STATUS := "2"
							EndIf
						DCT->( MsUnLock() )
					EndIf

					// Atualiza a DCV gravando o movimento do produto que foi embalado
					dbSelectArea("DCV")
					dbSetOrder(1)
					DCV->(DBGotop())
					If dbSeek( xFilial("DCV") + cCodMnt + cVolume + cProduto + cProduto + cLoteCtl )
						DCV->( RecLock("DCV",.F.) )
							DCV->DCV_QUANT += nQtde
					Else
						DCV->( RecLock("DCV",.T.) )
							DCV->DCV_FILIAL := xFilial("DCV")
							DCV->DCV_QUANT  := nQtde
							DCV->DCV_CODMNT := cCodMnt
							DCV->DCV_CODOPE := __cUserID
							DCV->DCV_CODPRO := cProduto
							DCV->DCV_CODVOL := cVolume
							DCV->DCV_DATINI := dDataBase
							DCV->DCV_HORINI := Time()
							DCV->DCV_LOTE   := cLoteCtl
							DCV->DCV_PEDIDO := cPedido
							DCV->DCV_PRDORI := cProduto
					EndIf
					DCV->( MsUnLock() )

					// Atualizar todos os movimentos para finalizados desse código de montagem
					If lFimEmb

						DCV->(DBGotop())
						dbSeek( xFilial("DCV") + cCodMnt )
						While !DCV->( Eof() ) .And. DCV->DCV_CODMNT == cCodMnt
							DCV->( RecLock("DCV",.F.) )
								DCV->DCV_DATFIM := dDataBase
								DCV->DCV_HORFIM := Time()
								DCV->DCV_STATUS := "2"
							DCV->( MsUnLock() )
							DCV->( dbSkip() )
						End

						dbSelectArea("DCU")
						dbSetOrder(2)
						DCU->(DBGOTOP())
						dbSeek( xFilial("DCU") + cCarga + cPedido + cCodMnt )
						While !DCU->( Eof() ) .And. DCU->DCU_CODMNT == cCodMnt
							If DCU->DCU_STCONF != "2"
								DCU->( RecLock("DCU",.F.) )
									DCU->DCU_DATFIM := dDataBase
									DCU->DCU_HORFIM := Time()
									DCU->DCU_OPERAD := __cUserID
									DCU->DCU_STCONF := "2"
								DCU->( MsUnLock() )
							EndIf
							DCU->( dbSkip() )
						End

						IF !EMPTY(DCS->DCS_XOP)
							WMSVTAviso("Finalizado","Código de montagem "+ cCodMnt +" Finalizado! OP: "+ DCS->DCS_XOP)
						ELSE
							WMSVTAviso("Finalizado","Código de montagem "+ cCodMnt +" Finalizado!")
						ENDIF

						//Verifica se há liberação com C9_BLWMS = '01'
						DBSelectArea("SC9")
						DBSetOrder(1) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED
						SC9->(DBGotop())

						if DBSeek(xFilial("SC9")+cPedido)

							While SC9->(!eof()) .and. SC9->C9_FILIAL == xFilial("SC9") .and. SC9->C9_PEDIDO == cPedido

								IF SC9->C9_BLWMS == '01'
									RecLock("SC9",.f.)
										SC9->C9_BLWMS := '05'
									MsUnlock()
								ENDIF

								SC9->(DBSkip())
							Enddo

						endif


					EndIf

				EndIf

					Exit

			EndDo

		End

	End

	// Restaura teclas
	VTSetKey(09,bkey09,cKey09)
	VTSetKey(24,bkey24,cKey24)
	VtRestore(,,,,aTela)

Return

//----------------------------------------------------------
// ValPed
// Validação de pedido
// cPedido  Número do pedido
//----------------------------------------------------------
Static Function ValPed(cPedido)

	Local lRet      := .T.
	Local cQuery    := ""
	Local cAliasDCV := ""
	Local aAreaTmp  := GetArea()

	Default cPedido := Space(TamSx3("DCS_PEDIDO")[1])

	dbSelectArea("SC5")
	dbSetOrder(1)
	SC5->(DBGOTOP())

	If !dbSeek( xFilial("SC5") + cPedido )
		WMSVTAviso("Não Existe","O pedido "+ cPedido +" não existe")
		lRet := .F.
	Else

		cQuery := " SELECT SUM(DCS_QTORIG) ORIG, SUM(DCS_QTEMBA) EMBA, DCS_PEDIDO "
		cQuery +=   " FROM "+RetSqlName("DCS")
		cQuery +=  " WHERE DCS_FILIAL = '"+xFilial("DCS")+"' "
		cQuery +=    " AND DCS_PEDIDO = '"+ cPedido +"' "
		cQuery +=    " AND DCS_STATUS <> '3' "
		cQuery +=    " AND D_E_L_E_T_ = ' ' "
		cQuery +=    " GROUP BY DCS_PEDIDO"

		cAliasDCV := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
		If !(cAliasDCV)->( Eof() )
			If (cAliasDCV)->EMBA >= (cAliasDCV)->ORIG
				WMSVTAviso("Sem Saldo","Pedido sem saldo para embalar")
				lRet := .F.
			EndIf
		Else
			WMSVTAviso("Sem Saldo","Pedido sem saldo para embalar")
			lRet := .F.
		EndIf
		(cAliasDCV)->(dbCloseArea())

	EndIf

	If !lRet
		VtKeyboard( Chr(20) )
    EndIf

	RestArea( aAreaTmp )

Return lRet

//----------------------------------------------------------
// ValVol
// Validação de Volume Lido
// cCodVol  Número do volume lido
//----------------------------------------------------------
Static Function ValVol(cCodVol,cCodMnt,cPedido)

	Local lRet     := .T.
	Local aAreaTmp := GetArea()

	Default cPedido := Space(TamSx3("DCU_PEDIDO")[1])
	Default cCodMnt := Space(TamSx3("DCU_CODMNT")[1])

	dbSelectArea("DCU")
	dbSetOrder(1)
	DCU->(DBGOTOP())

	If !dbSeek( xFilial("DCU") + cCodVol )
		WMSVTAviso("Não Existe","Volume não existe")
		lRet := .F.
	Else
		If DCU->DCU_PEDIDO <> cPedido
			WMSVTAviso("Pedido Incorreto","Volume não pertence ao pedido "+ cPedido )
			lRet := .F.
		Else
			If DCU->DCU_STCONF == '2'
				WMSVTAviso("Volume Finalizado","Volume ja foi finalizado, escolha outro." )
				lRet := .F.
			Else
				cCodMnt := DCU->DCU_CODMNT
			EndIf
		EndIf
	EndIf

    If !lRet
		VtKeyboard( Chr(20) )
    EndIf

	RestArea( aAreaTmp )

Return lRet

//---------------------
// Validação do produto
//---------------------
Static Function ValPrdLot(cProduto,cLoteCtl,nQtde,cCodBar,cPedido,cVolume,cCodMnt)

	Local aAreaAnt  := GetArea()
	Local lRet      := .T.
	Local aProduto  := {}
	Local cAlias    := ""
	Local cQuery    := ""

    If Empty( cCodBar )
		Return .F.
    EndIf

	// Deve zerar estas informações, pois pode haver informação de outra etiqueta
	cProduto := Space(TamSx3("B8_PRODUTO")[1])
	cLoteCtl := Space(TamSx3("B8_LOTECTL")[1])
	nQtde    := 0

	aProduto := CBRetEtiEAN(cCodBar)

    If Len(aProduto) > 0
		cProduto := aProduto[1]
        If __lCodBar .Or. __lCBRETEAN
			nQtde := aProduto[2]
        EndIf
		cLoteCtl := Padr( aProduto[3], TamSx3("B8_LOTECTL")[1] )
    Else
		aProduto := CBRetEti( cCodBar, '01' )

        If Len( aProduto ) > 0
			cProduto := aProduto[1]
			nQtde    := aProduto[2]
			cLoteCtl := Padr( aProduto[16], TamSx3("B8_LOTECTL")[1] )
        EndIf

        If Empty( aProduto )
			WMSVTAviso("Problema","Etiqueta invalida!")
			VTKeyBoard( Chr(20) )
			lRet := .F.
        EndIf
    EndIf

    // Deve validar se o produto informado faz parte deste código de montagem
	If lRet
		cQuery := "SELECT COUNT(*) TOTAL FROM "+ RetSqlName("DCT")
		cQuery += " WHERE D_E_L_E_T_ = ' ' "
		cQuery += "   AND DCT_FILIAL = '"+ xFilial("DCT") +"' "
		cQuery += "   AND DCT_PEDIDO = '"+ cPedido +"' "
		cQuery += "   AND DCT_CODMNT = '"+ cCodMnt +"' "
		cQuery += "   AND DCT_CODPRO = '"+ cProduto +"' "
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),(cAlias:=GetNextAlias()),.F.,.T.)
		If (cAlias)->TOTAL == 0
			WMSVTAviso("Problema","Produto nao pertence a montagem de volumes do codigo de montagem!")
			VTKeyBoard( Chr(20) )
			lRet := .F.
        EndIf
		(cAlias)->( dbCloseArea() )
    EndIf

	//Deve validar se o produto possui quantidade para ser embalada
    If lRet
		cQuery := "SELECT COUNT(*) TOTAL FROM "+ RetSqlName("DCT")
		cQuery += " WHERE D_E_L_E_T_ = ' ' "
		cQuery += "   AND DCT_FILIAL = '"+ xFilial("DCT") +"' "
		cQuery += "   AND DCT_PEDIDO = '"+ cPedido +"' "
		cQuery += "   AND DCT_CODMNT = '"+ cCodMnt +"' "
		cQuery += "   AND DCT_CODPRO = '"+ cProduto +"' "
		cQuery += "   AND DCT_STATUS <> '3' "
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),(cAlias:=GetNextAlias()),.F.,.T.)
		If (cAlias)->TOTAL == 0
			WMSVTAviso("Problema","Produto não possui quantidade pendente para montagem de volumes.")
			VTKeyBoard( Chr(20) )
			lRet := .F.
		EndIf
		(cAlias)->( dbCloseArea() )
    EndIf

    If !lRet
		cCodBar := Space(128)
    EndIf

	RestArea(aAreaAnt)

Return( lRet )

//----------------------------------------------------------------------------------
// Valida o produto/lote informado, verificando se o mesmo pertence ao pedido/carga
//  Ainda não estará fazendo as validações de separação de lote
//----------------------------------------------------------------------------------
Static Function ValLoteCtl( cCodMnt, cCarga, cPedido, cProduto, cLoteCtl )

    Local lRet    := .T.
	Local lNoLote := .F. // Verificar se existe produto sem lote na DCT neste Cod.Montagem + Produto
	Local cChave  := xFilial("DCT") + cCodMnt + cCarga + cPedido + cProduto + cProduto

	If Empty( cLoteCtl )
		lRet := .F.
    EndIf

	//Deve validar se o produto/lote pertence à montagem
	If lRet
		dbSelectArea("DCT")
		dbSetOrder(1)
		DCT->(DBGOTOP())

		If dbSeek( cChave )
			While !DCT->( Eof() ) .And. !lNoLote .And. cChave == DCT->DCT_FILIAL + DCT->DCT_CODMNT + DCT->DCT_CARGA + DCT->DCT_PEDIDO + DCT->DCT_PRDORI + DCT->DCT_CODPRO
				lNoLote := Empty( DCT->DCT_LOTE ) // Verifica se lote está vazio (se sim sai do While)
				DCT->( dbSkip() )
			End
		EndIf

		// Se não existe nenhum item SEM lote, preciso validar o lote lido
		If !lNoLote
			If !dbSeek( cChave + cLoteCtl )
				WMSVTAviso("Problema","Produto/Lote não pertence a montagem de volumes do documento.")
				VTKeyBoard( Chr(20) )
				lRet := .F.
			EndIf
		EndIf
	EndIf

	//Deve validar se o produto/lote já foi todo montado volume
	If lRet

		dbSelectArea("DCT")
		dbSetOrder(1)
		DCT->(DBGOTOP())

		If dbSeek( cChave + cLoteCtl )
			If DCT->DCT_KLL == "L" .And. DCT->DCT_QTEMBA >= DCT->DCT_QTSEPA
				WMSVTAviso("Problema","Montagem de volumes do Produto/Lote finalizada.")
				VTKeyBoard( Chr(20) )
				lRet := .F.
			EndIf
		EndIf

	EndIf

Return( lRet )


//-----------------------------------------------------------------------------
// Valida a quantidade informada efetuando a conversão das unidades de medida
//-----------------------------------------------------------------------------
Static Function ValQtdEmb( nQtde, cCarga, cPedido, cCodMnt, cProduto, cLoteCtl )

	Local nNoLote    := 0 // Quantidade do produto sem lote na DCT (disponível)
	Local nOkLote    := 0 // Quantidade do produto com lote informado na DCT (disponível)
	Local lRet       := .T.
	Local xOp        := ""
	Local cChave     := xFilial("DCT") + cCodMnt + cCarga + cPedido + cProduto + cProduto

	Local aAreaSB1	 := SB1->(GetArea())

    If Empty( nQtde ) .or. EMPTY(cLoteCtl)

		DbSelectArea("SB1")
		DBSetOrder(1)
		DBSeek(xFilial("SB1")+cProduto)

		IF SB1->B1_RASTRO <> "N" .AND. (EMPTY(cLoteCtl) .or. Empty( nQtde ))
			lRet := .F.
		ENDIF

    EndIf

    If lRet
		dbSelectArea("DCT")
		dbSetOrder(1)
		DCT->(DBGotop())

		If dbSeek( cChave )

			While !DCT->( Eof() ) .And. cChave == DCT->DCT_FILIAL + DCT->DCT_CODMNT + DCT->DCT_CARGA + DCT->DCT_PEDIDO + DCT->DCT_PRDORI + DCT->DCT_CODPRO

				nNoLote += Iif( Empty( DCT->DCT_LOTE ), (DCT->DCT_QTORIG - DCT->DCT_QTEMBA), 0 )
				nOkLote += Iif( AllTrim( DCT->DCT_LOTE ) == AllTrim( cLoteCtl ), (DCT->DCT_QTORIG - DCT->DCT_QTEMBA), 0 )

				DCT->( dbSkip() )
			End

			DCT->( dbGoTop() )

			// Existe DCT com Lote
			If DCT->( dbSeek( cChave + cLoteCtl ) )

				If DCT->DCT_KLL == "L" // Tem lote desde o princípio (só pode validar a quantidade deste registro)

					If QtdComp(nQtde) > QtdComp(nOkLote)
						WMSVTAviso("Problema","Quantidade em volumes informada ultrapassa a quantidade neste lote.")
						lRet := .F.
					EndIf

				ElseIf DCT->DCT_KLL == "A" // Não tem lote desde o princípio (valida a soma de lote e sem lote)

					If QtdComp(nQtde) > QtdComp( nOkLote + nNoLote )

						WMSVTAviso("Problema","Quantidade em volumes informada ultrapassa a quantidade total.")
						lRet := .F.

					Else

						// Ajusta quantidade do item com lote
						DCT->( RecLock("DCT",.F.) )
							DCT->DCT_QTORIG += Iif( nOkLote < nQtde, ( nQtde - nOkLote ), 0 )
							DCT->DCT_QTSEPA += Iif( nOkLote < nQtde, ( nQtde - nOkLote ), 0 )
						DCT->( MsUnLock() )

						// Ajusta quantidade do item sem lote
						DCT->( dbGoTop() )
						If nOkLote < nQtde .And. DCT->( dbSeek( cChave ) ) .And. Empty( DCT->DCT_LOTE )

							DCT->( RecLock("DCT",.F.) )
								// Se zerou o DCT, devo excluir o registro sem LOTE
								If ( DCT->DCT_QTORIG - ( nQtde - nOkLote ) ) == 0
									DCT->( dbDelete() )
								// Se não zerou, apenas atualizo as quantidades
								Else
									DCT->DCT_QTORIG -= ( nQtde - nOkLote )
									DCT->DCT_QTSEPA -= ( nQtde - nOkLote )
								EndIf
							DCT->( MsUnLock() )

						EndIf

					EndIf

				EndIf

			// Se não existe DCT com o lote mas existe sem lote
			ElseIf DCT->( dbSeek( cChave ) ) .And. DCT->DCT_KLL == "A"

				// Se a quantidade embalada for a total
				If ( DCT->DCT_QTEMBA + nQtde ) == DCT->DCT_QTORIG
					// Excluo o registro DCT sem Lote
					DCT->( RecLock("DCT",.F.) )
						xOp := DCT->DCT_XOP // Guardo a OP para o próximo registro
						DCT->( dbDelete() )
					DCT->( MsUnLock() )

				ElseIf ( DCT->DCT_QTEMBA + nQtde ) < DCT->DCT_QTORIG
					// Atualizo o registro DCT sem Lote
					DCT->( RecLock("DCT",.F.) )
						xOp := DCT->DCT_XOP // Guardo a OP para o próximo registro
						DCT->DCT_QTORIG -= nQtde
						DCT->DCT_QTSEPA -= nQtde
					DCT->( MsUnLock() )
				ElseIf ( DCT->DCT_QTEMBA + nQtde ) > DCT->DCT_QTORIG
					WMSVTAviso("Problema","Quantidade em volumes informada ultrapassa a quantidade total.")
					lRet := .F.
				EndIf

				If lRet
					// Crio outro registro com o Lote e a quantidade informados
					DCT->( RecLock("DCT",.T.) )
						DCT->DCT_FILIAL := xFilial("DCT")
						DCT->DCT_STATUS := "1"
						DCT->DCT_CODPRO := cProduto
						DCT->DCT_LOTE   := cLoteCtl
						DCT->DCT_QTSEPA := nQtde
						DCT->DCT_QTEMBA := 0
						DCT->DCT_QTLIBE := 0
						DCT->DCT_PEDIDO := cPedido
						DCT->DCT_CODMNT := cCodMnt
						DCT->DCT_PRDORI := cProduto
						DCT->DCT_QTORIG := nQtde
						DCT->DCT_DATA   := dDataBase
						DCT->DCT_HORA   := Time()
						DCT->DCT_ORIGEM := "1"
						DCT->DCT_XOP    := xOp
						DCT->DCT_KLL    := "A"
					DCT->( MsUnLock() )
				EndIf

			Else // Não existe DCT com lote e não existe DCT sem lote
				lRet := .F.
			EndIf

		Else
			lRet := .F.
		EndIf

    EndIf

RestArea(aAreaSB1)

Return( lRet )

//----------------------------------------------------------
// KLLV081Fec
// Tela para fechar o volume
//----------------------------------------------------------
Static Function KLLV081Fec(cPedido,cVolume,cCodMnt)

	Local ckey22   := VTDescKey(22)
	Local ckey24   := VTDescKey(24)
	Local bkey22   := VTSetKey(22)
	Local bkey24   := VTSetKey(24)
	Local aTela    := VtSave()
	Local cVolAux  := Space(TamSx3("DCU_CODVOL")[1])
	Local cPedAux  := Space(TamSx3("DCU_PEDIDO")[1])
	Local cCdmAux  := Space(TamSx3("DCU_CODMNT")[1])
	Local lSair    := .F.
	Local nOpc     := 0
	Local aArea    := GetArea()

	VTClear()
	DLVTCabec('Seleciona Volume',.F.,.F.,.T.)
	nOpc := VTaChoice(2,0,VtMaxRow(),VTMaxCol(),{"Volume Atual","Escolher outro"})
	VtRestore(,,,,aTela)

	If nOpc <> 0
		If nOpc == 1
			cVolAux := cVolume
			cPedAux := cPedido
			cCdmAux := cCodMnt
			lSair := .T.
		EndIf
	Else
		lSair := .T.
	EndIf

	Do While !lSair

		VtClear()
		WMSVTCabec("Fechar Volume", .F., .F., .T.)
		@ 02,00 VtSay "Informe o Volume"
		@ 04,00 VtGet cVolAux Picture '@!' Valid Iif(!Empty(cVolAux),ValFecVol(cVolAux),.F.)
		VtRead()
		VtRestore(,,,,aTela)

        If VtLastkey() == 27
			lSair := .T.
		Else
			dbSelectArea("DCU")
			dbSetOrder(1)
			DCU->(DBGotop())

			If dbSeek( xFilial("DCU") + cVolAux )
				VTClear()
				DLVTCabec('Confirmar Volume',.F.,.F.,.T.)
				@ 01,00 VtSay "Volume   : "+ cVolAux
				@ 02,00 VtSay "Pedido   : "+ cPedido
				@ 03,00 VtSay "Cod Mont.: "+ cCodMnt
				nOpc := VTaChoice(4,0,VtMaxRow(),VTMaxCol(),{"Sim","Nao"})
				VtRestore(,,,,aTela)
			Else
				lSair := .T.
			EndIf
        EndIf

	EndDo

	// Aqui faz o encerramento do volume
	If !lSair

		If nOpc == 1
			dbSelectArea("DCU")
			dbSetOrder(1)
			DCU->(DBGotop())

			If dbSeek( xFilial("DCU") + cVolAux )
				DCU->( RecLock("DCU",.F.) )
					DCU->DCU_DATFIM := dDataBase
					DCU->DCU_HORFIM := Time()
					DCU->DCU_OPERAD := __cUserID
					DCU->DCU_STCONF := "2"
				DCU->( MsUnLock() )
			EndIf
		EndIf

	EndIf

	// Restaura Tecla
	VTSetKey(22,bKey22, cKey22)
	VTSetKey(24,bKey24, cKey24)
	RestArea( aArea )
Return

//----------------------------------------------------------
/*/{Protheus.doc} ValFecVol
Valida se o volume informado pode ser fechado

@param   cVolume     Código do volume
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
USER Function ValFecVol( cVolume )

	Local aAreaAnt  := GetArea()
	Local lRet      := .T.

	If Len( AllTrim( cVolume ) ) != TamSx3("DCU_CODVOL")[1]
		WMSVTAviso("Problema","Tamanho do codigo do volume invalido!")
		lRet := .F.
	EndIf

	If lRet
		dbSelectArea("DCU")
		dbSetOrder(1) //DCU_FILIAL+DCU_CODVOL+DCU_CODMNT
		DCU->(DBGOTOP())

		If dbSeek( xFilial("DCU") + cVolume )
			If DCU_STCONF == "2"
				lRet := .F.
				WMSVTAviso("Problema","Volume ja foi encerrado!")
			EndIf
		Else
			lRet := .F.
			WMSVTAviso("Problema","Volume nao encontrado!")
		EndIf
	EndIf

	// Verifica se existem caracteres especiais
    If lRet .And. !WmsVlStr(cVolume)
		lRet := .F.
    EndIf

    If !lRet
		VtKeyboard( Chr(20) )
    EndIf

	RestArea( aAreaAnt )

Return( lRet )

//----------------------------------------------------------
// KLLV081Inf
// Tela de informações da montagem de volume
//----------------------------------------------------------
Static Function KLLV081Inf(cPedido,cVolume,cCodMnt)

	Local ckey09   := VTDescKey(09)
	Local ckey24   := VTDescKey(24)
	Local bkey09   := VTSetKey(09)
	Local bkey24   := VTSetKey(24)
	Local aSave    := VTSave()
	Local aTemp    := {}
	Local aTemp2   := {}
	Local nPos     := 1
	Local nPos2    := 1

	aTemp := WMSV081Lb1(cPedido,cVolume,cCodMnt)
    While .T.
		VtClear()
		WMSVTCabec( , .F., .F., .T.)
		nPos := VTaBrowse(1,,,,{"Volume","Operador"},aTemp,{10,15},,nPos)  // Volume // Operador
        If VTLastkey() == 27
			Exit
        EndIf

		aTemp2:= WMSV081Lb2(aTemp[nPos,1])
		WMSVTCabec("Vol." + aTemp[nPos,1], .F., .F., .T.) // Vol. "
		nPos2 := VTaBrowse(1,,,,{"Produto","Qtde.","Descrição","Descrição"},aTemp2,{15,15,20,20},,nPos2) // Produto // Qtde. // Descrição // Descrição
    EndDo
	VtRestore(,,,,aSave)

	// Restaura Tecla
	VTSetKey(09,bKey09, cKey09)
	VTSetKey(24,bKey24, cKey24)

Return( Nil )
//----------------------------------------------------------
// WMSV081Lb1
// Carrega em um array os volumes e operadores da carga/pedido, ou
// somente do pedido, dependendo da forma como está sendo montado o volume
//----------------------------------------------------------
Static Function WMSV081Lb1(cPedido,cVolume,cCodMnt)

	Local aLbx1   := {}
	Local cNomOpe := ""
	Local cSeek   := ""

	DCV->( dbSetOrder(3) )// DCV_FILIAL+DCV_CODMNT+DCV_CARGA+DCV_PEDIDO+DCV_CODVOL
	DCV->(DBGOTOP())
	
	DCV->( dbSeek( cSeek := xFilial('DCV')+ cCodMnt + Space(6) + cPedido ) )

    Do While DCV->(!Eof()) .And. DCV->(DCV_FILIAL+DCV_CODMNT+DCV_CARGA+DCV_PEDIDO) == cSeek
		cNomOpe := Posicione('DCD',1,xFilial('DCD')+DCV->DCV_CODOPE,'DCD_NOMFUN')
        If aScan(aLbx1, {|x| x[1]+x[2] == DCV->DCV_CODVOL+cNomOpe}) == 0
			AAdd(aLbx1,{DCV->DCV_CODVOL,cNomOpe})
        EndIf
		DCV->(dbSkip())
    EndDo

    If Empty(aLbx1)
		aLbx1:= {{Space(15),Space(20)}}
    EndIf

Return( aLbx1 )
//----------------------------------------------------------
// WMSV081Lb2
// Carrega em um array os produtos, quantidades e a descrição
// dos produtos contidos em um volume
//----------------------------------------------------------
Static Function WMSV081Lb2(cVolume)

	Local aLbx2 := {}
	Local cQuery := ""
	Local cAliasDCV := ""

	cQuery := " SELECT DCV_CODPRO,"
	cQuery +=        " DCV_CARGA,"
	cQuery +=        " DCV_PEDIDO,"
	cQuery +=        " DCV_QUANT"
	cQuery +=   " FROM "+RetSqlName("DCV")
	cQuery +=  " WHERE DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=    " AND DCV_CODVOL = '"+cVolume+"'"
	cQuery +=    " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)

	cAliasDCV := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)

    Do While (cAliasDCV)->(!Eof())

		SB1->(dbSeek(xFilial('SB1')+(cAliasDCV)->DCV_CODPRO))

		aAdd(aLbx2,{(cAliasDCV)->DCV_CODPRO,;
					Str((cAliasDCV)->DCV_QUANT,15,2),;
					Subs(SB1->B1_DESC,01,20),;
					Subs(SB1->B1_DESC,21,20)})
		(cAliasDCV)->(dbSkip())
    EndDo

    If Empty(aLbx2)
		aLbx2:= {{Space(15),0,"",""}}
    EndIf

Return( aLbx2 )

// Verifica se foram criados registros na DCT e elimina os mesmos (fora do padrão KLL)
// Ajusta a quantidade separada para a DCS
Static Function LimpaDCT(cPedido)

	Local cQuery := ""

	cQuery := "UPDATE "+ RetSqlName("DCT")
	cQuery += " SET D_E_L_E_T_ = '*' "
	cQuery += " WHERE DCT_FILIAL = '"+ xFilial("DCT") +"' "
	cQuery += "   AND DCT_PEDIDO = '"+ cPedido +"' "
	cQuery += "   AND DCT_KLL = ' ' "
	cQuery += "   AND D_E_L_E_T_ = ' '"

	TcSqlExec( cQuery )
	TcSqlExec("COMMIT")

	cQuery := "UPDATE "+ RetSqlName("DCS")
	cQuery += " SET DCS_QTSEPA = DCS_QTORIG "
	cQuery += " WHERE DCS_FILIAL = '"+ xFilial("DCS") +"' "
	cQuery += "   AND DCS_PEDIDO = '"+ cPedido +"' "
	cQuery += "   AND DCS_KLL = '1' "
	cQuery += "   AND DCS_QTSEPA > DCS_QTORIG "
	cQuery += "   AND D_E_L_E_T_ = ' '"

	TcSqlExec( cQuery )
	TcSqlExec("COMMIT")

Return( Nil )
