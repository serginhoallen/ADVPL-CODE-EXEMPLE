#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include 'Totvs.ch'
//Posicoes Array dos Pedidos de Venda (aPedVenda)

User Function CN120ENCMD()
	local aAreaGer:= getarea()
	Local cAliasTMP  := GetNextAlias()
//Local nTamC6_ITE := TamSx3("C6_ITEM")[1]		// Tamanho do campo item do pedido de venda
	Local nTamCN9_CO := TamSx3("CN9_NUMERO")[1] 	// Tamanho do campo Contrato da tabela CN9
	Local nTamCN9_RE := TamSx3("CN9_REVISA")[1] 	// Tamanho do campo Revisao  da tabela CN9
// Local cTesVacati := AllTrim(GetNewPar( "EC_TESVCA" , "XXX"))
// Local cTesOverti := AllTrim(GetNewPar( "EC_TESOT"  , "XXX"))
// Local cTesOncall := AllTrim(GetNewPar( "EC_TESONCA", "XXX"))
// Local cTesDoming := AllTrim(GetNewPar( "EC_TESDOM" , "XXX"))
// Local cTesFeriad := AllTrim(GetNewPar( "EC_TESFER" , "XXX"))
//Local cTesSabado := AllTrim(GetNewPar( "EC_TESSAB" , "XXX"))
	Local cTes       := ""
	Local nPrecoVen  := 0
	Local cTpHrsAvu := ""
	Local nItem      := 0
	Local nScan     := 0
	Local aPedVenda := {}
	Local cCli 		:= ""
	Local cLoja		:= ""
	Local cEC09		:= ""
	Local cCondPgto
	Local nMoeda
	Local nDiaSemana
	local aReturn:={}
	local nI :=0
	local aCabPedVen := {}
	local alinha := {}
	local aItePedVen :={}
	local arrayRecno:={}
	Local cMedTp:=Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDTP")
//Local cLogPV:=""
	Local nJ
	Local aLogPV:={}

// cLogPV+="Funcao que chamou: " + FunName()+CRLF
// cLogPV+="Contrato: "+CN9->CN9_NUMERO+CRLF
// cLogPV+="Work Period: "+DTOC(CNF->CNF_DTAINI)+" e "+DTOc(CNF->CNF_DTAFIM)+CRLF
// cLogPV+="Tp Med: " +cMedTp+CRLF

	Aadd(aLogPV,"Funcao que chamou: ")
	Aadd(aLogPV,"Contrato: "+CN9->CN9_NUMERO)
	Aadd(aLogPV,"Work Period: "+DTOC(CNF->CNF_DTAINI)+" e "+DTOc(CNF->CNF_DTAFIM))
	Aadd(aLogPV,"Tp Med: " +cMedTp)

