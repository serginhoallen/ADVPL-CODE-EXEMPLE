#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} WV073FCR
Ponto de entrada ao final da rotina de conferência de entrada nos coletores

@author  Jean Rehermann - Solutio IT
@since   2019-06-25
@version P12

@return _lRet = .T. ou .F.
/*/

User Function WV073FCR()

	Local cDocto   := PARAMIXB[ 1 ]
	Local cSerie   := PARAMIXB[ 2 ]
	Local lDiverge := PARAMIXB[ 3 ]
	Local cForn    := SDB->DB_CLIFOR
	Local cLoja    := SDB->DB_LOJA
	Local cOrig    := SDB->DB_ORIGEM
	Local cQuery   := ""
	Local cAlias   := ""
	Local cChave   := ""
	Local lRet     := .T.
	Local lTransf  := .T.
	Local _nRecSDB := 0

	// Variáveis para o controle do QIE
	Local cForNFO := ""
	Local cLojNFO := ""
	Local cPedNFO := ""
	Local cDocNFO := ""
	Local cSerNFO := ""
	Local cTipNFO := ""
	Local cIPCNFO := ""
	Local nQtdOri := 0
	Local cItemNF := ""
	Local cDocEnt := ""
	Local dNotFis := CtoD("//")
	Local nPreco  := 0
	Local cNumSD7  := ''
	Local aAreaSD5 := {}
	Local aAreaSC7 := {}
	Local aAreaSD7 := {}
	Local cLotCtlQie := ''
	Local cNumLotQie := ''
	Local lEmissao   := GetMv("MV_QDTNFIM") //Indica se a Revisao do Produto sera verificada pela data de Emissao da Nota Fiscal
	Local lTemSA5    := .t.

	//Envia e-mail da divergência
	if lDiverge
		cArquivo := "RF"+ALLTRIM(cDocto)+".LOG"
		xDivMail(cArquivo)
		Return
	endif

	Begin Transaction

		// Tratamento para item do SD1
		If cOrig == "SD1"

			cQuery := "SELECT SD1.R_E_C_N_O_ RECD1, SDB.R_E_C_N_O_ RECDB"
			cQuery += " FROM "+ RetSqlName("SDB") +" SDB"
			cQuery += " INNER JOIN "+ RetSqlName("SD1") +" SD1"
			cQuery += " ON D1_FILIAL = DB_FILIAL"
			cQuery += " AND D1_DOC = DB_DOC"
			cQuery += " AND D1_SERIE = DB_SERIE"
			cQuery += " AND D1_FORNECE = DB_CLIFOR"
			cQuery += " AND D1_LOJA = DB_LOJA"
			cQuery += " AND D1_NUMSEQ = DB_NUMSEQ"
			cQuery += " WHERE SDB.D_E_L_E_T_ = ' '"
			cQuery += "   AND SD1.D_E_L_E_T_ = ' '"
			cQuery += "   AND DB_FILIAL  = '"+ xFilial("SDB") +"'"
			cQuery += "   AND DB_ATIVID  = '022'"
			cQuery += "   AND DB_STATUS  = '1'"
			cQuery += "   AND DB_QTDERRO = '  '"
			cQuery += "   AND DB_ESTORNO = ' '"
			cQuery += "   AND DB_SERVIC  = '800'"
			cQuery += "   AND DB_ATUEST  = 'N'"
			cQuery += "   AND DB_LOCAL   = '10'"
			cQuery += "   AND DB_CLIFOR  = '"+ cForn +"'"
			cQuery += "   AND DB_LOJA    = '"+ cLoja +"'"
			cQuery += "   AND DB_DOC     = '"+ cDocto +"'"
			cQuery += "   AND DB_SERIE   = '"+ cSerie +"'"

			TCQuery cQuery New Alias ( cAlias := GetNextAlias() )

			While !(cAlias)->( Eof() )

				// Faz a distribuição antes de transferir

				// Posiciona SD1
				SD1->( dbGoTo( (cAlias)->RECD1 ) )
				// Posiciona no SB1 para verificar se é do tipo CQ
				SB1->( dbSetOrder(1) )
				SB1->( dbSeek( xFilial("SB1") + SD1->D1_COD ) )
				// Posiciona SDB
				SDB->( dbGoTo( (cAlias)->RECDB ) )
				// Posiciona SF1
				SF1->( dbSetOrder(1) )
				SF1->( dbSeek( xFilial("SF1") + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA ) )
				// Posiciona SA5
				SA5->( DbSetOrder(2) ) //A5_FILIAL+A5_PRODUTO+A5_FORNECE+A5_LOJA
				lTemSA5 := SA5->( dBSeek( xFilial("SA5") + SD1->D1_COD + SD1->D1_FORNECE + SD1->D1_LOJA) )
				// Verifica Revisao do Produto
				cRevi := QA_UltRevEsp(SD1->D1_COD,If(lEmissao,SD1->D1_EMISSAO, SD1->D1_DTDIGIT),.F.,,"QIE") //Produto+Data de Entrada
				If Empty(cRevi)

					QE6->( dbSetOrder(3) )
					If !QE6->( dbSeek( xFilial("QE6") + SB1->B1_COD ) )
						cChave := QA_NewChave(,"QE6",2)
						dbSelectArea("QE6")
						RecLock("QE6",.T.)
						QE6->QE6_FILIAL := xFilial("QE6")
						QE6->QE6_PRODUT := SB1->B1_COD
						QE6->QE6_REVI   := "00"
						QE6->QE6_REVINV := "YY"
						QE6->QE6_DESCPO := SB1->B1_DESC
						QE6->QE6_TIPO   := SB1->B1_TIPO
						QE6->QE6_DTCAD  := dDataBase
						QE6->QE6_DTINI  := IIF(!lEmissao,SD1->D1_EMISSAO, SD1->D1_DTDIGIT)
						// Alterado em 14.04.22 para criar de forma automatica uma primeira revisao com data antiga
						QE6->QE6_DTINI  := CTOD("01/01/2020")
						QE6->QE6_PTOLER := 0
						QE6->QE6_PEDEST := 0
						QE6->QE6_DOCOBR := "N"
						QE6->QE6_SHLF   := 0
						QE6->QE6_UNSHEL := "1"
						QE6->QE6_UNMED1 := SB1->B1_UM
						QE6->QE6_UNAMO1 := SB1->B1_UM
						QE6->QE6_CHAVE  := cChave
						QE6->QE6_SITREV := "0"
						MsUnLock()
						//	dbSelectArea("QE7")
						//	dbSetOrder(1)
						//	If !dbSeek(xFilial("QE7")+cProduto)
						//		dbSelectArea("QE8")
						//		dbSetOrder(1)
						//		If !dbSeek(xFilial("QE8")+cProduto)
						dbSelectArea("QE7")
						RecLock("QE7",.T.)
						QE7_FILIAL := XfILIAL("QE7")
						QE7_PRODUT := SB1->B1_COD
						QE7_REVI   := "00"
						MsUnLock()

						dbSelectArea("QE8")
						RecLock("QE8",.T.)
						QE8_FILIAL := XFILIAL("QE8")
						QE8_PRODUT := SB1->B1_COD
						QUE_REVI   := "00"
						MsUnLock()
					else
						//Procuro o ultimo registro
						// Para corrigir documentos que tiveream erros.
						_nLastRec := 0
						DbSelectArea("QE6")
						Do While !eof() .and. QE6->(QE6_FILIAL+QE6_PRODUT) == (xFilial("QE6") + SB1->B1_COD )
							_nLastRec := QE6->(RECNO())
							QE6->(DBSKIP())
						Enddo
						DbSelectArea("QE6")
						DBGOTO(_nLastRec)
						RecLock("QE6", .F.)
						QE6->QE6_DTINI  := IIF(!lEmissao,SD1->D1_EMISSAO, SD1->D1_DTDIGIT)
						MsUnlock()
					Endif
				Else
					cProduto := SD1->D1_COD+cRevi
					dbSelectArea("QE7")
					dbSetOrder(1)
					If !dbSeek(xFilial("QE7")+cProduto)
						dbSelectArea("QE8")
						dbSetOrder(1)
						If !dbSeek(xFilial("QE8")+cProduto)
							DLVTAviso("ALERTA" ,"Nao existe ensaio p/ult rev prod")
							DLVTAviso("ALERTA" ,"Cadastre ensaios")
							DLVTAviso("ALERTA" ,"Estorne Leituras e Execute novamente o serviço")
							lRet := .F.
							DisarmTransaction()
							Break // Segue para o proximo comando apos o End Transaction
						EndIf
					EndIf
				EndIf
				// Posiciona SDA
				SDA->( dbSetOrder(1) )
				SDA->( dbSeek( xFilial("SDA") + SD1->D1_COD + SD1->D1_LOCAL + SD1->D1_NUMSEQ + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA, .F. ) )

				// Só deve distribuir quando for para qualidade
				If SB1->B1_TIPOCQ <> "Q"
					(cAlias)->( dbSkip() )
					Loop
				Else
					aArea := GetArea()

					IF !lTemSA5
						// Nao tem amarrao Prod x Fnc no SA5, preciso criar,
						// caso contrario o WMSV073 trava
						DbSelectArea("SA5")
						RecLock("SA5", .T.)
						A5_FILIAL  := xFilial("SA5")
						A5_FORNECE := SD1->D1_FORNECE
						A5_LOJA    := SD1->D1_LOJA
						A5_NOMEFOR := Posicione("SA2", 1, xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA, "SA2->A2_NREDUZ")
						A5_PRODUTO := SD1->D1_COD
						A5_NOMPROD := SB1->B1_DESC
						A5_SITU    := "C"  // Exigencia do QIE
						MsUnlock()
					else
						IF Empty(SA5->A5_SITU)
							DbSelectArea("SA5")
							RecLock("SA5", .F.)
							A5_SITU    := "C"  // Exigencia do QIE
							MsUnlock()
						ENDIF
					Endif


					RestArea( aArea )
				EndIf

				// Gera arquivo de Movimento no SDB
				CriaSDB( SD1->D1_COD,SD1->D1_LOCAL,SD1->D1_QUANT,SD1->D1_ENDER,'',SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,SF1->F1_TIPO,'SD1',dDataBase,SD1->D1_LOTECTL,'',SD1->D1_NUMSEQ,'499','D',SD1->D1_ITEM,.F.,0,ConvUm(SD1->D1_COD,SD1->D1_QUANT,0,2) )

				// Atualiza o Saldo no SDA
				RecLock('SDA', .F.)
				SDA->DA_SALDO   := (SDA->DA_SALDO   - SDB->DB_QUANT   )
				SDA->DA_EMPENHO := (SDA->DA_EMPENHO - SDB->DB_EMPENHO )
				SDA->DA_QTSEGUM := (SDA->DA_QTSEGUM - SDB->DB_QTSEGUM )
				SDA->DA_EMP2    := (SDA->DA_EMP2    - SDB->DB_EMP2    )
				MsUnlock()

<<<<<<< .mine
			// Baixa Saldo a Classificar no SB2
			SB2->( dbSetOrder(1) )
			SB2->( MsSeek( xFilial("SB2") + SDA->DA_PRODUTO + SDA->DA_LOCAL ) )
			RecLock('SB2', .F.)
				SB2->B2_QACLASS := ( SB2->B2_QACLASS - SDB->DB_QUANT )
			MsUnlock()

			// Baixa Saldo Empenhado (Ref. ao Saldo a Classificar) no SB8
			If Rastro( SDA->DA_PRODUTO )
				dbSelectArea('SB8')
				dbSetOrder(3)
 				If Rastro( SDA->DA_PRODUTO, 'S' )
					If dbSeek( cSeek := xFilial('SB8') + SDA->DA_PRODUTO + SDA->DA_LOCAL + SDA->DA_LOTECTL + SDA->DA_NUMLOTE, .F. )
						RecLock('SB8', .F.)
							Replace B8_QACLASS With ( B8_QACLASS-SDB->DB_QUANT )
							Replace B8_QACLAS2 With ( B8_QACLAS2-SDB->DB_QTSEGUM )
						MsUnlock()
					EndIf
				Else
					nEmpenho := SDB->DB_QUANT
					nEmpenh2 := SDB->DB_QTSEGUM

					dbSeek(cSeek:=xFilial('SB8')+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_LOTECTL, .T.)

					Do While !Eof() .And. QtdComp(nEmpenho) > QtdComp(0) .And. cSeek == SB8->B8_FILIAL + SB8->B8_PRODUTO + SB8->B8_LOCAL + SB8->B8_LOTECTL

						If QtdComp( nBaixa := If( QtdComp(B8_QACLASS) < QtdComp(nEmpenho), B8_QACLASS, nEmpenho ) ) > QtdComp(0)
							nBaixa2 := If( QtdComp(B8_QACLAS2) < QtdComp(nEmpenh2), B8_QACLAS2, nEmpenh2 )
							Reclock('SB8', .F.)
								Replace B8_QACLASS With (B8_QACLASS-nBaixa)
								Replace B8_QACLAS2 With (B8_QACLAS2-nBaixa2)
							MsUnlock()
							nEmpenho -= nBaixa
						EndIf

						dbSkip()
					EndDo
				EndIf
			EndIf

			// Gera o saldo no endereço inicial da entrada
			GravaSBF('SDB')

			// Antes de movimentar verifica se existe a SB2 para o produto no local 98
			SB2->( dbSetOrder(1) )
			If !(SB2->( MsSeek( xFilial("SB2") + SD1->D1_COD + "98" ) ))
				CriaSB2(SD1->D1_COD,"98")
			EndIf

			// Efetua a movimentação de requisição na entrada e de devolução na qualidade
			lTransf := WTrfCQ73( SD1->D1_COD, SD1->D1_LOCAL, "ENTRADAALMOX", SD1->D1_LOTECTL, "98", "QUALIDADE", SD1->D1_LOTECTL, SD1->D1_QUANT, SD1->D1_CUSTO )

			// Se efetuou a movimentação com sucesso segue com o processo
			If lTransf

				// Posiciona SDA para endereçar para a QUALIDADE
				SDA->( dbSetOrder(1) )
				SDA->( dbSeek( xFilial("SDA") + SD3->D3_COD + SD3->D3_LOCAL + SD3->D3_NUMSEQ + SD3->D3_DOC, .F. ) )

				// Gera arquivo de Movimento no SDB referente movimento de devolução para o CQ
				CriaSDB( SD3->D3_COD,SD3->D3_LOCAL,SD3->D3_QUANT,"QUALIDADE",'',SD3->D3_DOC,"","","","",'SD3',dDataBase,SD3->D3_LOTECTL,'',SD3->D3_NUMSEQ,'499','D',SD1->D1_ITEM,.F.,0,ConvUm(SD3->D3_COD,SD3->D3_QUANT,0,2) )

				// Atualiza o Saldo no SDA
				RecLock('SDA', .F.)
					SDA->DA_SALDO   := ( SDA->DA_SALDO   - SDB->DB_QUANT   )
					SDA->DA_EMPENHO := ( SDA->DA_EMPENHO - SDB->DB_EMPENHO )
					SDA->DA_QTSEGUM := ( SDA->DA_QTSEGUM - SDB->DB_QTSEGUM )
					SDA->DA_EMP2    := ( SDA->DA_EMP2    - SDB->DB_EMP2    )
				SDA->( MsUnlock() )

||||||| .r352
			// Baixa Saldo a Classificar no SB2
			SB2->( dbSetOrder(1) )
			SB2->( MsSeek( xFilial("SB2") + SDA->DA_PRODUTO + SDA->DA_LOCAL ) )
			RecLock('SB2', .F.)
				SB2->B2_QACLASS := ( SB2->B2_QACLASS - SDB->DB_QUANT )
			MsUnlock()

			// Baixa Saldo Empenhado (Ref. ao Saldo a Classificar) no SB8
			If Rastro( SDA->DA_PRODUTO )
				dbSelectArea('SB8')
				dbSetOrder(3)
				If Rastro( SDA->DA_PRODUTO, 'S' )
					If dbSeek( cSeek := xFilial('SB8') + SDA->DA_PRODUTO + SDA->DA_LOCAL + SDA->DA_LOTECTL + SDA->DA_NUMLOTE, .F. )
						RecLock('SB8', .F.)
							Replace B8_QACLASS With ( B8_QACLASS-SDB->DB_QUANT )
							Replace B8_QACLAS2 With ( B8_QACLAS2-SDB->DB_QTSEGUM )
						MsUnlock()
					EndIf
				Else
					nEmpenho := SDB->DB_QUANT
					nEmpenh2 := SDB->DB_QTSEGUM

					dbSeek(cSeek:=xFilial('SB8')+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_LOTECTL, .T.)

					Do While !Eof() .And. QtdComp(nEmpenho) > QtdComp(0) .And. cSeek == SB8->B8_FILIAL + SB8->B8_PRODUTO + SB8->B8_LOCAL + SB8->B8_LOTECTL

						If QtdComp( nBaixa := If( QtdComp(B8_QACLASS) < QtdComp(nEmpenho), B8_QACLASS, nEmpenho ) ) > QtdComp(0)
							nBaixa2 := If( QtdComp(B8_QACLAS2) < QtdComp(nEmpenh2), B8_QACLAS2, nEmpenh2 )
							Reclock('SB8', .F.)
								Replace B8_QACLASS With (B8_QACLASS-nBaixa)
								Replace B8_QACLAS2 With (B8_QACLAS2-nBaixa2)
							MsUnlock()
							nEmpenho -= nBaixa
						EndIf

						dbSkip()
					EndDo
				EndIf
			EndIf

			// Gera o saldo no endereço inicial da entrada
			GravaSBF('SDB')

			// Antes de movimentar verifica se existe a SB2 para o produto no local 98
			SB2->( dbSetOrder(1) )
			If !(SB2->( MsSeek( xFilial("SB2") + SD1->D1_COD + "98" ) ))
				CriaSB2(SD1->D1_COD,"98")
			EndIf

			// Efetua a movimentação de requisição na entrada e de devolução na qualidade
			lTransf := WTrfCQ73( SD1->D1_COD, SD1->D1_LOCAL, "ENTRADAALMOX", SD1->D1_LOTECTL, "98", "QUALIDADE", SD1->D1_LOTECTL, SD1->D1_QUANT, SD1->D1_CUSTO )

			// Se efetuou a movimentação com sucesso segue com o processo
			If lTransf

				// Posiciona SDA para endereçar para a QUALIDADE
				SDA->( dbSetOrder(1) )
				SDA->( dbSeek( xFilial("SDA") + SD3->D3_COD + SD3->D3_LOCAL + SD3->D3_NUMSEQ + SD3->D3_DOC, .F. ) )

				// Gera arquivo de Movimento no SDB referente movimento de devolução para o CQ
				CriaSDB( SD3->D3_COD,SD3->D3_LOCAL,SD3->D3_QUANT,"QUALIDADE",'',SD3->D3_DOC,"","","","",'SD3',dDataBase,SD3->D3_LOTECTL,'',SD3->D3_NUMSEQ,'499','D',SD1->D1_ITEM,.F.,0,ConvUm(SD3->D3_COD,SD3->D3_QUANT,0,2) )

				// Atualiza o Saldo no SDA
				RecLock('SDA', .F.)
					SDA->DA_SALDO   := ( SDA->DA_SALDO   - SDB->DB_QUANT   )
					SDA->DA_EMPENHO := ( SDA->DA_EMPENHO - SDB->DB_EMPENHO )
					SDA->DA_QTSEGUM := ( SDA->DA_QTSEGUM - SDB->DB_QTSEGUM )
					SDA->DA_EMP2    := ( SDA->DA_EMP2    - SDB->DB_EMP2    )
				SDA->( MsUnlock() )

=======
>>>>>>> .r392
				// Baixa Saldo a Classificar no SB2
				SB2->( dbSetOrder(1) )
				SB2->( MsSeek( xFilial("SB2") + SDA->DA_PRODUTO + SDA->DA_LOCAL ) )
				RecLock('SB2', .F.)
				SB2->B2_QACLASS := ( SB2->B2_QACLASS - SDB->DB_QUANT )
				MsUnlock()

				// Baixa Saldo Empenhado (Ref. ao Saldo a Classificar) no SB8
				If Rastro( SDA->DA_PRODUTO )
					dbSelectArea('SB8')
					dbSetOrder(3)
					If Rastro( SDA->DA_PRODUTO, 'S' )
						If dbSeek( cSeek := xFilial('SB8') + SDA->DA_PRODUTO + SDA->DA_LOCAL + SDA->DA_LOTECTL + SDA->DA_NUMLOTE, .F. )
							RecLock('SB8', .F.)
							Replace B8_QACLASS With ( B8_QACLASS-SDB->DB_QUANT )
							Replace B8_QACLAS2 With ( B8_QACLAS2-SDB->DB_QTSEGUM )
							MsUnlock()
						EndIf
					Else
						nEmpenho := SDB->DB_QUANT
						nEmpenh2 := SDB->DB_QTSEGUM

						dbSeek(cSeek:=xFilial('SB8')+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_LOTECTL, .T.)

						Do While !Eof() .And. QtdComp(nEmpenho) > QtdComp(0) .And. cSeek == SB8->B8_FILIAL + SB8->B8_PRODUTO + SB8->B8_LOCAL + SB8->B8_LOTECTL

							If QtdComp( nBaixa := If( QtdComp(B8_QACLASS) < QtdComp(nEmpenho), B8_QACLASS, nEmpenho ) ) > QtdComp(0)
								nBaixa2 := If( QtdComp(B8_QACLAS2) < QtdComp(nEmpenh2), B8_QACLAS2, nEmpenh2 )
								Reclock('SB8', .F.)
								Replace B8_QACLASS With (B8_QACLASS-nBaixa)
								Replace B8_QACLAS2 With (B8_QACLAS2-nBaixa2)
								MsUnlock()
								nEmpenho -= nBaixa
							EndIf

							dbSkip()
						EndDo
					EndIf
				EndIf

				// Gera o saldo no endereço inicial da entrada
				GravaSBF('SDB')

				// Antes de movimentar verifica se existe a SB2 para o produto no local 98
				SB2->( dbSetOrder(1) )
				If !(SB2->( MsSeek( xFilial("SB2") + SD1->D1_COD + "98" ) ))
					CriaSB2(SD1->D1_COD,"98")
				EndIf

				// Efetua a movimentação de requisição na entrada e de devolução na qualidade
				lTransf := WTrfCQ73( SD1->D1_COD, SD1->D1_LOCAL, "ENTRADAALMOX", SD1->D1_LOTECTL, "98", "QUALIDADE", SD1->D1_LOTECTL, SD1->D1_QUANT, SD1->D1_CUSTO )

				// Se efetuou a movimentação com sucesso segue com o processo
				If lTransf

					// Posiciona SDA para endereçar para a QUALIDADE
					SDA->( dbSetOrder(1) )
					SDA->( dbSeek( xFilial("SDA") + SD3->D3_COD + SD3->D3_LOCAL + SD3->D3_NUMSEQ + SD3->D3_DOC, .F. ) )

					// Gera arquivo de Movimento no SDB referente movimento de devolução para o CQ
					CriaSDB( SD3->D3_COD,SD3->D3_LOCAL,SD3->D3_QUANT,"QUALIDADE",'',SD3->D3_DOC,"","","","",'SD3',dDataBase,SD3->D3_LOTECTL,'',SD3->D3_NUMSEQ,'499','D',SD1->D1_ITEM,.F.,0,ConvUm(SD3->D3_COD,SD3->D3_QUANT,0,2) )

					// Atualiza o Saldo no SDA
					RecLock('SDA', .F.)
					SDA->DA_SALDO   := ( SDA->DA_SALDO   - SDB->DB_QUANT   )
					SDA->DA_EMPENHO := ( SDA->DA_EMPENHO - SDB->DB_EMPENHO )
					SDA->DA_QTSEGUM := ( SDA->DA_QTSEGUM - SDB->DB_QTSEGUM )
					SDA->DA_EMP2    := ( SDA->DA_EMP2    - SDB->DB_EMP2    )
					SDA->( MsUnlock() )

					// Baixa Saldo a Classificar no SB2
					SB2->( dbSetOrder(1) )
					SB2->( MsSeek( xFilial("SB2") + SDA->DA_PRODUTO + SDA->DA_LOCAL ) )
					RecLock('SB2', .F.)
					SB2->B2_QACLASS := ( SB2->B2_QACLASS - SDB->DB_QUANT )
					SB2->( MsUnlock() )

					// Baixa Saldo Empenhado (Ref. ao Saldo a Classificar) no SB8
					If Rastro( SDA->DA_PRODUTO )
						dbSelectArea('SB8')
						dbSetOrder(3)
						If Rastro( SDA->DA_PRODUTO, 'S' )
							If dbSeek( cSeek := xFilial('SB8') + SDA->DA_PRODUTO + SDA->DA_LOCAL + SDA->DA_LOTECTL + SDA->DA_NUMLOTE, .F. )
								RecLock('SB8', .F.)
								Replace B8_QACLASS With ( B8_QACLASS-SDB->DB_QUANT )
								Replace B8_QACLAS2 With ( B8_QACLAS2-SDB->DB_QTSEGUM )
								MsUnlock()
							EndIf
						Else
							nEmpenho := SDB->DB_QUANT
							nEmpenh2 := SDB->DB_QTSEGUM

							dbSeek(cSeek:=xFilial('SB8')+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_LOTECTL, .T.)

							Do While !Eof() .And. QtdComp(nEmpenho) > QtdComp(0) .And. cSeek == SB8->B8_FILIAL + SB8->B8_PRODUTO + SB8->B8_LOCAL + SB8->B8_LOTECTL

								If QtdComp( nBaixa := If( QtdComp(B8_QACLASS) < QtdComp(nEmpenho), B8_QACLASS, nEmpenho ) ) > QtdComp(0)
									nBaixa2 := If( QtdComp(B8_QACLAS2) < QtdComp(nEmpenh2), B8_QACLAS2, nEmpenh2 )
									Reclock('SB8', .F.)
									Replace B8_QACLASS With (B8_QACLASS-nBaixa)
									Replace B8_QACLAS2 With (B8_QACLAS2-nBaixa2)
									MsUnlock()
									nEmpenho -= nBaixa
								EndIf

								dbSkip()
							EndDo
						EndIf
					EndIf

					// Gera o saldo no endereço da QUALIDADE
					GravaSBF('SDB')

					// Posiciona SD1
					SD1->( dbGoTo( (cAlias)->RECD1 ) )

					cForNFO := SD1->D1_FORNECE
					cLojNFO := SD1->D1_LOJA
					cPedNFO := SD1->D1_PEDIDO
					cDocNFO := SD1->D1_DOC
					cSerNFO := SD1->D1_SERIE
					cTipNFO := SD1->D1_TIPO
					cIPCNFO := SD1->D1_ITEMPC
					nQtdOri := SD1->D1_QUANT
					cItemNF := SD1->D1_ITEM
					cDocEnt := SD1->D1_LOTEFOR
					dNotFis := SD1->D1_EMISSAO
					nPreco  := SD1->D1_VUNIT

					nAtraso    := 0
					aAreaSC7 := SC7->( GetArea() )
					SC7->( dbSetOrder(1) )
					If SC7->( dbSeek( xFilial('SC7') + cPedNFO + cIPCNFO, .F. ) )
						nAtraso := SD1->D1_DTDIGIT - SC7->C7_DATPRF
					EndIf
					SC7->( dbSetOrder( aAreaSC7[2] ) )
					SC7->( dbGoto( aAreaSC7[3] ) )

					// Posiciona o Registro do SD5, para envio do LOTECTL+NUMLOTE a qAtuMatQie()
					cLotCtlQie := ''
					cNumLotQie := ''
					If Rastro( SD1->D1_COD, "L" ) .Or. Rastro( SD1->D1_COD, "S" )
						aAreaSD5 := SD5->( GetArea() )
						SD5->( dbSetOrder(3) )
						If SD5->( dbSeek( xFilial('SD5') + SD1->D1_NUMSEQ + SD1->D1_COD + SD1->D1_LOCAL + SD1->D1_LOTECTL, .F. ) )
							cLotCtlQie := SD5->D5_LOTECTL
							cNumLotQie := SD5->D5_NUMLOTE
						EndIf
						SD5->( dbSetOrder( aAreaSD5[2] ) )
						SD5->( dbGoto( aAreaSD5[3] ) )
					EndIf

					// Cria o registro na SD7 baseado no item do documento de entrada
					lTransf := fGeraCQ0('SD1', SD1->D1_COD, 'CP')

					// Posiciona o Registro do SD7, para envio do NUMERO ao qAtuMatQie()
					aAreaSD7 := SD7->( GetArea() )
					SD7->( dbSetOrder(3) )
					If SD7->( dbSeek( xFilial('SD7') + SD1->D1_COD + SD1->D1_NUMSEQ, .F. ) )
						cNumSD7 := SD7->D7_NUMERO
					EndIf
					SD7->( dbSetOrder( aAreaSD7[2] ) )
					SD7->( dbGoto( aAreaSD7[3] ) )

					//³ Grava os dados referentes ao Inspecao de Entradas (SIGAQIE)  ³
					aEnvCele := {cDocNFO				,; //Numero da Nota Fiscal
					cSerNFO							,; //Serie da Nota Fiscal
					cTipNFO 						,; //Tipo da Nota Fiscal
					dNotFis							,; //Data de Emissao da Nota Fiscal
					SD1->D1_EMISSAO					,; //Data de Entrada da Nota Fiscal
					"CP"							,; //Tipo de Documento
					cItemNF							,; //Item da Nota Fiscal
					Space(TamSX3("D1_REMITO")[1])	,; //Numero do Remito (Localizacoes)
					cPedNFO							,; //Numero do Pedido de Compra
					cIPCNFO							,; //Item do Pedido de Compra
					cForNFO							,; //Codigo Fornecedor/Cliente
					cLojNFO							,; //Loja Fornecedor/Cliente
					cDocEnt							,; //Numero do Lote do Fornecedor
					Space(6)						,; //Codigo do Solicitante
					SD1->D1_COD						,; //Codigo do Produto
					SD1->D1_LOCAL					,; //Local Origem
					cLotCtlQie						,; //Numero do Lote
					cNumLotQie						,; //Sequencia do Sub-Lote
					SD1->D1_NUMSEQ					,; //Numero Sequencial
					cNumSD7							,; //Numero do CQ
					nQtdOri							,; //Quantidade
					nPreco							,; //Preco
					nAtraso							,; //Dias de atraso
					SD1->D1_TES						,; //TES
					AllTrim(FunName())				,; //Origem
					" "								,; //Origem TXT
					PadR(nQtdOri,15)}				   //Tamanho do lote original

					// Realiza a integracao Materiais x Inspecao de Entradas
					aRecCele := qAtuMatQie( aEnvCele, 1 )

<<<<<<< .mine
				// Liberação Automatica (FREE-PASS) - Parametrizada no SigaQIE
				If aRecCele[1] == 'C' .or. aRecCele[1] =='L'
				   // Liberar totalmente a movimentario no SD7 com Free-Pass
				   // -------------------------------------------------
                   // Leef - Machado - CH 61921 - 20/01/23
                   // correções:
                   // salvei e recuperei áreas antes e depois da função
                   // complementei o parametro 11 que estava faltando.
                   // posicionei SD3 para PegaCMD3().
                   // -------------------------------------------------
				   aAreaSD1 := SD1->(GetArea())
			       aAreaSD7 := SD7->(GetArea())
				   aAreaSD3 := SD3->(GetArea())
				   dbSelectArea("SD3")
				   dbSetOrder(3) //D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ
				   dbseek(xFilial("SD3")+SD7->D7_PRODUTO+SD7->D7_LOCAL+SD7->D7_NUMSEQ)
				   aMov := {}
				   aAdd( aMov, {} )
				   /*
				   aAdd( aMov[Len(aMov)], 1 )
			   	   aAdd( aMov[Len(aMov)], SD7->D7_SALDO )
				   aAdd( aMov[Len(aMov)], SD7->D7_LOCDEST )
				   aAdd( aMov[Len(aMov)], SD7->D7_DATA )
				   aAdd( aMov[Len(aMov)], '' )                                     ate 20/01/23
				   aAdd( aMov[Len(aMov)], '' )
				   aAdd( aMov[Len(aMov)], aRecCele[2] )
				   aAdd( aMov[Len(aMov)], SD7->D7_QTSEGUM )
				   aAdd( aMov[Len(aMov)], '' )
				   aAdd( aMov[Len(aMov)], '' )
				   fGravaCQ( SD7->D7_PRODUTO, SD7->D7_NUMERO, .F., aMov, PegaCMD3() )
				   */
   				   aAdd( aMov[1], 1 )               //  1 Tipo da Movimentacao (1=libera/2=Rejeita)
				   aAdd( aMov[1], SD7->D7_SALDO )   //  2 Quantidade a ser movimentada
				   aAdd( aMov[1], SD7->D7_LOCDEST ) //  3 Local de Destino da Movimentacao
				   aAdd( aMov[1], SD7->D7_DATA )    //  4 Data da Movimentacao
				   aAdd( aMov[1], '' )              //  5 X = Estornado
				   aAdd( aMov[1], '' )              //  6 Motivo da Rejeicao
				   aAdd( aMov[1], aRecCele[2] )     //  7 Observacao
				   aAdd( aMov[1], SD7->D7_QTSEGUM ) //  8 Quantidade na 2a Unidade de Medida
				   aAdd( aMov[1], '' )              //  9 Endereco
				   aAdd( aMov[1], '' )              // 10 Numero de Serie
				   aAdd( aMov[1], '' )              // 11 Servico
                   aCM := PegaCMD3()
				   fGravaCQ( SD7->D7_PRODUTO, SD7->D7_NUMERO, .F., aMov, aCM )
                   RestArea(aAreaSD1)
			       RestArea(aAreaSD7)
				   RestArea(aAreaSD3)
				EndIf
