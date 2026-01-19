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
±±³Funcao    ³ ECOA022B ³ Autor ³ Joao Mattos           ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Geracao das Medicoes                                       ³±±
±±³          ³ Cenario 3                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ECOA022B()                                                 ³±±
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
User Function ECOA022B( _aLog, aAnalitico, aSldMedicao )

	Local aArea       := GetArea()
	Local cLog        := ""
	Local nScan       := 0
	Local nJ          := 0
	Local nK          := 0
	Local nX          := 0
	Local aCabPedVen  := {}
	Local aItePedVen  := {}
	Local aLinha      := {}
	Local cTesVacati  := AllTrim(&(GetNewPar( "EC_TESVCA" , "XXX")))
	Local cTesOverti  := AllTrim(&(GetNewPar( "EC_TESOT"  , "XXX")))
	Local cTesOncall  := AllTrim(&(GetNewPar( "EC_TESONCA", "XXX")))
	Local cTesDoming  := AllTrim(&(GetNewPar( "EC_TESDOM" , "XXX")))
	Local cTesFeriad  := &(GETMV("EC_TESFER")) //AllTrim(GetNewPar( "EC_TESFER" , "XXX"))
	Local cTipoPedVe  := ""
	Local cTes        := ""
	Local nItem       := 0
	Local aReturn     := {.f., "", ""} // 1=Verdadeiro ou Falso 2=Log 3=Numero do Pedido de Venda 
	Local lInicio     := .t.
	Local nTamC6_ITE  := TamSx3("C6_ITEM")[1]	// Tamanho do campo item do pedido de venda
	Local aPedVenda   := {}
	Local aMedicao    := {}	// Array contendo as Medicoes		
	Local cChave      := ""	// Chave para a quebra
	Local cContrato   := ""
	Local nPrecoVen   := 0
	Local aCabMed     := {}
	Local aItensMed   := {}
	Local cNumMedica  := ""
	Local aMedContr   := {}
	Local cNumContra  := ""
	Local cNumRevisa  := ""                      
	Local aContratos  := {}
	Local cAliasCNB   := GetNextAlias()
	Local nMedVirtual := ""
	Local cCliente    := ""
	Local cLojaCli    := ""
	Local aQtdeCont   := {}
	Local nTamCN9_CO  := TamSx3("CN9_NUMERO")[1] // Tamanho do campo Contrato da tabela CN9
	Local nTamCN9_RE  := TamSx3("CN9_REVISA")[1] // Tamanho do campo Revisao  da tabela CN9
	Local aVendCNU    := {} // Vendedores para o pedido de venda avulso

	//------------------------------------------------------------\\
	//--------------------< Inicio Cenario 3 >--------------------\\
	//------------------------------------------------------------\\

	// Ordem por: Overtime + Tipo Pedido Venda + Contrato + Revisao + Data  
	aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_TP_PED_VENDA]+x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
													y[POS_TP_PED_VENDA]+y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
											})  
	
	// 1o. Abastecer Array de Pedidos de Venda para WorkLogs - VACATION - ONCALL - DOMINGO - FERIADO
	For nJ := 1 to Len(aAnalitico)

		If AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) <> "MEDICAO" .AND. aAnalitico[nJ][POS_CENARIO] == "3"
		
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

			EndIf

			// Acumular os itens do pedido de venda
			If (nScan := AsCan( aPedVenda, { |X| 	X[PV_CONTRATO]       == aAnalitico[nJ][POS_Z2_CONTRAT]          .AND. ;
													X[PV_REVISAO]        == aAnalitico[nJ][POS_Z2_REVISA]           .AND. ;
													X[PV_PRODUTO]        == aAnalitico[nJ][POS_Z2_PROMED]           .AND. ;
													X[PV_TIPO_PED_VENDA] == aAnalitico[nJ][POS_TP_PED_VENDA]        .AND. ;
													X[PV_Z2_EC09]        == aAnalitico[nJ][POS_Z2_EC09]				.AND. ;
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

	// 2o. Geracao das Medicoes
	// Ordem por: Contrato + Revisao + Produto + Data  
	aAnalitico := aSort(aAnalitico,,,	{ |x, y|		x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
														y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
											})

	For nJ := 1 to Len(aAnalitico)
	
		If aAnalitico[nJ][POS_TP_PED_VENDA] == "MEDICAO" .AND. aAnalitico[nJ][POS_CENARIO] == "3"

			// Medicao
			If aAnalitico[nJ][POS_HORAS_A_MEDIR] > 0

				// Acumular as medicoes
				If (nScan := AsCan( aMedicao, { |X| 	X[ME_CONTRATO]       == aAnalitico[nJ][POS_Z2_CONTRAT]          .AND. ;
														X[ME_REVISAO]        == aAnalitico[nJ][POS_Z2_REVISA]           .AND. ;
														X[ME_PRODUTO]        == aAnalitico[nJ][POS_Z2_PROMED]           .AND. ;
														X[ME_TIPO_PED_VENDA] == aAnalitico[nJ][POS_TP_PED_VENDA]        .AND. ;
														X[ME_Z2_EC09]        == aAnalitico[nJ][POS_Z2_EC09]  			.AND. ;
														X[ME_Z2_CC]          == aAnalitico[nJ][POS_Z2_CC]               .AND. ;
														X[ME_Z2_ITEM]        == aAnalitico[nJ][POS_Z2_ITEM]             .AND. ;
														X[ME_Z2_EC05]        == aAnalitico[nJ][POS_Z2_EC05]             .AND. ;
														X[ME_Z2_EC06]        == aAnalitico[nJ][POS_Z2_EC06]             .AND. ;
														X[ME_Z2_EC08]        == aAnalitico[nJ][POS_Z2_EC08]             .AND. ;
														X[ME_Z2_EC10]        == aAnalitico[nJ][POS_Z2_EC10]             .AND. ;
														X[ME_Z2_EC07]        == aAnalitico[nJ][POS_Z2_EC07]             .AND. ;
														X[ME_Z2_CLASSE]      == aAnalitico[nJ][POS_Z2_CLASSE]           .AND. ;
														X[ME_Z2_CLORCD]      == aAnalitico[nJ][POS_Z2_CLORCD]           .AND. ;
														X[ME_Z2_CLORCC]      == aAnalitico[nJ][POS_Z2_CLORCC]           .AND. ;
														X[ME_Z2_OPERD]       == aAnalitico[nJ][POS_Z2_OPERD]            .AND. ;
														X[ME_Z2_OPERC]       == aAnalitico[nJ][POS_Z2_OPERC]            .AND. ;
														X[ME_Z2_UNIDORC]     == aAnalitico[nJ][POS_Z2_UNIDORC]                ;
														} )) > 0
					aMedicao[nScan][ME_HORAS] += aAnalitico[nJ][POS_HORAS_A_MEDIR]
				Else

					aAdd ( aMedicao,	{ 	aAnalitico[nJ][POS_Z2_CLIENTE],;			// 01 = Cliente
											aAnalitico[nJ][POS_Z2_LOJA],;				// 02 = Loja
											aAnalitico[nJ][POS_Z2_CONTRAT],;			// 03 = Contrato
											aAnalitico[nJ][POS_Z2_REVISA],;				// 04 = Revisao
											aAnalitico[nJ][POS_Z2_ROLE],;				// 05 = Role (ITEM do CNB) 
											aAnalitico[nJ][POS_Z2_PROMED],;				// 06 = Produto
											aAnalitico[nJ][POS_TP_PED_VENDA],;			// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
											aAnalitico[nJ][POS_ANL_COND_PG],;			// 08 = Condicao de Pagamento
											aAnalitico[nJ][POS_HORAS_A_MEDIR],;			// 09 = Horas (QUANTIDADE)
											aAnalitico[nJ][POS_Z2_DTINI],;				// 10 = Data Inicial do Periodo
											aAnalitico[nJ][POS_Z2_DTFIM],;				// 11 = Data Final do Periodo
											aAnalitico[nJ][POS_PLANILHA],;				// 12 = Planilha
											aAnalitico[nJ][POS_PARCELA],;				// 13 = Parcela
											aAnalitico[nJ][POS_COMPETENCIA],;			// 14 = Competencia
											aAnalitico[nJ][POS_Z2_EC10],;				// 15 = ACCOUNT ID = EC09
											aAnalitico[nJ][POS_ITEM_CNB],;				// 16 = Item da CNB para gravar na medicao
											aAnalitico[nJ][POS_Z2_CC],;					// 17 = CC
											aAnalitico[nJ][POS_Z2_ITEM],;				// 18 = ITEM DO SZ2
											aAnalitico[nJ][POS_Z2_EC05],;				// 19 = EC05
											aAnalitico[nJ][POS_Z2_EC06],;				// 20 = EC06
											aAnalitico[nJ][POS_Z2_EC08],;				// 21 = EC08
											aAnalitico[nJ][POS_Z2_EC09],;				// 22 = EC09
											aAnalitico[nJ][POS_Z2_EC10],;				// 23 = EC10
											aAnalitico[nJ][POS_Z2_EC07],;				// 24 = EC07
											aAnalitico[nJ][POS_Z2_CLASSE],;				// 25 = CLASSE
											aAnalitico[nJ][POS_Z2_CLORCD],;				// 26 = Class Orc DB
											aAnalitico[nJ][POS_Z2_CLORCC],;				// 27 = Class Orc CR
											aAnalitico[nJ][POS_Z2_OPERD],;				// 28 = Operac Orc D
											aAnalitico[nJ][POS_Z2_OPERC],;				// 29 = Operac Orc C
											aAnalitico[nJ][POS_Z2_UNIDORC],;			// 30 = Unidade Orc.
											"X";										// 31 = Numero da Medicao Virtual
										} )
          		EndIf
			EndIf
		EndIf				
	Next nJ

	// 3o. Classificar Medicoes
	aMedicao := aSort(aMedicao,,,	{ |x, y|	x[ME_CONTRATO]+x[ME_REVISAO]+x[ME_PRODUTO] <;
												y[ME_CONTRATO]+y[ME_REVISAO]+y[ME_PRODUTO] ;
											})

	nJ := 1
	
	While nJ <= Len(aMedicao)
	
	
		If (nScan := aScan(	aSldMedicao, { |x| 	x[1] == aMedicao[nJ][ME_CONTRATO]	.and. x[2] == aMedicao[nJ][ME_REVISAO]	.and. x[3] == aMedicao[nJ][ME_PRODUTO]	} )) > 0

			If nScan <= Len(aMEdicao) .And. aMedicao[nJ][ME_HORAS] <= aSldMedicao[nScan][4] //manoel 09/12
			
				// atualiza o saldo da medicao
				aSldMedicao[nScan][4] -= aMedicao[nJ][ME_HORAS]
			Else

				CN9->( DbSetOrder(1) ) // Contratos: CN9_FILIAL + CN9_NUMERO (contrato) + CN9_REVISA (revisao)
				If CN9->( MsSeek(xFilial("CN9")+PadR(aMedicao[nJ][ME_CONTRATO],nTamCN9_CO)+PadR(aMedicao[nJ][ME_REVISAO],nTamCN9_RE)))
				
					_nMoeda    := CN9->CN9_MOEDA
				EndIf

				// Pesquisa Produto
				SB1->( DbSetOrder(1)) // B1_FILIAL + B1_COD
				SB1->( MsSeek(xFilial("SB1")+aMedicao[nJ][ME_PRODUTO]))

				nPrecoVen   := U_A022VALPL(	aMedicao[nJ][ME_CONTRATO],;
											aMedicao[nJ][ME_REVISAO],;
											aMedicao[nJ][ME_ROLE],;
											aMedicao[nJ][ME_PRODUTO] )[1]

				// adiciona no pedido de venda
				aAdd ( aPedVenda,	{ 	aMedicao[nJ][ME_COD_CLIENTE],;		// 01 = Cliente
										aMedicao[nJ][ME_LOJ_CLIENTE],;		// 02 = Loja
										aMedicao[nJ][ME_CONTRATO],;			// 03 = Contrato
										aMedicao[nJ][ME_REVISAO],;			// 04 = Revisao
										aMedicao[nJ][ME_ROLE],;				// 05 = Role (ITEM do CNB) 
										aMedicao[nJ][ME_PRODUTO],;			// 06 = Produto
										"PEDIDO_VENDA",;					// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
										aMedicao[nJ][ME_COND_PGTO],;		// 08 = Condicao de Pagamento
										aMedicao[nJ][ME_HORAS],;			// 09 = Horas (QUANTIDADE)
										nPrecoVen,;							// 10 = Preco de Venda
										&(GETMV("EC_TESREG")),;				// 11 = TES (TIPO DE ENTRADA E SAIDA)
										SB1->B1_LOCPAD,;					// 12 = Local do Estoque
										" ",;								// 13 = Tipo de WorkLog 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain
										aMedicao[nJ][ME_DT_INI_PERIODO],;	// 14 = Data Inicial do Periodo
										aMedicao[nJ][ME_DT_FIM_PERIODO],;	// 15 = Data Final do Periodo
										0,;		 							// 16 = Recno do SZ2
										aMedicao[nJ][ME_Z2_EC10],;			// 17 = ACCOUNT ID
										aMedicao[nJ][ME_Z2_CC],;			// 18 = CC
										aMedicao[nJ][ME_Z2_ITEM],;			// 19 = ITEM DO SZ2
										aMedicao[nJ][ME_Z2_EC05],;			// 20 = EC05
										aMedicao[nJ][ME_Z2_EC06],;			// 21 = EC06
										aMedicao[nJ][ME_Z2_EC08],;			// 22 = EC08
										aMedicao[nJ][ME_Z2_EC09],;			// 23 = EC09
										aMedicao[nJ][ME_Z2_EC10],;			// 24 = EC10
										_nMoeda,;							// 25 = MOEDA QUE CONSTA NO CONTRATO
										aMedicao[nJ][ME_Z2_EC07],;			// 26 = EC07
										aMedicao[nJ][ME_Z2_CLASSE],;		// 27 = CLASSE
										aMedicao[nJ][ME_Z2_CLORCD],;		// 28 = Class Orc DB
										aMedicao[nJ][ME_Z2_CLORCC],;		// 29 = Class Orc CR
										aMedicao[nJ][ME_Z2_OPERD],;			// 30 = Operac Orc D
										aMedicao[nJ][ME_Z2_OPERC],;			// 31 = Operac Orc C
										aMedicao[nJ][ME_Z2_UNIDORC];		// 32 = Unidade Orc.
									} )
				// tira da medicao
				aDel ( aMedicao, nJ )
				aSize( aMedicao, Len(aMedicao)-1 )
				nJ -= 1                                                           
				
			EndIf
		EndIf   
		
		nJ += 1
		
	EndDo

	// 4o. Validar as Medicoes
	aMedicao := aSort(aMedicao,,,	{ |x, y|	x[ME_CONTRATO]+x[ME_REVISAO]+x[ME_ITEM_CNB] <;
												y[ME_CONTRATO]+y[ME_REVISAO]+y[ME_ITEM_CNB] ;
											})

	aContratos := {}
	For nJ := 1 to Len(aMedicao)
	
		If (nScan := AsCan( aContratos, { |X| 	X[1] == aMedicao[nJ][ME_CONTRATO]	.AND. 	;
												X[2] == aMedicao[nJ][ME_REVISAO]	.AND. 	;
												X[3] == aMedicao[nJ][ME_ITEM_CNB]			;
												} )) == 0
			aAdd ( aContratos, { 	aMedicao[nJ][ME_CONTRATO],;
									aMedicao[nJ][ME_REVISAO],;
									aMedicao[nJ][ME_ITEM_CNB],;
									0;
								})
			nScan := Len(aContratos)
		EndIf

		aContratos[nScan][4] += 1	
	Next nJ

	aContratos := aSort(aContratos,,,	{ |x, y|	x[1]+x[2]+x[3] <;
													y[1]+y[2]+y[3] ;
											})
	For nJ := 1 to Len(aContratos)
	
		If (nScan := AsCan( aQtdeCont, { |X| 	X[1] == aContratos[nJ][1]	.AND.	;
												X[2] == aContratos[nJ][2]			;
												} )) == 0
			aAdd ( aQtdeCont, { 	aContratos[nJ][1],;
									aContratos[nJ][2],;
									0;
								})
			nScan := Len(aQtdeCont)
		EndIf
	
		If aContratos[nJ][4] > aQtdeCont[nScan][3]
		
			aQtdeCont[nScan][3] := aContratos[nJ][4]
		EndIf	
	Next nJ

	aQtdeCont := aSort(aQtdeCont,,,	{ |x, y|	x[1]+x[2] <;
												y[1]+y[2] ;
									})

	// Incrementar itens de medicao conforme tabela CNB
	For nJ := 1 to Len(aQtdeCont)
	
		For nK := 1 to aQtdeCont[nJ][3]
		
			cQuery := " SELECT CNB_CONTRA, CNB_REVISA, CNB_ITEM, CNB_PRODUT  "
			cQuery += " FROM " + RetSqlName("CNB") + " CNB "
			cQuery += " WHERE CNB.CNB_FILIAL = '" + xFilial("CNB") + "' "
			cQuery += "   AND CNB.CNB_CONTRA = '" + aQtdeCont[nJ][1] + "' "
			cQuery += "   AND CNB.CNB_REVISA = '" + aQtdeCont[nJ][2] + "' "
			cQuery += "   AND CNB.CNB_SLDMED > 0 "
			cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
			cQuery += "   ORDER BY CNB_CONTRA, CNB_ITEM "
			dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )
			While !Eof()

				nMedVirtual := StrZero(nK, 6)
				If (nScan := AsCan( aMedicao,	{ |X| 	X[ME_CONTRATO]	== (cAliasCNB)->CNB_CONTRA	.AND.	;
														X[ME_REVISAO]	== (cAliasCNB)->CNB_REVISA	.AND.	;
														X[ME_ITEM_CNB]	== (cAliasCNB)->CNB_ITEM	.AND.	;
														X[ME_MED_VIRTUAL]	== "X"						;
												} )) > 0
					aMedicao[nScan][ME_MED_VIRTUAL] := nMedVirtual
				Else

					If (nScan := AsCan( aMedicao, { |X|	X[ME_CONTRATO]	== (cAliasCNB)->CNB_CONTRA	.AND.	;
														X[ME_REVISAO]	== (cAliasCNB)->CNB_REVISA			;
															} )) > 0

						aAdd ( aMedicao,	{ 	aMedicao[nScan][ME_COD_CLIENTE],;		// 01 = Cliente
												aMedicao[nScan][ME_LOJ_CLIENTE],;		// 02 = Loja
												aMedicao[nScan][ME_CONTRATO],;			// 03 = Contrato
												aMedicao[nScan][ME_REVISAO],;			// 04 = Revisao
												aMedicao[nScan][ME_ROLE],;				// 05 = Role (ITEM do CNB) 
												(cAliasCNB)->CNB_PRODUT,;				// 06 = Produto
												aMedicao[nScan][ME_TIPO_PED_VENDA],;	// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
												aMedicao[nScan][ME_COND_PGTO],;			// 08 = Condicao de Pagamento
												0,;										// 09 = Horas (QUANTIDADE)
												aMedicao[nScan][ME_DT_INI_PERIODO],;	// 10 = Data Inicial do Periodo
												aMedicao[nScan][ME_DT_FIM_PERIODO],;	// 11 = Data Final do Periodo
												aMedicao[nScan][ME_PLANILHA],;			// 12 = Planilha
												aMedicao[nScan][ME_PARCELA],;			// 13 = Parcela
												aMedicao[nScan][ME_COMPETENCIA],;		// 14 = Competencia
												aMedicao[nScan][ME_Z2_EC10],;			// 15 = ACCOUNT ID = EC10
												(cAliasCNB)->CNB_ITEM,;					// 16 = Item da CNB para gravar na medicao
												aMedicao[nScan][ME_Z2_CC],;				// 17 = CC
												"",;									// 18 = ITEM DO SZ2
												aMedicao[nScan][ME_Z2_EC05],;			// 19 = EC05
												aMedicao[nScan][ME_Z2_EC06],;			// 20 = EC06
												aMedicao[nScan][ME_Z2_EC08],;			// 21 = EC08
												aMedicao[nScan][ME_Z2_EC09],;			// 22 = EC09
												aMedicao[nScan][ME_Z2_EC10],;			// 23 = EC10
												aMedicao[nScan][ME_Z2_EC07],;			// 24 = EC07
												aMedicao[nScan][ME_Z2_CLASSE],;	 		// 25 = CLASSE
												aMedicao[nScan][ME_Z2_CLORCD],;			// 26 = Class Orc DB
												aMedicao[nScan][ME_Z2_CLORCC],;			// 27 = Class Orc CR
												aMedicao[nScan][ME_Z2_OPERD],;			// 28 = Operac Orc D
												aMedicao[nScan][ME_Z2_OPERC],;			// 29 = Operac Orc C
												aMedicao[nScan][ME_Z2_UNIDORC],;		// 30 = Unidade Orc.
												nMedVirtual;							// 31 = Numero da Medicao Virtual
											} )
					EndIf
				EndIf

				dbSelectArea(cAliasCNB)
				dbSkip()
			EndDo
			dbSelectArea(cAliasCNB)
			dbCloseArea()
		Next nK
	Next nJ

	// 5o. Gerar Medicoes
	aMedicao := aSort(aMedicao,,,	{ |x, y|	x[ME_CONTRATO]+x[ME_REVISAO]+x[ME_MED_VIRTUAL] <;
												y[ME_CONTRATO]+y[ME_REVISAO]+y[ME_MED_VIRTUAL] ;
											})
	cContrato := ""
	If Len(aMedicao) > 0
	
		lInicio   := .t.
		aReturn   := {}
		aMedContr := {}
		cChave    := ""
		aCabMed   := {}
		aItensMed := {}
		
		For nJ := 1 to Len(aMedicao)
		    
			If cChave <> aMedicao[nJ][ME_CONTRATO]+aMedicao[nJ][ME_REVISAO]+aMedicao[nJ][ME_MED_VIRTUAL]
			
				If !lInicio

					// Programa que executa a rotina automatica CNTA120 - Inclusao
					MsgRun( OemToAnsi("Aguarde. Gerando Medição de Contrato"),"Processando",		{ || aReturn := U_ECOA024( aCabMed, aItensMed ) } )
					
					cNumContra := ""
					cNumRevisa := ""
					If ( nScan := AsCan( aMedContr, { |X| X[1]+X[2] == cContrato } ) ) > 0
					
						cNumContra := aMedContr[nScan][1]
						cNumRevisa := aMedContr[nScan][2]
					EndIf
		
					If aReturn[1] // Sucesso
					
						// Setando que este contrato foi medido e encerrado com sucesso
						If nScan > 0
						
							aMedContr[nScan][4] := .t.
						EndIf
		
						cLog := "Sucesso na geracao da Medicao do Contrato (ECOA022B) " + AllTrim(cNumContra) + " - Revisao: " + AllTrim(cNumRevisa) + CRLF
						cLog += aReturn[2]
						cLog += "-----------------------------------------------" + CRLF
		
						aAdd( _aLog, cLog )
						
						// Atualizar Datas do Cronograma Fisico da Primeira WorkLog, pois supoe-se que todas deverão estar no mesmo periodo
						If Len(aWorksMarc) > 0
						
							DbSelectArea("SC6") // Itens do Pedido de Venda
							DbSetOrder(1) // C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
							DbSeek( xFilial("SC6") + SC5->C5_NUM, .T. )
							While !Eof() .and. C6_FILIAL == xFilial("SC6") .and. C6_NUM == SC5->C5_NUM
							
								If (nScan := aScan(aWorksMarc, { |x| x[2] == SC6->C6_PRODUTO } )) > 0
		
								    RecLock("SC6",.f.)
								    SC6->C6_DTAINI := aWorksMarc[nScan][3]
								    SC6->C6_DTAFIM := aWorksMarc[nScan][4]
								    SC6->C6_TES    := &(GETMV("EC_TESREG"))
								    MsUnLock()
								EndIf
								
								DbSelectArea("SC6")
								DbSkip()
							EndDo
						EndIf
					Else // Erro
					
						cLog := "Erro na geracao da Medicao do Contrato " + AllTrim(cNumContra) + " - Revisao: " + AllTrim(cNumRevisa) + CRLF
						cLog += aReturn[2]
		
						aAdd( _aLog, cLog )
					EndIf
				EndIf
			
				aCabMed   := {}
				aItensMed := {}
	
				cNumMedica := CriaVar("CND_NUMMED")
				
				aAdd( aCabMed, { "CND_CONTRA", aMedicao[nJ][ME_CONTRATO],			Nil		} )
				aAdd( aCabMed, { "CND_REVISA", aMedicao[nJ][ME_REVISAO],			Nil		} )
				aAdd( aCabMed, { "CND_COMPET", aMedicao[nJ][ME_COMPETENCIA],		Nil		} )
				aAdd( aCabMed, { "CND_NUMERO", aMedicao[nJ][ME_PLANILHA],			Nil		} )
				aAdd( aCabMed, { "CND_NUMMED", cNumMedica,							Nil		} )
				aAdd( aCabMed, { "CND_PARCEL", aMedicao[nJ][ME_PARCELA],			Nil		} )
				
				cContrato := aMedicao[nJ][ME_CONTRATO]+aMedicao[nJ][ME_REVISAO]
	
				// Servira para relacionar o numero da medicao com o contrato e verificar se esta foi encerrada
				aAdd ( aMedContr, { 	aMedicao[nJ][ME_CONTRATO],;
										aMedicao[nJ][ME_REVISAO],;
										cNumMedica,;
										.f. } ) // indica se a medicao foi encerrada
	
				cChave    := aMedicao[nJ][ME_CONTRATO]+aMedicao[nJ][ME_REVISAO]+aMedicao[nJ][ME_MED_VIRTUAL]
				lInicio   := .f.
				nItem     := 0
				lGerouCab := .t.
			EndIf

			aLinha   := {}                                   
			aAdd( aLinha, { "CNE_ITEM"  , aMedicao[nJ][ME_ITEM_CNB],							Nil		} )
			aAdd( aLinha, { "CNE_PRODUT", aMedicao[nJ][ME_PRODUTO],								Nil		} )
			aAdd( aLinha, { "CNE_CONTRA", aMedicao[nJ][ME_CONTRATO],							Nil		} )
			aAdd( aLinha, { "CNE_REVISA", aMedicao[nJ][ME_REVISAO],								Nil		} )
			aAdd( aLinha, { "CNE_QUANT" , rOUND(aMedicao[nJ][ME_HORAS],2),						Nil		} )//MANOEL
			//aAdd( aLinha, { "CNE_DTAINI", aMedicao[nJ][ME_DT_INI_PERIODO],						Nil		} )
			//aAdd( aLinha, { "CNE_DTAFIM", aMedicao[nJ][ME_DT_FIM_PERIODO],						Nil		} )
			aAdd( aLinha, { "CNE_EXCEDE", '2',													Nil		} )
			aAdd( aLinha, { "CNE_CC"	, aMedicao[nJ][ME_Z2_CC],								Nil		} )
			aAdd( aLinha, { "CNE_ITEMCT", aMedicao[nJ][ME_Z2_ITEM],								Nil		} )
			aAdd( aLinha, { "CNE_EC05CR", aMedicao[nJ][ME_Z2_EC05],								Nil		} )
			aAdd( aLinha, { "CNE_EC06CR", aMedicao[nJ][ME_Z2_EC06],								Nil		} )
			aAdd( aLinha, { "CNE_EC08CR", aMedicao[nJ][ME_Z2_EC08],								Nil		} )
			aAdd( aLinha, { "CNE_EC09CR", aMedicao[nJ][ME_Z2_EC09],								Nil		} )
			aAdd( aLinha, { "CNE_EC10C", aMedicao[nJ][ME_Z2_EC10],								Nil		} )
			aAdd( aLinha, { "CNE_EC07CR", aMedicao[nJ][ME_Z2_EC07],								Nil		} )
			aAdd( aLinha, { "CNE_CLVL"	, aMedicao[nJ][ME_Z2_CLASSE],							Nil		} )
			aAdd( aLinha, { "CNE_CLORCD", aMedicao[nJ][ME_Z2_CLORCD],							Nil		} )
			aAdd( aLinha, { "CNE_CLORCC", aMedicao[nJ][ME_Z2_CLORCC],							Nil		} )
			aAdd( aLinha, { "CNE_OPERD"	, aMedicao[nJ][ME_Z2_OPERD],							Nil		} )
			aAdd( aLinha, { "CNE_OPERC"	, aMedicao[nJ][ME_Z2_OPERC],							Nil		} )
			aAdd( aLinha, { "CNE_UNIORC", aMedicao[nJ][ME_Z2_UNIDORC],							Nil		} )

			aAdd ( aItensMed, aLinha )
			
		Next nJ
			
		//Gera Medicao
		If lGerouCab
			
			If Len(aCabMed) > 0 

				// Programa que executa a rotina automatica CNTA120 - Inclusao
				MsgRun( OemToAnsi("Aguarde. Gerando Medição de Contrato"),"Processando",		{ || aReturn := U_ECOA024( aCabMed, aItensMed ) } )
				
				cNumContra := ""
				cNumRevisa := ""
				If ( nScan := AsCan( aMedContr, { |X| X[1]+X[2] == cContrato } ) ) > 0
				
					cNumContra := aMedContr[nScan][1]
					cNumRevisa := aMedContr[nScan][2]
				EndIf
	
				If aReturn[1] // Sucesso
				
					// Setando que este contrato foi medido e encerrado com sucesso
					If nScan > 0
					
						aMedContr[nScan][4] := .t.
					EndIf
	
					cLog := "Sucesso na geracao da Medicao do Contrato (ECOA022B) " + AllTrim(cNumContra) + " - Revisao: " + AllTrim(cNumRevisa) + CRLF
					cLog += aReturn[2]
					cLog += "-----------------------------------------------" + CRLF
	
					aAdd( _aLog, cLog )
					
					// Atualizar Datas do Cronograma Fisico da Primeira WorkLog, pois supoe-se que todas deverão estar no mesmo periodo
					If Len(aWorksMarc) > 0
					
						DbSelectArea("SC6") // Itens do Pedido de Venda
						DbSetOrder(1) // C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
						DbSeek( xFilial("SC6") + SC5->C5_NUM, .T. )
						While !Eof() .and. C6_FILIAL == xFilial("SC6") .and. C6_NUM == SC5->C5_NUM
						
							If (nScan := aScan(aWorksMarc, { |x| x[2] == SC6->C6_PRODUTO } )) > 0
	
							    RecLock("SC6",.f.)
							    SC6->C6_DTAINI := aWorksMarc[nScan][3]
							    SC6->C6_DTAFIM := aWorksMarc[nScan][4]
							    SC6->C6_TES    := &(GETMV("EC_TESREG"))
							    MsUnLock()
							EndIf
							
							DbSelectArea("SC6")
							DbSkip()
						EndDo
					EndIf
				Else // Erro
				
					cLog := "Erro na geracao da Medicao do Contrato " + AllTrim(cNumContra) + " - Revisao: " + AllTrim(cNumRevisa) + CRLF
					cLog += aReturn[2]
	
					aAdd( _aLog, cLog )
				EndIf
			EndIf
		EndIf

		aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA] <;
														y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA] ;
												})  
		// Atualizando o numero da medicao na tabela WorkLog
		For nJ := 1 to Len(aMedContr)
		
			// Se estiver preenchido o numero da medicao e foi encerrada, atualiza worklog com as medicoes
			If !Empty( aMedContr[nJ][3] ) .and. aMedContr[nJ][4] 
			
				Begin Transaction
				
					For nK := 1 to Len(aAnalitico)
	
						If aAnalitico[nK][POS_Z2_CONTRAT]+aAnalitico[nK][POS_Z2_REVISA] == aMedContr[nJ][1]+aMedContr[nJ][2]
						
							DbSelectArea("SZ2")
							DbGoTo(aAnalitico[nK][POS_R_E_C_N_O_])
							RecLock("SZ2",.f.)
								SZ2->Z2_MEDICAO := aMedContr[nJ][3]
							MsUnLock()
						EndIf
					Next nK
				End Transaction
			EndIf
		Next nJ
	EndIf

	// 6o. Geração do Pedido de Venda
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
		    
			// Somente pedidos de venda VACATION, ONCALL, DOMINGO ou FERIADO
			If !AllTrim(aPedVenda[nJ][PV_TIPO_PED_VENDA]) $ "MEDICAO"

				If cChave <> aPedVenda[nJ][PV_CONTRATO]+aPedVenda[nJ][PV_REVISAO]
				
					If !lInicio

						U_A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave, aAnalitico )
					EndIf
				
					// Pesquisa o numero da medicao para este contrato
					cNumMedica := ""
					If (nScan := AsCan( aMedContr, { |X| X[1] == aPedVenda[nJ][PV_CONTRATO] .AND. X[2] == aPedVenda[nJ][PV_REVISAO] } )) > 0
					
						cNumMedica := aMedContr[nScan][3]
					EndIf

					aCabPedVen := {}
					aItePedVen := {}

					// Definicao dos dados do cabecalho do pedido de venda
					aAdd( aCabPedVen, { "C5_TIPO"    	, "N",										Nil	} )
					aAdd( aCabPedVen, { "C5_CLIENTE" 	, aPedVenda[nJ][PV_COD_CLIENTE],		Nil	} )
					aAdd( aCabPedVen, { "C5_LOJACLI" 	, aPedVenda[nJ][PV_LOJ_CLIENTE],		Nil	} )
					aAdd( aCabPedVen, { "C5_CLIENT"  	, aPedVenda[nJ][PV_COD_CLIENTE],		Nil	} )
					aAdd( aCabPedVen, { "C5_LOJAENT" 	, aPedVenda[nJ][PV_LOJ_CLIENTE],		Nil	} )
					aAdd( aCabPedVen, { "C5_CONDPAG" 	, aPedVenda[nJ][PV_COND_PGTO],			Nil	} )
					aAdd( aCabPedVen, { "C5_MEDICAO" 	, cNumMedica,								Nil	} )
					aAdd( aCabPedVen, { "C5_EC09" 		, aPedVenda[nJ][PV_EC09],	Nil	} )
					aAdd( aCabPedVen, { "C5_MOEDA" 		, aPedVenda[nJ][PV_MOEDA],	Nil	} )
					aAdd( aCabPedVen, { "C5_ECCONTR"	, aPedVenda[nJ][PV_CONTRATO],	Nil	} )
					aAdd( aCabPedVen, { "C5_ECREVCO"	, aPedVenda[nJ][PV_REVISAO],	Nil	} )
                    aAdd( aCabPedVen, { "C5_NATUREZ"	, "101010001",	Nil	} )  // LEEF - MACHADO - 04/01/20
                    aAdd( aCabPedVen, { "C5_MENNOTA"	, "2",	Nil	} )  // LEEF - MACHADO - 04/01/20
					//------------------------------------------------------------\\
					//-------< Vendedores para o Pedido de Venda Avulso >---------\\
					//------------------------------------------------------------\\
					aVendCNU := U_A22CNTVEN( aPedVenda[nJ][PV_CONTRATO] )
					
					For nX	:= 1 to Len( aVendCNU )
					
						// atualizando os vendedores e comissao no cabecalho do orcamento
						aAdd( aCabPedVen, { "C5_VEND"  + AllTrim( Str(nX) ), aVendCNU[nX][1],	Nil	} )
						aAdd( aCabPedVen, { "C5_COMIS" + AllTrim( Str(nX) ), aVendCNU[nX][2],	Nil	} )
					Next nX
					//------------------------------------------------------------\\
					//----< Fim - Vendedores para o Pedido de Venda Avulso >------\\
					//------------------------------------------------------------\\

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
			EndIf
		Next nJ
			
			//Gera Pedido de Venda
		If lGerouCab
			
			If Len(aCabPedVen) > 0 
				
				U_A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave, aAnalitico )
			EndIf
		EndIf
	EndIf

	//------------------------------------------------------------\\
	//---------------------< Fim Cenario 3 >----------------------\\
	//------------------------------------------------------------\\

	RestArea( aArea )

Return ( Nil )
