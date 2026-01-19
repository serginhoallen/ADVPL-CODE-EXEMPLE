#Include "Totvs.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENA040 ³ Autor ³  Denis Rodrigues     ³ Data ³ 30/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que envia o E-mail de Workflow na inclusao de       ³±±
±±³          ³ Pedido de Compra - Essa funcao e chamada pelo Ponto		 ³±±
±±³          ³ de Entrada MT120GRV                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_ZENA040( nOpcao,oProcess )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpcao = Opcao chamada pelo Retorno do Workflow            ³±±
±±³          ³ oProcess = Objeto utilizado pelas funcoes de Workflow      ³±±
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
User Function ZENA040( nOpcao,oProcess )

	Default nOpcao := 0
	
	ConOut("Opcao: " + cValToChar( nOpcao ) )
	
	Do Case
		Case nOpcao == 0
			A040Inicio( SC7->C7_NUM )
		Case nOpcao == 1
			A040Retorno( oProcess )
	   	Case nOpcao == 2
			A040TimeOut( oProcess )			
    	EndCase  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A040INICIO ³ Autor ³ Denis Rodrigues ³ Data ³   30/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao e responsavel por iniciar a criacao do         ³±±
±±³          ³ processo e por enviar a mensagem para o destinatario       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040INICIO( cNumPC )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumPC = Numero da Filial e Pedido posicionado no PE       ³±±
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
Static Function A040Inicio( cFilPC )

	Local nDias		:= 0
	Local nHoras		:= 0
	Local nMinutos	:= 10
	Local cCodProc 	:= "000002"
	Local cCodStatus 	:= ""
	Local cNumPC		:= cFilPC//SubStr( cFilPC, TamSX3("C7_FILIAL")[01]+1 )
	Local cAssunto 	:= AllTrim( GetMV("ZE_WFTITPC") ) + " " + cNumPC 
	Local cHtmlMod 	:= AllTrim( GetMV("ZE_WFHTMLC") )
	Local cUsuSiga	:= __CUSERID	 
	Local cTitulo		:= ""
	Local cMailID		:= ""
	Local cRet		:= ""   
	Local cTexto 		:= ""
	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()
	Local lIsAPW 		:= HttpIsAPW()
	Local nValTotal	:= 0
	Local aRet		:= {}
		
	If (lIsAPW)
		cRet := "Iniciado com StartWebEX ou StartWeb"
	Else
		cRet := "Chamado Via APL"
	EndIf
	
	ConOut(cRet)
	ConOut("A040Inicio - Processando Pedido " + cNumPC )

	aRet := A040WfMail( cNumPC )//Funcao para retornar o e-mail e o nivel do usuario aprovador

	If !aRet[1] == "OK"// Se nao tiver aprovadores nao gera o formulario
	
		oProcess := TWFProcess():New(cCodProc, cAssunto)	
		oProcess:NewTask(cTitulo, cHtmlMod)    
		oHtml	:= oProcess:oHtml                            
		
		cCodStatus := "002100"
		cTexto := "Iniciando o processamento da " + cAssunto + " do Codigo: " + cNumPC 		
		oProcess:Track(cCodStatus, cTexto, cUsuSiga)

		cTexto := "Gerando Pedido para envio..."
		cCodStatus := "002110"
		oProcess:Track(cCodStatus, cTexto, cUsuSiga)
			
		dbSelectArea("SC7")
		dbSetOrder(1)//C7_FILIAL+C7_NUM+C7_ITEM+C1_SEQUEN
		If dbSeek( xFilial("SC7") + cNumPC )
			
			oProcess:oHtml:ValByName( "C7_NUM"		, SC7->C7_NUM )
			oProcess:oHtml:ValByName( "C7_EMISSAO"	, SC7->C7_EMISSAO )
			oProcess:oHtml:ValByName( "C7_FORNECE"	, SC7->C7_FORNECE + " / " + SC7->C7_LOJA )
			
			dbSelectArea("SA2")
			dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
			If dbSeek( xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA )
				oProcess:oHtml:ValByName( "C7_NOME"	, SA2->A2_NOME )
			EndIf
			
			oProcess:oHtml:ValByName( "C7_MOEDA"		, GetMV("MV_MOEDA" + cValToChar( SC7->C7_MOEDA ) ) ) 
			oProcess:oHtml:ValByName( "C7_USER"		, Capital( UsrFullName( SC7->C7_USER ) ) )
			oProcess:oHtml:ValByName( "C7_NUMSC"		, SC7->C7_NUMSC )
			oProcess:oHtml:ValByName( "C7_FILENT"	, SC7->C7_FILENT )
			
			dbSelectArea("SM0")
			oProcess:oHtml:ValByName( "C7_FILIAL" 	, AllTrim( SM0->M0_CODFIL ) )
			
			cQuery := " SELECT C7_ITEM,"
			cQuery += "        C7_PRODUTO,"
			cQuery += "        C7_DESCRI,"
			cQuery += "        C7_QUANT,"
			cQuery += "        C7_UM,"
			cQuery += "        C7_PRECO,"
			cQuery += "        C7_TOTAL,"
			cQuery += "        C7_DATPRF,"
			cQuery += "        C7_CC"
			cQuery += " FROM " + RetSQLName("SC7")
			cQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "'"
			cQuery += "   AND C7_NUM = '" + cNumPC + "'"
			cQuery += "   AND D_E_L_E_T_<>'*'"
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery ),cAliasT,.F.,.T. )
			
			While ( cAliasT )->( !Eof() )
					
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_ITEM" ) ) 		, ( cAliasT )->C7_ITEM )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_PRODUTO" ) ) 	, ( cAliasT )->C7_PRODUTO )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_DESCRI" ) ) 	, AllTrim( ( cAliasT )->C7_DESCRI ) )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_UM" ) ) 		, ( cAliasT )->C7_UM )		
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_QUANT" ) ) 	, ( cAliasT )->C7_QUANT )			
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_PRECO" ) ) 	, Transform( ( cAliasT )->C7_PRECO , PesqPict("SC7","C7_PRECO") ) )		
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_TOTAL" ) ) 	, Transform( ( cAliasT )->C7_TOTAL , PesqPict("SC7","C7_TOTAL") ) )		
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_DATPRF" ) ) 	, DtoC( StoD( ( cAliasT )->C7_DATPRF ) ) )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_CC" ) ) 		, ( cAliasT )->C7_CC )
				
				dbSelectArea("CTT")
				dbSetOrder(1)//CTT_FILIAL+CTT_CUSTO
				If dbSeek( xFilial("CTT") + SC7->C7_CC )
					aAdd( ( oProcess:oHtml:ValByName( "A.C7_DESCCC" ) ) 	, AllTrim( CTT->CTT_DESC01 ) )
				Else
					aAdd( ( oProcess:oHtml:ValByName( "A.C7_DESCCC" ) ) 	, "" )
				EndIf
				
				nValTotal += ( cAliasT )->C7_TOTAL
				
				( cAliasT )->( dbSkip() )
			
			EndDo
			
			( cAliasT )->( dbCloseArea() )
			
			oProcess:oHtml:ValByName( "C7_PCTOTAL"	, Transform( nValTotal, PesqPict("SC7","C7_TOTAL") ) )
			oProcess:oHtml:ValByName( "C7_NIVEL"		, aRet[2] )		
			oProcess:oHtml:ValByName( "C7_CODUSR"	, cUsuSiga )
			oProcess:oHtml:ValByName( "C7_APROVADOR" , aRet[3] )
		
		EndIf    
			
		oProcess:cSubject := cAssunto 		 
		oProcess:cTo := "siga"		
		oProcess:UserSiga := WFCodUser("BI")
	
		oProcess:bReturn := "U_ZENA040(1)"
		oProcess:bTimeOut := {"U_ZEN040(2)", nDias, nHoras, nMinutos}		
		cTexto := "Enviando Pedido de Compra..."
		cCodStatus := "002120"
		oProcess:Track(cCodStatus, cTexto , cUsuSiga)                                     
		cMailID := oProcess:Start()
		
		// Envia o Numero do Processo para o formulario para ser solicitado no retorno
		oProcess:oHtml:ValByName( "C7_NUMPROC" , cMailID )
			
		oProcess :NewTask(cTitulo, AllTrim( GetMV("ZE_WFLHTML") ) )
		oProcess :ohtml:ValByName("titulo", "Pedido de Compras - Zenvia" )
		oProcess :ohtml:ValByName("paragrafo", "Pedido incluído pelo usuário" )
		oProcess :ohtml:ValByName("nome_usuario", Capital( UsrFullName( cUsuSiga ) ) )
		oProcess :ohtml:ValByName("frase_link", "Clique no número do Pedido de Compra para mais detalhes: " )
		oProcess :ohtml:ValByName("cod_sc", cNumPC )
		oProcess :ohtml:ValByName("proc_link", AllTrim( GetMV("ZE_WFLINK") ) + "messenger/emp" +cEmpAnt + "/siga/" + cMailID + ".htm" )
		
		oProcess :cTo := aRet[1] //Array com o e-mail do aprovador     
		oProcess :csubject := AllTrim( GetMV("ZE_WFTITPC") ) + " " + cNumPC
		oProcess :Start()
	
		cTexto := "Enviando o E-mail WF."
		cCodStatus := "002130"
		oProcess:Track(cCodStatus, cTexto , cUsuSiga)
		
		cTexto := "Aguarde retorno..."
		cCodStatus := "002140"
		oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	
	EndIf
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A040RETORNO ³ Autor ³ Denis Rodrigues ³ Data ³  30/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao e executada no retorno da mensagem enviada     ³±±
±±³          ³ pelo destinatario. O Workflow recria o processo em que     ³±±
±±³          ³ parou anteriormente na funcao A040Inicio e repassa a       ³±±
±±³          ³ variavel objeto oProcess por parametro.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  A040Retorno(oProcess)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oProcess = Objeto do Workflow                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String 		                                               ³±±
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
Static Function A040Retorno(oProcess)

	Local cNumPC		:= oProcess:oHtml:RetByName("C7_NUM")
	Local cObs		:= oProcess:oHtml:RetByName("C7_OBS")		   
	Local cOpcao		:= oProcess:oHtml:RetByName("opcao")
	Local cNivelUsr	:= oProcess:oHtml:RetByName("C7_NIVEL")
	Local cUsuSiga	:= oProcess:oHtml:RetByName("C7_CODUSR")
	Local cUsuAprov	:= oProcess:oHtml:RetByName("C7_APROVADOR")
	Local cCodStatus	:= ""
	Local cTexto		:= ""
	Local cSeek		:= ""
	Local cTitulo 	:= "Aprovacao do Pedido de Compra"
	Local cMailID		:= oProcess:oHtml:RetByName("C7_NUMPROC")
	Local aRet		:= {}
	
	ConOut("Executando o RETORNO")

	cTexto := "Executando funcao de retorno"
	cCodStatus := "002150"
	oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	
	//+-----------------------------------------------------+
	//| Verifica a alcada de Compras para reenviar o e-mail |
	//| de acordo com a selecao do usuario no retorno do    |
	//| formulario                                          |
	//+-----------------------------------------------------+
	If AllTrim( cOpcao ) == "1"//Se o usuario liberou o Pedido
	
		cSeek := xFilial("SCR")
		cSeek += PadR( "PC", TamSX3("CR_TIPO")[01] )
		cSeek += PadR( cNumPC, TamSX3("CR_NUM")[01] )
		cSeek += PadR( cNivelUsr, TamSX3("CR_NIVEL")[01] )

		dbSelectArea("SCR")
		dbSetOrder(1)//CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
		If dbSeek( cSeek )
	
			RecLock("SCR",.F.)
				SCR->CR_STATUS	:= "03"
				SCR->CR_DATALIB	:= Date()
				SCR->CR_USERLIB	:= cUsuAprov
				SCR->CR_LIBAPRO	:= cUsuAprov
			MsUnLock()
			
		EndIf
		
		//+----------------------------------+
		//| Altera o status do proximo nivel |
		//+----------------------------------+
		cNivelUsr := Soma1( cNivelUsr )
		cSeek := xFilial("SCR")
		cSeek += PadR( "PC", TamSX3("CR_TIPO")[01] )
		cSeek += PadR( cNumPC, TamSX3("CR_NUM")[01] )
		cSeek += PadR( cNivelUsr, TamSX3("CR_NIVEL")[01] )

		dbSelectArea("SCR")
		dbSetOrder(1)//CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
		If dbSeek( cSeek )
	
			RecLock("SCR",.F.)
				SCR->CR_STATUS	:= "01"
			MsUnLock()
			
		EndIf		


		//+---------------------------------------------------+
		//| Funcao para retornar o e-mail e o nivel do usuario|
		//| aprovador caso ainda existam niveis a aprovar     |
		//+---------------------------------------------------+
		aRet := A040WfMail( cNumPC )
		
	Else// Se nao liberou
	
		cSeek := xFilial("SCR")
		cSeek += PadR( "PC", TamSX3("CR_TIPO")[01] )
		cSeek += PadR( cNumPC, TamSX3("CR_NUM")[01] )
		cSeek += PadR( cNivelUsr, TamSX3("CR_NIVEL")[01] )

		dbSelectArea("SCR")
		dbSetOrder(1)//CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
		If dbSeek( cSeek )
		
			RecLock("SCR",.F.)
				SCR->CR_STATUS	:= "04"
				SCR->CR_DATALIB	:= Date()
				SCR->CR_OBS		:= cObs
			MsUnLock()
							
		EndIf
		
		aAdd( aRet, "OK")
		aAdd( aRet, "")
		aAdd( aRet, "")
	
	EndIf
	
	If AllTrim( aRet[1] ) == "OK"
	 
		dbSelectArea("SC7")
		dbSetOrder(1)// C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN
		If dbSeek( xFilial("SC7") + cNumPC )
		
			While SC7->( !Eof() ) .And. AllTrim( SC7->C7_NUM ) == AllTrim( cNumPC ) 
			
				If AllTrim( cOpcao ) == "1"
					
					RecLock( "SC7", .F. )
					    SC7->C7_CONAPRO := "L"
				     MsUnLock()

				Else
				
					RecLock( "SC7", .F. )
						SC7->C7_CONAPRO	:= "B"
						SC7->C7_OBS	:=  cObs
					MsUnLock()

				EndIf
			
				SC7->( dbSkip() )
			
			EndDo
			
			cTexto := "Atualizando Pedido de Compra: " + cNumPC
			cCodStatus := "002160"
			oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)
				
		Else
		
			cTexto := "Não foi possível encontrar o Pedido: " + cNumPC
			cCodStatus := "002170"
			oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)
			
		EndIf
	
	Else
	
		//+---------------------------------------+
		//| Executa novamente o envio do Workflow |
		//+---------------------------------------+
		ConOut("executando o envio para outro aprovador")
		A040Alcada( cNumPC,cUsuSiga )
		
	EndIf
		
	cTexto := "Processo Finalizado"
	cCodStatus := "002180"
	oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A040TIMEOUT ³ Autor ³ Denis Rodrigues ³ Data ³  30/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao sera executada a partir do Scheduler no tempo  ³±±
