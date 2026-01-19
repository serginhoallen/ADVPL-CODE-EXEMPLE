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
#Define ME_ACCOUNT_ID          15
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
±±³Funcao    ³ ECOA022  ³ Autor ³ Joao Mattos           ³ Data ³24/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Geracao das Medicoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ECOA022()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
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
User Function ECOA022()

	Local aArea       := GetArea()
	Local aAreaSB1    := SB1->( GetArea())
	Local aAreaSZ2    := SZ2->( GetArea())
	Local aAreaCN9    := CN9->( GetArea())
	Local aAreaZZ1    := ZZ1->( GetArea())
	Local cLog        := ""
	Local aAnalitico  := {}
	Local aBkpAnalit  := {}
	Local aDados      := {}
	Local nScan       := 0
	Local cTipPedVen  := ""
	Local nJ          := 0
	Local nK          := 0
	Local nX          := 0
	Local aCabPedVen  := {}
	Local aItePedVen  := {}
	Local aLinha      := {}
	Local cTesVacati  := &(AllTrim(GetNewPar( "EC_TESVCA" , "XXX")))
	Local cTesOverti  := &(GetMV("EC_TESOT")) //AllTrim(GetNewPar( "EC_TESOT"  , "XXX"))   // ASSIS 
	Local cTesOncall  := &(GetMV("EC_TESONCA")) //AllTrim(GetNewPar( "EC_TESONCA", "XXX")) // ASSIS 
	Local cTesDoming  := &(GetMV("EC_TESDOM"))//AllTrim(GetNewPar( "EC_TESDOM" , "XXX")) // ASSIS 
	Local cTesFeriad  := &(GETMV("EC_TESFER")) //AllTrim(GetNewPar( "EC_TESFER" , "XXX"))
	Local cTipoPedVe  := ""
	Local cTes        := ""
	Local lOk         := !"XXX" $ (cTesVacati+cTesOverti+cTesOncall+cTesDoming+cTesFeriad)
	Local nItem       := 0
	Local aReturn     := {.f., "", ""} // 1=Verdadeiro ou Falso 2=Log 3=Numero do Pedido de Venda 
	Local lInicio     := .t.
	Local nTamC6_ITE  := TamSx3("C6_ITEM")[1]	// Tamanho do campo item do pedido de venda
	Local nTamCNE_IT  := TamSx3("CNE_ITEM")[1]	// Tamanho do campo item da medicao
	Local nTamCN9_CO  := TamSx3("CN9_NUMERO")[1] // Tamanho do campo Contrato da tabela CN9
	Local nTamCN9_RE  := TamSx3("CN9_REVISA")[1] // Tamanho do campo Revisao  da tabela CN9
	Local cAliasCNB   := GetNextAlias()
	Local nDiaSemana  := Nil
	Local aPedVenda   := {}
	Local nDiaSemCon  := 0	// dia da semana do contrato
	Local nHorasBase  := 0	// horas base
	Local cDescFeria  := ""	// indica se desconta feriado da base de horas
	Local aMedicao    := {}	// Array contendo as Medicoes		
	Local cChave      := ""	// Chave para a quebra
	Local cCodCli     := ""
	Local cLojCli     := ""
	Local cContrato   := ""
	Local cRevisa     := ""
	Local cRole       := ""
	Local cProduto    := ""
	Local cTipoPV     := ""
	Local cCondPgto   := ""
	Local nPrecoVen   := 0
	Local cLocalEst   := ""
	Local lDesFerBas  := .f.
	Local dDataIni    := Ctod('  /  /  ') // data inicial do periodo
	Local dDataFim    := Ctod('  /  /  ') // data final do periodo
	Local cPlanilha   := ""
	Local cParcela    := ""
	Local aCabMed     := {}
	Local aItensMed   := {}
	Local cCompetenc  := ""
	Local nSemMedica  := 0	// Horas acumuladas de Medicao
	Local nSemTrabal  := 0	// Horas acumuladas trabalhadas
	Local nSemFeriad  := 0	// Horas acumuladas de Feriado
	Local nSemOverti  := 0	// Horas calculadas de Overtime da Semana
	Local nConMedica  := 0	// Horas acumuladas de Medicao
	Local nConOverti  := 0	// Horas acumuladas de OverTime 
	Local dDtProxFec  := CToD('  /  /  ')
	Local cNumMedica  := ""
	Local aMedContr   := {}
	Local cAccountID  := ""
	Local cNumContra  := ""
	Local cNumRevisa  := ""                      
	Local cItemCNB    := "001"
	Local cZ2_CC      := ""	// CC
	Local cZ2_Item    := ""	// ITEM DO SZ2
	Local cZ2_EC05    := ""	// EC05
	Local cZ2_EC06    := ""	// EC06
	Local cZ2_EC08    := ""	// EC08
	Local cZ2_EC09    := ""	// EC09
	Local cZ2_EC10    := ""	// EC10
	Local _nMoeda     := 0
	Local cZ2_EC07    := ""	// EC07
	Local cZ2_CLASSE  := ""	// CLASSE
	Local cZ2_CLORCD  := ""	// Class Orc DB
	Local cZ2_CLORCC  := ""	// Class Orc CR
	Local cZ2_OPERD   := ""	// Operac Orc D
	Local cZ2_OPERC   := ""	// Operac Orc C
	Local cZ2_UNIDORC := ""	// Unidade Orc.
	Local aOvertime   := {}	// Controle das horas de overtime para a geracao da medicao sem estas horas
	Local nQtdeMedir  := 0
	Local cAliasTMP   := GetNextAlias()
	Local dDtAntFec   := CToD('  /  /  ')
	Local dDtFinFech  := CToD('  /  /  ')
	Local aPeriodo    := {}
	Local dDtInicial  := CToD('  /  /  ')
	Local aWorkOvert  := {} // Workslogs do periodo que podem ser gravadas horas overtime
	Local nOverJaCalc := 0  // Quantidade de horas de overtime ja calculadas
	Local nRecnoSZ2   := 0	// Numero do registro do worklog
	Local aSldMedicao := {} // Saldo da Medicao
	Local aWorkHsOver := {} // Worklogs que serao atualizados as horas de overtime
	Local aVendCNU    := {} // Vendedores para o pedido de venda avulso
						
	Private aWorksMarc := {} // workslogs marcados
	Private _aLog      := {}

  	If lOk

		CN9->( DbSetOrder(1) ) // Contratos: CN9_FILIAL + CN9_NUMERO (contrato) + CN9_REVISA (revisao)
		ZZ1->( DbSetOrder(2) ) // Feriados: ZZ1_FILIAL + ZZ1_CALEND (calendario) + ZZ1_DTAFER (data)

		Private cMarca := oFWMark:Mark()
	
		// Pesquisa Produto
		SB1->( DbSetOrder(1)) // B1_FILIAL + B1_COD
		SB1->( MsSeek(xFilial("SB1")+(_cAliasSZ2)->Z2_PROMED))
		
		DbSelectArea(_cAliasSZ2)
		DbGoTop()
		While !Eof()
		
			If oFWMark:IsMark(cMarca) //para cada marcado
				
				nDiaSemana := Dow((_cAliasSZ2)->Z2_DATA)
				cTipPedVen := Iif( AllTrim((_cAliasSZ2)->Z2_CATCODE) == "Sim", "VACATION", Iif( AllTrim((_cAliasSZ2)->Z2_ONCALL) == "Sim", "ONCALL", "" ) )
				
				cTipPedVen := "MEDICAO" // Ax em 180823 - 17:30 
				
				cCondPgto  := ""
				_nMoeda    := 0
				If CN9->( MsSeek(xFilial("CN9")+PadR((_cAliasSZ2)->Z2_CONTRAT,nTamCN9_CO)+PadR((_cAliasSZ2)->Z2_REVISA,nTamCN9_RE)))
				
					cCondPgto  := CN9->CN9_CONDPG
					_nMoeda    := CN9->CN9_MOEDA
				Else

					cLog := "Não encontrado o Contrato: " + AllTrim((_cAliasSZ2)->Z2_CONTRAT) + " - Revisao: " + AllTrim((_cAliasSZ2)->Z2_REVISA) + "." + CRLF
					aAdd( _aLog, cLog )
					lOk := .f.
					Exit
				EndIf

				If Empty(cTipPedVen)

					// Verificar se data eh feriado
					// Feriado nao eh considerado para OVERTIME
					// Pesquisa calendario de feriados
					If ZZ1->( MsSeek(xFilial("ZZ1") + CN9->CN9_CALEND + DToS((_cAliasSZ2)->Z2_DATA) ))

						cTipPedVen := "MEDICAO"   // cTipPedVen := "FERIADO"  // Ax em 180823 - 17:30 
					EndIf

					If Empty(cTipPedVen)
	
						//Verificar se data eh domingo
						If nDiaSemana == 1 
		
							// cTipPedVen := "DOMINGO"   // Ax em 180823 - 17:30 
						EndIf
	
						If Empty(cTipPedVen)
						
							cTipPedVen := "MEDICAO"
						EndIf
					EndIf
				EndIf

				nDiaSemCon := 0	// dia da semana do contrato
				nHorasBase := 0	// horas base
				cDescFeria := ""	// indica se desconta feriado da base de horas
				cItemCNB   := "001"
				
				// Pesquisar CNB - Itens da Planilha
				// CNB_FILIAL + CNB_CONTRA + CNB_REVISA + CNB_NUMERO + CNB_ITEM (Chave Unica)
				cQuery := " SELECT TOP 1 CNB_CONTRA, CNB_ITEM, CNB_PRODUT, CNB_DIASEM, CNB_HORBAS, CNB_VALOVE, CNB_DESFER, CNB_VALDOM, "
				cQuery += "              CNB_VALFER, CNB_VALONC, CNB_VLUNIT, CNB_SLDMED "
				cQuery += " FROM " + RetSqlName("CNB") + " CNB "
				cQuery += " WHERE CNB.CNB_FILIAL = '" + xFilial("CNB") + "' "
				cQuery += "   AND CNB.CNB_CONTRA = '" + (_cAliasSZ2)->Z2_CONTRAT + "' "
				cQuery += "   AND CNB.CNB_REVISA = '" + (_cAliasSZ2)->Z2_REVISA  + "' "
				cQuery += "   AND CNB.CNB_PRODUT = '" + (_cAliasSZ2)->Z2_PROMED + "' "
				cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
				dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )
				If !Eof()

					nDiaSemCon := Val((cAliasCNB)->CNB_DIASEM)	// dia da semana do contrato
					nHorasBase := (cAliasCNB)->CNB_HORBAS			// horas base
					cDescFeria := (cAliasCNB)->CNB_DESFER			// indica se desconta feriado da base de horas
					cItemCNB   := (cAliasCNB)->CNB_ITEM

					If nDiaSemCon == 0

					 	nDiaSemCon := 1
					EndIf

					If (nScan := aScan(	aSldMedicao, { |x| 	x[1] == (_cAliasSZ2)->Z2_CONTRAT	.and.;
															x[2] == (_cAliasSZ2)->Z2_REVISA		.and.;
															x[3] == (_cAliasSZ2)->Z2_PROMED } )) == 0

						aAdd( aSldMedicao, { 	(_cAliasSZ2)->Z2_CONTRAT,;
										   		(_cAliasSZ2)->Z2_REVISA,;
												(_cAliasSZ2)->Z2_PROMED,;
												(cAliasCNB)->CNB_SLDMED;
											 } )
					EndIf
                Else
          		
					dbSelectArea(cAliasCNB)
					dbCloseArea()
					Loop

				EndIf
				
				dbSelectArea(cAliasCNB)
				dbCloseArea()

				If (nScan := aScan(_a_WorkLog, { |x| x[1] == (_cAliasSZ2)->Z2_WORKLOG } )) > 0
				
					aAdd ( aWorksMarc, {_a_WorkLog[nScan][1], _a_WorkLog[nScan][6], _a_WorkLog[nScan][2], _a_WorkLog[nScan][3] } )
				EndIf
                                
				// Array Analitico
				aDados := {		cTipPedVen,;						// 01 - Tipo de Pedido de Venda
								(_cAliasSZ2)->Z2_CATCODE,;			// 02 - Catcode
								(_cAliasSZ2)->Z2_ONCALL,;			// 03 - Oncall
								(_cAliasSZ2)->Z2_WORKLOG,;			// 04 - Worklog
								(_cAliasSZ2)->Z2_PRODUTO,;			// 05 - Produto
								(_cAliasSZ2)->Z2_CONTRAT,;			// 06 - Contrato
								(_cAliasSZ2)->Z2_REVISA,;			// 07 - Revisao
								AllTrim((_cAliasSZ2)->Z2_ROLE),;	// 08 - Role
								(_cAliasSZ2)->Z2_HORAS,;			// 09 - Horas
								(_cAliasSZ2)->Z2_CC,;				// 10 - Centro de Custo --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_ITEM,;				// 11 - Item --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_EC05,;				// 12 - EC05 --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_EC06,;				// 13 - EC06 --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_EC08,;				// 14 - EC08 --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_EC09,;				// 15 - EC09 --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_EC10,;				// 16 - EC10 --< GRAVAR NO PEDIDO e MEDICAO >-- // ACCOUNT ID
								(_cAliasSZ2)->Z2_DATA,;				// 17 - Data
								(_cAliasSZ2)->Z2_DTINI,;			// 18 - Data Inicial
								(_cAliasSZ2)->Z2_DTFIM,;			// 19 - Data Final
								(_cAliasSZ2)->R_E_C_N_O_,;			// 20 - Numero do registro
								(_cAliasSZ2)->Z2_CLIENTE,;			// 21 - Codigo do cliente
								(_cAliasSZ2)->Z2_LOJA,;				// 22 - Loja
								cCondPgto,;							// 23 - Condicao de pagamento do cliente
								SB1->B1_LOCPAD,;					// 24 - Local padrao do estoque que consta no produto
								nDiaSemana,;						// 25 - Dia da semana 1=Domingo 2=Segunda 3=Terca 4=Quarta 5=Quinta 6=Sexta 7=Sabado
								nDiaSemCon,;						// 26 - Dia da semana do contrato
								nHorasBase,;						// 27 - Horas Base
								cDescFeria,;						// 28 - Indica se desconta feriado da base de horas
								(_cAliasSZ2)->CNF_NUMERO,;			// 29 - Planilha
								(_cAliasSZ2)->CNF_PARCEL,;			// 30 - Parcela
								(_cAliasSZ2)->COMPETENC,;			// 31 - Competencia
								(_cAliasSZ2)->Z2_PROMED,;			// 32 - Produto da Medicao
								cItemCNB,;							// 33 - Item do CNB. Servira para gravar o item da medicao
								_nMoeda,;							// 34 - Moeda que consta no Contrato
								(_cAliasSZ2)->Z2_EC07,;				// 35 - EC07 --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->Z2_CLASSE,;			// 36 - CLASSE --< GRAVAR NO PEDIDO e MEDICAO >--
								(_cAliasSZ2)->CENARIO,;				// 37 - CENARIO
								(_cAliasSZ2)->Z2_HRSMED,;			// 38 - HORAS A MEDIR
								(_cAliasSZ2)->Z2_CLORCD,;			// 39 - Class Orc DB
								(_cAliasSZ2)->Z2_CLORCC,;			// 40 - Class Orc CR
								(_cAliasSZ2)->Z2_OPERD,;			// 41 - Operac Orc D
								(_cAliasSZ2)->Z2_OPERC,;			// 42 - Operac Orc C
								(_cAliasSZ2)->Z2_UNIDORC,;			// 43 - Unidade Orc.
								.T.,;								// 44 - Indica se eh um Worklog marcado
								(_cAliasSZ2)->Z2_HRSOVER;			// 45 - Horas de Overtime ja calculadas
							}

				aAdd ( aAnalitico, aDados )
				
				// Periodo Inicial e Final por Contrato - Revisao - Recurso
				// Com objetivo de identificar a menor data inicial e a maior data final
				If (nScan := aScan(aPeriodo, 	{ |x| 	x[1] == (_cAliasSZ2)->Z2_CONTRAT .and. x[2] == (_cAliasSZ2)->Z2_REVISA .and.;
														x[3] == (_cAliasSZ2)->Z2_PROMED } )) == 0
					aAdd( aPeriodo, { 	(_cAliasSZ2)->Z2_CONTRAT,;
										(_cAliasSZ2)->Z2_REVISA,;
										(_cAliasSZ2)->Z2_PROMED,;
										(_cAliasSZ2)->Z2_DTINI,;
										(_cAliasSZ2)->Z2_DTFIM;
									 } )
				Else

					If (_cAliasSZ2)->Z2_DTINI < aPeriodo[nScan][4]
					
						aPeriodo[nScan][4] := (_cAliasSZ2)->Z2_DTINI 
					EndIf
				
					If (_cAliasSZ2)->Z2_DTFIM > aPeriodo[nScan][5]
					
						aPeriodo[nScan][5] := (_cAliasSZ2)->Z2_DTFIM 
					EndIf
				EndIf
				// Fim - Periodo Inicial e Final por Contrato - Revisao - Recurso

			EndIf
		
			DbSelectArea(_cAliasSZ2)
			DbSkip()
		EndDo

		If lOk
		
			//------------------------------------------------------------\\
			//--------------------< Inicio Cenario 1 >--------------------\\
			//------------------------------------------------------------\\

			// Ordem por: Overtime + Tipo Pedido Venda + Contrato + Revisao + Data  
			aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_TP_PED_VENDA]+x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
															y[POS_TP_PED_VENDA]+y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
													})  
			
			// 1o. Abastecer Array de Pedidos de Venda para WorkLogs - VACATION - ONCALL - DOMINGO - FERIADO
			For nJ := 1 to Len(aAnalitico)
	
				If AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) <> "MEDICAO" .AND. aAnalitico[nJ][POS_CENARIO] == "1"
				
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
						aPedVenda[nScan][PV_HORAS] += aAnalitico[nJ][POS_Z2_HORAS]
					Else

						aAdd ( aPedVenda,	{ 	aAnalitico[nJ][POS_Z2_CLIENTE],;			// 01 = Cliente
												aAnalitico[nJ][POS_Z2_LOJA],;				// 02 = Loja
												aAnalitico[nJ][POS_Z2_CONTRAT],;			// 03 = Contrato
												aAnalitico[nJ][POS_Z2_REVISA],;				// 04 = Revisao
												aAnalitico[nJ][POS_Z2_ROLE],;				// 05 = Role (ITEM do CNB) 
												aAnalitico[nJ][POS_Z2_PROMED],;				// 06 = Produto
												aAnalitico[nJ][POS_TP_PED_VENDA],;			// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
												aAnalitico[nJ][POS_ANL_COND_PG],;			// 08 = Condicao de Pagamento
												aAnalitico[nJ][POS_Z2_HORAS],;				// 09 = Horas (QUANTIDADE)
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

			SB1->( DbSetOrder(1) ) // B1_FILIAL + B1_COD
			CN9->( DbSetOrder(1) ) // Contratos: CN9_FILIAL + CN9_NUMERO (contrato) + CN9_REVISA (revisao)
			ZZ1->( DbSetOrder(2) ) // Feriados: ZZ1_FILIAL + ZZ1_CALEND (calendario) + ZZ1_DTAFER (data)

			cChave := ""	// Chave para a quebra

			// Ordem por: Contrato + Revisao + Produto + Data  
			aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
															y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
													})

			aBkpAnalit := aClone(aAnalitico) // Guarda Array Anterior
			aTmpAnalit := aClone(aAnalitico) // Array temporario para novo calculo do overtime
			For nJ := 1 to Len(aAnalitico)

				// Serao considerados para overtime somente os WorkLogs, MEDICAO, DOMINGO e FERIADO.
				If !AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) $ "VACATION|ONCALL" .AND. aAnalitico[nJ][POS_CENARIO] == "1"

					If cChave <> aAnalitico[nJ][POS_Z2_CONTRAT]+aAnalitico[nJ][POS_Z2_REVISA]+aAnalitico[nJ][POS_Z2_PROMED]
		
						cChave  := aAnalitico[nJ][POS_Z2_CONTRAT]+aAnalitico[nJ][POS_Z2_REVISA]+aAnalitico[nJ][POS_Z2_PROMED]
	
						// Verifica a data anterior do fechamento para trazer worklogs já processadas ou não
						dDtInicial := aAnalitico[nJ][POS_Z2_DATA]
						dDtFinFech := aAnalitico[nJ][POS_Z2_DATA]
						If (nScan := aScan(aPeriodo, 	{ |x| 	x[1] == aAnalitico[nJ][POS_Z2_CONTRAT] .and. x[2] == aAnalitico[nJ][POS_Z2_REVISA] .and.;
																x[3] == aAnalitico[nJ][POS_Z2_PROMED] } )) > 0
							dDtInicial := aPeriodo[nScan][4]
							dDtFinFech := aPeriodo[nScan][5]
						EndIf

						dDtAntFec := dDtInicial

						If Dow(dDtAntFec) <> aAnalitico[nJ][POS_DIA_SEM_CONT]
						
							While .t.
							
							    dDtAntFec --
							    
							    If Dow(dDtAntFec) == aAnalitico[nJ][POS_DIA_SEM_CONT]
							    
							    	Exit
							    EndIf
							EndDo

							// Data Inicial = dDtAntFec
							// Data Final   = dDtFinFech  
							cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO, Z2_ROLE, Z2_HORAS, Z2_CC, Z2_CLASSE, Z2_ITEM, Z2_CATCODE, Z2_REVISA, " + CRLF
							cQuery += "        Z2_EC05, Z2_EC06, Z2_EC07, Z2_EC08, Z2_EC09, Z2_EC10, Z2_DATA, Z2_DTINI, Z2_DTFIM, Z2_CONTRAT, Z2_ONCALL, R_E_C_N_O_, " + CRLF 
							cQuery += "        Z2_CLIENTE, Z2_LOJA, Z2_PROMED, Z2_HRSMED, " + CRLF
						    cQuery += "        Z2_CLORCD, Z2_CLORCC, Z2_OPERD, Z2_OPERC, Z2_UNIDORC, Z2_HRSOVER " + CRLF // NEWS
							cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 " + CRLF
							cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' " 										+ CRLF
							cQuery += "   AND SZ2.Z2_CLIENTE = '" + aAnalitico[nJ][POS_Z2_CLIENTE] + "' " 						+ CRLF
							cQuery += "   AND SZ2.Z2_LOJA    = '" + aAnalitico[nJ][POS_Z2_LOJA] + "' " 							+ CRLF
							cQuery += "   AND SZ2.Z2_DATA BETWEEN '" + DtoS(dDtAntFec) + "' AND '" + DtoS(dDtFinFech) + "' " 	+ CRLF
							cQuery += "   AND SZ2.Z2_EC10    = '" + aAnalitico[nJ][POS_Z2_EC10]    + "' "						+ CRLF
							cQuery += "   AND SZ2.Z2_CONTRAT = '" + aAnalitico[nJ][POS_Z2_CONTRAT] + "' " 						+ CRLF
							cQuery += "   AND SZ2.Z2_REVISA  = '" + aAnalitico[nJ][POS_Z2_REVISA]  + "' "						+ CRLF
							cQuery += "   AND SZ2.Z2_PROMED  = '" + aAnalitico[nJ][POS_Z2_PROMED]  + "' " 						+ CRLF
							cQuery += "   AND SZ2.Z2_GERAME = '1' " + CRLF
							cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' " + CRLF
							MemoWrite("\ECOA022_WORKLOG.SQL", cQuery)
							dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
							TcSetField(cAliasTMP,"Z2_DATA","D",8,0)
							TcSetField(cAliasTMP,"Z2_DTINI","D",8,0)
							TcSetField(cAliasTMP,"Z2_DTFIM","D",8,0)
							dbGoTop()
							While !Eof()
						
								// Se o worklog nao foi marcado, seleciona-lo
								If (nScan := aScan(aBkpAnalit, { |x| x[POS_Z2_WORKLOG] == (cAliasTMP)->Z2_WORKLOG } )) == 0
								
									cTipPedVen := Iif( AllTrim((cAliasTMP)->Z2_CATCODE) == "1", "VACATION", Iif( AllTrim((cAliasTMP)->Z2_ONCALL) == "1", "ONCALL", "" ) )

									cTipPedVen := "MEDICAO"  // Ax em 180823 - 17:30 

									If !AllTrim(cTipPedVen) $ "VACATION|ONCALL"
	
										nDiaSemana := Dow((cAliasTMP)->Z2_DATA)
	
										// Pesquisa Produto
										SB1->( MsSeek(xFilial("SB1")+(cAliasTMP)->Z2_PROMED))
	
										cCondPgto  := ""
										_nMoeda    := 0
										If CN9->( MsSeek(xFilial("CN9")+PadR((cAliasTMP)->Z2_CONTRAT,nTamCN9_CO)+PadR((cAliasTMP)->Z2_REVISA,nTamCN9_RE)))
										
											cCondPgto  := CN9->CN9_CONDPG
											_nMoeda    := CN9->CN9_MOEDA
										EndIf
						
										If Empty(cTipPedVen)
						
											// Verificar se data eh feriado
											// Feriado nao eh considerado para OVERTIME
											// Pesquisa calendario de feriados
											If ZZ1->( MsSeek(xFilial("ZZ1") + CN9->CN9_CALEND + DToS((cAliasTMP)->Z2_DATA) ))
						
												cTipPedVen := "MEDICAO" // cTipPedVen := "FERIADO" 				   // Ax em 180823 - 17:30 
												// cTipPedVen := '' // Ax em 180823 - 17:30 
												
											EndIf
						
											If Empty(cTipPedVen)
							
												//Verificar se data eh domingo
												If nDiaSemana == 1 
								
													//cTipPedVen := "DOMINGO"
													cTipPedVen := 'MEDICAO' // Ax em 180823 - 17:30 

												EndIf
							
												If Empty(cTipPedVen)
												
													cTipPedVen := "MEDICAO" //cTipPedVen := "WORK_OUT_RANGE"
												//	cTipPedVen := '' // Ax em 180823 - 17:30 
												EndIf
											EndIf
										EndIf
		
										nDiaSemCon := 0	// dia da semana do contrato
										nHorasBase := 0	// horas base
										cDescFeria := ""	// indica se desconta feriado da base de horas
										cItemCNB   := "001"
						
										// Pesquisar CNB - Itens da Planilha
										// CNB_FILIAL + CNB_CONTRA + CNB_REVISA + CNB_NUMERO + CNB_ITEM (Chave Unica)
										cQuery := " SELECT TOP 1 CNB_CONTRA, CNB_ITEM, CNB_PRODUT, CNB_DIASEM, CNB_HORBAS, CNB_VALOVE, CNB_DESFER, CNB_VALDOM, "
										cQuery += "              CNB_VALFER, CNB_VALONC, CNB_VLUNIT "
										cQuery += " FROM " + RetSqlName("CNB") + " CNB "
										cQuery += " WHERE CNB.CNB_FILIAL = '" + xFilial("CNB") + "' "
										cQuery += "   AND CNB.CNB_CONTRA = '" + (cAliasTMP)->Z2_CONTRAT + "' "
										cQuery += "   AND CNB.CNB_REVISA = '" + (cAliasTMP)->Z2_REVISA  + "' "
										cQuery += "   AND CNB.CNB_PRODUT = '" + (cAliasTMP)->Z2_PROMED  + "' "
										cQuery += "   AND CNB.D_E_L_E_T_ = ' ' "
										dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )
										If !Eof()
						
											nDiaSemCon := Val((cAliasCNB)->CNB_DIASEM)	// dia da semana do contrato
											nHorasBase := (cAliasCNB)->CNB_HORBAS			// horas base
											cDescFeria := (cAliasCNB)->CNB_DESFER			// indica se desconta feriado da base de horas
											cItemCNB   := (cAliasCNB)->CNB_ITEM
						
											If nDiaSemCon == 0
						
											 	nDiaSemCon := 1
											EndIf
										Else
						          		
											dbSelectArea(cAliasCNB)
											dbCloseArea()
											Loop
						
										EndIf
										
										dbSelectArea(cAliasCNB)
										dbCloseArea()
	
										// Array Analitico
										aDados := {	cTipPedVen,;													// 01 - Tipo de Pedido de Venda
													Iif(AllTrim((cAliasTMP)->Z2_CATCODE)=="1","Sim","Não"),;	// 02 - Catcode
													Iif(AllTrim((cAliasTMP)->Z2_ONCALL)=="1","Sim","Não"),;		// 03 - Oncall
													(cAliasTMP)->Z2_WORKLOG,;			// 04 - Worklog
													(cAliasTMP)->Z2_PRODUTO,;			// 05 - Produto
													(cAliasTMP)->Z2_CONTRAT,;			// 06 - Contrato
													(cAliasTMP)->Z2_REVISA,;			// 07 - Revisao
													AllTrim((cAliasTMP)->Z2_ROLE),;		// 08 - Role
													(cAliasTMP)->Z2_HORAS,;				// 09 - Horas
													(cAliasTMP)->Z2_CC,;				// 10 - Centro de Custo --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_ITEM,;				// 11 - Item --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_EC05,;				// 12 - EC05 --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_EC06,;				// 13 - EC06 --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_EC08,;				// 14 - EC08 --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_EC09,;				// 15 - EC09 --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_EC10,;				// 16 - EC10 --< GRAVAR NO PEDIDO e MEDICAO >-- ACCOUNT ID
													(cAliasTMP)->Z2_DATA,;				// 17 - Data
													(cAliasTMP)->Z2_DTINI,;				// 18 - Data Inicial
													(cAliasTMP)->Z2_DTFIM,;				// 19 - Data Final
													(cAliasTMP)->R_E_C_N_O_,;			// 20 - Numero do registro
													(cAliasTMP)->Z2_CLIENTE,;			// 21 - Codigo do cliente
													(cAliasTMP)->Z2_LOJA,;				// 22 - Loja
													cCondPgto,;							// 23 - Condicao de pagamento do cliente
													SB1->B1_LOCPAD,;					// 24 - Local padrao do estoque que consta no produto
													nDiaSemana,;						// 25 - Dia da semana 1=Domingo 2=Segunda 3=Terca 4=Quarta 5=Quinta 6=Sexta 7=Sabado
													nDiaSemCon,;						// 26 - Dia da semana do contrato
													nHorasBase,;						// 27 - Horas Base
													cDescFeria,;						// 28 - Indica se desconta feriado da base de horas
													aAnalitico[nJ][POS_PLANILHA],;		// 29 - Planilha
													aAnalitico[nJ][POS_PARCELA],;		// 30 - Parcela
													aAnalitico[nJ][POS_COMPETENCIA],;	// 31 - Competencia
													(cAliasTMP)->Z2_PROMED,;			// 32 - Produto da Medicao
													cItemCNB,;							// 33 - Item do CNB. Servira para gravar o item da medicao
													_nMoeda,;							// 34 - Moeda que consta no Contrato
													(cAliasTMP)->Z2_EC07,;				// 35 - EC07 --< GRAVAR NO PEDIDO e MEDICAO >--
													(cAliasTMP)->Z2_CLASSE,;			// 36 - CLASSE --< GRAVAR NO PEDIDO e MEDICAO >--
													aAnalitico[nJ][POS_CENARIO],;		// 37 - CENARIO
													(cAliasTMP)->Z2_HRSMED,;			// 38 - HORAS A MEDIR
													(cAliasTMP)->Z2_CLORCD,;			// 39 - Class Orc DB
													(cAliasTMP)->Z2_CLORCC,;			// 40 - Class Orc CR
													(cAliasTMP)->Z2_OPERD,;				// 41 - Operac Orc D
													(cAliasTMP)->Z2_OPERC,;				// 42 - Operac Orc C
													(cAliasTMP)->Z2_UNIDORC,;			// 43 - Unidade Orc.
													.F.,;								// 44 - Indica se Worklog foi marcado
													(cAliasTMP)->Z2_HRSOVER;			// 45 - Horas de Overtime ja calculadas
													}
						
										aAdd ( aTmpAnalit, aDados )
									EndIf
								EndIf

								dbSelectArea(cAliasTMP)
								dbSkip()
							EndDo
							
							dbSelectArea(cAliasTMP)
							dbCloseArea()
						EndIf
					EndIf
				EndIf
			Next nJ

			aAnalitico := aClone(aTmpAnalit) // Analitico com worklogs de todo o periodo, independente se foram processados ou nao
	
			//--< Variaveis auxiliares para acumular na semana >--\\
			nSemMedica := 0	// Horas acumuladas de Medicao
			nSemTrabal := 0	// Horas acumuladas trabalhadas
			nSemFeriad := 0	// Horas acumuladas de Feriado
			nSemOverti := 0	// Horas calculadas de Overtime da Semana
			//--< Fim - Variaveis auxiliares para acumular na semana >--\\
			
			//--< Variaveis auxiliares para acumular por contrato - revisao - produto >--\\ 
			nConMedica := 0	// Horas acumuladas de Medicao
			nConOverti := 0	// Horas acumuladas de OverTime 
			//--< Fim - Variaveis auxiliares para acumular por contrato - revisao - produto >--\\ 
	
			lDesFerBas  := .f.	// Indica se descontara as horas do feriado das horas base
			cChave      := ""	// Chave para a quebra
			lInicio     := .t.
			cCodCli     := ""
			cLojCli     := ""
			cContrato   := ""
			cRevisa     := ""
			cRole       := ""
			cProduto    := ""
			cTipoPV     := ""
			cCondPgto   := ""
			nPrecoVen   := 0
			cTes        := cTesOverti 
			cLocalEst   := ""
			cTipoPedVe  := "5"	// 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime
			dDataIni    := Ctod('  /  /  ') // data inicial do periodo
			dDataFim    := Ctod('  /  /  ') // data final do periodo
			cPlanilha   := ""
			cParcela    := ""
			cCompetenc  := ""
			aMedicao    := {}
			dDtProxFec  := CToD('  /  /  ')
			cAccountID  := ""
			cItemCNB    := ""
			cZ2_CC      := ""	// CC
			cZ2_Item    := ""	// ITEM DO SZ2
			cZ2_EC05    := ""	// EC05
			cZ2_EC06    := ""	// EC06
			cZ2_EC08    := ""	// EC08
			cZ2_EC09    := ""	// EC09
			cZ2_EC10    := ""	// EC10
			_nMoeda     := 0	// Moeda que consta no Contrato
			cZ2_EC07    := ""	// EC07
			cZ2_CLASSE  := ""	// CLASSE
			cZ2_CLORCD  := ""	// Class Orc DB
			cZ2_CLORCC  := ""	// Class Orc CR
			cZ2_OPERD   := ""	// Operac Orc D
			cZ2_OPERC   := ""	// Operac Orc C
			cZ2_UNIDORC := ""	// Unidade Orc.
			aWorkOvert  := {}	// Workslogs do periodo que podem ser gravadas horas overtime
			nOverJaCalc := 0    // Quantidade de horas de overtime ja calculadas
			nRecnoSZ2   := 0	// Numero do registro do worklog

			// Ordem por: Contrato + Revisao + Produto + Data  
			aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
															y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
													})
			
			// 2o. Abastecer Array de Pedidos de Venda OVERTIME e Gerar Medicoes
			For nJ := 1 to Len(aAnalitico)
	
				// Serao considerados para overtime somente os WorkLogs, MEDICAO, DOMINGO e FERIADO.
				If !AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) $ "VACATION|ONCALL" .AND. aAnalitico[nJ][POS_CENARIO] == "1"
	
					If cChave <> aAnalitico[nJ][POS_Z2_CONTRAT]+aAnalitico[nJ][POS_Z2_REVISA]+aAnalitico[nJ][POS_Z2_PROMED]
		
						If !lInicio
						
							If nHorasBase > 0
							
								// analisar se tem overtime
								// descontar feriados das horas base
								If lDesFerBas
			
									nHorasBase -= nSemFeriad
								EndIf 
				
								nSemOverti := nHorasBase - nSemTrabal
								
								If nSemOverti < 0 // Tem Overtime na Semana
								
									nSemOverti := Abs(nSemOverti)
									
									// Desconta o Overtime ja calculado
									nSemOverti := nSemOverti - nOverJaCalc
									
									If nSemOverti > 0 // Tem Overtime na Semana
									
										//--< Atualizar Horas de Overtime no Worklog >--\\
										If nRecnoSZ2 > 0

											// Grava Overtime no ultimo worklog marcada
											aAdd( aWorkHsOver, {cContrato, cRevisa, nRecnoSZ2, nSemOverti} )
										Else
										
											If Len(aWorkOvert) > 0
											
												// Grava Overtime no primeiro worklog da semana independente se foi marcado pelo usuario
												nRecnoSZ2 := aWorkOvert[1]
												aAdd( aWorkHsOver, {cContrato, cRevisa, nRecnoSZ2, nSemOverti} )
											EndIf
										EndIf
										//--< Fim - Atualizar Horas de Overtime no Worklog >--\\

										nConOverti += nSemOverti		// Horas acumuladas de OverTime por Contrato
									EndIf
								EndIf
							EndIf
							
							If Round(nConOverti,2) > 0 // Se houve horas overtime por contrato - gerar pedido de venda

								// Pedido de Venda OverTime
								aAdd ( aPedVenda,	{ 	cCodCli,;		// 01 = Cliente
														cLojCli,;		// 02 = Loja
														cContrato,;		// 03 = Contrato
														cRevisa,;		// 04 = Revisao
														cRole,;			// 05 = Role (ITEM do CNB) 
														cProduto,;		// 06 = Produto
														"OVERTIME",;	// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
														cCondPgto,;		// 08 = Condicao de Pagamento
														nConOverti,;	// 09 = Horas (QUANTIDADE)
														nPrecoVen,;		// 10 = Preco de Venda
														cTes,;			// 11 = TES (TIPO DE ENTRADA E SAIDA)
														cLocalEst,;		// 12 = Local do Estoque
														"5",;			// 13 = Tipo de WorkLog | 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime | 
														dDataIni,;		// 14 = Data Inicial do Periodo
														dDataFim,;		// 15 = Data Final do Periodo
														nRecnoSZ2,;		// 16 = Recno do SZ2
														cAccountID,;	// 17 = ACCOUNT ID = EC09
														cZ2_CC,;		// 18 = CC
														cZ2_Item,;		// 19 = ITEM DO SZ2
														cZ2_EC05,;		// 20 = EC05
														cZ2_EC06,;		// 21 = EC06
														cZ2_EC08,;		// 22 = EC08
														cZ2_EC09,;		// 23 = EC09
														cZ2_EC10,;		// 24 = EC10
														_nMoeda,;		// 25 = Moeda que consta no Contrato
														cZ2_EC07,;		// 26 = EC07
														cZ2_CLASSE,;	// 27 = CLASSE
														cZ2_CLORCD,;	// 28 = Class Orc DB
														cZ2_CLORCC,;	// 29 = Class Orc CR
														cZ2_OPERD,;		// 30 = Operac Orc D
														cZ2_OPERC,;		// 31 - Operac Orc C
														cZ2_UNIDORC;	// 32 - Unidade Orc.
													} )

								aAdd ( aOvertime, { cContrato, cRevisa, cProduto, nConOverti } )
							EndIf
		
							// Inicializa as variaveis da Semana
							nSemMedica  := 0	// Horas acumuladas de Medicao
							nSemTrabal  := 0	// Horas acumuladas trabalhadas
							nSemFeriad  := 0	// Horas acumuladas de Feriado
							nSemOverti  := 0	// Horas calculadas de Overtime da Semana
							nOverJaCalc := 0	// Horas de Overtime ja Calculadas
							nRecnoSZ2   := 0	// Ultimo worklog marcado da semana
							aWorkOvert  := {}	// Workslogs da semana

							// Inicializa as variaveis do Contrato
							nConMedica := 0	// Horas acumuladas de Medicao
							nConOverti := 0	// Horas acumuladas de OverTime
						EndIf
	
						cChave  := aAnalitico[nJ][POS_Z2_CONTRAT]+aAnalitico[nJ][POS_Z2_REVISA]+aAnalitico[nJ][POS_Z2_PROMED]
						lInicio := .f.	
	
						// Variaveis para montagem do pedido de venda e medicao
						cCodCli     := aAnalitico[nJ][POS_Z2_CLIENTE]
						cLojCli     := aAnalitico[nJ][POS_Z2_LOJA]
						cContrato   := aAnalitico[nJ][POS_Z2_CONTRAT]
						cRevisa     := aAnalitico[nJ][POS_Z2_REVISA]
						cRole       := aAnalitico[nJ][POS_Z2_ROLE]
						cProduto    := aAnalitico[nJ][POS_Z2_PROMED]
						cTipoPV     := aAnalitico[nJ][POS_TP_PED_VENDA]
						cCondPgto   := aAnalitico[nJ][POS_ANL_COND_PG]
						nPrecoVen   := U_A022VALPL(	aAnalitico[nJ][POS_Z2_CONTRAT],;
													aAnalitico[nJ][POS_Z2_REVISA],;
													aAnalitico[nJ][POS_Z2_ROLE],;
													aAnalitico[nJ][POS_Z2_PROMED] )[2]
						cLocalEst   := aAnalitico[nJ][POS_ANL_LOCAL_EST]
						dDataIni    := aAnalitico[nJ][POS_Z2_DTINI]
						dDataFim    := aAnalitico[nJ][POS_Z2_DTFIM]
						cPlanilha   := aAnalitico[nJ][POS_PLANILHA]
						cParcela    := aAnalitico[nJ][POS_PARCELA]
						cCompetenc  := aAnalitico[nJ][POS_COMPETENCIA]
						cAccountID  := aAnalitico[nJ][POS_Z2_EC10]
						cItemCNB    := aAnalitico[nJ][POS_ITEM_CNB]
						cZ2_Item    := aAnalitico[nJ][POS_Z2_ITEM]		// 19 = ITEM DO SZ2
						cZ2_EC05    := aAnalitico[nJ][POS_Z2_EC05]		// 20 = EC05
						cZ2_EC06    := aAnalitico[nJ][POS_Z2_EC06]		// 21 = EC06
						cZ2_EC08    := aAnalitico[nJ][POS_Z2_EC08]		// 22 = EC08
						cZ2_EC09    := aAnalitico[nJ][POS_Z2_EC09]		// 23 = EC09
						cZ2_EC10    := aAnalitico[nJ][POS_Z2_EC10]		// 24 = EC10
						_nMoeda     := aAnalitico[nJ][POS_MOEDA]		// 25 = Moeda que consta no Contrato
						cZ2_EC07    := aAnalitico[nJ][POS_Z2_EC07]		// 26 = EC07
						cZ2_CLASSE  := aAnalitico[nJ][POS_Z2_CLASSE]	// 27 = CLASSE
						cZ2_CLORCD  := aAnalitico[nJ][POS_Z2_CLORCD]	// 28 - Class Orc DB
						cZ2_CLORCC  := aAnalitico[nJ][POS_Z2_CLORCC]	// 29 - Class Orc CR
						cZ2_OPERD   := aAnalitico[nJ][POS_Z2_OPERD]		// 30 - Operac Orc D
						cZ2_OPERC   := aAnalitico[nJ][POS_Z2_OPERC]		// 31 - Operac Orc C
						cZ2_UNIDORC := aAnalitico[nJ][POS_Z2_UNIDORC]	// 32 - Unidade Orc.
	
						// Verifica a data do proximo fechamento para verificar OverTime
					    dDtProxFec := aAnalitico[nJ][POS_Z2_DATA]
						
						While .t.
						
						    dDtProxFec ++
						    
						    If Dow(dDtProxFec) == aAnalitico[nJ][POS_DIA_SEM_CONT]
						    
						    	Exit
						    EndIf
						EndDo
	
					EndIf
	
					If aAnalitico[nJ][POS_Z2_DATA] >= dDtProxFec
					 
						If nHorasBase > 0
						
							// analisar se tem overtime
							// descontar feriados das horas base
							If lDesFerBas
		
								nHorasBase -= nSemFeriad
							EndIf 

							nSemOverti := nHorasBase - nSemTrabal
							
							If nSemOverti < 0 // Tem Overtime na Semana
							
								nSemOverti := Abs(nSemOverti)
								
								// Desconta o Overtime ja calculado
								nSemOverti := nSemOverti - nOverJaCalc
								
								If nSemOverti > 0 // Tem Overtime na Semana
								
									//--< Atualizar Horas de Overtime no Worklog >--\\
									If nRecnoSZ2 > 0
	
										// Grava Overtime no ultimo worklog marcada
										aAdd( aWorkHsOver, {cContrato, cRevisa, nRecnoSZ2, nSemOverti} )
									Else
									
										If Len(aWorkOvert) > 0
										
											// Grava Overtime no primeiro worklog da semana independente se foi marcado pelo usuario
											nRecnoSZ2 := aWorkOvert[1]
											aAdd( aWorkHsOver, {cContrato, cRevisa, nRecnoSZ2, nSemOverti} )
										EndIf
									EndIf
									//--< Fim - Atualizar Horas de Overtime no Worklog >--\\

									nConOverti += nSemOverti		// Horas acumuladas de OverTime por Contrato
								EndIf
							EndIf
						EndIf
						
						// Inicializa as variaveis da Semana
						nSemMedica  := 0	// Horas acumuladas de Medicao
						nSemTrabal  := 0	// Horas acumuladas trabalhadas
						nSemFeriad  := 0	// Horas acumuladas de Feriado
						nSemOverti  := 0	// Horas calculadas de Overtime da Semana
						nOverJaCalc := 0	// Horas de Overtime ja Calculadas
						aWorkOvert  := {}	// Workslogs da semana
						
					    dDtProxFec := aAnalitico[nJ][POS_Z2_DATA]
						
						While .t.
						
						    dDtProxFec ++
						    
						    If Dow(dDtProxFec) == aAnalitico[nJ][POS_DIA_SEM_CONT]
						    
						    	Exit
						    EndIf
						EndDo
	
					EndIf
				
					nOverJaCalc += aAnalitico[nJ][POS_Z2_HRSOVER] // Horas de Overtime ja calculadas
					
					If !AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) $ "FERIADO|DOMINGO"
	
						nSemTrabal += aAnalitico[nJ][POS_Z2_HORAS]	// Horas bases consideradas para overtime
						nSemMedica += aAnalitico[nJ][POS_Z2_HORAS]	// Horas acumuladas de Medicao por Semana
						nConMedica += aAnalitico[nJ][POS_Z2_HORAS]	// Horas acumuladas de Medicao por Contrato
					EndIf
                    
					If AllTrim(aAnalitico[nJ][POS_TP_PED_VENDA]) == "FERIADO"
	
						nSemFeriad += aAnalitico[nJ][POS_Z2_HORAS] // servira para descontar da base das horas se 'lDesFerBas' igual a sim
					EndIf
					
					lDesFerBas := aAnalitico[nJ][POS_DESC_FERIADO_SN] == "S"
					nHorasBase := aAnalitico[nJ][POS_HORAS_BASE]

					aAdd( aWorkOvert, aAnalitico[nJ][POS_R_E_C_N_O_] ) // Todos os worklogs da semana independente de selecionados pelo usuario ou nao

					If aAnalitico[nJ][POS_WORK_MARCADO] // Se o Worklog foi marcado

						nRecnoSZ2 := aAnalitico[nJ][POS_R_E_C_N_O_]
					EndIf

				EndIf
			Next nJ
			
			// Descarrega as variaveis
			If nSemTrabal > 0 .Or. nConOverti > 0
			
				If nHorasBase > 0

					// analisar se tem overtime
					// descontar feriados das horas base
					If lDesFerBas
		
						nHorasBase -= nSemFeriad
					EndIf 
		
					nSemOverti := nHorasBase - nSemTrabal

					If nSemOverti < 0 // Tem Overtime na Semana
					
						nSemOverti := Abs(nSemOverti)
						
						// Desconta o Overtime ja calculado
						nSemOverti := nSemOverti - nOverJaCalc
						
						If nSemOverti > 0 // Tem Overtime na Semana
						
							//--< Atualizar Horas de Overtime no Worklog >--\\
							If nRecnoSZ2 > 0

								// Grava Overtime no ultimo worklog marcada
								aAdd( aWorkHsOver, {cContrato, cRevisa, nRecnoSZ2, nSemOverti} )
							Else
							
								If Len(aWorkOvert) > 0
								
									// Grava Overtime no primeiro worklog da semana independente se foi marcado pelo usuario
									nRecnoSZ2 := aWorkOvert[1]
									aAdd( aWorkHsOver, {cContrato, cRevisa, nRecnoSZ2, nSemOverti} )
								EndIf
							EndIf
							//--< Fim - Atualizar Horas de Overtime no Worklog >--\\

							nConOverti += nSemOverti		// Horas acumuladas de OverTime por Contrato
						EndIf
					EndIf
				EndIf
	
				If Round(nConOverti,2) > 0  // Se houve horas overtime por contrato - gerar pedido de venda

					// Pedido de Venda OverTime
					aAdd ( aPedVenda,	{ 	cCodCli,;		// 01 = Cliente
											cLojCli,;		// 02 = Loja
											cContrato,;		// 03 = Contrato
											cRevisa,;		// 04 = Revisao
											cRole,;			// 05 = Role (ITEM do CNB) 
											cProduto,;		// 06 = Produto
											"OVERTIME",;	// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
											cCondPgto,;		// 08 = Condicao de Pagamento
											nConOverti,;	// 09 = Horas (QUANTIDADE)
											nPrecoVen,;		// 10 = Preco de Venda
											cTes,;			// 11 = TES (TIPO DE ENTRADA E SAIDA)
											cLocalEst,;		// 12 = Local do Estoque
											"5",;			// 13 = Tipo de WorkLog | 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime | 
											dDataIni,;		// 14 = Data Inicial do Periodo
											dDataFim,;		// 15 = Data Final do Periodo
											nRecnoSZ2,;		// 16 = Recno do SZ2
											cAccountID,;	// 17 = ACCOUNT ID = EC09
											cZ2_CC,;		// 18 = CC
											cZ2_Item,;		// 19 = ITEM DO SZ2
											cZ2_EC05,;		// 20 = EC05
											cZ2_EC06,;		// 21 = EC06
											cZ2_EC08,;		// 22 = EC08
											cZ2_EC09,;		// 23 = EC09
											cZ2_EC10,;		// 24 = EC10
											_nMoeda,;		// 25 = Moeda que consta no Contrato
											cZ2_EC07,;		// 26 = EC07
											cZ2_CLASSE,;	// 27 = CLASSE
											cZ2_CLORCD,;	// 28 = Class Orc DB
											cZ2_CLORCC,;	// 29 = Class Orc CR
											cZ2_OPERD,;		// 30 = Operac Orc D
											cZ2_OPERC,;		// 31 - Operac Orc C
											cZ2_UNIDORC;	// 32 - Unidade Orc.
										} )
					aAdd ( aOvertime, { cContrato, cRevisa, cProduto, nConOverti } )
				EndIf
			EndIf

			// Restaura Array Analitico
			aAnalitico := aClone(aBkpAnalit)

			// Ordem por: Contrato + Revisao + Produto + Data  
			aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA]+x[POS_Z2_PROMED]+DToS(x[POS_Z2_DATA]) <;
															y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA]+y[POS_Z2_PROMED]+DToS(y[POS_Z2_DATA]) ;
													})

			// 3o. Geracao das Medicoes

			// Avaliando a quantidade das medicoes, pois tera que ser descontado as horas de overtime
			nQtdeMedir := 0
			For nJ := 1 to Len(aAnalitico)
			
				If aAnalitico[nJ][POS_TP_PED_VENDA] == "MEDICAO" .AND. aAnalitico[nJ][POS_CENARIO] == "1"

					nQtdeMedir := aAnalitico[nJ][POS_Z2_HORAS]
					
					// Descontar as horas de overtime das de medicao
					If (nScan := AsCan( aOvertime, { |X| X[1] == aAnalitico[nJ][POS_Z2_CONTRAT] .AND. X[2] == aAnalitico[nJ][POS_Z2_REVISA] .AND. X[3] == aAnalitico[nJ][POS_Z2_PROMED] .and. X[4] > 0 } )) > 0 
					
						If aOvertime[nScan][4] >= aAnalitico[nJ][POS_Z2_HORAS]
						
							nQtdeMedir := 0 // nao medir
							aOvertime[nScan][4] := aOvertime[nScan][4] - aAnalitico[nJ][POS_Z2_HORAS] // atualizando o saldo do overtime para descontar das medicoes
						Else
						
							nQtdeMedir := aAnalitico[nJ][POS_Z2_HORAS] - aOvertime[nScan][4] // medir diferenca do overtime e medicao
							aOvertime[nScan][4] := 0 // atualizando o saldo do overtime para descontar das medicoes
						EndIf
					EndIf

					// Medicao
					If nQtdeMedir > 0

						// Acumular as medicoes
						If (nScan := AsCan( aMedicao, { |X| 	X[ME_CONTRATO]       == aAnalitico[nJ][POS_Z2_CONTRAT]          .AND. ;
																X[ME_REVISAO]        == aAnalitico[nJ][POS_Z2_REVISA]           .AND. ;
																X[ME_PRODUTO]        == aAnalitico[nJ][POS_Z2_PROMED]           .AND. ;
																X[ME_TIPO_PED_VENDA] == aAnalitico[nJ][POS_TP_PED_VENDA]        .AND. ;
																X[ME_Z2_EC09]        == aAnalitico[nJ][POS_Z2_EC09]             .AND. ;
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
							aMedicao[nScan][ME_HORAS] += nQtdeMedir
						Else

							aAdd ( aMedicao,	{ 	aAnalitico[nJ][POS_Z2_CLIENTE],;			// 01 = Cliente
													aAnalitico[nJ][POS_Z2_LOJA],;				// 02 = Loja
													aAnalitico[nJ][POS_Z2_CONTRAT],;			// 03 = Contrato
													aAnalitico[nJ][POS_Z2_REVISA],;				// 04 = Revisao
													aAnalitico[nJ][POS_Z2_ROLE],;				// 05 = Role (ITEM do CNB) 
													aAnalitico[nJ][POS_Z2_PROMED],;				// 06 = Produto
													aAnalitico[nJ][POS_TP_PED_VENDA],;			// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
													aAnalitico[nJ][POS_ANL_COND_PG],;			// 08 = Condicao de Pagamento
													nQtdeMedir,;								// 09 = Horas (QUANTIDADE)
													aAnalitico[nJ][POS_Z2_DTINI],;				// 10 = Data Inicial do Periodo
													aAnalitico[nJ][POS_Z2_DTFIM],;				// 11 = Data Final do Periodo
													aAnalitico[nJ][POS_PLANILHA],;				// 12 = Planilha
													aAnalitico[nJ][POS_PARCELA],;				// 13 = Parcela
													aAnalitico[nJ][POS_COMPETENCIA],;			// 14 = Competencia
													aAnalitico[nJ][POS_Z2_EC10],;				// 15 = ACCOUNT ID = EC10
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
													aAnalitico[nJ][POS_Z2_UNIDORC];				// 30 = Unidade Orc.
												} )
	                    EndIf
					EndIf
				EndIf				
			Next nJ

			aMedicao := aSort(aMedicao,,,	{ |x, y|	x[ME_CONTRATO]+x[ME_REVISAO]+x[ME_PRODUTO] <;
														y[ME_CONTRATO]+y[ME_REVISAO]+y[ME_PRODUTO] ;
													}) 
													
    		nJ := 1
    		
			While nJ <= Len(aMedicao)
			
				If (nScan := aScan(	aSldMedicao, { |x| 	x[1] == aMedicao[nJ][ME_CONTRATO]	.and.;
														x[2] == aMedicao[nJ][ME_REVISAO]	.and.;
														x[3] == aMedicao[nJ][ME_PRODUTO];
													} )) > 0

					If aMedicao[nJ][ME_HORAS] <= aSldMedicao[nScan][4]
					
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
												ROUND(aMedicao[nJ][ME_HORAS],2),;			// 09 = Horas (QUANTIDADE)
												nPrecoVen,;							// 10 = Preco de Venda
												&(GETMV("EC_TESREG")),;				// 11 = TES (TIPO DE ENTRADA E SAIDA)
												SB1->B1_LOCPAD,;					// 12 = Local do Estoque
												" ",;								// 13 = Tipo de WorkLog | 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime | 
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

			aMedicao := aSort(aMedicao,,,	{ |x, y|	x[ME_CONTRATO]+x[ME_REVISAO] <;
														y[ME_CONTRATO]+y[ME_REVISAO] ;
													})
			cContrato := ""
			If Len(aMedicao) > 0
			
				lInicio   := .t.
				aReturn   := {}
				aMedContr := {}
				
				For nJ := 1 to Len(aMedicao)
	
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
	
					aLinha   := {}                                   
					aAdd( aLinha, { "CNE_ITEM"  , aMedicao[nJ][ME_ITEM_CNB],							Nil		} )
					aAdd( aLinha, { "CNE_PRODUT", aMedicao[nJ][ME_PRODUTO],								Nil		} )
					aAdd( aLinha, { "CNE_CONTRA", aMedicao[nJ][ME_CONTRATO],							Nil		} )
					aAdd( aLinha, { "CNE_REVISA", aMedicao[nJ][ME_REVISAO],								Nil		} )
					aAdd( aLinha, { "CNE_QUANT" , ROUND(aMedicao[nJ][ME_HORAS],2),						Nil		} ) //MANOEL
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

						cLog := "Sucesso na geracao da Medicao do Contrato (ECOA022) " + AllTrim(cNumContra) + " - Revisao: " + AllTrim(cNumRevisa) + CRLF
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
				Next nJ

				aAnalitico := aSort(aAnalitico,,,	{ |x, y|	x[POS_Z2_CONTRAT]+x[POS_Z2_REVISA] <;
																y[POS_Z2_CONTRAT]+y[POS_Z2_REVISA] })  
																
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
		
			// 3o. Geração do Pedido de Venda
			aPedVenda := aSort(aPedVenda,,,	{ |x, y|	x[PV_TIPO_PED_VENDA]+x[PV_CONTRATO]+x[PV_REVISAO]+x[PV_PRODUTO] <;
														y[PV_TIPO_PED_VENDA]+y[PV_CONTRATO]+y[PV_REVISAO]+y[PV_PRODUTO] })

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
		
								U_A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave, aAnalitico, aWorkHsOver )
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
							aAdd( aCabPedVen, { "C5_EC09" 		, aPedVenda[nJ][PV_EC09],		Nil	} )
							aAdd( aCabPedVen, { "C5_MOEDA" 		, aPedVenda[nJ][PV_MOEDA],	Nil	} )
							aAdd( aCabPedVen, { "C5_ECCONTR"	, aPedVenda[nJ][PV_CONTRATO],	Nil	} )
							aAdd( aCabPedVen, { "C5_ECREVCO"	, aPedVenda[nJ][PV_REVISAO],	Nil	} )
							aAdd( aCabPedVen, { "C5_NATUREZ"	, "101010001",	Nil	} )
	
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
						
						U_A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave, aAnalitico, aWorkHsOver )
					EndIf
				EndIf
			EndIf

			//------------------------------------------------------------\\
			//---------------------< Fim Cenario 1 >----------------------\\
			//------------------------------------------------------------\\
	
			//------------------------------------------------------------\\
			//--------------------< Inicio Cenario 2 >--------------------\\
			//------------------------------------------------------------\\
			If ExistBlock("ECOA022A")

				U_ECOA022A( @_aLog, aAnalitico )
			EndIf
			//------------------------------------------------------------\\
			//---------------------< Fim Cenario 2 >----------------------\\
			//------------------------------------------------------------\\
		
			//------------------------------------------------------------\\
			//--------------------< Inicio Cenario 3 >--------------------\\
			//------------------------------------------------------------\\
			If ExistBlock("ECOA022B")

				U_ECOA022B( @_aLog, aAnalitico, aSldMedicao )
			EndIf
			//------------------------------------------------------------\\
			//---------------------< Fim Cenario 3 >----------------------\\
			//------------------------------------------------------------\\

			//------------------------------------------------------------\\
			//--------------------< Inicio Cenario 4 >--------------------\\
			//------------------------------------------------------------\\
			If ExistBlock("ECOA022C")

				U_ECOA022C( @_aLog, aAnalitico, aSldMedicao )
			EndIf
			//------------------------------------------------------------\\
			//---------------------< Fim Cenario 4 >----------------------\\
			//------------------------------------------------------------\\
		
			//------------------------------------------------------------\\
			//--------------------< Inicio Cenario 6 >--------------------\\
			//------------------------------------------------------------\\
			If ExistBlock("ECOA022D")

				U_ECOA022D( @_aLog, aAnalitico )
			EndIf
			//------------------------------------------------------------\\
			//---------------------< Fim Cenario 6 >----------------------\\
			//------------------------------------------------------------\\
		EndIf // lOk
	Else
	
		cLog := "TES não informado em algum(ns) parâmetro(s): EC_TESVCA, EC_TESOT, EC_TESONCA, EC_TESDOM, EC_TESFER." + CRLF
		aAdd( _aLog, cLog )
	EndIf

	If Len( _aLog ) > 0
	
		aEval( _aLog, {|x| AutoGrLog( x ) } )
		MostraErro()
		
	EndIf

	CloseBrowse()	

	// Restaura areas anteriores
	RestArea( aAreaZZ1 )
	RestArea( aAreaCN9 )
	RestArea( aAreaSZ2 )
	RestArea( aAreaSB1 )
	RestArea( aArea )

Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³U_A022GerPV³ Autor ³ Joao Mattos          ³ Data ³01/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera Pedido de Venda                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_A022GerPV(aCabPedVen, aItePedVen, aPedVenda, cChave,aAnl)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA01 = Array contendo os dados do cabecalho do Ped.Venda ³±±
±±³          ³ ExpA02 = Array contendo os dados dos itens do Ped. Venda   ³±±
±±³          ³ ExpA03 = Array contendo os dados Analiticos                ³±±
±±³          ³ ExpC04 = Chave - Contrato + Revisao                        ³±±
±±³          ³ ExpA05 = Array contendo worklogs                           ³±±
±±³          ³ ExpA06 = Array contendo worklogs para atualizar overtime   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cliente   ³ ECOA022                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function A022GerPV( aCabPedVen, aItePedVen, aPedVenda, cChave, aAnalitico, aWorkHsOver )

	Local aArea     := GetArea()
	Local aAreaSC5  := SC5->(GetArea())
	Local aAreaSC6  := SC6->(GetArea())
	Local cLog      := ""
	Local aReturn   := {}
	Local nJ        := 0
	Local nK        := 0
	// Programa que executa a rotina automatica MATA410
	MsgRun( OemToAnsi("Aguarde. Gerando Pedido de Venda Avulso..."),"Processando",{ || aReturn := U_ECOA023( aCabPedVen, aItePedVen ) })
	
	If aReturn[1] // Sucesso
	
		cLog := "Sucesso na geracao do pedido de venda avulso." + CRLF 
		cLog += aReturn[2]
		cLog += "-----------------------------------------------" + CRLF

		// Atualizacao do numero do pedido nos WorksLogs
		Begin Transaction

			For nJ := 1 to Len(aPedVenda)
			
				If cChave == aPedVenda[nJ][PV_CONTRATO]+aPedVenda[nJ][PV_REVISAO]
				
					// Atualiza Worklog quanto ao pedido de venda
					For nK := 1 to Len(aAnalitico)
					
						If aAnalitico[nK][POS_Z2_CONTRAT]+aAnalitico[nK][POS_Z2_REVISA] == cChave
						
							DbSelectArea("SZ2")
							DbGoTo(aAnalitico[nK][POS_R_E_C_N_O_])
							If Empty(SZ2->Z2_PEDIDO)
	
								RecLock("SZ2",.f.)
									
									SZ2->Z2_PEDIDO := aReturn[3]
								MsUnLock()
							EndIf
						EndIf
					Next nK
					
					// Atualiza Worklog quanto as horas de overtime
					If aPedVenda[nJ][PV_TIPO_WORKLOG] == "5" // Overtime

						If ValType(aWorkHsOver) == "A"
						
							aWorkHsOver := aSort(aWorkHsOver,,, { |x, y| x[1]+x[2] < y[1]+y[2] }) // Ordem: Contrato + Revisao
	
							For nK := 1 to Len(aWorkHsOver)
							
								If aWorkHsOver[nK][1]+aWorkHsOver[nK][2] == cChave
								
									DbSelectArea("SZ2")
									DbGoTo(aWorkHsOver[nK][3])
									RecLock("SZ2",.f.)
										
										SZ2->Z2_HRSOVER := aWorkHsOver[nK][4]
									MsUnLock()
								EndIf
							Next nK
						EndIf
					EndIf
				EndIf
			Next nJ
		End Transaction
	Else // Erro

		cLog := "Erro na geracao do pedido de venda avulso." + CRLF 
		cLog += aReturn[2]                                          
	EndIf
	aAdd( _aLog, cLog )

	RestArea( aAreaSC6 )
	RestArea( aAreaSC5 )
	RestArea( aArea )

Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A022ValPl ³ Autor ³ Joao Mattos           ³ Data ³04/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna valores da Planilha do Contrato                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A022ValPl( contrato, revisao, role, produto )              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Contrato                                          ³±±
±±³          ³ ExpC02 = Revisao                                           ³±±
±±³          ³ ExpC03 = Role ( Item do CNB )                              ³±±
±±³          ³ ExpC04 = Produto                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA01 - Array com valores da tabela CNB                   ³±±
±±³          ³        - Elemento 1 - CNB_VLUNIT - Unitario Padrao         ³±±
±±³          ³        - Elemento 2 - CNB_VALOVE - Unitario Overtime       ³±±
±±³          ³        - Elemento 3 - CNB_VALDOM - Unitario Domingo        ³±±
±±³          ³        - Elemento 4 - CNB_VALFER - Unitario Feriado        ³±±
±±³          ³        - Elemento 5 - CNB_VALONC - Unitario Oncall         ³±±
±±³          ³        - Elemento 6 - CNB_VALONC - Unitario Limite         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cliente   ³ ECOA022                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function A022ValPl( _cContrato, _cRevisa, _cRole_Item, _cProduto )

	Local aArea     := GetArea()
	Local aReturn   := { 0, 0, 0, 0, 0, 0 } // Valores Unitarios: 1=Padrao 2=Overtime 3=Domingo 4=Feriado 5=Oncall
	Local cQuery    := ""
	Local cAliasTMP := GetNextAlias()

	cQuery := " SELECT TOP 1 CNB_VLUNIT, CNB_VALOVE, CNB_VALDOM, CNB_VALFER, CNB_VALONC, CNB_VLRLIM "
	cQuery += " FROM " + RetSqlName("CNB") + " CNB "
	cQuery += " WHERE     CNB.CNB_FILIAL = '" + xFilial("CNB") + "' "
	cQuery += "       AND CNB.CNB_CONTRA = '" + _cContrato     + "' "
	cQuery += "       AND CNB.CNB_REVISA = '" + _cRevisa       + "' "
	cQuery += "       AND CNB.CNB_PRODUT = '" + _cProduto      + "' "
	cQuery += "       AND CNB.D_E_L_E_T_ = ' ' "
	MEMOWRITE("\ECOA022_VAL_PLANILHA.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
	If !Eof()
	
		aReturn[1] := (cAliasTMP)->CNB_VLUNIT // Valor Padrao (Vacation)
		
		// Se outros valores estiverem com zero usar o valor regular (padrao) 
		aReturn[2] := Iif( (cAliasTMP)->CNB_VALOVE == 0, (cAliasTMP)->CNB_VLUNIT, (cAliasTMP)->CNB_VALOVE ) // Valor Overtime
		aReturn[3] := Iif( (cAliasTMP)->CNB_VALDOM == 0, (cAliasTMP)->CNB_VLUNIT, (cAliasTMP)->CNB_VALDOM ) // Valor Domingo
		aReturn[4] := Iif( (cAliasTMP)->CNB_VALFER == 0, (cAliasTMP)->CNB_VLUNIT, (cAliasTMP)->CNB_VALFER ) // Valor Feriado
		aReturn[5] := Iif( (cAliasTMP)->CNB_VALONC == 0, (cAliasTMP)->CNB_VLUNIT, (cAliasTMP)->CNB_VALONC ) // Valor Oncal
		aReturn[6] := Iif( (cAliasTMP)->CNB_VLRLIM == 0, (cAliasTMP)->CNB_VLUNIT, (cAliasTMP)->CNB_VLRLIM ) // Valor Limite
	EndIf
	dbSelectArea(cAliasTMP)
	dbCloseArea()

	RestArea( aArea )
Return ( aReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A22CNTVEN ³ Autor ³ Joao Mattos           ³ Data ³28/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna vendedores de um contrato                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A22CNTVEN( contrato )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Contrato                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA01 - Array com vendedores e sua comissao               ³±±
±±³          ³        - Elemento 1 - CNU_CODVD  - Codigo do Vendedor      ³±±
±±³          ³        - Elemento 2 - CNU_PERCCM - Percentual de Comissao  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cliente   ³ E-CORE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function A22CNTVEN( _cContrato )

	Local aArea     := GetArea()
	Local aReturn   := { } // Vendedores com sua respectiva comissao
	Local cQuery    := ""
	Local cAliasTMP := GetNextAlias()

	cQuery := " SELECT CNU.CNU_CODVD, CNU.CNU_PERCCM "
	cQuery += " FROM " + RetSqlName("CNU") + " CNU "
	cQuery += " WHERE     CNU.CNU_FILIAL = '" + xFilial("CNU") + "' "
	cQuery += "       AND CNU.CNU_CONTRA = '" + _cContrato     + "' "
	cQuery += "       AND CNU.D_E_L_E_T_ = ' ' "
	MEMOWRITE("\ECOA022_CONTRATO_X_VENDEDORES.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
	While !Eof()
	
		aAdd ( aReturn, { (cAliasTMP)->CNU_CODVD, (cAliasTMP)->CNU_PERCCM } )

		DbSkip()

	EndDo
	dbSelectArea(cAliasTMP)
	dbCloseArea()

	RestArea( aArea )
Return ( aReturn )
     
     