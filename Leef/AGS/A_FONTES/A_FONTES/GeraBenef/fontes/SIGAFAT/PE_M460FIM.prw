#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PE_M460FIMºAutor  ³Jeferson Silva      º Data ³  12/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de Entrada apos a gravacao da Nota Fiscal             º±±
±±º          ³Usado para atualizar campos da NF con dados do PV           º±±
±±º          ³Usado para atualizar o contas a receber com dados do PV     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function M460FIM()
	Local aArea     :=GetArea()
	Local cQuery	:=""
	Local nParc

/*
## ROTINA ISOLADA DA LEEF - Assis em 01/04/21 
*/

	cQuery+=" SELECT * "
	cQuery+=" FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SC6")+" SC6 , "+RetSqlName("SC5")+" SC5 "
	cQuery+=" WHERE SC6.C6_NUM=SD2.D2_PEDIDO AND SC6.C6_ITEM=SD2.D2_ITEMPV AND SC6.C6_PRODUTO=SD2.D2_COD "
	cQuery+=" AND SC6.C6_NOTA='"+SF2->F2_DOC+"' AND SC6.C6_SERIE='"+SF2->F2_SERIE+"' AND SC5.C5_NUM=SD2.D2_PEDIDO "
	cQuery+=" 	AND SD2.D2_FILIAL='"+xFilial('SD2')+"' "
	cQuery+=" 	AND SC6.C6_FILIAL='"+xFilial('SC6')+"' "
	cQuery+=" 	AND SC5.C5_FILIAL='"+xFilial('SC5')+"' "
	cQuery+=" 	AND C6_OPBN <> '' "
	cQuery+=" 	AND SD2.D_E_L_E_T_ =' ' "
	cQuery+=" 	AND SC5.D_E_L_E_T_ =' ' "
	cQuery+=" 	AND SC6.D_E_L_E_T_ =' ' "
	cQuery+=" 	AND SD2.D2_DOC='"+SF2->F2_DOC+"' "
	cQuery+="  	AND SD2.D2_SERIE='"+SF2->F2_SERIE+"' "
	dbUseArea(.t., "TOPCONN", TcGenQry(,,cQuery), "TRB", .t., .t.)

	//UPDATE QUANDO ERA GERADO O PCBN NO MOMENTO DA OP
	TRB->(DbGotop())		 // Assis 17/08/21 18:16
	if !(TRB->(Eof()))    // Assis 17/08/21 18:16

		if upper(alltrim(GetEnvServer())) ==  'GUARDIAO'  // Assis 29/11/22 17:20
			Alert("Você está no Ambiente 'Guardiao', Operação não é possivel executar -> PCBN  - Sem POP3(mail),m Poderá gerar Erro.")
		endif
		/// FIM ASSIS 29/11/22

		cQery := " UPDATE "+RetSqlName('ZC7')+"  "
		cQery += " SET ZC7_NFS = '"+TRB->D2_DOC+"', "
		cQery += " ZC7_SERIE = '"+TRB->D2_SERIE+"' "
		cQery += " WHERE "

		cQery += " ZC7_OP+ZC7_ITEM+ZC7_SEQUEN IN "
		cQery += "(SELECT C6_OPBN FROM "+RetSqlName('SC6')+" "
		cQery += "WHERE D_E_L_E_T_ = ' '"
		cQery += "AND C6_NOTA = '"+TRB->D2_DOC+"' "
		cQery += "AND C6_SERIE = '"+TRB->D2_SERIE+"' "
		cQery += " AND C6_FILIAL = '" + xFilial( 'SC6' ) + "')"

		cQery += " AND ZC7_FILIAL = '" + xFilial( 'ZC7' ) + "'"
		cQery += " AND D_E_L_E_T_ = ' '"
		nStatus:= TCSQLExec(cQery)
		if (nStatus < 0)
			MEMOWRITE("C:\temp\errorsc7upd.txt","TCSQLError() " + TCSQLError())
		endif
		TCSQLExec(cQery)
		TRB->( dbCloseArea() )
		cMsgRet:=U_GERAPCBN(SF2->F2_DOC,SF2->F2_SERIE)
		if len(alltrim(cMsgRet))>0
			Alert(cMsgRet)
		endif
	else
		TRB->( dbCloseArea() )
	endif
/*		                            // Assis 17/08/21 18:16 
else                            // Assis 17/08/21 18:16
		TRB->( dbCloseArea() )      // Assis 17/08/21 18:16 
*/	                                // Assis 17/08/21 18:16 

