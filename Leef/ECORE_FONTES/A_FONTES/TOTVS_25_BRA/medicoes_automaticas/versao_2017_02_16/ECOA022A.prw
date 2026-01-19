#Include 'Totvs.ch'

//Posicoes Array da tabela WorkLog = SZ2
#Define POS_TP_PED_VENDA       01
#Define POS_Z2_CATCODE         02
#Define POS_Z2_ONCALL          03
#Define POS_Z2_WORKLOG         04
#Define POS_Z2_PRODUTO         05
#Define POS_Z2_CONTRAT         06
#Define POS_Z2_REVISA          07
#Define POS_Z2_ROLE            08
#Define POS_Z2_HORAS           09
#Define POS_Z2_CC              10
#Define POS_Z2_ITEM            11
#Define POS_Z2_EC05            12
#Define POS_Z2_EC06            13
#Define POS_Z2_EC08            14
#Define POS_Z2_EC09            15
#Define POS_Z2_EC10            16
#Define POS_Z2_DATA            17
#Define POS_Z2_DTINI           18
#Define POS_Z2_DTFIM           19
#Define POS_R_E_C_N_O_         20
#Define POS_Z2_CLIENTE         21
#Define POS_Z2_LOJA            22
#Define POS_ANL_COND_PG        23
#Define POS_ANL_LOCAL_EST      24
#Define POS_DIA_SEMANA         25
#Define POS_DIA_SEM_CONT       26
#Define POS_HORAS_BASE         27
#Define POS_DESC_FERIADO_SN    28
#Define POS_PLANILHA           29
#Define POS_PARCELA            30
#Define POS_COMPETENCIA        31
#Define POS_Z2_PROMED          32
#Define POS_ITEM_CNB           33
#Define POS_MOEDA              34
#Define POS_Z2_EC07            35
#Define POS_Z2_CLASSE          36
#Define POS_CENARIO            37
#Define POS_HORAS_A_MEDIR      38
#Define POS_Z2_CLORCD          39
#Define POS_Z2_CLORCC          40
#Define POS_Z2_OPERD           41
#Define POS_Z2_OPERC           42
#Define POS_Z2_UNIDORC         43
#Define POS_WORK_MARCADO       44
#Define POS_Z2_HRSOVER         45

//Posicoes Array dos Pedidos de Venda (aPedVenda)
#Define PV_COD_CLIENTE         01
#Define PV_LOJ_CLIENTE         02
#Define PV_CONTRATO            03
#Define PV_REVISAO             04
#Define PV_ROLE                05
#Define PV_PRODUTO             06
#Define PV_TIPO_PED_VENDA      07
#Define PV_COND_PGTO           08
#Define PV_HORAS               09
#Define PV_PRECO_VENDA         10
#Define PV_TES                 11
#Define PV_LOCAL_ESTOQUE       12
#Define PV_TIPO_WORKLOG        13
#Define PV_DT_INI_PERIODO      14
#Define PV_DT_FIM_PERIODO      15
#Define PV_RECNO_SZ2           16
#Define PV_EC09                17
#Define PV_Z2_CC               18 
#Define PV_Z2_ITEM             19
#Define PV_Z2_EC05             20
#Define PV_Z2_EC06             21
#Define PV_Z2_EC08             22
#Define PV_Z2_EC09             23
#Define PV_Z2_EC10             24
#Define PV_MOEDA               25
#Define PV_Z2_EC07             26
#Define PV_Z2_CLASSE           27
#Define PV_Z2_CLORCD           28
#Define PV_Z2_CLORCC           29
#Define PV_Z2_OPERD            30
#Define PV_Z2_OPERC            31
#Define PV_Z2_UNIDORC          32

