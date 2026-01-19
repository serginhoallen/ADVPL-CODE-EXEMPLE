#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ M460FIM ³ Autor ³ Denis Rodrigues      ³ Data ³ 30/08/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza o campo F2_ZENCTRO com a informacao do Pedido     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function M460FIM()

	Local aArea   	 := GetArea()
	Local cAliasT 	 := GetNextAlias()
	Local cAliasSC6	 := GetNextAlias()	
	Local cQuery  	 := ""
	Local cNumCtro	 := ""
	Local cSeek		 := ""
	Local cModalida  := ""
	Local cSerieSubs := ""
	Local cNumSubs   := ""
	Local cNumProt   := ""
	Local cSerieTV   := ""
	Local nMoedaFin  := SC5->C5_MOEDTIT
	Local nTxMoeda   := RecMoeda( dDataBase, nMoedaFin )
	Local dDataRef   := dDataBase		
    Local dVenctoCli := Ctod("  /  /    ")	
	Local aMemo      := {}
	Local aRegSC6    := {}
	Local aRegSD2    := {}
	Local aRegSFT    := {}
	Local aDadosSB1  := GetAdvFVal( "SB1", { "B1_CTACLIE", "B1_CONTA", "B1_CTACLIE" }, xFilial("SB1") + SC6->C6_PRODUTO, 1, { "", "", "" } )	
	//Local lClieExt   := SA1->A1_EST = "EX"
	Local nI, nJ, nK, nL, nContar := 0

	cFormaRec := " " // Conversa com o Alyssson e Gabriel
	
	cQuery := ""
	cQuery := "SELECT C5_NUM    ,"
	cQuery += "       C5_ZENCTRO,"
	cQuery += "       C5_ZENCHVU "
	cQuery += "  FROM " + RetSQLName("SC5") + " "
	cQuery += " WHERE C5_FILIAL   = '" + xFilial("SC5")  + "' "
	cQuery += "   AND C5_NOTA     = '" + SF2->F2_DOC     + "' "
	cQuery += "   AND C5_SERIE    = '" + SF2->F2_SERIE   + "' "
	cQuery += "   AND C5_CLIENTE  = '" + SF2->F2_CLIENTE + "' "
	cQuery += "   AND C5_LOJACLI  = '" + SF2->F2_LOJA    + "' "
	cQuery += "   AND D_E_L_E_T_ <>'*'"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If ( cAliasT )->( !Eof() )	
		cNumCtro   := ( cAliasT )->C5_ZENCTRO	
	    cNumPedido := ( cAliasT )->C5_NUM
	Else
		cQuery := ""	
		cQuery := "SELECT C5_NUM    ,"
		cQuery += "       C5_ZENCTRO "
	    cQuery += "  FROM " + RetSQLName("SC5") + " SC5, " + RetSQLName("SC6") + " SC6 "
		cQuery += " WHERE C5_FILIAL       = '" + xFilial("SC5")  + "'" 
		cQuery += "   AND C6_FILIAL       = '" + xFilial("SC6")  + "' "
		cQuery += "   AND C5_NUM          = C6_NUM "
		cQuery += "   AND C6_NOTA         = '" + SF2->F2_DOC     + "' "
		cQuery += "   AND C6_SERIE        = '" + SF2->F2_SERIE   + "' "
		cQuery += "   AND C5_CLIENTE      = '" + SF2->F2_CLIENTE + "' "
		cQuery += "   AND C5_LOJACLI      = '" + SF2->F2_LOJA    + "' "
		cQuery += "   AND SC5.D_E_L_E_T_ <> '*' "
		cQuery += "   AND SC6.D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery), cAliasSC6, .F.,.T. )
	
		If ( cAliasSC6 )->( !Eof() )	
			cNumCtro   := ( cAliasSC6 )->C5_ZENCTRO	
		    cNumPedido := ( cAliasSC6 )->C5_NUM
		Endif
		( cAliasSC6 )->( dbCloseArea() )
	EndIf
	
	MemoWrite( "\Temp\M460FIM.SQL", cQuery )

	dbSelectArea("SF2") // Grava o numero do Contrato na Nota Fiscal
	dbSetOrder(1) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	If dbSeek( xFilial("SF2") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA )
		RecLock("SF2", .F.)
			SF2->F2_ZENCTRO := cNumCtro
			SF2->F2_ZENCNPJ := SA1->A1_CGC
			SF2->F2_ZENCHVU := SC5->C5_ZENCHVU
		MsunLock()
	EndIf

	cSeek := xFilial("SE1") // Grava o numero do Contrato no Titulo a Receber
	cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01] )
	cSeek += PadR( SF2->F2_LOJA, TamSX3("E1_LOJA")[01] )
	cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01] )
	cSeek += PadR( SF2->F2_DUPL, TamSX3("E1_NUM")[01] )
	cSeek += "01" + "NF "

	QOut( "[INFO][ZENVIA] [PE_M460FIM] [" + DtoC( Date() ) + "] " + " [" + cSeek + "]" )
	
	dbSelectArea("SE1")
	dbSetOrder(2) // E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If dbSeek( cSeek, .T. )
		RecLock("SE1", .F.)
			SE1->E1_ZENCTRO := cNumCtro
			SE1->E1_ZENCNPJ := SA1->A1_CGC
			SE1->E1_OCORREN := "01"			
			SE1->E1_ZENCHVU := SC5->C5_ZENCHVU
		MsunLock()
	EndIf

	dbSelectArea("SE1") // Luciano S. de Souza - Re-Factory em 22/09/2016  para atender demanda da Contabilidade
	dbSetOrder(2)//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If dbSeek( cSeek )
		SE1->( RecLock( "SE1" ), .F. )
		SE1->E1_CTACTB := aDadosSB1[ 1 ]
		SE1->( MsUnlock() )

	    // Captura data de vencimento para ser incluída nas observações na nota fiscal
		// caso a forma de pagamento do Cliente for == 5
	    dVenctoCli := SE1->E1_VENCREA

		//If lClieExt  .and.  nMoedaFin <> 1    // Clientes Chargify nacionais podem faturar com moeda <> 1 
		If nMoedaFin <> 1                   
			aTamSx3Tot := TamSx3("D2_TOTAL", .F. )
			nNewVlr := 0.00
			If Type('__TaxaMediaMoeda') == 'N'
				nNewVlr := (SE1->E1_VALOR / __TaxaMediaMoeda)
				nNewVlr := Round( nNewVlr , aTamSx3Tot[2])    
			Else 
				nRecMoeda := RecMoeda( SE1->E1_EMISSAO, nMoedaFin )			
		 		nNewVlr := xMoeda( SE1->E1_VALOR, SF2->F2_MOEDA, nMoedaFin, dDataRef, aTamSx3Tot[2] + 1, nTxMoeda )     
		 		nNewVlr := Round( nNewVlr , aTamSx3Tot[2])                          
		 	EndIf 

		 	If nNewVlr == 0 // Devido a SE1 ser incluido com valor zerado - Luciano S. de Souza - 26/12/2017
		 		MsgInfo( "[ Infomre o Suporte Protheus dessa mensagem VALOR ZERADO!!! ]" + CHR(10)+CHR(13)+CHR(10)+CHR(13) + DtoC( dDataRef ) + " " + SE1->( E1_PREFIXO + E1_NUM ) + " " + Str( SE1->E1_VLCRUZ ) )
		 	Endif
	
			SE1->( RecLock( "SE1" ), .F. )
			SE1->E1_MOEDA   := nMoedaFin
			SE1->E1_VALOR   := nNewVlr
			SE1->E1_SALDO   := nNewVlr
			SE1->( MsUnlock() ) 
		Endif
	Endif
	
	If !Empty(SE1->E1_ZENCTRO)
		dbSelectArea("SZ1")	// Inicio conversa com o Alyssson e Gabriel
		dbSetOrder(1)
		If dbSeek( SZ1->( xFilial("SZ1") + SE1->E1_ZENCTRO + SE1->E1_CLIENTE ) )
			cFormaRec := SZ1->Z1_FORMPAG
			cModalida := SZ1->Z1_MODALID // Modalida 1 - Pós / 2 - Pré
		Endif
	Else 
		dbSelectArea("SZ1")	// Inicio conversa com o Alyssson e Gabriel
		dbSetOrder(1)
		If dbSeek( SZ1->( xFilial("SZ1") + SF2->F2_ZENCTRO + SF2->F2_CLIENTE ) )
			cFormaRec := SZ1->Z1_FORMPAG
			cModalida := SZ1->Z1_MODALID // Modalida 1 - Pós / 2 - Pré
		EndIf 
	EndIf
	
	dbSelectArea("SE1")
	dbSetOrder(2) // E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If dbSeek( cSeek )
		RecLock("SE1", .F.)
			SE1->E1_ZENFMRC := cFormaRec
		MsunLock()
	EndIf	

	// Coloca a Chave Única nos itens dos pedidos 
	dbSelectArea("SC6") // Filial+ Nota + Serie	
	dbSetOrder(4)
	If dbSeek( xFilial("SC6") + SE1->E1_NUM + SE1->E1_PREFIXO )
		RecLock("SC6", .F.)
			SC6->C6_ZENCHVU := SC5->C5_ZENCHVU
		MsunLock()
	EndIf 
		
	RestArea( aArea ) // Já estou posicionado	

    SC5->( RecLock("SC5", .F. ) )
    SC5->C5_ZENCNPJ := SA1->A1_CGC

    // Se forma de pagamento = 5, adiciona no camp ode observação da nota fiscal "Data de Vencimento: xx/xx/xxxx"
	If cFormaRec == "5"
	   	If !VAZIO(SC5->C5_OBSNFSE) .AND. At('Data de Vencimento:',(SC5->C5_OBSNFSE)) == 0
          	cStringObs := ""
		  	aMemo := StrTokArr(SC5->C5_OBSNFSE, Chr(10))
   		  
			For nContar := 1 to len(aMemo)
              	cStringObs := cStringObs + aMemo[nContar] + chr(13) + chr(10)
		  	Next nContar

		  	If Empty(Alltrim(cStringObs))
		  	   cStringObs := "Data de Vencimento: " + Dtoc(dVenctoCli)
		  	Else	 
		  	   cStringObs := cStringObs + Chr(13) + chr(10) + chr(13) + chr(10) + "Data de Vencimento: " + Dtoc(dVenctoCli)
          	Endif
          	SC5->C5_OBSNFSE := Alltrim(cStringObs)
       	EndIf
	Endif   

    SC5->( MsUnlock() )

	//ATUALIZACAO FEITA POR PIETRO PARA O ENDPOINT DO PAYPAL PARA SOMENTE FORMA DE PAGAMENTO CARTAO DE CREDITO
	If SE1->E1_ZENFMRC=="2" .AND. SE1->E1_PREFIXO <> "BOL"
		U_PaypalCC(SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_PREFIXO, SE1->E1_TIPO,.F.)
	EndIf
	
	//Preencher tabela para geracao dos arquivos
	If (SE1->E1_PREFIXO == 'SVA' .OR. SE1->E1_PREFIXO == 'RSP') .AND. !Empty(SF2->F2_DUPL) .AND. Empty(SC5->C5_XMLNUM) // Pós
		dbselectarea("SZX")
		RecLock("SZX", .T. )
			SZX->ZX_FILIAL 	:= xFilial("SE1")
			SZX->ZX_NUM		:= SE1->E1_NUM
			SZX->ZX_PARCELA	:= SE1->E1_PARCELA
			SZX->ZX_PREFIXO	:= SE1->E1_PREFIXO
			SZX->ZX_ZENCTRO	:= SE1->E1_ZENCTRO
			SZX->ZX_FORMPAG	:= SE1->E1_ZENFMRC
			SZX->ZX_TIME    := SubStr(SE1->E1_ZENDTHR,12,8)
			SZX->ZX_DATE    := SE1->E1_EMISSAO
			SZX->ZX_ENVIADO := "0"
		MsUnlock()
		SZX->(dbCloseArea())
	ElseIf (SF2->F2_SERIE == 'SVA' .OR. SF2->F2_SERIE == 'RSP') .AND. cModalida == '2' .AND. Empty(SC5->C5_XMLNUM) // Pré
		DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
		DbSetOrder(2) // Filial + Prefixo + Num + Parcela
		If !dbseek(xFilial("SE1") + 'BOL' + PadR(AllTrim(Str(( cAliasT )->C5_ZENCHVU)),TAMSX3("E1_NUM")[1]) + '00') // Cadastra o pré para gerar os arquivos
			RecLock("SZX", .T. )
				SZX->ZX_FILIAL 	:= xFilial("SE1")
				SZX->ZX_NUM		:= AllTrim(Str(( cAliasT )->C5_ZENCHVU))
				SZX->ZX_PARCELA	:= '00'
				SZX->ZX_PREFIXO	:= 'BOL'
				SZX->ZX_ZENCTRO	:= SF2->F2_ZENCTRO
				SZX->ZX_FORMPAG	:= cFormaRec
				SZX->ZX_TIME    := SubStr(SF2->F2_ZENDTHR,12,8)
				SZX->ZX_DATE    := SF2->F2_EMISSAO
				SZX->ZX_ENVIADO := "0"
			MsUnlock()
			SZX->(dbCloseArea())
		EndIf
	EndIf 
	
	( cAliasT )->( dbCloseArea() )

	If !empty(SC5->C5_ZENVENC)
		dbSelectArea("SE1")
		dbSetOrder(2)//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If dbSeek( cSeek )
			RecLock("SE1", .F.)
				SE1->E1_VENCTO := SC5->C5_ZENVENC
				SE1->E1_VENCREA:= SC5->C5_ZENVENC
			MsunLock()
		EndIf
	EndIf	

	// Apaga registro F3K que não tenham Pix. 
	U_LIMPA_FK7(SE1->E1_PREFIXO, AllTrim(SE1->E1_NUM), AllTrim(SE1->E1_PARCELA), AllTrim(SE1->E1_TIPO), AllTrim(SE1->E1_CLIENTE))

	IF !Empty(SC5->C5_NFSUBS)
		If !Empty(MV_PAR02)
			cNumProt := AllTrim(SE1->E1_NUM) // Salva o num do título faturado para alterar as tabelas
			cNumSubs := AllTrim(MV_PAR02) // Número do título deleatado anteriormente
			cSerieSubs := 'SU1'

			SE1->( RecLock("SE1", .F. ) ) 	// Altera a SE1
				SE1->E1_NUM := AllTrim(cNumSubs)
			SE1->( MsUnlock() )
			ConOut("SE1 Substituida para "+SC5->C5_NFSUBS )

			SC5->( RecLock("SC5", .F. ) ) 	// Altera a SC5
				SC5->C5_SERIE := 'SU1'
				SC5->C5_NOTA  := AllTrim(cNumSubs)

				If At('Substituição referente a nota ',(SC5->C5_OBSNFSE)) == 0 .AND. SC5->C5_SERIE == 'SU1'
        			cStringObs := ""
					aMemo := StrTokArr(SC5->C5_OBSNFSE, Chr(10))

					For nContar := 1 to len(aMemo)
        			    cStringObs := cStringObs + aMemo[nContar] + chr(13) + chr(10)
					Next nContar

					IIF( Select('T_RSPOLD')  !=0, T_RSPOLD->(DbCLoseArea()  ), ) // Busca o número da NFSe antiga
					cQuery := "SELECT E1_NFELETR FROM " + RetSqlName("SE1") + " WHERE D_E_L_E_T_ = '*' AND "
					cQuery += "E1_PREFIXO = 'RSP' AND E1_PEDIDO = '" + SC5->C5_NUM + "'"
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_RSPOLD", .T., .T. )

					If Empty(Alltrim(cStringObs)) .AND. !Empty(T_RSPOLD->E1_NFELETR)
					   cStringObs := "Substituição referente a nota " + T_RSPOLD->E1_NFELETR
					Else	 
					   cStringObs := cStringObs  + chr(13) + chr(10) + "Substituição referente a nota " + T_RSPOLD->E1_NFELETR
        			Endif
        			SC5->C5_OBSNFSE := Alltrim(cStringObs)
    			EndIf
			SC5->( MsUnlock() )
			ConOut("SC5 Substituida para "+SC5->C5_NFSUBS )

			SF2->( RecLock("SF2", .F. ) ) 	// Altera a SF2
				SF2->F2_DUPL    := AllTrim(cNumSubs)
				SF2->F2_DOC     := AllTrim(cNumSubs)
			SF2->( MsUnlock() )
			ConOut("SF2 Substituida para "+SC5->C5_NFSUBS )

			IIF( Select('T_SF3')  !=0, T_SF3->(DbCLoseArea()  ), ) // Busca os ítens da SF3
			cQuery := "SELECT * FROM " + RetSqlName("SF3") + " WHERE D_E_L_E_T_ <> '*' AND F3_NFISCAL = '"+cNumProt+"'"
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SF3", .F., .T.)

			aRegSF3 := {} 							// Limpa Array
			WHILE T_SF3->(!EOF()) 					// Salva o Índice 1
        	    Aadd(aRegSF3,{T_SF3->F3_NFISCAL,T_SF3->F3_SERIE})
        	    T_SF3->(dbSkip()) 					// Próximo registro
        	EndDo
			T_SF3->(dbCloseArea())

			For nK := 1 to len(aRegSF3) 			// Altera os Registros Encontrados
				dbSelectArea("SF3")	
				dbSetOrder(6)
				If dbSeek( xFilial("SF3")+aRegSF3[nK][1]+aRegSF3[nK][2] )
					SF3->( RecLock("SF3", .F. ) ) 	// Altera a SF3
						SF3->F3_NFISCAL := AllTrim(cNumSubs)
					SF3->( MsUnlock() )
					ConOut("SF3 Alterada para "+SC5->C5_NFSUBS )
				EndIf
			Next nK

			IIF( Select('T_SC6')  !=0, T_SC6->(DbCLoseArea()  ), ) // Busca os ítens da SC6
			cQuery := "SELECT * FROM " + RetSqlName("SC6") + " SC6 WHERE D_E_L_E_T_ <> '*' AND C6_FILIAL = '"+xFilial("SC6")+"' AND C6_NOTA = '"+cNumProt+"'  ORDER BY C6_ITEM"
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SC6", .F., .T.)

			aRegSC6 := {} 							// Limpa Array
			WHILE T_SC6->(!EOF()) 					// Salva o Índice 1
        	    Aadd(aRegSC6,{T_SC6->C6_FILIAL,T_SC6->C6_NUM,T_SC6->C6_ITEM,T_SC6->C6_PRODUTO})
        	    T_SC6->(dbSkip()) 					// Próximo registro
        	EndDo
			T_SC6->(dbCloseArea()) 					// Fecha a Temporária

			For nI := 1 to len(aRegSC6) 			// Altera os Registros Encontrados
				dbSelectArea("SC6")	
				dbSetOrder(1)
				If dbSeek( aRegSC6[nI][1]+aRegSC6[nI][2]+aRegSC6[nI][3]+aRegSC6[nI][4] )
					SC6->( RecLock("SC6", .F. ) ) 	// Altera a SF2
						SC6->C6_NOTA := AllTrim(cNumSubs) 
					SC6->( MsUnlock() )
					ConOut("Item da SC6 Substituida para "+SC5->C5_NFSUBS )
				EndIf
			Next nI

			IIF( Select('T_SD2')  !=0, T_SD2->(DbCLoseArea()  ), ) // Busca os ítens da SD2
			cQuery := "SELECT * FROM " + RetSqlName("SD2") + " SD2 WHERE D_E_L_E_T_ <> '*' AND D2_FILIAL = '"+xFilial("SD2")+"' AND D2_DOC = '"+cNumProt+"' ORDER BY D2_ITEM"
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SD2", .F., .T.)

			aRegSD2 := {} 							// Limpa o Array

			WHILE T_SD2->(!EOF()) 					// Salva o Índice 3
        	    Aadd(aRegSD2,{T_SD2->D2_FILIAL,T_SD2->D2_DOC,T_SD2->D2_SERIE,T_SD2->D2_CLIENTE,T_SD2->D2_LOJA,T_SD2->D2_COD,T_SD2->D2_ITEM})
        	    T_SD2->(dbSkip())					// Proximo Registro
        	EndDo

			T_SD2->(dbCloseArea())					// Fecha a Temporária

			For nJ := 1 to len(aRegSD2)				// Altera os registros Encontrados
				dbSelectArea("SD2")	
				dbSetOrder(3)
				If dbSeek( aRegSD2[nJ][1]+aRegSD2[nJ][2]+aRegSD2[nJ][3]+aRegSD2[nJ][4]+aRegSD2[nJ][5]+aRegSD2[nJ][6]+aRegSD2[nJ][7] )
					SD2->( RecLock("SD2", .F. ) ) 	// Altera a SF2
						SD2->D2_DOC := AllTrim(cNumSubs)
					SD2->( MsUnlock() )
					ConOut("Item da SD2 Substituida para "+SC5->C5_NFSUBS )
				EndIf
			Next nJ

			IIF( Select('T_SFT')  !=0, T_SFT->(DbCLoseArea()  ), ) // Busca os ítens da SFT
			cQuery := "SELECT * FROM " + RetSqlName("SFT") + " WHERE D_E_L_E_T_ <> '*' AND FT_FILIAL = '"+xFilial("SFT")+"' AND FT_NFISCAL = '"+cNumProt+"' ORDER BY FT_ITEM"
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SFT", .F., .T.)

			aRegSFT := {} 							// Limpa o Array
			WHILE T_SFT->(!EOF()) 					// Salva o Índice 3
        	    Aadd(aRegSFT,{T_SFT->FT_FILIAL,T_SFT->FT_TIPOMOV,T_SFT->FT_SERIE,T_SFT->FT_NFISCAL,T_SFT->FT_CLIEFOR,T_SFT->FT_LOJA,T_SFT->FT_ITEM,T_SFT->FT_PRODUTO})
        	    T_SFT->(dbSkip())					// Proximo Registro
        	EndDo
			T_SFT->(dbCloseArea())					// Fecha a Temporária

			For nL := 1 to len(aRegSFT)				// Altera os registros Encontrados
				dbSelectArea("SFT")	
				dbSetOrder(1)
				If dbSeek( aRegSFT[nL][1]+aRegSFT[nL][2]+aRegSFT[nL][3]+aRegSFT[nL][4]+aRegSFT[nL][5]+aRegSFT[nL][6]+aRegSFT[nL][7]+aRegSFT[nL][8] )
					SFT->( RecLock("SFT", .F. ) ) 	// Altera a SF2
						SFT->FT_NFISCAL := AllTrim(cNumSubs)
					SFT->( MsUnlock() )
					ConOut("Item da SFT Substituida para "+SC5->C5_NFSUBS )
				EndIf
			Next nL

			dbselectarea("SZX") // Gera a SZX da Substituição 
			RecLock("SZX", .T. )
				SZX->ZX_FILIAL 	:= xFilial("SE1")
				SZX->ZX_NUM		:= SE1->E1_NUM
				SZX->ZX_PARCELA	:= SE1->E1_PARCELA
				SZX->ZX_PREFIXO	:= SE1->E1_PREFIXO
				SZX->ZX_ZENCTRO	:= SE1->E1_ZENCTRO
				SZX->ZX_FORMPAG	:= SE1->E1_ZENFMRC
				SZX->ZX_TIME    := SubStr(SE1->E1_ZENDTHR,12,8)
				SZX->ZX_DATE    := SE1->E1_EMISSAO
				SZX->ZX_ENVIADO := "0"
			MsUnlock()
			SZX->(dbCloseArea())
		EndIf 
	EndIf 
	
	IF !Empty(SC5->C5_XMLNUM) // Abre as tabelas e altera o número da nota para os Xml's importados da TV
		cNumProt := AllTrim(SE1->E1_NUM) // Salva o num antigo para alterar as tabelas
		cSerieTV := AllTrim(SE1->E1_PREFIXO) // Salva o prefixo da TV

		SE1->( RecLock("SE1", .F. ) ) 	// Altera a SE1
			SE1->E1_NUM     := SC5->C5_XMLNUM
			SE1->E1_EMISSAO := SC5->C5_XMLDAT
			//SE1->E1_BAIXA   := SC5->C5_XMLDAT
			SE1->E1_EMIS1   := SC5->C5_XMLDAT
		SE1->( MsUnlock() )
		ConOut("SE1 Alterada para "+SC5->C5_XMLNUM )

		SC5->( RecLock("SC5", .F. ) ) 	// Altera a SC5
			SC5->C5_NOTA := SC5->C5_XMLNUM
		SC5->( MsUnlock() )
		ConOut("SC5 Alterada para "+SC5->C5_XMLNUM )

		SF2->( RecLock("SF2", .F. ) ) 	// Altera a SF2
			SF2->F2_DUPL    := SC5->C5_XMLNUM
			SF2->F2_DOC     := SC5->C5_XMLNUM
			SF2->F2_EMISSAO := SC5->C5_XMLDAT
		SF2->( MsUnlock() )
		ConOut("SF2 Alterada para "+SC5->C5_XMLNUM )

		dbSelectArea("SF3")				// Altera SF3
		dbSetOrder(6) // Filial + NFISCAL + SERIE
		If dbSeek( xFilial("SF3") + cNumProt + cSerieTV )
			while (! SF3->(eof())) .and. SF3->F3_NFISCAL == cNumProt .AND. SF3->F3_SERIE == cSerieTV
				SF3->( RecLock("SF3", .F. ) ) 	// Altera a SF3
					SF3->F3_NFISCAL := SC5->C5_XMLNUM 
					SF3->F3_ENTRADA := SC5->C5_XMLDAT
					SF3->F3_EMISSAO := SC5->C5_XMLDAT
					SF3->F3_OBSERV  := "NOTA FISCAL DE SERVICO"
				SF3->( MsUnlock() )
				SF3->(dbskip())
			EndDo
			ConOut("SF3 Alterada para "+SC5->C5_XMLNUM )
		EndIf
		
		IIF( Select('T_SC6')  !=0, T_SC6->(DbCLoseArea()  ), ) // Busca os ítens da SC6
		cQuery := "SELECT * FROM " + RetSqlName("SC6") + " SC6 WHERE D_E_L_E_T_ <> '*' AND C6_FILIAL = '"+xFilial("SC6")+"' AND C6_NOTA = '"+cNumProt+"'  ORDER BY C6_ITEM"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SC6", .F., .T.)

		aRegSC6 := {} 							// Limpa Array
		WHILE T_SC6->(!EOF()) 					// Salva o Índice 1
            Aadd(aRegSC6,{T_SC6->C6_FILIAL,T_SC6->C6_NUM,T_SC6->C6_ITEM,T_SC6->C6_PRODUTO})
            T_SC6->(dbSkip()) 					// Próximo registro
        EndDo
		T_SC6->(dbCloseArea()) 					// Fecha a Temporária

		For nI := 1 to len(aRegSC6) 			// Altera os Registros Encontrados
			dbSelectArea("SC6")	
			dbSetOrder(1)
			If dbSeek( aRegSC6[nI][1]+aRegSC6[nI][2]+aRegSC6[nI][3]+aRegSC6[nI][4] )
				SC6->( RecLock("SC6", .F. ) ) 	// Altera a SF2
					SC6->C6_NOTA    := SC5->C5_XMLNUM 
					SC6->C6_ENTREG  := SC5->C5_XMLDAT
					SC6->C6_DATFAT  := SC5->C5_XMLDAT
					SC6->C6_SUGENTR := SC5->C5_XMLDAT
					SC6->C6_DTFIMNT := SC5->C5_XMLDAT
					SC6->C6_DATCPL  := SC5->C5_XMLDAT
				SC6->( MsUnlock() )
				ConOut("Item da SC6 Alterado para "+SC5->C5_XMLNUM )
			EndIf
		Next nI

		IIF( Select('T_SD2')  !=0, T_SD2->(DbCLoseArea()  ), ) // Busca os ítens da SD2
		cQuery := "SELECT * FROM " + RetSqlName("SD2") + " SD2 WHERE D_E_L_E_T_ <> '*' AND D2_FILIAL = '"+xFilial("SD2")+"' AND D2_DOC = '"+cNumProt+"' ORDER BY D2_ITEM"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SD2", .F., .T.)

		aRegSD2 := {} 							// Limpa o Array

		WHILE T_SD2->(!EOF()) 					// Salva o Índice 3
            Aadd(aRegSD2,{T_SD2->D2_FILIAL,T_SD2->D2_DOC,T_SD2->D2_SERIE,T_SD2->D2_CLIENTE,T_SD2->D2_LOJA,T_SD2->D2_COD,T_SD2->D2_ITEM})
            T_SD2->(dbSkip())					// Proximo Registro
        EndDo

		T_SD2->(dbCloseArea())					// Fecha a Temporária

		For nJ := 1 to len(aRegSD2)				// Altera os registros Encontrados
			dbSelectArea("SD2")	
			dbSetOrder(3)
			If dbSeek( aRegSD2[nJ][1]+aRegSD2[nJ][2]+aRegSD2[nJ][3]+aRegSD2[nJ][4]+aRegSD2[nJ][5]+aRegSD2[nJ][6]+aRegSD2[nJ][7] )
				SD2->( RecLock("SD2", .F. ) ) 	// Altera a SF2
					SD2->D2_DOC     := SC5->C5_XMLNUM
					SD2->D2_EMISSAO := SC5->C5_XMLDAT
				SD2->( MsUnlock() )
				ConOut("Item da SD2 Alterado para "+SC5->C5_XMLNUM )
			EndIf
		Next nJ

		IIF( Select('T_SFT')  !=0, T_SFT->(DbCLoseArea()  ), ) // Busca os ítens da SFT
		cQuery := "SELECT * FROM " + RetSqlName("SFT") + " WHERE D_E_L_E_T_ <> '*' AND FT_FILIAL = '"+xFilial("SFT")+"' AND FT_NFISCAL = '"+cNumProt+"' ORDER BY FT_ITEM"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SFT", .F., .T.)

		aRegSFT := {} 							// Limpa o Array
		WHILE T_SFT->(!EOF()) 					// Salva o Índice 3
            Aadd(aRegSFT,{T_SFT->FT_FILIAL,T_SFT->FT_TIPOMOV,T_SFT->FT_SERIE,T_SFT->FT_NFISCAL,T_SFT->FT_CLIEFOR,T_SFT->FT_LOJA,T_SFT->FT_ITEM,T_SFT->FT_PRODUTO})
            T_SFT->(dbSkip())					// Proximo Registro
        EndDo
		T_SFT->(dbCloseArea())					// Fecha a Temporária

		For nL := 1 to len(aRegSFT)				// Altera os registros Encontrados
			dbSelectArea("SFT")	
			dbSetOrder(1)
			If dbSeek( aRegSFT[nL][1]+aRegSFT[nL][2]+aRegSFT[nL][3]+aRegSFT[nL][4]+aRegSFT[nL][5]+aRegSFT[nL][6]+aRegSFT[nL][7]+aRegSFT[nL][8] )
				SFT->( RecLock("SFT", .F. ) ) 	// Altera a SF2
					SFT->FT_NFISCAL := SC5->C5_XMLNUM
					SFT->FT_ENTRADA := SC5->C5_XMLDAT
					SFT->FT_EMISSAO := SC5->C5_XMLDAT
					SFT->FT_EMINFE  := SC5->C5_XMLDAT
				SFT->( MsUnlock() )
				ConOut("Item da SFT Alterado para "+SC5->C5_XMLNUM )
			EndIf
		Next nL
	EndIf
Return
