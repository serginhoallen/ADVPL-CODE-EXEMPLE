#Include "Totvs.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MT120F ³ Autor ³ Denis Rodrigues     ³ Data ³ 15/04/2016   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ O Ponto se encontra no final da funcao A120PEDIDO          ³±±
±±³ na tabela SC7                                                  		  ³±±
±±³ http://tdn.totvs.com.br/display/public/mp/MT120FIM                    ³±±
±±³ utilizado para chamar a rotina de Workflow de Pedidos de Compra     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente GreenCard                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT120FIM()

	Local aArea	 := GetArea()
	Local nOpcao := PARAMIXB[1]
	Local cNumPC := PARAMIXB[2]
	Local nOpcA	 := PARAMIXB[3]
	Local nBase  := 0
	//Local lGCT   := IsInCallStack( "CNTA120" )
	
	ConOUt(nOpcao)
	ConOUt(cNumPC)
	ConOUt(nOpcA)
	
	//ConOut( "IsInCallStack: " + cValtoChar( lGCT ) )
	
	// Se confirmou e estiver incluindo ou copiando o Pedido
	If nOpcA == 1 .AND.( nOpcao == 3 .Or. nOpcao == 9 )
		// Busca o valor total do pedido de compra
		IIF( Select('T_SC7')  !=0, T_SC7->(DbCLoseArea()  ), ) 
		cQuery := "SELECT Sum(C7_TOTAL) as TOTAL FROM " + RetSqlName('SC7') + " with (nolock) "
		cQuery += "WHERE C7_NUM = '" + cNumPC + "' AND D_E_L_E_T_ = '' AND C7_FILIAL = '" + xFilial('SC7') + " ' "
		cQuery += "GROUP BY C7_NUM, C7_FILIAL"
    	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SC7", .T., .T. )

		dbSelectArea("SC7")
		SC7->( dbSeek( xFilial("SC7") + cNumPC ) )
		if T_SC7->(!Eof())
			RecLock('SC7', .F.)
				SC7->C7_VALOR := T_SC7->TOTAL
			MsUnLock()
		endif 

		U_GREEN020() // Funcao que envia o e-mail de Workflow do Pedido de Compra
		
	elseif nOpcao == 4 // Alterações deletam as alçadas. 
		// Valida se alteração passou de 5% - 25,00
		IIF( Select('T_SC7')  !=0, T_SC7->(DbCLoseArea()  ), ) 
		cQuery := "SELECT Sum(C7_TOTAL) as TOTAL FROM " + RetSqlName('SC7') + " with (nolock) "
		cQuery += "WHERE C7_NUM = '" + cNumPC + "' AND D_E_L_E_T_ = '' AND C7_FILIAL = '" + xFilial('SC7') + " ' "
		cQuery += "GROUP BY C7_NUM, C7_FILIAL"
    	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SC7", .T., .T. )

		dbSelectArea("SC7")
		SC7->( dbSeek( xFilial("SC7") + cNumPC ) )
		if T_SC7->(!Eof())
			nBase := SC7->C7_VALOR
			if T_SC7->TOTAL > (nBase * 0.05) + nBase .OR. T_SC7->TOTAL < nBase - (nBase * 0.05)
				RecLock('SC7', .F.)
					SC7->C7_VALOR := T_SC7->TOTAL // Atualiza o total do pedido
				MsUnLock()
				U_GREEN020(0) // Funcao que envia o e-mail de Workflow do Pedido de Compra
				RestArea( aArea )
				return 
			endif 
		endif 
		
		// Valida que o pedido já foi liberado antes e mantém liberado
		IIF( Select('T_SCR')  !=0, T_SCR->(DbCLoseArea()  ), ) 
		cQuery := "SELECT CR_FILIAL, CR_TIPO, CR_NUM, CR_USERLIB, CR_LIBAPRO FROM " + RetSqlName('SCR') + " WHERE CR_NUM = '" + cNumPC + "' "
		cQuery += "AND D_E_L_E_T_ = '*' AND CR_STATUS = '03'"
    	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SCR", .T., .T. )

		if T_SCR->( !Eof() )
			// Libera novos registros da SCR caso já tenham sido liberadas
			DbSelectArea('SCR')
			DbSetOrder(1) // CR_FILIAL + CR_TIPO + CR_NUM + CR_NIVEL
			if DbSeek(T_SCR->CR_FILIAL + T_SCR->CR_TIPO + T_SCR->CR_NUM)
				while SCR->(!Eof()) .AND. AllTrim(T_SCR->CR_NUM) == AllTrim(SCR->CR_NUM)
					RecLock('SCR', .F.)
						SCR->CR_STATUS	:= "03"
						SCR->CR_DATALIB	:= Date()
						SCR->CR_USERLIB	:= T_SCR->CR_USERLIB
						SCR->CR_LIBAPRO	:= T_SCR->CR_LIBAPRO
					SCR->(MsUnlock())
					SCR->(DbSkip())
				EndDo 
			endif 
			
			// Mantém o status do pedido como liberado
			dbSelectArea("SC7")
			SC7->(dBSetorder(1))
			IF SC7->( dbSeek( xFilial("SC7") + cNumPC ) )
				While SC7->( !Eof() ) .And. AllTrim(SC7->C7_NUM) == AllTrim(cNumPC)
					RECLOCK("SC7",.F.) //Coloco só no primeiro item a obs de todos
						SC7->C7_CONAPRO := "L"
					MsUnlock()
					SC7->(DbSkip())
				EndDo 
			endif 
		endif 
	EndIf
	
	RestArea( aArea )
Return

