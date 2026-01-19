#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include 'Totvs.ch'
//Posicoes Array dos Pedidos de Venda (aPedVenda)

User Function CN120ENCMD()
	Local cAliasTMP  := GetNextAlias()
//Local nTamC6_ITE := TamSx3("C6_ITEM")[1]		// Tamanho do campo item do pedido de venda
	Local nTamCN9_CO := TamSx3("CN9_NUMERO")[1] 	// Tamanho do campo Contrato da tabela CN9
	Local nTamCN9_RE := TamSx3("CN9_REVISA")[1] 	// Tamanho do campo Revisao  da tabela CN9
	Local cCondPgto
	Local nMoeda
	local arrayRecno:={}
	Local cMedTp:=Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDTP")
	Local nJ
	Local aLogPV:={}
	Aadd(aLogPV,"Funcao que chamou: ")
	Aadd(aLogPV,"Contrato: "+CN9->CN9_NUMERO)
	Aadd(aLogPV,"Work Period: "+DTOC(CNF->CNF_DTAINI)+" e "+DTOc(CNF->CNF_DTAFIM))
	Aadd(aLogPV,"Tp Med: " +cMedTp)
	If cMedTp <> "A" //contratos atlassian
		Return
	End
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

	// LAÇO DE REPETIÇÃO DA CONSULTA ACIMA QUE IRA TRAZER TODOS OS ITENS NA SZ2 QUE SERÃO GRAVADOS NA SC5/SC6 PEDIDO DE VENDAS
	While (cAliasTMP)->(!EOF())
		aAdd ( aRRayRecno,	{ (cAliasTMP)->R_E_C_N_O_} )
		dbSelectarea(cAliasTMP)
		DbSkip()
	ENDDO
			// Atualizacao do numero do pedido nos WorksLogs
			// ATUALIZA WORKLOGS COM O Nº PEDIDO E Nº DE MEDIÇÃO  PARA A MESMA NÃO SER MEDIDA NOVAMENTE 
			Begin Transaction
			
			For nJ := 1 to Len(aRRayRecno)
				
				// Se eh valido Recno e eh o contrato e revisao que esta sendo gerado, atualiza o numero do pedido de venda
				If aRRayRecno[nJ][01] > 0 
					
					DbSelectArea("SZ2")
					DbGoTo(aRRayRecno[nJ][01])
					RecLock("SZ2",.f.)
					//SZ2->Z2_PEDIDO 	:= aReturn[3]
					SZ2->Z2_MEDICAO := CND->CND_NUMMED
					MsUnLock()
				EndIf
			Next nJ
			End Transaction
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A120VLCNB ³ Autor ³ ALYSON                 ³ Data ³1/1/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna valores da Planilha do Contrato                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120VLCNB( contrato, revisao, role, produto )              ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cliente   ³ A120VLCNB                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