||||||| .r352
				// Liberação Automatica (FREE-PASS) - Parametrizada no SigaQIE
				If aRecCele[1] == 'C' .or. aRecCele[1] =='L'
					// Liberar totalmente a movimenta‡Æo no SD7 com Free-Pass
					aMov := {}
					aAdd( aMov, {} )
					aAdd( aMov[Len(aMov)], 1 )
					aAdd( aMov[Len(aMov)], SD7->D7_SALDO )
					aAdd( aMov[Len(aMov)], SD7->D7_LOCDEST )
					aAdd( aMov[Len(aMov)], SD7->D7_DATA )
					aAdd( aMov[Len(aMov)], '' )
					aAdd( aMov[Len(aMov)], '' )
					aAdd( aMov[Len(aMov)], aRecCele[2] )
					aAdd( aMov[Len(aMov)], SD7->D7_QTSEGUM )
					aAdd( aMov[Len(aMov)], '' )
					aAdd( aMov[Len(aMov)], '' )
					fGravaCQ( SD7->D7_PRODUTO, SD7->D7_NUMERO, .F., aMov, PegaCMD3() )
				EndIf
=======
					// Liberação Automatica (FREE-PASS) - Parametrizada no SigaQIE
					If aRecCele[1] == 'C' .or. aRecCele[1] =='L'
						// Liberar totalmente a movimenta‡Æo no SD7 com Free-Pass
						aMov := {}
						aAdd( aMov, {} )
						aAdd( aMov[Len(aMov)], 1 )
						aAdd( aMov[Len(aMov)], SD7->D7_SALDO )
						aAdd( aMov[Len(aMov)], SD7->D7_LOCDEST )
						aAdd( aMov[Len(aMov)], SD7->D7_DATA )
						aAdd( aMov[Len(aMov)], '' )
						aAdd( aMov[Len(aMov)], '' )
						aAdd( aMov[Len(aMov)], aRecCele[2] )
						aAdd( aMov[Len(aMov)], SD7->D7_QTSEGUM )
						aAdd( aMov[Len(aMov)], '' )
						aAdd( aMov[Len(aMov)], '' )
						fGravaCQ( SD7->D7_PRODUTO, SD7->D7_NUMERO, .F., aMov, PegaCMD3() )
					EndIf
