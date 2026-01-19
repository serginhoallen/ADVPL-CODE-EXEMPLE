#Include 'Protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FBREPCAD  ³ Autor ³ Felipe S. Raota             ³ Data ³ 09/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ diego.peruzzo@totvs.com.br            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de replicação para cadastros SA2->SA1/DV1/SA3.             ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Fasa                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FBREPCAD()

Local nCnt := 0
Local lRet := .F.

Private INCLUI := .T.
Private ALTERA := .F.

dbSelectArea("SA2") 
SA2->(dbSetOrder(1))
SA2->(dbGoTop())

While SA2->(!EoF())
	
	If SA2->A2_FTPCOD == "MP" .AND. (SA2->A2_COD == "MP2584" .OR. SA2->A2_COD == "MP2585" .OR. SA2->A2_COD == "MP3406" ) 
	
		nCnt++
		
		lRet := _ReplicCad()
		
		If !lRet
			Alert("Problema de Replicação.") 
			MsgInfo(SA2->A2_COD) 
		Endif
		
		//Alert("Replicado...")
		
		//If nCnt == 5
		//	EXIT
		//Endif
	
	Endif
	
	SA2->(dbSkip())
Enddo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _ReplicCad ³ Autor ³ Felipe S. Raota            ³ Data ³ 02/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Efetua a replicação do cadastro SA2 -> SA1/SA3/DV1.               ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MA020TDOK                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ReplicCad()
	
	Local lRet := .F.
	Local aArea := {}
	
	ProcRegua(3)
	
	INCLUI := .T.
	ALTERA := .F.
	
	aArea := GetArea()
	IncProc("Cadastrando Cliente ...")
	lRet := _ImpSA1()
	restArea(aArea)
	
	If lRet
	
		INCLUI := .T.
		ALTERA := .F.
		
		aArea := GetArea()
		IncProc("Cadastrando Regra de Tributação por Cliente ...")
		lRet := _ImpDV1()
		restArea(aArea)
	Endif
	
	If lRet

		INCLUI := .T.
		ALTERA := .F.

		aArea := GetArea()
		IncProc("Cadastrando Vendedor ...")
		lRet := _ImpSA3()
		restArea(aArea)
	Endif
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _ImpSA1    ³ Autor ³ Felipe S. Raota            ³ Data ³ 02/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Replicação de Cliente.                                            ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MA020TDOK                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ImpSA1()

	Local lRet := .F.
	Local aDados := {}
	Local aRotAut := {}
	Local nOpc := 0
	
	aADD(aDados, {"A1_FILIAL",  "SA2->A2_FILIAL"})
	aADD(aDados, {"A1_FTPCOD",  "SA2->A2_FTPCOD"})
	aADD(aDados, {"A1_LOJA",    "SA2->A2_LOJA"})
	aADD(aDados, {"A1_COD",     "SA2->A2_COD"})
	aADD(aDados, {"A1_NOME",    "SA2->A2_NOME"})
	aADD(aDados, {"A1_NREDUZ",  "SA2->A2_NREDUZ"})
	aADD(aDados, {"A1_END",     "SA2->A2_END"})
	aADD(aDados, {"A1_BAIRRO",  "SA2->A2_BAIRRO"})
	aADD(aDados, {"A1_EST",     "SA2->A2_EST"})
	aADD(aDados, {"A1_COD_MUN", "SA2->A2_COD_MUN"})
	aADD(aDados, {"A1_MUN",     "SA2->A2_MUN"})
	aADD(aDados, {"A1_CEP",     "SA2->A2_CEP"})
	aADD(aDados, {"A1_EMAIL",   "SA2->A2_EMAIL"})
	aADD(aDados, {"A1_PESSOA",  "SA2->A2_TIPO"})
	aADD(aDados, {"A1_CGC",     "SA2->A2_CGC"})
	aADD(aDados, {"A1_DDD",     "SA2->A2_DDD"})
	aADD(aDados, {"A1_TEL",     "SA2->A2_TEL"})
	aADD(aDados, {"A1_FAX",     "SA2->A2_FAX"})
	aADD(aDados, {"A1_INSCR",   "SA2->A2_INSCR"})
	aADD(aDados, {"A1_PAIS",    "SA2->A2_PAIS"})
	aADD(aDados, {"A1_CODPAIS", "SA2->A2_CODPAIS"})
	aADD(aDados, {"A1_FCODPRA", "SA2->A2_FCODPRA"})
	aADD(aDados, {"A1_FATIVMP", "SA2->A2_FATIVMP"})
	aADD(aDados, {"A1_FTPDOC",  "SA2->A2_FTPDOC"})	
	aADD(aDados, {"A1_TIPO",    "'F'"})
	If INCLUI
		// TROCADO PELO GUILHERME 31/01/14 O 9999
		aADD(aDados, {"A1_NATUREZ", "'11101     '"})
	Endif	
	// ADICIONADO CONTA PELO GUILHERME 31/01/14
	aADD(aDados, {"A1_CONTA", "'112010101001'"})    
	aADD(aDados, {"A1_RISCO",   "'E'"})
	aADD(aDados, {"A1_MSBLQL",  "'1'"})
	
	For _x:=1 to len(aDados)
		If Alltrim(aDados[_x,1]) $ "A1_FTPCOD|A1_EST"
			aADD(aRotAut, {aDados[_x,1], &(aDados[_x,2]), ".T."})
		Else
			aADD(aRotAut, {aDados[_x,1], &(aDados[_x,2]), NIL})
		Endif
	Next
	
	lMsHelpAuto := .F.
	lMsErroAuto := .F.
	
	If INCLUI
		nOpc := 3
	ElseIf ALTERA
		nOpc := 4
	Endif  
	
	// Verifico se já não existe o Cliente quando é Inclusão.
	If nOpc == 3
		
		dbSelectArea("SA1") 
		SA1->(dbSetOrder(1))
		
		If SA1->(MsSeek( xFilial("SA1") + SA2->A2_COD + SA2->A2_LOJA ))
			nOpc := 4
			INCLUI := .F.
			ALTERA := .T.
		Endif
		
	Endif
	
	RegToMemory("SA1",nOpc == 3, .T., .F.)
	RegToMemory("SA2",nOpc == 3, .T., .F.)
	
	//aRotAut := aClone(U_OrdAuto(aRotAut))
	MsExecAuto({|x, y| MATA030(x, y)}, aRotAut, nOpc)
	//
    ConfirmSx8()  // FORÇA LIBERAÇÃO DOS NUMEROS - MACHADO 10/06/22
    //
	If lMsErroAuto 
		DisarmTransaction() 
		If nOpc == 3
			MsgStop("Erro na inclusão do Cliente, verifique na tela a seguir.")
		Else
			MsgStop("Erro na alteração do Cliente, verifique na tela a seguir.")
		Endif
		MostraErro()
		lRet := .F.
	Else
		lRet := .T.
	EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _ImpDV1    ³ Autor ³ Felipe S. Raota            ³ Data ³ 02/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Replicação de Regras de Tributação por Cliente                    ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MA020TDOK                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ImpDV1()

	Local lRet := .T.

	dbSelectArea("DV1")

	RecLock("DV1", .T.)
		DV1->DV1_FILIAL := xFilial("DV1")
		DV1->DV1_CODCLI := SA2->A2_COD
		DV1->DV1_LOJCLI := SA2->A2_LOJA
		DV1->DV1_DOCTMS := "1"
		DV1->DV1_REGTRI := "01"
	MsUnLock()

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _ImpSA3    ³ Autor ³ Felipe S. Raota            ³ Data ³ 02/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Replicação de Vendedores.                                         ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MA020TDOK                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ImpSA3()

	Local lRet := .F.
	Local aDados := {}
	Local aRotAut := {}
	Local nOpc := 0
	
	aADD(aDados, {"A3_NOME",    "SA2->A2_NOME"})
	aADD(aDados, {"A3_NREDUZ",  "SA2->A2_NREDUZ"})
	aADD(aDados, {"A3_END",     "SA2->A2_END"})
	aADD(aDados, {"A3_BAIRRO",  "SA2->A2_BAIRRO"})
	aADD(aDados, {"A3_MUN",     "SA2->A2_MUN"})
	aADD(aDados, {"A3_EST",     "SA2->A2_EST"})
	aADD(aDados, {"A3_DDDTEL",  "SA2->A2_DDD"})
	aADD(aDados, {"A3_CEP",     "SA2->A2_CEP"})
	aADD(aDados, {"A3_TEL",     "SA2->A2_TEL"})
	aADD(aDados, {"A3_FAX",     "SA2->A2_FAX"})
	aADD(aDados, {"A3_CGC",     "SA2->A2_CGC"})
	aADD(aDados, {"A3_INSCR",   "SA2->A2_INSCR"})
	aADD(aDados, {"A3_EMAIL",   "SA2->A2_EMAIL"})
	aADD(aDados, {"A3_FORNECE", "SA2->A2_COD"})
	aADD(aDados, {"A3_LOJA",    "SA2->A2_LOJA"})
	aADD(aDados, {"A3_ALEMISS", "Val('100')"})
	aADD(aDados, {"A3_PAIS",    "SA2->A2_PAIS"})
	aADD(aDados, {"A3_ADMISS",  "dDataBase"})
	aADD(aDados, {"A3_FTPCOD",  "SA2->A2_FTPCOD"})
	aADD(aDados, {"A3_FNROTA",  "SA2->A2_FNROTA"})
	aADD(aDados, {"A3_GERASE2", "'S'"})
	aADD(aDados, {"A3_DDD",     "'F'"})
	
	For _x:=1 to len(aDados)
		If Alltrim(aDados[_x,1]) $ "A3_FORNECE/A3_LOJA/A3_FTPCOD"
			aADD(aRotAut, {aDados[_x,1], &(aDados[_x,2]), ".T."})
		Else
			aADD(aRotAut, {aDados[_x,1], &(aDados[_x,2]), NIL})
		Endif
	Next
	
	lMsHelpAuto := .F.
	lMsErroAuto := .F. 
	
	If INCLUI
		nOpc := 3
	ElseIf ALTERA
		nOpc := 4
	Endif
	
	// Verifico se já não existe o Cliente quando é Inclusão.
	If nOpc == 3
		
		dbSelectArea("SA3")
		SA3->(dbOrderNickName('_FORNECE'))
		
		If SA3->(MsSeek( xFilial("SA3") + SA2->A2_COD + SA2->A2_LOJA ))
			nOpc := 4
			aADD(aRotAut, {"A3_FILIAL",  SA3->A3_FILIAL, NIL})
			aADD(aRotAut, {"A3_COD",     SA3->A3_COD, NIL})
		Else
			aADD(aRotAut, {"A3_FILIAL",  SA2->A2_FILIAL, NIL})
			//aADD(aRotAut, {"A3_COD",     GetSxeNum('SA3','A3_COD'), NIL})
		Endif
		
	Else
		aADD(aRotAut, {"A3_FILIAL",  SA2->A2_FILIAL, NIL})
		//aADD(aRotAut, {"A3_COD",     GetSxeNum('SA3','A3_COD'), NIL})
	Endif
	
	RegToMemory("SA3",nOpc == 3, .T., .F.)
	RegToMemory("SA2",nOpc == 3, .T., .F.)
	
	aRotAut := aClone(U_OrdAuto(aRotAut))
	MsExecAuto({|x, y| MATA040(x, y)}, aRotAut, nOpc)
	//
    ConfirmSx8()  // FORÇA LIBERAÇÃO DOS NUMEROS - MACHADO 10/06/22
    //
	If lMsErroAuto
		DisarmTransaction()
		If nOpc == 3
			MsgStop("Erro na inclusão do Vendedor, verifique na tela a seguir.")
		Else 
			MsgStop("Erro na alteração do Vendedor, verifique na tela a seguir.")
		Endif
		MostraErro()
		
		RollBackSX8()
		
		lRet := .F.
	Else
		ConfirmSX8()
		lRet := .T.
	EndIf

Return lRet