// 	If cMedTp <> "A" //contratos atlassian
// 		restarea(aAreaGer)
// 		Return
// 	End

	// CONSULTA QUE IRA VERIFICAR OS WORKLOGS DOS PERIODOS REFERENTE A MEDIÇÃO PARA MONTAR O PEDIDO DE VENDA.
	cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO, Z2_ROLE, Z2_HORAS, Z2_CC, Z2_CLASSE, Z2_ITEM, Z2_CATCODE, Z2_REVISA, " + CRLF
	cQuery += "    Z2_EC05, Z2_EC06, Z2_EC07, Z2_EC08, Z2_EC09, Z2_EC10, Z2_DATA, Z2_DTINI, Z2_DTFIM, Z2_CONTRAT, Z2_ONCALL, Z2_MASTER, R_E_C_N_O_, " + CRLF
	cQuery += "    Z2_CLIENTE, Z2_LOJA, Z2_PROMED, Z2_HRSMED, " + CRLF
	cQuery += "    Z2_CLORCD, Z2_CLORCC, Z2_OPERD, Z2_OPERC, Z2_UNIDORC, Z2_HRSOVER, Z2_MEDICAO,R_E_C_N_O_ " + CRLF // NEWS
	cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 " + CRLF
	cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' " + CRLF
	cQuery += "   AND SZ2.Z2_CLIENTE = '" + CNA->CNA_CLIENT + "' " + CRLF
	cQuery += "   AND SZ2.Z2_LOJA    = '" + CNA->CNA_LOJACL + "' " + CRLF
	//cQuery += "   AND SZ2.Z2_EC10    = '" + _cAccoutID + "' " + CRLF
	cQuery += "   AND SZ2.Z2_MEDICAO = ' ' " + CRLF		// SOMENTE WORKLOG QUE NAO GEROU MEDICAO
	cQuery += "   AND SZ2.Z2_PEDIDO  = ' ' " + CRLF		// SOMENTE WORKLOG QUE NAO GEROU PEDIDO DE VENDA
	cQuery += "   AND SZ2.Z2_GERAME ='1' " + CRLF		// SOMENTE WORKLOG QUE FORAM LIBERADOS PARA MEDICAO
	cQuery += "   AND SZ2.Z2_PROMED <> ' ' " + CRLF		// SOMENTE CAMPO DO PRODUTO DE MEDICAO PREENCHIDO
	cQuery += "   AND Z2_CONTRAT ='"+CN9->CN9_NUMERO+"' " + CRLF  		// MANOEL 10/10
	cQuery += "   AND Z2_REVISA ='"+CN9->CN9_REVISA+"' " + CRLF  		// MANOEL 10/10
	cQuery += "   AND Z2_DATA >='"+DTOS(CNF->CNF_DTAINI)+"'"  // assis em 11/01/24
	cQuery += "   AND Z2_DATA <='"+DTOS(CNF->CNF_DTAFIM)+"'" //TODAS AS WL NAO COBRADAS ATE O FIM DO PERIODO
	cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' " + CRLF

	MemoWrite("\logs\CN120ENCMD.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )

	TcSetField(cAliasTMP,"Z2_DATA","D",8,0)
	TcSetField(cAliasTMP,"Z2_DTINI","D",8,0)
	TcSetField(cAliasTMP,"Z2_DTFIM","D",8,0)

	dbGoTop()

	//POSICIONA NA SN9 PARA PEGAR A CONDIÇÃO DE PAGAMENTO E A MOEDA
	If CN9->( MsSeek(xFilial("CN9")+PadR((cAliasTMP)->Z2_CONTRAT,nTamCN9_CO)+PadR((cAliasTMP)->Z2_REVISA,nTamCN9_RE)))
		cCondPgto  := CN9->CN9_CONDPG
		nMoeda     := CN9->CN9_MOEDA
	ENDIF

	// POSICIONA NA SB1 PARA VERIFICAR O ARMAZEM DO PRODUTO
	SB1->( DbSetOrder(1)) // B1_FILIAL + B1_COD
	SB1->( MsSeek(xFilial("SB1")+(cAliasTMP)->Z2_PROMED))

	aPedVenda := {}
	nItem:=0

	// LAÇO DE REPETIÇÃO DA CONSULTA ACIMA QUE IRA TRAZER TODOS OS ITENS NA SZ2 QUE SERÃO GRAVADOS NA SC5/SC6 PEDIDO DE VENDAS
	While (cAliasTMP)->(!EOF())

		cTes       := ""
		nPrecoVen  := 0
		cTpHrsAvu := ""
		nDiaSemana := Dow((cAliasTMP)->Z2_DATA) // PEGA O DIA DA SEMANA

		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+CNA->CNA_CLIENT+CNA->CNA_LOJACL)

		// VERIFICA O TIPO DE PEDIDO "VACATION" OU "ONCALL"
		cTipPedVen := "MEDICAO"
		cTipPedVen := Iif( AllTrim((cAliasTMP)->Z2_CATCODE) == "1", "VACATION", Iif( AllTrim((cAliasTMP)->Z2_ONCALL) == "1", "ONCALL", "" ) )
		cTipPedVen := "MEDICAO"
		// CHAMA ROTINA U_A022VALPL DESENVOLVIDA EM OUTRA CUSTOMIZAÇÃO PELO JOÃO ALTERADA PARA  A120VLCNB QUE CALCULA  OS VALORES CONFOREM A CNB
		aPrecosVen := U_A120VLCNB((cAliasTMP)->Z2_CONTRAT,(cAliasTMP)->Z2_REVISA,(cAliasTMP)->Z2_ROLE,(cAliasTMP)->Z2_PROMED )

		If alltrim((cAliasTMP)->Z2_MASTER) == Alltrim(CN9->CN9_EC10OV).and.Empty(cTipPedVen)
			// cTipPedVen := "OVERTIME"
		END

		cAccountID:=(cAliasTMP)->Z2_MASTER

		If Empty(cTipPedVen)
			// Verificar se data eh feriado no calendario de feriados
			ZZ1->( DbSetOrder(2) )
			If ZZ1->( MsSeek(xFilial("ZZ1") + CN9->CN9_CALEND +  DToS((cAliasTMP)->Z2_DATA )))
				//	cTipPedVen := "FERIADO"
			EndIf
		end

		// If Empty(cTipPedVen)
		// 	//Verificar se data eh domingo
		// 	If nDiaSemana == 1
		// 		cTipPedVen := "DOMINGO"
		// 	elseif nDiaSemana == 7
		//    		cTipPedVen := "SABADO"
		// 	EndIf
		// End
		cTipPedVen := "MEDICAO"	 // AX em 25/08/23 11:36
		If Empty(cTipPedVen) //indica que é dia util,não é oncall nem overtime e não pode ser cobrado
			cTipPedVen := "MEDICAO"
			dbSelectarea(cAliasTMP)
			dbskip()
			Loop
		EndIf
