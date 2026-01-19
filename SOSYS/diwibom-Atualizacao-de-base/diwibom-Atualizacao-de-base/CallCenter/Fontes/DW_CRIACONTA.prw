#Include 'Protheus.ch'

User Function DW_CRIACONTA()
	
	//Rotina para criar contatos vinculados ao cadastro de clientes, necessário para o melhor andamento da utilização do TeleCobrança
	Local cQuery := ""
	Local _sCont := GetNextAlias()
	Local lGravouU5 := .F.
	
	cQuery := "select A1_COD, A1_LOJA, A1_NOME, A1_CONTATO, A1_TEL, A1_EMAIL "
	cQuery += " FROM " + RetSqlName("SA1") + " SA1 "
	cQuery += " where SA1.D_E_L_E_T_ = ' ' "
	cQuery += " and NOT EXISTS ( Select AC8_CODENT from " + RetSqlName("AC8") +" AC8 where AC8.D_E_L_E_T_ = '' and AC8_CODENT = SA1.A1_COD+SA1.A1_LOJA) "
	
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), _sCont,.F.,.F.)
	While !(_sCont) -> (eof ())
		
		//Cria registro no cadasatro de contatos
		_CodCont := GETSXENUM("SU5","U5_CODCONT")
		If RecLock("SU5",.T.)
			SU5->U5_CODCONT := _CodCont
			SU5->U5_CONTAT := IIF(Empty((_sCont)->(A1_CONTATO)), (_sCont)->(A1_NOME), (_sCont)->(A1_CONTATO))
			SU5->U5_FONE := (_sCont)->(A1_TEL)
			SU5->U5_EMAIL := (_sCont)->(A1_EMAIL)
			SU5->U5_OBS := "Cad Cli " +(_sCont)->(A1_COD)
			MsUnlock()
			
			 lGravouU5 := .T.
			ConfirmSx8()
		Endif
		
		If  lGravouU5 
		
			RecLock("AC8", .T.)
				AC8->AC8_ENTIDA := "SA1"
				AC8->AC8_CODENT := (_sCont)->(A1_COD)+(_sCont)->(A1_LOJA)
				AC8->AC8_CODCON := _CodCont
			MsunLock()
		
		Endif
		
		(_sCont)->(DbSkip())
	Enddo
	
	(_sCont) -> (dbclosearea ())
	
	MsgInfo("Processo finalizado!")
	
Return