//Posicoes Array das Medicoes (aMedicao)
#Define ME_COD_CLIENTE         01
#Define ME_LOJ_CLIENTE         02
#Define ME_CONTRATO            03
#Define ME_REVISAO             04
#Define ME_ROLE                05
#Define ME_PRODUTO             06
#Define ME_TIPO_PED_VENDA      07
#Define ME_COND_PGTO           08
#Define ME_HORAS               09
#Define ME_DT_INI_PERIODO      10
#Define ME_DT_FIM_PERIODO      11
#Define ME_PLANILHA            12
#Define ME_PARCELA             13
#Define ME_COMPETENCIA         14
#Define ME_EC09                15
#Define ME_ITEM_CNB            16
#Define ME_Z2_CC               17 
#Define ME_Z2_ITEM             18
#Define ME_Z2_EC05             19
#Define ME_Z2_EC06             20
#Define ME_Z2_EC08             21
#Define ME_Z2_EC09             22
#Define ME_Z2_EC10             23
#Define ME_Z2_EC07             24
#Define ME_Z2_CLASSE           25
#Define ME_Z2_CLORCD           26
#Define ME_Z2_CLORCC           27
#Define ME_Z2_OPERD            28
#Define ME_Z2_OPERC            29
#Define ME_Z2_UNIDORC          30
#Define ME_MED_VIRTUAL         31

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOA022A ³ Autor ³ Joao Mattos           ³ Data ³17/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Geracao das Medicoes                                       ³±±
±±³          ³ CENARIO 2                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ECOA022A()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA01 - Array contendo logs                               ³±±
±±³          ³ ExpA02 - Array dados do worklog                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cliente   ³ ECore                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOA022A( _aLog, aAnalitico)

	Local aArea      := GetArea()
	Local cLog       := ""
	Local nScan      := 0
	Local nJ         := 0
	Local nK         := 0
	Local aCabPedVen := {}
	Local aItePedVen := {}
	Local aLinha     := {}
	Local cTesVacati := AllTrim(&(GetNewPar( "EC_TESVCA" , "XXX")))
	Local cTesOverti := AllTrim(&(GetNewPar( "EC_TESOT"  , "XXX")))
	Local cTesOncall := AllTrim(&(GetNewPar( "EC_TESONCA", "XXX")))
	Local cTesDoming := AllTrim(&(GetNewPar( "EC_TESDOM" , "XXX")))
	Local cTesFeriad := &(GETMV("EC_TESFER")) //AllTrim(GetNewPar( "EC_TESFER" , "XXX"))
	Local cTipoPedVe := ""
	Local cTes       := ""
	Local nItem      := 0
	Local aReturn    := {.f., "", ""} // 1=Verdadeiro ou Falso 2=Log 3=Numero do Pedido de Venda 
	Local lInicio    := .t.
	Local nTamC6_ITE := TamSx3("C6_ITEM")[1]	// Tamanho do campo item do pedido de venda
	Local aPedVenda  := {}
	Local cChave     := ""	// Chave para a quebra
	Local nPrecoVen  := 0

	//------------------------------------------------------------\\
	//--------------------< Inicio Cenario 2 >--------------------\\
	//------------------------------------------------------------\\

	// Ordem por: Overtime + Tipo Pedido Venda + Contrato + Revisao + Data  
	aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_TP_PED_VENDA]+x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
													y[POS_TP_PED_VENDA]+y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
											})  
	
	// 1o. Abastecer Array de Pedidos de Venda para WorkLogs - VACATION - ONCALL - DOMINGO - FERIADO - 
	// Os Worklogs tipo MEDICAO serao gravados como tipo worklog 6 = RECURRING + HOURLY ( Franquia de Horas de suporte )
	For nJ := 1 to Len(aAnalitico)

		If aAnalitico[nJ][POS_CENARIO] == "2"
		
			cTes       := ""
			nPrecoVen  := 0
			cTipoPedVe := ""

			aPrecosVen := U_A022VALPL(	aAnalitico[nJ][POS_Z2_CONTRAT],;
										aAnalitico[nJ][POS_Z2_REVISA],;
										aAnalitico[nJ][POS_Z2_ROLE],;
										aAnalitico[nJ][POS_Z2_PROMED] )

			If AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) == "VACATION"
			
				cTes       := cTesVacati
				nPrecoVen  := aPrecosVen[1]
				cTipoPedVe := "1"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain

			ElseIf AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) == "ONCALL"
			
				cTes       := cTesOncall
				nPrecoVen  := aPrecosVen[5]
				cTipoPedVe := "2"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain

			ElseIf AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) == "DOMINGO"
			
				cTes       := cTesDoming
				nPrecoVen  := aPrecosVen[3]
				cTipoPedVe := "3"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain

			ElseIf AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) == "FERIADO"
			
				cTes       := cTesFeriad
				nPrecoVen  := aPrecosVen[4]
				cTipoPedVe := "4"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain

			ElseIf AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) == "MEDICAO"
			
				cTes       := &(GETMV("EC_TESREG")) // TES REGULAR
				nPrecoVen  := aPrecosVen[6]
				cTipoPedVe := "6" //1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain

			EndIf

			// Acumular os itens do pedido de venda
			If (nScan := AsCan( aPedVenda, { |X| 	X[PV_CONTRATO]       == aAnalitico[nJ][POS_Z2_CONTRAT]          .AND. ;
													X[PV_REVISAO]        == aAnalitico[nJ][POS_Z2_REVISA]           .AND. ;
													X[PV_PRODUTO]        == aAnalitico[nJ][POS_Z2_PROMED]           .AND. ;
													X[PV_TIPO_PED_VENDA] == aAnalitico[nJ][POS_TP_PED_VENDA]        .AND. ;
													X[PV_Z2_EC09]        == aAnalitico[nJ][POS_Z2_EC09]  			.AND. ;
													X[PV_Z2_CC]          == aAnalitico[nJ][POS_Z2_CC]               .AND. ;
													X[PV_Z2_ITEM]        == aAnalitico[nJ][POS_Z2_ITEM]             .AND. ;
													X[PV_Z2_EC05]        == aAnalitico[nJ][POS_Z2_EC05]             .AND. ;
													X[PV_Z2_EC06]        == aAnalitico[nJ][POS_Z2_EC06]             .AND. ;
													X[PV_Z2_EC08]        == aAnalitico[nJ][POS_Z2_EC08]             .AND. ;
													X[PV_Z2_EC10]        == aAnalitico[nJ][POS_Z2_EC10]             .AND. ;
													X[PV_Z2_EC07]        == aAnalitico[nJ][POS_Z2_EC07]             .AND. ;
													X[PV_Z2_CLASSE]      == aAnalitico[nJ][POS_Z2_CLASSE]           .AND. ;
													X[PV_Z2_CLORCD]      == aAnalitico[nJ][POS_Z2_CLORCD]           .AND. ;
													X[PV_Z2_CLORCC]      == aAnalitico[nJ][POS_Z2_CLORCC]           .AND. ;
													X[PV_Z2_OPERD]       == aAnalitico[nJ][POS_Z2_OPERD]            .AND. ;
													X[PV_Z2_OPERC]       == aAnalitico[nJ][POS_Z2_OPERC]            .AND. ;
													X[PV_Z2_UNIDORC]     == aAnalitico[nJ][POS_Z2_UNIDORC]                ;
													} )) > 0
				aPedVenda[nScan][PV_HORAS] += aAnalitico[nJ][POS_HORAS_A_MEDIR]
			Else

				aAdd ( aPedVenda,	{ 	aAnalitico[nJ][POS_Z2_CLIENTE],;			// 01 = Cliente
										aAnalitico[nJ][POS_Z2_LOJA],;				// 02 = Loja
										aAnalitico[nJ][POS_Z2_CONTRAT],;			// 03 = Contrato
										aAnalitico[nJ][POS_Z2_REVISA],;				// 04 = Revisao
										aAnalitico[nJ][POS_Z2_ROLE],;				// 05 = Role (ITEM do CNB) 
										aAnalitico[nJ][POS_Z2_PROMED],;				// 06 = Produto
										aAnalitico[nJ][POS_TP_PED_VENDA],;			// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
										aAnalitico[nJ][POS_ANL_COND_PG],;			// 08 = Condicao de Pagamento
										aAnalitico[nJ][POS_HORAS_A_MEDIR],;			// 09 = Horas (QUANTIDADE)
										nPrecoVen,;									// 10 = Preco de Venda
										cTes,;										// 11 = TES (TIPO DE ENTRADA E SAIDA)
										aAnalitico[nJ][POS_ANL_LOCAL_EST],;			// 12 = Local do Estoque
										cTipoPedVe,;								// 13 = Tipo de WorkLog | 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime | 
										aAnalitico[nJ][POS_Z2_DTINI],;				// 14 = Data Inicial do Periodo
										aAnalitico[nJ][POS_Z2_DTFIM],;				// 15 = Data Final do Periodo
										aAnalitico[nJ][POS_R_E_C_N_O_],;			// 16 = Recno do SZ2
										aAnalitico[nJ][POS_Z2_EC10],;				// 17 = ACCOUNT ID
										aAnalitico[nJ][POS_Z2_CC],;					// 18 = CC
										aAnalitico[nJ][POS_Z2_ITEM],;				// 19 = ITEM DO SZ2
										aAnalitico[nJ][POS_Z2_EC05],;				// 20 = EC05
										aAnalitico[nJ][POS_Z2_EC06],;				// 21 = EC06
										aAnalitico[nJ][POS_Z2_EC08],;				// 22 = EC08
										aAnalitico[nJ][POS_Z2_EC09],;				// 23 = EC09
										aAnalitico[nJ][POS_Z2_EC10],;				// 24 = EC10
										aAnalitico[nJ][POS_MOEDA],;					// 25 = MOEDA QUE CONSTA NO CONTRATO
										aAnalitico[nJ][POS_Z2_EC07],;				// 26 = EC07
										aAnalitico[nJ][POS_Z2_CLASSE],;				// 27 = CLASSE
										aAnalitico[nJ][POS_Z2_CLORCD],;				// 28 = Class Orc DB
										aAnalitico[nJ][POS_Z2_CLORCC],;				// 29 = Class Orc CR
										aAnalitico[nJ][POS_Z2_OPERD],;				// 30 = Operac Orc D
										aAnalitico[nJ][POS_Z2_OPERC],;				// 31 = Operac Orc C
										aAnalitico[nJ][POS_Z2_UNIDORC];				// 32 = Unidade Orc.
									} )
			EndIf
		EndIf		
	Next nJ

	// 2o. Geração do Pedido de Venda
	aPedVenda := aSort(aPedVenda,,,	{ |x, y|	x[PV_TIPO_PED_VENDA]+x[PV_CONTRATO]+x[PV_REVISAO]+x[PV_PRODUTO] <;
												y[PV_TIPO_PED_VENDA]+y[PV_CONTRATO]+y[PV_REVISAO]+y[PV_PRODUTO] ;
											})  

	If Len(aPedVenda) > 0
	
		aCabPedVen := {}
		aItePedVen := {}
		nItem      := 0
		lInicio    := .t.
		lGerouCab  := .f.
		cTipoPedVe := ""
		cChave     := ""
		For nJ := 1 to Len(aPedVenda)
		    
			If cChave <> aPedVenda[nJ][PV_CONTRATO]+aPedVenda[nJ][PV_REVISAO]
			
				If !lInicio

					U_A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave,aAnalitico )

				EndIf
			
				cNumMedica := ""
				aCabPedVen := {}
				aItePedVen := {}

				// Definicao dos dados do cabecalho do pedido de venda
				aAdd( aCabPedVen, { "C5_TIPO"    	, "N",										Nil	} )
				aAdd( aCabPedVen, { "C5_CLIENTE" 	, aPedVenda[nJ][PV_COD_CLIENTE],		Nil	} )
				aAdd( aCabPedVen, { "C5_LOJACLI" 	, aPedVenda[nJ][PV_LOJ_CLIENTE],		Nil	} )
				aAdd( aCabPedVen, { "C5_CLIENT"  	, aPedVenda[nJ][PV_COD_CLIENTE],		Nil	} )
				aAdd( aCabPedVen, { "C5_LOJAENT" 	, aPedVenda[nJ][PV_LOJ_CLIENTE],		Nil	} )
				aAdd( aCabPedVen, { "C5_CONDPAG" 	, aPedVenda[nJ][PV_COND_PGTO],			Nil	} )
				aAdd( aCabPedVen, { "C5_MEDICAO" 	, cNumMedica,							Nil	} )
				aAdd( aCabPedVen, { "C5_EC09" 		, aPedVenda[nJ][PV_EC09],	Nil	} )
				aAdd( aCabPedVen, { "C5_MOEDA" 		, aPedVenda[nJ][PV_MOEDA],				Nil	} )
				aAdd( aCabPedVen, { "C5_ECCONTR"	, aPedVenda[nJ][PV_CONTRATO],			Nil	} )
				aAdd( aCabPedVen, { "C5_ECREVCO"	, aPedVenda[nJ][PV_REVISAO],			Nil	} )
                aAdd( aCabPedVen, { "C5_NATUREZ"	, "101010001",	Nil	} )  // LEEF - MACHADO - 04/01/20
                aAdd( aCabPedVen, { "C5_MENNOTA"	, "1",	Nil	} )  // LEEF - MACHADO - 04/01/20
                
				cChave    := aPedVenda[nJ][PV_CONTRATO]+aPedVenda[nJ][PV_REVISAO]
				lInicio   := .f.
				nItem     := 0
				lGerouCab := .t.
			EndIf

			nItem += 1
			aLinha := {}
			aAdd( aLinha, { "C6_ITEM"	, StrZero(nItem, nTamC6_ITE),			Nil	} )
			aAdd( aLinha, { "C6_PRODUTO", aPedVenda[nJ][PV_PRODUTO],			Nil	} )
			aAdd( aLinha, { "C6_QTDVEN"	, aPedVenda[nJ][PV_HORAS],				Nil	} )
			aAdd( aLinha, { "C6_PRCVEN"	, aPedVenda[nJ][PV_PRECO_VENDA],		Nil	} )
			aAdd( aLinha, { "C6_TES"	, aPedVenda[nJ][PV_TES],				Nil	} )
			aAdd( aLinha, { "C6_QTDLIB" , aPedVenda[nJ][PV_HORAS],				Nil	} )
			aAdd( aLinha, { "C6_LOCAL"	, aPedVenda[nJ][PV_LOCAL_ESTOQUE],		Nil	} )

			If !Empty(aPedVenda[nJ][PV_TIPO_WORKLOG])

				aAdd( aLinha, { "C6_TPWORK"	, aPedVenda[nJ][PV_TIPO_WORKLOG],		Nil	} )
			EndIf
			
			aAdd( aLinha, { "C6_DTAINI"	, aPedVenda[nJ][PV_DT_INI_PERIODO],		Nil	} )
			aAdd( aLinha, { "C6_DTAFIM"	, aPedVenda[nJ][PV_DT_FIM_PERIODO],		Nil	} )
			aAdd( aLinha, { "C6_CCUSTO"	, aPedVenda[nJ][PV_Z2_CC],				Nil	} )
			aAdd( aLinha, { "C6_ITEMCC"	, aPedVenda[nJ][PV_Z2_ITEM],			Nil	} )
			aAdd( aLinha, { "C6_EC05CR"	, aPedVenda[nJ][PV_Z2_EC05],			Nil	} )
			aAdd( aLinha, { "C6_EC06CR"	, aPedVenda[nJ][PV_Z2_EC06],			Nil	} )
			aAdd( aLinha, { "C6_EC08CR"	, aPedVenda[nJ][PV_Z2_EC08],			Nil	} )
			aAdd( aLinha, { "C6_EC09CR"	, aPedVenda[nJ][PV_Z2_EC09],			Nil	} )
			aAdd( aLinha, { "C6_EC10C"	, aPedVenda[nJ][PV_Z2_EC10],			Nil	} )
			aAdd( aLinha, { "C6_EC07CR"	, aPedVenda[nJ][PV_Z2_EC07],			Nil	} )
			aAdd( aLinha, { "C6_CLVL"	, aPedVenda[nJ][PV_Z2_CLASSE],			Nil	} )
			aAdd( aLinha, { "C6_CLORCD"	, aPedVenda[nJ][PV_Z2_CLORCD],			Nil	} )
			aAdd( aLinha, { "C6_CLORCC"	, aPedVenda[nJ][PV_Z2_CLORCC],			Nil	} )
			aAdd( aLinha, { "C6_OPERD"	, aPedVenda[nJ][PV_Z2_OPERD],			Nil	} )
			aAdd( aLinha, { "C6_OPERC"	, aPedVenda[nJ][PV_Z2_OPERC],			Nil	} )
			aAdd( aLinha, { "C6_UNIORC"	, aPedVenda[nJ][PV_Z2_UNIDORC],			Nil	} )

			aAdd ( aItePedVen, aLinha )
		Next nJ
			
			//Gera Pedido de Venda
		If lGerouCab
			
			If Len(aCabPedVen) > 0 
				
				U_A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave, aAnalitico )
			EndIf
		EndIf
	EndIf

	//------------------------------------------------------------\\
	//---------------------< Fim Cenario 2 >----------------------\\
	//------------------------------------------------------------\\

	// Restaura areas anteriores
	RestArea( aArea )

Return ( Nil )

