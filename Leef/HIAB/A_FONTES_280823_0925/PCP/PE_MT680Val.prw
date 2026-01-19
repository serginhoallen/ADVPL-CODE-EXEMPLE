#Include 'Protheus.ch'
#Define  CRLF    (chr(13)+chr(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MT680VAL ³ Autor ³ Fernando Mazzarolo    ³ Data ³ 27-08-2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Roina de Validacao dos apontamento de producao.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Logico			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA680									                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT680VAL()

	Local aArea 	 := GetArea()
	Local aAreaSC2	 := SC2->(GetArea())
	Local lRet  	 := .t.
	Local aOperObrig := {}
	Local nTotalProd := 0

	Local aSaldo   := {}
	Local aReqsOK  := {}
	Local aBaixasSGF := {}
	Local aChkBaixaC := {}
	Local cMens      := ''
	Local lSemSaldo  := .F.
	Local lErrInvent := .F.
	Local lErrLote   := .F.
	Local lErrSaldo  := .F.
	Local lErrBlqMov := .F.
	Local cQuant     := ''
	Local lContinua := .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³MT680VAL    ºAutor ³Leef Tecnologia     º Data ³  08/06/21  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para alteracao do empenho da OP de KIT EMBARQUE          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 12                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

// UGB da OP SC2->C2_UGB EM BRANCO QDO N TEM
// Codigos dos grupos de usuario UsrRetGrp(PswChave(RetCodUsr()),RetCodUsr())
// UGB do USUARIO 

	/*ALERT(SC2->C2_NUM)

	if !Empty(SC2->C2_UGB)
		ALERT(Varinfo("Array Grp",UsrRetGrp(PswChave(RetCodUsr()),RetCodUsr())))
		aGrupUsr:=UsrRetGrp(PswChave(RetCodUsr()),RetCodUsr())
		cGruSeek:=SC2->C2_UGB
		if nPosGrp:= aScan(aGrupUsr, cGruSeek ) = 0
			ALERT("Usuario não pode apontar nessa UGB !!! " +SC2->C2_UGB)
			return(.F.)
		endif
	else
		ALERT("N TEM UGB !!! ")
	endif
	

	//ALERT(M->H6_OP)
	dbselectarea("SD4")
	dbsetorder(2)

	if dbseek(xfilial("SD4")+M->H6_OP+"KEJ",.T.)

		While  lContinua

			dbselectarea("SD4")
			dbsetorder(2)
			dbseek(xfilial("SD4")+M->H6_OP+"KEJ",.T.)

			lContinua:=.f.

			While !EOF() .and. SD4->(D4_FILIAL+D4_OP+LEFT(D4_COD,3)) == xfilial("SD4")+M->H6_OP+"KEJ"

				if SD4->D4_LOCAL <> "J1"
					lContinua:=.t.
					exit
				else
					SD4->(dbSkip())
				endif

			enddo
			if lcontinua
				//ALERT("O PRIMEIRO EH :"+SD4->D4_COD)
				RecLock('SD4',.f.)
				SD4->D4_LOCAL := "J1"
				MsUnlock()
			endif
			// SD4->(dbSkip())
		End

	//ELSE
	//ALERT("NAO TEM")

	endif
*/