>>>>>>> .r392

					// Posiciona SDB
					SDB->( dbGoTo( (cAlias)->RECDB ) )

					RecLock("SDB",.F.)
				SDB->DB_QTDERRO := "0"
					SDB->( MsUnLock() )

				Else

					DisarmTransaction()
					Break // Segue para o proximo comando apos o End Transaction

				EndIf

				(cAlias)->( dbSkip() )
			End

			(cAlias)->( DbCloseArea() )

			// Tratamento para apontamento de OP
		Else

			_nRecSDB := SDB->( Recno() )

			If Empty( SDB->DB_QTDERRO )

				SD3->( dbSetOrder(4) )
				SD3->( dbSeek( xFilial("SD3") + SDB->DB_NUMSEQ ) )

				// Faz a distribuição antes de transferir
				A100Distri( SDB->DB_PRODUTO,SDB->DB_LOCAL,SDB->DB_NUMSEQ,SDB->DB_DOC,SDB->DB_SERIE,SDB->DB_CLIFOR,SDB->DB_LOJA,"ENTRADAALMOX",Nil,SDB->DB_QUANT,SDB->DB_LOTECTL,SDB->DB_NUMLOTE,,,, SDB->DB_QUANT )

				// Transferir saldo para o 98
				SDB->( dbGoTo( _nRecSDB ) )
				SD3->( dbSetOrder(4) )
				SD3->( dbSeek( xFilial("SD3") + SDB->DB_NUMSEQ ) )
				lTransf := WTrfCQ73( SD3->D3_COD, SD3->D3_LOCAL, "ENTRADAALMOX", SD3->D3_LOTECTL, "98", "QUALIDADE", SD3->D3_LOTECTL, SD3->D3_QUANT, SD3->D3_CUSTO1 )

				// Cria o movimento na SD7
				If lTransf
					SDB->( dbGoTo( _nRecSDB ) )
					SD3->( dbSetOrder(4) )
					SD3->( dbSeek( xFilial("SD3") + SDB->DB_NUMSEQ ) )
					lTransf := fGeraCQ0( "SD3", SDB->DB_PRODUTO, "PR", SDB->DB_LOCAL )
				EndIf

				If lTransf
					RecLock("SDB",.F.)
					SDB->DB_QTDERRO := "0"
					SDB->( MsUnLock() )
				else
					DisarmTransaction()
					Break // Segue para o proximo comando apos o End Transaction
				EndIf

			EndIf

		EndIf

	End Transaction