/// 		If AllTrim(cTipPedVen) == "VACATION"
/// 			
/// 			cTes       := cTesVacati
/// 			nPrecoVen  := aPrecosVen[1]
/// 			cTpHrsAvu := "1"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain
/// 			
/// 		ElseIf AllTrim(cTipPedVen) == "ONCALL"
/// 			
/// 			cTes       := cTesOncall
/// 			nPrecoVen  := aPrecosVen[5]
/// 			cTpHrsAvu := "2"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain
/// 			
/// 		ElseIf AllTrim(cTipPedVen) == "DOMINGO"
/// 			
/// 			cTes       := cTesDoming
/// 			nPrecoVen  := aPrecosVen[3]
/// 			cTpHrsAvu := "3"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain
/// 			
/// 		ElseIf AllTrim(cTipPedVen) == "FERIADO"
/// 			
/// 			cTes       := cTesFeriad
/// 			nPrecoVen  := aPrecosVen[4]
/// 			cTpHrsAvu := "4"	// 1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain
/// 			
/// 		ElseIf AllTrim(cTipPedVen) == "OVERTIME"
/// 			
/// 			cTes       := cTesOverti 		
/// 			nPrecoVen  := aPrecosVen[2]
/// 			cTpHrsAvu := "5" //1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain
/// 
/// 		ElseIf AllTrim(cTipPedVen) == "MEDICAO"

		cTes       := GETMV("EC_TESREG") // TES REGULAR
		nPrecoVen  := aPrecosVen[6]
		cTpHrsAvu := "6" //1=Vacation;2=Oncall;3=Domingo;4=Feriado;5=Overtime;6=Recur+Hourly;7=Bucket H With Cap;8=Non-Ref Retain


		// ARRAY QUE AGLUTINA OS ITENS POR DATA E PRODUTO EX: DUAS MEDIÇÕES NO MESMO DIA DO MESMO PRODUTO SERÃO SOMADAS SE TORNANDO APENAS UM ITEM
		// MAS UM PEDIDO PODE TER VARIOS ITENS DE VARIOS PRODUTOS DIFERNTES SÓ NÃO PODE FRACIONAR A MESMA COISA NO MESMO DIA PARA O MESMO PRODUTO EM
		// VARIOS ITENS
		If (nScan := AsCan( aPedVenda, { |X| X[33] == (cAliasTMP)->Z2_DATA .AND. X[06]  == (cAliasTMP)->Z2_PROMED  } )) > 0   ///  .and. X[34]  == cTpHrsAvu
			aPedVenda[nScan][09] += ROUND((cAliasTMP)->Z2_HORAS,2)
		Else
			cCli	 :=  CNA->CNA_CLIENT
			cLoja	 :=  CNA->CNA_LOJACL
			cEC09  	 :=  (cAliasTMP)->Z2_EC09
			nItem++
			aAdd ( aPedVenda,	{ cCli,;		   	// 01 = Cliente
			cLoja,;			 						// 02 = Loja
			(cAliasTMP)->Z2_CONTRAT,;		 		// 03 = Contrato
			(cAliasTMP)->Z2_REVISA,;		 		// 04 = Revisao
			(cAliasTMP)->Z2_ROLE,;			 		// 05 = Role (ITEM do CNB)
			(cAliasTMP)->Z2_PROMED,;		 		// 06 = Produto
			cTipPedVen,;		   			 		// 07 = Tipo de Pedido de Venda ( VACATION, ONCALL, FERIADO, DOMINGO, OVERTIME )
			cCondPgto,;		   						// 08 = Condicao de Pagamento
			ROUND((cAliasTMP)->Z2_HORAS,2) ,;		// 09 = Horas/dias (QUANTIDADE)
			nPrecoVen,;								// 10 = Preco de Venda
			iIf(Len(Alltrim(cTes))>3,&(cTes),cTes),;// 11 = TES (TIPO DE ENTRADA E SAIDA)
			SB1->B1_LOCPAD,;		   				// 12 = Local do Estoque
			cTpHrsAvu,;							// 13 = Tipo de WorkLog | 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime |
			(cAliasTMP)->Z2_DTINI,;			   		// 14 = Data Inicial do Periodo
			(cAliasTMP)->Z2_DTFIM,;			   		// 15 = Data Final do Periodo
			(cAliasTMP)->R_E_C_N_O_,;		   		// 16 = Recno do SZ2
			cAccountID,;					   		// 17 = ACCOUNT ID
			(cAliasTMP)->Z2_CC,;					// 18 = CC
			(cAliasTMP)->Z2_ITEM,;			        // 19 = ITEM
			(cAliasTMP)->Z2_EC05,;					// 20 = EC05
			(cAliasTMP)->Z2_EC06,;			 		// 21 = EC06
			(cAliasTMP)->Z2_EC08,;			 		// 22 = EC08
			(cAliasTMP)->Z2_EC09,;			 		// 23 = EC09
			(cAliasTMP)->Z2_EC10,;			 		// 24 = EC10
			nMoeda,;						 		// 25 = MOEDA QUE CONSTA NO CONTRATO
			(cAliasTMP)->Z2_EC07,;			 		// 26 = EC07
			(cAliasTMP)->Z2_CLASSE,;		 		// 27 = CLASSE
			(cAliasTMP)->Z2_CLORCD,;		 		// 28 = Class Orc DB
			(cAliasTMP)->Z2_CLORCC,;		 		// 29 = Class Orc CR
			(cAliasTMP)->Z2_OPERD,;			 		// 30 = Operac Orc D
			(cAliasTMP)->Z2_OPERC,;			 		// 31 = Operac Orc C
			(cAliasTMP)->Z2_UNIDORC,;				// 32 = Unidade Orc.
			(cAliasTMP)->Z2_DATA,;					// 33 = Data do Worklog
			cTpHrsAvu;								//34 - tipo de hora (sabado,domingo,feriado, etc)
			} )
		EndIf
		aAdd ( aRRayRecno,	{ (cAliasTMP)->R_E_C_N_O_} )
		dbSelectarea(cAliasTMP)
		DbSkip()
	ENDDO
	aCabPedVen := {}
	// MONTA CABEÇARIO PARA EXECAUTO DO PEDIDO DE VENDAS.
	aAdd( aCabPedVen, { "C5_TIPO"    	, "N",							Nil	} )
	aAdd( aCabPedVen, { "C5_CLIENTE" 	, cCli,	   						Nil	} )
	aAdd( aCabPedVen, { "C5_LOJACLI" 	, cLoja,	     				Nil	} )
	aAdd( aCabPedVen, { "C5_CLIENT"  	, cCli,	  						Nil	} )
	aAdd( aCabPedVen, { "C5_LOJAENT" 	, cLoja,	      				Nil	} )
	aAdd( aCabPedVen, { "C5_CONDPAG" 	, cCondPgto,					Nil	} )
	aAdd( aCabPedVen, { "C5_MEDICAO" 	, CND->CND_NUMMED ,	  			Nil	} )
	aAdd( aCabPedVen, { "C5_EC09" 		, cEC09,	   				 	Nil	} )
	aAdd( aCabPedVen, { "C5_MOEDA" 		, nMoeda,  						Nil	} )
	aAdd( aCabPedVen, { "C5_NATUREZ"	, "101010001",	Nil	} )  // LEEF - MACHADO - 04/01/20
	aAdd( aCabPedVen, { "C5_MENNOTA"	, "4",	Nil	} )  // LEEF - MACHADO - 04/01/20
	aLinha := {}
	nItem:=0
	// VARRE ARRAY aPedVenda PARA MONTAR ARRAY QUE SERÁ UTILIZADO NO EXECAUTO DO PEDIDO DE VENDAS.
	For nI := 1 to Len(aPedVenda)
		aLinha := {}
		aAdd( aLinha, { "C6_ITEM"	, strzero(nI,2)     ,   	 		Nil	} ) //    = sequencial
		aAdd( aLinha, { "C6_PRODUTO", aPedVenda[nI][06],	 	  	Nil	} ) // 06 = Produto
		// Assis em 29/03/21 - 14:06 - Motivo de problema em caso de desconto.
		if (aPedVenda[nI][10] = 1.00)
			aAdd( aLinha, { "C6_QTDVEN"	, aPedVenda[nI][10], 	 		Nil	} ) // 10 = Preco de Venda
			aAdd( aLinha, { "C6_PRCVEN"	, aPedVenda[nI][09],   	 		Nil	} ) // 09 = Horas (QUANTIDADE)
			aAdd( aLinha, { "C6_QTDLIB" , aPedVenda[nI][10],	 		Nil	} ) // 10 = Preco de Venda
		else
			aAdd( aLinha, { "C6_QTDVEN"	, aPedVenda[nI][09], 	 		Nil	} ) // 09 = Horas (QUANTIDADE)
			aAdd( aLinha, { "C6_PRCVEN"	, aPedVenda[nI][10],   	 		Nil	} ) // 10 = Preco de Venda
			aAdd( aLinha, { "C6_QTDLIB" , aPedVenda[nI][09],	 		Nil	} ) // 09 = Horas (QUANTIDADE)
		endif
		// Final do Ajuste Assis
		aAdd( aLinha, { "C6_TES"	, aPedVenda[nI][11],	 		Nil	} ) // 11 = TES (TIPO DE ENTRADA E SAIDA)
		aAdd( aLinha, { "C6_LOCAL"	, aPedVenda[nI][12],	  		Nil	} ) // 12 = Local do Estoque
		aAdd( aLinha, { "C6_TPWORK"	, aPedVenda[nI][13], 	 		Nil	} ) // 13 = Tipo de WorkLog | 1=Vacation 2=Oncall 3=Domingo 4=Feriado 5=Overtime |
		aAdd( aLinha, { "C6_DTAINI"	, aPedVenda[nI][14], 	  		Nil	} ) // 14 = Data Inicial do Periodo
		aAdd( aLinha, { "C6_DTAFIM"	, aPedVenda[nI][15],	 		Nil	} ) // 15 = Data Final do Periodo
		aAdd( aLinha, { "C6_CCUSTO"	, aPedVenda[nI][18], 	 		Nil	} ) // 18 = CC
		aAdd( aLinha, { "C6_ITEMCC"	, aPedVenda[nI][19],	 		Nil	} ) // 19 = ITEM DO SZ2
		aAdd( aLinha, { "C6_EC05CR"	, aPedVenda[nI][20],			Nil	} ) // 20 = EC05
		aAdd( aLinha, { "C6_EC06CR"	, aPedVenda[nI][21],			Nil	} )	// 21 = EC06
		aAdd( aLinha, { "C6_EC08CR"	, aPedVenda[nI][22],			Nil	} ) // 22 = EC08
		aAdd( aLinha, { "C6_EC09CR"	, aPedVenda[nI][23],   			Nil	} ) // 23 = EC09
		aAdd( aLinha, { "C6_EC10C"	, aPedVenda[nI][24],   			Nil	} ) // 24 = EC10
		aAdd( aLinha, { "C6_EC07CR"	, aPedVenda[nI][26],   			Nil	} ) // 26 = EC07
		aAdd( aLinha, { "C6_CLVL"	, aPedVenda[nI][27],   		   	Nil	} ) // 27 = CLASSE
		aAdd( aLinha, { "C6_CLORCC"	, aPedVenda[nI][29],	   		Nil	} )
		aAdd( aLinha, { "C6_OPERC"	, aPedVenda[nI][31],	  		Nil	} )
		aAdd( aLinha, { "C6_UNIORC"	, aPedVenda[nI][32],	   		Nil	} )

		// cLogPV+='Quant '+Str(aPedVenda[nI][09])+CRLF
		// cLogPV+='Preço '+Str(aPedVenda[nI][10],11,2)+CRLF
		// cLogPV+='Tp Work '+fTpWork(aPedVenda[nI][13]) +CRLF

		Aadd(aLogPV,'Quant '+Str(aPedVenda[nI][09])+'    Preço '+Str(aPedVenda[nI][10],11,2)+'    Tp Work '+fTpWork(aPedVenda[nI][13]) )

		//	aAdd( aLinha, { "C6_CLORCD"	, (cAliasTMP)->Z2_CLORCD,	   		Nil	} )
		//	aAdd( aLinha, { "C6_OPERD"	, (cAliasTMP)->Z2_OPERD,	  		Nil	} )

		aAdd ( aItePedVen, aLinha )
	next nI


	// CHAMA FUNÇÃO DO JOÃO U_ECOA023 PASSANDO POR PARAMETROS ARRAY DE CAB. E ITEM PARA GRAVER PEDIDO DE VENDAS
	// ESSA FUNÇÃO JÁ É UTILIZADA NOS CONTRATOS AUTOMATICOS PARA A GRAVAÇÃO DO PEDIDO DE VENDA.
	If Len(aItePedVen) > 0
		MsgRun( OemToAnsi("Aguarde. Gerando Pedido de Venda Avulso..."),,{ || aReturn := U_ECOA023( aCabPedVen, aItePedVen ) })

		If aReturn[1] // Sucesso

			//cLogPv := "Sucesso na geracao do pedido de venda avulso." + CRLF
			//cLogPv += aReturn[2]
			Aadd(aLogPV,"Sucesso na geracao do pedido de venda avulso.")
			Aadd(aLogPV,aReturn[2])

			// Atualizacao do numero do pedido nos WorksLogs
			// ATUALIZA WORKLOGS COM O Nº PEDIDO E Nº DE MEDIÇÃO  PARA A MESMA NÃO SER MEDIDA NOVAMENTE
			Begin Transaction

				For nJ := 1 to Len(aRRayRecno)

					// Se eh valido Recno e eh o contrato e revisao que esta sendo gerado, atualiza o numero do pedido de venda
					If aRRayRecno[nJ][01] > 0

						DbSelectArea("SZ2")
						DbGoTo(aRRayRecno[nJ][01])
						RecLock("SZ2",.f.)
						SZ2->Z2_PEDIDO 	:= aReturn[3]
						SZ2->Z2_MEDICAO := CND->CND_NUMMED
						MsUnLock()
						//  Assis em 04/12/24
						//  Atualiza o Comparador com o Numero da Medição
						if FINDFUNCTION( "U_UpdJrMon" )
							U_UpdJrMon(SZ2->Z2_WORKLOG)
						endif
						//

					EndIf
				Next nJ
			End Transaction
		Else // Erro

			Aadd(aLogPV,"Meu Erro na geracao do pedido de venda avulso.")
			Aadd(aLogPV,aReturn[2]           )
		EndIf
	else
		Aadd(aLogPV,"Não existem Worklogs para Pedidos Avulsos")
	End

	//AVISO("Aviso do Pedido Avulso", cLogPV, { "OK" }, 1)

	If Len( aLogPV ) > 0
		aEval( aLogPV, {|x| AutoGrLog( x ) } )
		MostraErro()
	EndIf
	restarea(aAreaGer)