±±³          ³ estipulado pela propriedade :bTimeout da classe TWFProcess.³±±
±±³          ³ Caso o processo tenha sido respondido em tempo habil, essa ³±±
±±³          ³ execucao sera descartada automaticamente.                  ³±±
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
Static Function A040TimeOut(oProcess)

	Local nDias  		:= 0
	Local nHoras 		:= 0
	Local nMinutos	:= 10
	Local cCodStatus	:= ""
	Local cHtmlMod	:= ""
	Local cTexto		:= ""
	Local cTitulo		:= ""
	Local aRet		:= A040WfMail( cNumPC )
	
	cHtmlMod := AllTrim( GetMV("ZE_WFHTMLC") )
	cTitulo := "Aprovacao do Pedido de Compra"
		
	cTexto := "Executando Funcao de TIMEOUT..."
	cCodStatus := "002190"
	oProcess:Track(cCodStatus, cTexto)
			
	cNumPC := oProcess:oHtml:ValByName("C7_NUM")
	oProcess:Finish()
	
	dbSelectArea("SC7")
	dbSetOrder(1)// C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN
	If dbSeek( xFilial("SC7") + cNumPC )
	
		oProcess:NewTask(cTitulo, cHtmlMod, .T.)
		
		If (Left(oProcess:cSubject,9) != "(REENVIO)")
			oProcess:cSubject := "(REENVIO)" + oProcess:cSubject
		EndIf
		
		oProcess:cTo 		:= aRet[1]
		oProcess:UserSiga	:= WFCodUser("BI")
		oProcess:bReturn 	:= "U_ZENA040(1)"	
		oProcess:bTimeOut	:= {"U_ZENA040(2)", nDias, nHoras, nMinutos}// Redefina a funcao de timeout a ser executada.

		cTexto := "Reenviando o Pedido..."
		cCodStatus := "002200"
		oProcess:Track(cCodStatus, cTexto) 		
		oProcess:Start()		// Inicie o processo
		
	Else
	
		cTexto := "Não foi possível encontrar o Pedido: " + cNumPC
		cCodStatus := "002170" // Codigo do cadastro de status de processo
		oProcess:Track(cCodStatus, cTexto) 
		
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A040WfMail ³ Autor ³ Denis Rodrigues   ³ Data ³  08/04/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Envia o e-mail Workflow conforme alcada de aprovacao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040WfMail( ExpC01 )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Codigo do Pedido de Compra                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function  A040WfMail( cNumPC )
	
	Local aRet		:= {}
	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()	
	
	ConOut("Verificando as alcadas")
	
	cQuery := " SELECT CR_NUM,"
	cQuery += "        CR_USER,"
	cQuery += "        CR_APROV,"
	cQuery += "        CR_NIVEL,"
	cQuery += "        CR_STATUS"
	cQuery += " FROM " + RetSQLName("SCR")
	cQuery += " WHERE CR_FILIAL	  = '" + xFilial("SCR") + "'"
  	cQuery += "   AND CR_TIPO	  = 'PC'"
  	cQuery += "   AND CR_NUM     = '" + cNumPC + "'"
  	cQuery += "   AND CR_DATALIB = ''"
  	cQuery += "   AND CR_USERLIB = ''"
  	cQuery += "   AND D_E_L_E_T_ <>'*'"
	cQuery += " ORDER BY CR_NIVEL"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )

	If ( cAliasT )->( !Eof() )
		ConOut("Tem aprovadores")	
		aAdd( aRet, AllTrim( UsrRetMail( ( cAliasT )->CR_USER ) ) )
		aAdd( aRet, ( cAliasT )->CR_NIVEL )
		aAdd( aRet, ( cAliasT )->CR_USER )
		
	Else	
		ConOut("nao tem aprovadores")
		aAdd( aRet, "OK" )
		aAdd( aRet, "" )	
		aAdd( aRet, "" )
					
	EndIf
	( cAliasT )->( dbCloseArea() )
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A040Alcada ³ Autor ³ Denis Rodrigues   ³ Data ³  11/04/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de envio do Workflow com alcada                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040Alcada(ExpC01,ExpC02)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Numero do Pedido de Compra                        ³±±
±±³          ³ ExpC02 = Codigo do Usuario que inclui do Pedido            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function  A040Alcada( cNumPC,cUsuSiga )

	Local nDias		:= 0
	Local nHoras		:= 0
	Local nMinutos	:= 10
	Local cCodProc 	:= "000002"
	Local cCodStatus 	:= ""
	Local cAssunto 	:= AllTrim( GetMV("ZE_WFTITPC") ) + " " + cNumPC 
	Local cHtmlMod 	:= AllTrim( GetMV("ZE_WFHTMLC") ) 
	Local cTitulo		:= ""
	Local cMailID		:= ""
	Local cRet		:= ""   
	Local cTexto 		:= ""
	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()
	Local nValTotal	:= 0
	Local aRet 		:= {}
	Local lSetCentury	:= __SetCentury()

	If	!lSetCentury
		__SetCentury("ON")
	EndIf	
	
	ConOut("A040Alcada - Processando Pedido " + cNumPC )
	
	aRet := A040WfMail( cNumPC )//Funcao para retornar o e-mail e o nivel do usuario aprovador
	
	If !aRet[1] == "OK"// Se houver aprovadores envia o formulario
	
		oProcess := TWFProcess():New(cCodProc, cAssunto)	
		oProcess:NewTask(cTitulo, cHtmlMod)    
		oHtml	:= oProcess:oHtml                            
		
		cCodStatus := "002100"
		cTexto := "Iniciando o processamento da " + cAssunto + " do Código: " + cNumPC 		
		oProcess:Track(cCodStatus, cTexto, cUsuSiga)
			
		cTexto := "Gerando Pedido para envio..."
		cCodStatus := "002110"
		oProcess:Track(cCodStatus, cTexto, cUsuSiga)
			
		dbSelectArea("SC7")
		dbSetOrder(1)//C7_FILIAL+C7_NUM+C7_ITEM+C1_SEQUEN
		If dbSeek( xFilial("SC7") + cNumPC )
	
			oProcess:oHtml:ValByName( "C7_NUM"		, SC7->C7_NUM )
			oProcess:oHtml:ValByName( "C7_EMISSAO"	, SC7->C7_EMISSAO )
			oProcess:oHtml:ValByName( "C7_FORNECE"	, SC7->C7_FORNECE + " / " + SC7->C7_LOJA )
			
			dbSelectArea("SA2")
			dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
			If dbSeek( xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA )
				oProcess:oHtml:ValByName( "C7_NOME"	, SA2->A2_NOME )
			EndIf
			
			oProcess:oHtml:ValByName( "C7_MOEDA"		, GetMV("MV_MOEDA" + cValToChar( SC7->C7_MOEDA ) ) ) 
			oProcess:oHtml:ValByName( "C7_USER"		, Capital( UsrFullName( SC7->C7_USER ) ) )
			oProcess:oHtml:ValByName( "C7_NUMSC"		, SC7->C7_NUMSC )
			oProcess:oHtml:ValByName( "C7_FILENT"	, SC7->C7_FILENT )	
			
			dbSelectArea("SM0")																																																																																																																																																																																																																																																																																																																									
			oProcess:oHtml:ValByName( "C7_FILIAL" 	, AllTrim( SM0->M0_CODFIL ) )
			
			cQuery := " SELECT C7_ITEM,"
			cQuery += "        C7_PRODUTO,"
			cQuery += "        C7_DESCRI,"
			cQuery += "        C7_QUANT,"
			cQuery += "        C7_UM,"
			cQuery += "        C7_PRECO,"
			cQuery += "        C7_TOTAL,"
			cQuery += "        C7_DATPRF,"
			cQuery += "        C7_CC"
			cQuery += " FROM " + RetSQLName("SC7")
			cQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "'"
			cQuery += "   AND C7_NUM = '" + cNumPC + "'"
			cQuery += "   AND D_E_L_E_T_<>'*'"
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery ),cAliasT,.F.,.T. )
			
			While ( cAliasT )->( !Eof() )
					
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_ITEM" ) ) 		, ( cAliasT )->C7_ITEM )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_PRODUTO" ) ) 	, ( cAliasT )->C7_PRODUTO )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_DESCRI" ) ) 	, AllTrim( ( cAliasT )->C7_DESCRI ) )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_UM" ) ) 		, ( cAliasT )->C7_UM )		
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_QUANT" ) ) 	, ( cAliasT )->C7_QUANT )			
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_PRECO" ) ) 	, Transform( ( cAliasT )->C7_PRECO , PesqPict("SC7","C7_PRECO") ) )		
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_TOTAL" ) ) 	, Transform( ( cAliasT )->C7_TOTAL , PesqPict("SC7","C7_TOTAL") ) )		
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_DATPRF" ) ) 	, DtoC( StoD( ( cAliasT )->C7_DATPRF ) ) )
				aAdd( ( oProcess:oHtml:ValByName( "A.C7_CC" ) ) 		, ( cAliasT )->C7_CC )
				
				dbSelectArea("CTT")
				dbSetOrder(1)//CTT_FILIAL+CTT_CUSTO
				If dbSeek( xFilial("CTT") + SC7->C7_CC )
					aAdd( ( oProcess:oHtml:ValByName( "A.C7_DESCCC" ) ) 	, AllTrim( CTT->CTT_DESC01 ) )
				Else
					aAdd( ( oProcess:oHtml:ValByName( "A.C7_DESCCC" ) ) 	, "" ) 
				EndIf
				
				nValTotal += ( cAliasT )->C7_TOTAL
				
				( cAliasT )->( dbSkip() )
			
			EndDo
			
			( cAliasT )->( dbCloseArea() )
			
			oProcess:oHtml:ValByName( "C7_PCTOTAL"	, Transform( nValTotal, PesqPict("SC7","C7_TOTAL") ) )		
			oProcess:oHtml:ValByName( "C7_NIVEL"		, aRet[2] )		
			oProcess:oHtml:ValByName( "C7_CODUSR"	, cUsuSiga )
			oProcess:oHtml:ValByName( "C7_APROVADOR" , aRet[3] )
		
		EndIf    
			
		oProcess:cSubject := cAssunto 		 
		oProcess:cTo := "siga"		
		oProcess:UserSiga	:= WFCodUser("BI")
	
		oProcess:bReturn	:= "U_ZENA040(1)"
		oProcess:bTimeOut	:= {"U_ZEN040(2)", nDias, nHoras, nMinutos}		
		cTexto := "Enviando Pedido de Compra..."
		cCodStatus := "002120"
		oProcess:Track(cCodStatus, cTexto , cUsuSiga)                                     
		cMailID := oProcess:Start()
		
		// Envia o Numero do Processo para o formulario para ser solicitado no retorno
		oProcess:oHtml:ValByName( "C7_NUMPROC" , cMailID )
			
		oProcess :NewTask(cTitulo, AllTrim( GetMV("ZE_WFLHTML") ) )
		oProcess :ohtml:ValByName("titulo", "Pedido de Compras - Zenvia" )
		oProcess :ohtml:ValByName("paragrafo", "Pedido incluído pelo usuário" )
		oProcess :ohtml:ValByName("nome_usuario", Capital( UsrFullName( cUsuSiga ) ) )
		oProcess :ohtml:ValByName("frase_link", "Clique no número do Pedido de Compra para mais detalhes: " )
		oProcess :ohtml:ValByName("cod_sc", cNumPC )
		oProcess :ohtml:ValByName("proc_link", AllTrim( GetMV("ZE_WFLINK") ) + "messenger/emp" +cEmpAnt + "/siga/" + cMailID + ".htm" )
		
		oProcess :cTo := aRet[1] //Array com o e-mail do aprovador     
		oProcess :csubject := AllTrim( GetMV("ZE_WFTITPC") ) + " " + cNumPC
		oProcess :Start()
	
		cTexto := "Enviando o E-mail WF."
		cCodStatus := "002130"
		oProcess:Track(cCodStatus, cTexto , cUsuSiga)
		
		cTexto := "Aguarde retorno..."
		cCodStatus := "002140"
		oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	
	EndIf

Return