Return lRet


//-------------------------------------------------------------------------
/*/{Protheus.doc} WTrfCQ73
Efetua a transferência do almox de entrada para o almox do CQ, ajustando os
saldos em todas as tabelas

@author  Jean Rehermann - Solutio IT
@since   2019-06-25
@version P12

@return _lRet = .T. ou .F. - Se conseguiu realizar a transferência
/*/
//-------------------------------------------------------------------------

Static Function WTrfCQ73( cProduto, cAlmOri, cEndOri, cLoteOri, cAlmDest, cEndDest, cLoteDest, nQtde, nCusto )

	Local cUmedi     := ""
	Local cDocto     := ""
	Local lCusto     := .F.
	Local _aCabSD3   := {}
	Local _aIteSD3   := {}
	Local _lRetR     := .F.
	Local _lRetD     := .F.
	Local dDataValid := dDataBase
	Local cTmReq     := SuperGetMv("ES_TMREQCQ",.F.,"505")
	Local cTmDev     := SuperGetMv("ES_TMDEVCQ",.F.,"017")

	Private lMsErroAuto := .F.

	SB1->( DBSetOrder(1) )
	SB1->( DBSeek( xFilial("SB1") + cProduto ) )

	cUmedi := SB1->B1_UM

	SB8->( DBSetOrder(3) ) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
	SB8->( DBSeek( xFilial("SB8") + SB1->B1_COD + cAlmOri + cLoteOri ) )

	dDataValid := SB8->B8_DTVALID
	cDocto := GetSX8Num('SD3','D3_DOC')

	SF5->( DBSetOrder(1) )
	SF5->( DBSeek( xFilial("SF5") + cTmReq ) )
	lCusto := SF5->F5_VAL == "S"

	aAdd( _aCabSD3, { "D3_DOC"     , cDocto    , Nil } )
	aAdd( _aCabSD3, { "D3_TM"      , cTmReq    , Nil } )
	aAdd( _aCabSD3, { "D3_CC"      , "81601"   , Nil } )
	aAdd( _aCabSD3, { "D3_EMISSAO" , dDataBase , Nil } )

	aAdd( _aIteSD3, { "D3_COD"     , cProduto  , Nil } )
	aAdd( _aIteSD3, { "D3_UM"      , cUmedi    , Nil } )
	aAdd( _aIteSD3, { "D3_QUANT"   , nQtde     , Nil } )
	aAdd( _aIteSD3, { "D3_LOCAL"   , cAlmOri   , Nil } )
	aAdd( _aIteSD3, { "D3_LOTECTL" , cLoteOri  , Nil } )
	aAdd( _aIteSD3, { "D3_LOCALIZ" , cEndOri   , Nil } )
	aAdd( _aIteSD3, { "D3_DTVALID" , dDataValid, Nil } )
	If lCusto
		aAdd( _aIteSD3, { "D3_CUSTO1"  , nCusto    , Nil } )
	EndIf

	MSExecAuto( { | x, y, z | MATA241( x, y, z ) }, _aCabSD3, { _aIteSD3 }, 3 )

	If lMsErroAuto
		If DLVTAviso("AVISO !","Erro REQ CQ. Abrir chamadona TI ",{}) == 1
			//MostraErro()
			RollBackSX8()
		EndIf
	Else
		ConfirmSX8()
		_lRetR := .T. // Requisição realizada na origem
	EndIf

	// Se conseguiu fazer o movimento de requisição, faz então a devolução
	If _lRetR

		_aCabSD3 := {}
		_aIteSD3 := {}
		cDocto := GetSX8Num('SD3','D3_DOC',,1)

		DBSelectArea("SD3")
		DBSetOrder(2) //D3_FILIAL+D3_DOC+D3_COD
		MsSeek(xFilial("SD3")+cDocto)

		While Found()
			If ( __lSx8 )
				ConfirmSx8()
			EndIf
			// Se já existe essa numeração, deverá pegar um novo
			cDocto := GetSX8Num("SD3", "D3_DOC",,1)
			MsSeek(xFilial("SD3")+cDocto)
		EndDo

		SF5->( DBSetOrder(1) )
		SF5->( DBSeek( xFilial("SF5") + cTmDev ) )
		lCusto := SF5->F5_VAL == "S"

		aAdd( _aCabSD3, { "D3_DOC"     , cDocto    , Nil } )
		aAdd( _aCabSD3, { "D3_TM"      , cTmDev    , Nil } )
		aAdd( _aCabSD3, { "D3_CC"      , "81601"   , Nil } )
		aAdd( _aCabSD3, { "D3_EMISSAO" , dDataBase , Nil } )

		aAdd( _aIteSD3, { "D3_COD"     , cProduto  , Nil } )
		aAdd( _aIteSD3, { "D3_UM"      , cUmedi    , Nil } )
		aAdd( _aIteSD3, { "D3_QUANT"   , nQtde     , Nil } )
		aAdd( _aIteSD3, { "D3_LOCAL"   , cAlmDest  , Nil } )
		aAdd( _aIteSD3, { "D3_LOTECTL" , cLoteDest , Nil } )
		aAdd( _aIteSD3, { "D3_DTVALID" , dDataValid, Nil } )
		If lCusto
			aAdd( _aIteSD3, { "D3_CUSTO1"  , nCusto    , Nil } )
		EndIf

		MSExecAuto( { | x, y, z | MATA241( x, y, z ) }, _aCabSD3, { _aIteSD3 }, 3 )

		If lMsErroAuto
			If DLVTAviso("AVISO !","Erro DEV CQ. abrir chamado na TI !",{})=1
				//MostraErro()
				RollBackSX8()
			EndIf
		Else
			ConfirmSX8()
			_lRetD := .T. // Devolução realizada no destino
		EndIf

	EndIf