/*
Query normal da Rotina  que ja estava - Assis em 01/04/21 
*/
	cQuery:=" SELECT * "
	cQuery+=" FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SC5")+" SC5 "
	cQuery+=" WHERE SD2.D2_PEDIDO=SC5.C5_NUM "
	cQuery+=" 	AND SD2.D2_FILIAL='"+xFilial('SD2')+"' "
	cQuery+=" 	AND SC5.C5_FILIAL='"+xFilial('SC5')+"' "
	cQuery+=" 	AND SD2.D_E_L_E_T_ =' ' "
	cQuery+=" 	AND SC5.D_E_L_E_T_ =' ' "
	cQuery+=" 	AND SD2.D2_DOC='"+SF2->F2_DOC+"' "
	cQuery+="  	AND SD2.D2_SERIE='"+SF2->F2_SERIE+"' "
	dbUseArea(.t., "TOPCONN", TcGenQry(,,cQuery), "TRB", .t., .t.)

	// Atualiza campos do SF2 com dados do Pedido de Venda
	If !Empty(TRB->C5_CLIARRE)
		RecLock("SF2",.F.)
		SF2->F2_CLIARRE := TRB->C5_CLIARRE
		SF2->F2_LJARRE  := TRB->C5_LJARRE
		MsUnlock()
	Endif
	If Posicione("SE4",1,xFilial("SE4")+TRB->C5_CONDPAG,"E4_TIPO") = '9'
		nNumParc	:= GetMV( 'MV_NUMPARC' )
		SE1->( dbSetOrder( 1 ) )	// E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		For nParc	:= 1 to nNumParc
			cParc	:= StrZero( nParc, 2 )
			lFound	:= .f.
			If SE1->( dbSeek( xFilial( 'SE1' ) + SF2->F2_PREFIXO + SF2->F2_DOC + cParc + 'NF', .f. ) )
				lFound	:= .t.
			Else
				If nParc == 1 .and. SE1->( dbSeek( xFilial( 'SE1' ) + SF2->F2_PREFIXO + SF2->F2_DOC + Space( 2 ) + 'NF', .f. ) )
					lFound	:= .t.
				EndIf
			EndIf
			If lFound
				cParc	:= AllTrim( Str( nParc, 0 ) )
				// abate a natureza e vencimento atuais no fluxo de caixa por natureza....
				FIV->( dbSetOrder( 1 ) )	// FIV_FILIAL+FIV_NATUR+FIV_MOEDA+FIV_TPSALD+FIV_CARTEI+DTOS(FIV_DATA)
				If FIV->( dbSeek( xFilial( 'FIV' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( SE1->E1_VENCREA ), .f. ) )
					FIV->( RecLock( 'FIV', .f. ) )
					FIV->FIV_VALOR	-= SE1->E1_VALOR
					FIV->( MsUnlock() )
				EndIf

				FIW->( dbSetOrder( 1 ) )	// FIW_FILIAL+FIW_NATUR+FIW_MOEDA+FIW_TPSALD+FIW_CARTEI+DTOS(FIW_DATA)
				If FIW->( dbSeek( xFilial( 'FIW' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( LastDay( SE1->E1_VENCREA ) ), .f. ) )

					FIW->( RecLock( 'FIW', .f. ) )
					FIW->FIW_VALOR	-= SE1->E1_VALOR
					FIW->( MsUnlock() )
				EndIf

				// atualiza a natureza e o vencimento do título...
				SE1->( RecLock( 'SE1', .f. ) )

				If !Empty( &( "TRB->C5_NATUR"+cParc ) )

					SE1->E1_NATUREZ := &( "TRB->C5_NATUR"+cParc )
				EndIf

				dData	:= SE1->E1_EMISSAO + &( 'TRB->C5_DIAS' + cParc )

				If SE1->E1_VENCTO <> dData

					SE1->E1_VENCTO	:= dData
					SE1->E1_VENCORI	:= SE1->E1_VENCTO
					SE1->E1_VENCREA	:= DataValida( SE1->E1_VENCTO )
				EndIf

				SE1->( MsUnlock() )

				// soma a natureza e vencimento novos no fluxo de caixa por natureza....
				FIV->( dbSetOrder( 1 ) )	// FIV_FILIAL+FIV_NATUR+FIV_MOEDA+FIV_TPSALD+FIV_CARTEI+DTOS(FIV_DATA)
				If FIV->( !dbSeek( xFilial( 'FIV' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( SE1->E1_VENCREA ), .f. ) )

					FIV->( RecLock( 'FIV', .t. ) )
					FIV->FIV_FILIAL	:= xFilial( 'FIV' )
					FIV->FIV_NATUR	:= SE1->E1_NATUREZ
					FIV->FIV_MOEDA	:= StrZero( SE1->E1_MOEDA, 2 )
					FIV->FIV_TPSALD	:= '2'
					FIV->FIV_CARTEI	:= 'R'
					FIV->FIV_DATA	:= SE1->E1_VENCREA
				Else
					FIV->( RecLock( 'FIV', .f. ) )
				EndIf

				FIV->FIV_VALOR	+= SE1->E1_VALOR
				FIV->( MsUnlock() )

				FIW->( dbSetOrder( 1 ) )	// FIW_FILIAL+FIW_NATUR+FIW_MOEDA+FIW_TPSALD+FIW_CARTEI+DTOS(FIW_DATA)
				If FIW->( !dbSeek( xFilial( 'FIW' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( LastDay( SE1->E1_VENCREA ) ), .f. ) )

					FIW->( RecLock( 'FIW', .t. ) )
					FIW->FIW_FILIAL	:= xFilial( 'FIW' )
					FIW->FIW_NATUR	:= SE1->E1_NATUREZ
					FIW->FIW_MOEDA	:= StrZero( SE1->E1_MOEDA, 2 )
					FIW->FIW_TPSALD	:= '2'
					FIW->FIW_CARTEI	:= 'R'
					FIW->FIW_DATA	:= LastDay( SE1->E1_VENCREA )
				Else
					FIW->( RecLock( 'FIW', .f. ) )
				EndIf

				FIW->FIW_VALOR	+= SE1->E1_VALOR
				FIW->( MsUnlock() )

			EndIf

		Next nParc

	EndIf

	TRB->( dbCloseArea() )

	// verifica se tem RA pendente para ajustar o fluxo de caixa por natureza....

	// identifica a primeira parcela da NF...
	SE1->( dbSetOrder( 1 ) )	// E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

	lFound	:= .f.

	If SE1->( dbSeek( xFilial( 'SE1' ) + SF2->F2_PREFIXO + SF2->F2_DUPL + '01' + 'NF', .f. ) )

		lFound	:= .t.
	Else
		If SE1->( dbSeek( xFilial( 'SE1' ) + SF2->F2_PREFIXO + SF2->F2_DUPL + Space( 2 ) + 'NF', .f. ) )

			lFound	:= .t.
		EndIf
	EndIf

	If lFound

		SD2->( dbSetOrder( 3 ) )
		SD2->( dbSeek( SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )

		// verifica se teve RA vinculado ao pedido utilizado...
		cQuery	:= "select SE5.R_E_C_N_O_ RECSE5"
		cQuery	+= " from " + RetSqlName( 'FIE' ) + " FIE," + RetSqlName( 'SE5' ) + " SE5"
		cQuery	+= " where FIE_FILIAL = '" + xFilial( 'FIE' ) + "'"
		cQuery	+= " and FIE_CART = 'R'"
		cQuery	+= " and FIE_PEDIDO = '" + SD2->D2_PEDIDO + "'"		// considera que há somente 1 pedido na NF...
		cQuery	+= " and FIE.D_E_L_E_T_ = ' '"
		cQuery	+= " and E5_FILIAL = '" + xFilial( 'SE5' ) + "'"
		cQuery	+= " and E5_PREFIXO = FIE_PREFIX"
		cQuery	+= " and E5_NUMERO = FIE_NUM"
		cQuery	+= " and E5_PARCELA = FIE_PARCEL"
		cQuery	+= " and E5_TIPO = FIE_TIPO"
		cQuery	+= " and E5_CLIFOR = FIE_CLIENT"
		cQuery	+= " and E5_LOJA = FIE_LOJA"
		cQuery	+= " and E5_MOTBX = 'CMP'"		// quando há RA vinculado, a compensação é realizada automaticamente...
		cQuery	+= " and SE5.D_E_L_E_T_ = ' '"

		dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'SE5TMP', .f., .t. )

		TCSetField( 'SE5TMP', 'RECSE5', 'N', 9, 0 )

		While SE5TMP->( !Eof() )

			SE5->( dbGoTo( SE5TMP->RECSE5 ) )

			If Left( SE5->E5_DOCUMEN, 17 ) == SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO

				// abate a natureza e vencimento atuais no fluxo de caixa por natureza....
				FIV->( dbSetOrder( 1 ) )	// FIV_FILIAL+FIV_NATUR+FIV_MOEDA+FIV_TPSALD+FIV_CARTEI+DTOS(FIV_DATA)
				If FIV->( dbSeek( xFilial( 'FIV' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( SE1->E1_VENCREA ), .f. ) )

					FIV->( RecLock( 'FIV', .f. ) )
					FIV->FIV_VALOR	-= SE5->E5_VALOR
					FIV->( MsUnlock() )
				EndIf

				FIW->( dbSetOrder( 1 ) )	// FIW_FILIAL+FIW_NATUR+FIW_MOEDA+FIW_TPSALD+FIW_CARTEI+DTOS(FIW_DATA)
				If FIW->( dbSeek( xFilial( 'FIW' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( LastDay( SE1->E1_VENCREA ) ), .f. ) )

					FIW->( RecLock( 'FIW', .f. ) )
					FIW->FIW_VALOR	-= SE5->E5_VALOR
					FIW->( MsUnlock() )
				EndIf
			EndIf

			SE5TMP->( dbSkip() )

		End

		SE5TMP->( dbCloseArea() )

	End

	RestArea(aArea)

Return