Return


//  ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//  ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//  ±±³Funcao    ³A120VLCNB ³ Autor ³ ALYSON                 ³ Data ³1/1/2018³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Descricao ³ Retorna valores da Planilha do Contrato                    ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Sintaxe   ³ A120VLCNB( contrato, revisao, role, produto )              ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Parametros³ ExpC01 = Contrato                                          ³±±
//  ±±³          ³ ExpC02 = Revisao                                           ³±±
//  ±±³          ³ ExpC03 = Role ( Item do CNB )                              ³±±
//  ±±³          ³ ExpC04 = Produto                                           ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Retorno   ³ ExpA01 - Array com valores da tabela CNB                   ³±±
//  ±±³          ³        - Elemento 1 - CNB_VLUNIT - Unitario Padrao         ³±±
//  ±±³          ³        - Elemento 2 - CNB_VALOVE - Unitario Overtime       ³±±
//  ±±³          ³        - Elemento 3 - CNB_VALDOM - Unitario Domingo        ³±±
//  ±±³          ³        - Elemento 4 - CNB_VALFER - Unitario Feriado        ³±±
//  ±±³          ³        - Elemento 5 - CNB_VALONC - Unitario Oncall         ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Cliente   ³ A120VLCNB                                                   ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³                          ULTIMAS ALTERACOES                           ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³            ³        ³                                                 ³±±
//  ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//  ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function A120VLCNB( _cContrato, _cRevisa, _cRole_Item, _cProduto )

	Local aArea     := GetArea()
	Local aReturn   := { 0, 0, 0, 0, 0, 0 , 0} // Valores Unitarios: 1=Padrao 2=Overtime 3=Domingo 4=Feriado 5=Oncall
	Local cQuery    := ""
	Local cAliasTMP := GetNextAlias()
	cQuery := " SELECT TOP 1 CNB_VLUNIT, CNB_VALOVE, CNB_VALDOM, CNB_VALFER, CNB_VALONC, CNB_VLRLIM, CNB_VALSAT "
	cQuery += " FROM " + RetSqlName("CNB") + " CNB "
	cQuery += " WHERE     CNB.CNB_FILIAL = '" + xFilial("CNB") + "' "
	cQuery += "       AND CNB.CNB_CONTRA = '" + _cContrato     + "' "
	cQuery += "       AND CNB.CNB_REVISA = '" + _cRevisa       + "' "
	cQuery += "       AND CNB.CNB_PRODUT = '" + _cRole_Item      + "' "
//	cQuery += "       AND CNB.CNB_PRODUT = '" + _cProduto      + "' "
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
		aReturn[7] := Iif( (cAliasTMP)->CNB_VALSAT == 0, (cAliasTMP)->CNB_VLUNIT, (cAliasTMP)->CNB_VALSAT ) // Valor Limite
	EndIf
	dbSelectArea(cAliasTMP)
	dbCloseArea()

	RestArea( aArea )
Return ( aReturn )

Static Function fTpWork(cTp)
	cDescTp:=""
	If cTp=="1"
		cDescTp:="Vacation"
	ElseiF cTp=="2"
		cDescTp:="Oncall"
	ElseiF cTp=="3"
		cDescTp:="Domingo"
	ElseiF cTp=="4"
		cDescTp:="Feriado"
	ElseiF cTp=="5"
		cDescTp:="Overtime"
	ElseiF cTp=="6"
		cDescTp:="Recur+Hourly"
	ElseiF cTp=="7"
		cDescTp:="Bucket H With Cap"
	ElseiF cTp=="8"
		cDescTp:="Non-Ref Retain"
	ElseiF cTp=="9"
		cDescTp:="Saturday"
	End

Return cDescTp