Return( _lRetR .And. _lRetD )


//Rogina que envia e-mail com a divergência -- RAFAEL SCHEIBLER - 15/12/2021
Static Function xDivMail(cArquivo)

	Local oServer
	Local oMessage

	Local cPopAddr  := GETMV( "ES_POP3") 	// Endereco do servidor POP3
	Local cSMTPAddr := GETMV( "ES_SMTP") 	// Endereco do servidor SMTP
	Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
	Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
	Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
	Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
	Local lSSL      := GETMV( "MV_RELTLS")  	// Usa SSL
	Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
	Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
	Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio
	Local cAssunto	:= "DIVERGENCIA CONFERENCIA"
	Local cDestin	:= "luiz.silveira@safholland.com.br,suporte@safholland.com.br"
	Local cCopia	:= "user.protheus@safholland.com.br"
	Local cBcc		:= ""
	Local cMsg 	  	:= ""

	Private cMsgEnv := ""

//PREPARA MENSAGEM ORIGINAL PARA TODOS OS E-MAILS QUE SERÃO ENVIADOS

	cMsgEnv := "<p>Ol&aacute;!</p> "
	cMsgEnv +="<p>Houve uma diverg&ecirc;ncia na confer&ecirc;ncia (Entradas). Veja o anexo deste e-mail.</p>"
	cMsgEnv +="<p>&nbsp;</p>"
	cMsgEnv +="<p><strong>Obs: N&Atilde;O RESPONDA ESTE E-MAIL</strong></p>"

	oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )

	oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com

	// Inicializa
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	if oServer:SetSMTPTimeout(nSMTPTime) != 0
		U_xConout("[ERROR]Falha ao definir timeout")
		return .F.
	endif

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	if nErr <> 0
		U_xConout("[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr))
		oServer:smtpDisconnect()
		return .F.
	endif

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	if nErr <> 0
		U_xConout("[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr))
		oServer:smtpDisconnect()
		return .F.
	endif

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cMsgEnv

	nErr := oMessage:AttachFile("\system\"+cArquivo )
	If nErr < 0
		cMsg := "[ERROR]Falha ao Anexar: " + oServer:getErrorString(nErr)
		cMsg := FwNoAccent(cMsg)
		CBAlert(cMsg ,"PE_WV073FCR - AVISO",.T.,3000,2,.t.)   //Alert("[ERROR]Falha ao Anexar: " + oServer:getErrorString(nErr))
		Return .F.
	Endif

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	if nErr <> 0
		U_xConout("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr))
		oServer:smtpDisconnect()
		return .F.
	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return