//TARASCONI EM 29.05.2014 - NAO POSSO TER ESTE RECHO AQUI DENTRO POIS ELE PODE FAZER O SEGUINTE PROCESSO:
//LANOU ULTIMA OPERACAO, OK, REQUISITOU DO ESTOQUE, DEPOIS ELE VAI TENTAR FAZER O BACK FLUSH
//DAI ELE NAO TEM MAIS SALDO, MAS NEM DEVERIA CONSISTIR NAS OPERACOES ANTERIORES.
//SOMENTE NA ULTIMA OPERACAO ELE VAI FAZER ESTE CHECK

	cQuery := " SELECT MAX(G2_OPERAC) ULTOPER "
	cQuery += " FROM " + RetSqlName("SG2") + CRLF
	cQuery += " WHERE G2_FILIAL   = '" + xFilial("SG2")   + "' " + CRLF
	cQuery += " AND   G2_PRODUTO  = '" + M->H6_PRODUTO  + "' " + CRLF
	cQuery += " AND   G2_CODIGO   = '" + M->H6_CODROT  + "' " + CRLF
	cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)

	cUltOper := TW1->ULTOPER

	TW1->( dbCloseArea() )



	If cUltOper == M->H6_OPERAC

		//tarasconi em 18.02.2014 - validacao saldos x empenhos pois via rotina back flush nao estava fazendo.
		aBaixaSGF := A635BxComp(M->H6_PRODUTO, A680RotPad(), M->H6_OPERAC)
		A250Estoq(M->H6_QTDPROD + M->H6_QTDPERD,M->H6_PT,M->H6_PRODUTO,M->H6_OP,@aSaldo,@aReqsOK, aBaixaSGF,aChkBaixaC)

		If Len(aSaldo) > 0

			lSemSaldo := .F.
			aErros := {}
			For ni := 1 to Len(aSaldo)
				If BlqInvent(aSaldo[ni,1],aSaldo[ni,2])
					cMens  := "Bloqueado p/ Inventario"
					cQuant := Transform(aSaldo[ni][4],PesqPictQT("B2_QATU"))
					lErrInvent := .T.
					AADD(aErros,{aSaldo[ni][1],aSaldo[ni][2],cQuant,cMens})
				ElseIf  QtdComp(aSaldo[ni][3]) < QtdComp(0) .Or. ;
						QtdComp(aSaldo[ni][4]) < QtdComp(0) .Or. ;
						QtdComp(aSaldo[ni][5]) < QtdComp(0)


					If Rastro(aSaldo[ni][1]) .And. ;
							QtdComp(aSaldo[ni][3]) # QtdComp(aSaldo[ni][4])
						cMens  := "Dif. Saldo em Estoque/Lote"
						cQuant := Transform(aSaldo[ni][4],PesqPictQT("B2_QATU"))
						If QtdComp(aSaldo[ni][3]) < QtdComp(aSaldo[ni][4])
							cQuant := Transform(aSaldo[ni][3],PesqPictQT("B2_QATU"))
						EndIf
						lErrLote  := .T.
						lErrSaldo := .T.
					ElseIf QtdComp(aSaldo[ni][5]) < QtdComp(0)
						cMens  := "Sem Saldo por Localizacao"
						cQuant := Transform(aSaldo[ni][5],PesqPictQT("B2_QATU"))
						lErrLocaliz := .T.
					ElseIf QtdComp(aSaldo[ni][4]) < QtdComp(0)
						cMens  := "Sem Saldo por Lote"
						cQuant := Transform(aSaldo[ni][4],PesqPictQT("B2_QATU"))
						lErrLote := .T.
					ElseIf QtdComp(aSaldo[ni][3]) < QtdComp(0)
						cMens  := "Sem Saldo em Estoque"
						cQuant := Transform(aSaldo[ni][3],PesqPictQT("B2_QATU"))
						lErrSaldo := .T.
					EndIf
					lSemSaldo := .T.
					AADD(aErros,{aSaldo[ni][1],aSaldo[ni][2],cQuant,cMens})

					//Tarasconi em 09.04.2014 - mais uma situação onde o saldo é maior que zero, mas a quantidade usada é maior que a Q maior q zero do estoque.
			/*
				ElseIf aScan(aReqsOK,{|x|  x[1] == aSaldo[nI][1] }) > 0
					If aReqsOK[aScan(aReqsOK,{|x|  x[1] == aSaldo[nI][1] })][3] > QtdComp(aSaldo[ni][3])
					cMens  := "Sem Saldo em Estoque"
					cQuant := Transform(aSaldo[ni][3],PesqPictQT("B2_QATU"))
					lErrSaldo := .T.
					lSemSaldo := .T.
					AADD(aErros,{aSaldo[ni][1],aSaldo[ni][2],cQuant,cMens})
					EndIf
	        */
				EndIf
			Next ni
			If lSemSaldo .Or. lErrInvent .Or. lErrBlqMov
				If lErrInvent
					Help(" ",1,"MA250INVENT")
				EndIf
				If lErrLote
					Help(" ",1,"MA240NEGLT")
				EndIf
				If lErrSaldo
					Help(" ",1,"MA240NEGAT")
				EndIf
				If (Type("l680Auto")<>"L" .or. !l680Auto) .and. (Type("l681Auto")<>"L"  .or. !l681Auto)
					MTA680TELA(aErros)
				EndIf
				lRet := .F.
			EndIf
		EndIf
		//tarasconi em 18.02.2014 - fim validacao saldos x empenhos pois via rotina back flush nao estava fazendo.
	EndIf

	If !FunName() $ 'MATA103' //NAO POSSO PASSAR POR ESTA VALIDACAO QUANDO VIER DA MATA103
		dbSelectArea('SC2')
		dbSetOrder(1)
		If dbSeek(xFilial('SC2')+M->H6_OP,.F.) .and. !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)
			If AllTrim( Upper( GetEnvServer() ) ) <> 'PRODUCAO3'
				ApMsgStop( 'Esta é uma OP de beneficiamento. Somente pode ser baixada pela rotina de documento de entrada!', cCadastro )
				lRet	:= .f.
			EndIf
		EndIf
	EndIf


	If lRet


		//VALIDAÇÃO PARA VERIFICAR QUANTIDADE DA OP E QUANTIDADE APONTADA. NUNCA O APONTAMENTO PODE SER MAIOR QUE A Q DA OP.
		//MONTADO ASSIM POIS A ROTINA BACK FLUSH É INCOMPATIVEL COM CONCEITO DO PARAMETRO F12 PARA VALIDAR OPERACAO ANTERIOR.
		cQuery := " SELECT SUM(H6_QTDPROD) QTDTOT "
		cQuery += " FROM " + RetSqlName("SH6") + CRLF
		cQuery += " WHERE H6_FILIAL   = '" + xFilial("SH6")   + "' " + CRLF
		cQuery += " AND   H6_OP       = '" + M->H6_OP         + "' " + CRLF
		cQuery += " AND   H6_PRODUTO  = '" + M->H6_PRODUTO    + "' " + CRLF
		cQuery += " AND   H6_OPERAC   = '" + M->H6_OPERAC     + "' " + CRLF // operacao
		If !Empty(  M->H6_CODROT )
			cQuery += " AND H6_CODROT = '" + M->H6_CODROT     + "' " + CRLF //
		EndIf
		cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.) // executa query
		nTotalProd := TW1->QTDTOT
		DbSelectArea("TW1")
		DbCloseArea()

		If SC2->C2_QUANT < nTotalProd + M->H6_QTDPROD

			Alert( "Não é permitido apontar quantidade maior que a solicitada na OP! Verifique!" )
			lRet := .F.
		EndIf

	EndIf


	If lRet
		//VERIFICA SE TEM ALGUM OPERACAO PARA ESSE PRODUTO MENOR QUE O NUMERO E OBRIGATORIA
		cQuery := " SELECT * "
		cQuery += " FROM " + RetSqlName("SG2") + CRLF
		cQuery += " WHERE G2_FILIAL   = '" + xFilial("SG2")  + "' " + CRLF
		cQuery += " AND   G2_PRODUTO  = '" + M->H6_PRODUTO   + "' " + CRLF
		cQuery += " AND   G2_OPERAC   < '" + M->H6_OPERAC    + "' " + CRLF // id operacao
		cQuery += " AND   G2_OBRIG    = 'S' " + CRLF // CAMPO NOVO OBRIGATORIO USUARIO LANCAR MANUALMENTE

		//FERNANDO 10.12.12 - COLOCADO PARA QUANDO O PRODUTO TEM MAIS DE 1 ROTEIRO AI VAI ESTAR INFORMADO
		If !Empty(  M->H6_CODROT )
			cQuery += " AND G2_CODIGO = '" + M->H6_CODROT    + "' " + CRLF //
		EndIf

		cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
		cQuery += " ORDER BY G2_OPERAC     " + CRLF
		//MEMOWRITE( "\CPROVA\PE_MT680VAL_1.SQL" ,cQuery ) // Grava query na pasta cprova
		//cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.) // executa query
		DbGoTop()
		While !Eof()

			aAdd ( aOperObrig, { TW1->G2_OPERAC , Trim(TW1->G2_DESCRI) })

			DbSelectArea("TW1")
			DbSkip()
		EndDo
		DbSelectArea("TW1")
		DbCloseArea()

		//Tem registros obrigatorios menor agora vamos verificar se ja nao foi apontado nessa op.
		If Len( aOperObrig ) > 0

			For nI := 1 To Len(aOperObrig)

				If !lRet
					Exit
				EndIf

				cQuery := " SELECT * "
				cQuery += " FROM " + RetSqlName("SH6") + CRLF
				cQuery += " WHERE H6_FILIAL   = '" + xFilial("SH6")   + "' " + CRLF
				cQuery += " AND   H6_OP       = '" + M->H6_OP         + "' " + CRLF
				cQuery += " AND   H6_PRODUTO  = '" + M->H6_PRODUTO    + "' " + CRLF

				//FERNANDO 10.12.12 - COLOCADO PARA QUANDO O PRODUTO TEM MAIS DE 1 ROTEIRO AI VAI ESTAR INFORMADO
				If !Empty(  M->H6_CODROT )
					cQuery += " AND H6_CODROT = '" + M->H6_CODROT    + "' " + CRLF //
				EndIf

				cQuery += " AND   H6_OPERAC   = '" + aOperObrig[nI,1] + "' " + CRLF // operacao
				cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
				//MEMOWRITE( "\CPROVA\PE_MT680VAL_2.SQL" ,cQuery ) // Grava query na pasta cprova
				//cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW2", .F., .T.) // executa query
				If Eof()
					lRet := .f.
					Alert( "A operacao Anterior: " + aOperObrig[nI,1]+"("+ aOperObrig[nI,2]+ ") é obrigatoria ser lancada manualmente antes dessa operacao! Verifique!" )
				EndIf
				DbSelectArea("TW2")
				DbCloseArea()

			Next

		EndIf
	EndIf

	RestArea(aArea)
	RestArea(aAreaSC2)
Return( lRet )



	********************************************************************************************************************************************
	********************************************************************************************************************************************
	********************************************************************************************************************************************
Static Function MTA680TELA(aErros)
	LOCAL oDlg, oQual
	LOCAL cCadastro := "Itens Sem Saldo / Bloqueados"
	DEFINE MSDIALOG oDlg TITLE cCadastro From 09,0 To 20,50 OF oMainWnd
	@ 0.5,  0 TO 6, 20.0 OF oDlg
	@ 1.4,.7 LISTBOX oQual VAR cVar Fields HEADER OemToAnsi("Produto"),OemToAnsi("Local"),OemToAnsi("Saldo"),OemToAnsi("Ocorrˆncia") SIZE 150,50
	oQual:SetArray(aErros)
	oQual:bLine := { || {aErros[oQual:nAT][1],aErros[oQual:nAT][2],aErros[oQual:nAT][3],aErros[oQual:nAT][4]}}
	DEFINE SBUTTON FROM 10  ,166  TYPE 1 ACTION (oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 22.5,166  TYPE 2 DISABLE OF oDlg
	ACTIVATE MSDIALOG oDlg
Return NIL
