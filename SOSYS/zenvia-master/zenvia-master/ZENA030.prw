#Include "Totvs.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENA030 ³ Autor ³  Denis Rodrigues     ³ Data ³ 22/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que envia o E-mail de Workflow na inclusao da       ³±±
±±³          ³ Solicitacao de Compra - Essa funcao e chamada pelo Ponto   ³±±
±±³          ³ de Entrada M110STTS                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_ZENA030( nOpcao,oProcess )                               ³±±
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
User Function ZENA030( nOpcao,oProcess )

	Default nOpcao := 0
	
	ConOut("Opcao: " + cValToChar( nOpcao ) )	
	ConOut("Entrou no fonte ZENA030 - SC " + SC1->C1_NUM )
		
	Do Case
		Case nOpcao == 0
			A030Inicio( SC1->C1_NUM )
	   Case nOpcao == 1
			A030Retorno( oProcess )
	   Case nOpcao == 2
			A030TimeOut( oProcess )
    	EndCase  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A030INICIO ³ Autor ³ Denis Rodrigues ³ Data ³   22/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao e responsavel por iniciar a criacao do         ³±±
±±³          ³ processo e por enviar a mensagem para o destinatario       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A030INICIO( cNumSol )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumSol = Numero da Solicitacao posicionada no PE          ³±±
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
Static Function A030Inicio( cNumSol )

	Local nDias		:= 0
	Local nHoras		:= 0
	Local nMinutos	:= 10
	Local cCodProc 	:= "000001"// Codigo extraido do cadastro de processos.
	Local cCodStatus 	:= ""
	Local cAssunto 	:= AllTrim( GetMV("ZE_WFTITSC") ) + " " + cNumSol // Assunto da mensagem
	Local cHtmlMod 	:= AllTrim( GetMV("ZE_WFHTMLS") ) // Arquivo html template utilizado para montagem da aprovacao
	Local cUsuSiga	:= SubStr(cUsuario,7,15)// Registre o nome do usuario corrente que esta criando o processo	 
	Local cTitulo		:= ""
	Local cMailID		:= ""
	Local cRet		:= ""   
	Local cTexto 		:= ""  
	Local cQuery		:= ""
	Local cEmailCC	:= ""
	Local cAliasT		:= GetNextAlias()    
	Local lIsAPW 		:= HttpIsAPW()
	
	If (lIsAPW)
		cRet := "Iniciado com StartWebEX ou StartWeb"
	Else
		cRet := "Chamado Via APL"
	EndIf
	ConOut(cRet)
	ConOut("A030Inicio - Processando Solicitacao " + cNumSol )

	oProcess := TWFProcess():New(cCodProc, cAssunto)	
	oProcess:NewTask(cTitulo, cHtmlMod)// Crie uma tarefa.    
	oHtml	:= oProcess:oHtml                            
	
	cCodStatus := "001100" // Codigo do cadastro de status de processo.
	cTexto := "Iniciando a solicitação de " + cAssunto + " do Código: " + cNumSol // texto de identificacao das etapas do processo servira para futuras consultas na janela de rastreabilidade.		
	oProcess:Track(cCodStatus, cTexto, cUsuSiga) // Repasse as informacoes para o metodo responsavel pela rastreabilidade.
	
	cTexto := "Gerando solicitação para envio..."// Adicione informacoes a serem incluidas na rastreabilidade.
	cCodStatus := "001110"
	oProcess:Track(cCodStatus, cTexto, cUsuSiga)
		
	// Assinale novos valores as macros existentes no html:
	dbSelectArea("SC1")
	dbSetOrder(1)//C1_FILIAL+C1_NUM+C1_ITEM+C1_ITEMGRD
	If dbSeek( xFilial("SC1") + cNumSol )
		
		oProcess:oHtml:ValByName( "C1_CC", SC1->C1_CC )
		cEmailCC := UsrRetMail( SC1->C1_USERLIB )//E-mail do aprovador

		dbSelectArea("CTT")
		dbSetOrder(1)//CTT_FILIAL+CTT_CUSTO
		If dbSeek( xFilial("CTT") + SC1->C1_CC )
			oProcess:oHtml:ValByName( "C1_DESCCC" , AllTrim( CTT->CTT_DESC01 ) ) 
		EndIf
		
		oProcess:oHtml:ValByName( "C1_SOLICIT" 	, Capital( UsrFullName( __CUSERID ) ) )
		oProcess:oHtml:ValByName( "C1_NUM"		, SC1->C1_NUM )
		oProcess:oHtml:ValByName( "C1_EMISSAO"	, SC1->C1_EMISSAO )
		oProcess:oHtml:ValByName( "C1_FORNECE"	, SC1->C1_FORNECE + " / " + SC1->C1_LOJA )
		oProcess:oHtml:ValByName( "C1_FILENT" 	, SC1->C1_FILENT )
		dbSelectArea("SM0")
		oProcess:oHtml:ValByName( "C1_FILIAL" 	, AllTrim( SM0->M0_CODFIL ) )
			
		dbSelectArea("SA2")
		dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
		If dbSeek( xFilial("SA2") + SC1->C1_FORNECE + SC1->C1_LOJA )
			oProcess:oHtml:ValByName( "C1_NOME"	, SA2->A2_NOME )
		EndIf
		
		cQuery := " SELECT C1_ITEM,"
		cQuery += "        C1_NUM,"
		cQuery += "        C1_PRODUTO,"
		cQuery += "        C1_DESCRI,"
		cQuery += "        C1_QUANT,"
		cQuery += "        C1_UM,"
		cQuery += "        C1_OBS,"
		cQuery += "        C1_DATPRF"
		cQuery += " FROM " + RetSQLName("SC1")
		cQuery += " WHERE C1_FILIAL = '" + xFilial("SC1") + "'"
		cQuery += "   AND C1_NUM = '" + cNumSol + "'"
		cQuery += "   AND D_E_L_E_T_<>'*'"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery ),cAliasT,.F.,.T. )
		
		While ( cAliasT )->( !Eof() )
		
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_ITEM" ) ) 		, ( cAliasT )->C1_ITEM )
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_PRODUTO" ) ) 	, ( cAliasT )->C1_PRODUTO )
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_DESCRI" ) ) 	, ( cAliasT )->C1_DESCRI )		
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_QUANT" ) ) 	, ( cAliasT )->C1_QUANT )			
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_UM" ) ) 		, ( cAliasT )->C1_UM )		
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_OBS" ) ) 		, ( cAliasT )->C1_OBS )				
			aAdd( ( oProcess:oHtml:ValByName( "A.C1_DATPRF" ) ) 	, DtoC( StoD( ( cAliasT )->C1_DATPRF ) ) )
			
			( cAliasT )->( dbSkip() )
		
		EndDo
		
		( cAliasT )->( dbCloseArea() )		
					
	EndIf    
		
	oProcess:cSubject := cAssunto 		 
	oProcess:cTo := "siga"// Informe o endereco eletronico do destinatario.		
	oProcess:UserSiga := WFCodUser("BI")// Utilize a funcao WFCodUser para obter o código do usuário Protheus.
		
	// Antes de assinalar o ID do processo no campo, e verificado se realmente o campo existe na tabela SC1.
	If SC1->(FieldPos("C1_WFID")) > 0
		If RecLock("SC1",.f.)
			SC1->C1_WFID := oProcess:fProcessID
		   MsUnLock()
	  	EndIf
	EndIf
	    
	// Informe o nome da funcao de retorno a ser executada quando a mensagem de respostas retornar ao Workflow: 
	oProcess:bReturn := "U_ZENA030(1)"
		
	// Informe o nome da funcao do tipo timeout que sera executada se houver um timeout
	// ocorrido para esse processo. Neste exemplo, ela sera executada cinco minutos apos o envio
	// do e-mail para o destinatario. Caso queira-se aumentar ou diminuir o tempo, altere
	// os valores das variaveis: nDias, nHoras e nMinutos.
	oProcess:bTimeOut := {"U_ZEN030(2)", nDias, nHoras, nMinutos}
		
	// Adicione as informacoes a serem incluidas na rastreabilidade		
	cTexto := "Enviando solicitação..."
	cCodStatus := "001120"
	oProcess:Track(cCodStatus, cTexto , cUsuSiga)    
		
	// Apos ter repassado todas as informacoes necessarias para o Workflow,
	// execute o metodo Start() para gerar todo o processo e enviar a mensagem ao destinatario.                                 
	cMailID := oProcess:Start()
	
	oProcess :NewTask(cTitulo, AllTrim( GetMV("ZE_WFLHTML") ) )
	oProcess :ohtml:ValByName("titulo", "Solicitação de Compras - Zenvia" )
	oProcess :ohtml:ValByName("paragrafo", "Solicitação incluída pelo usuário" )
	oProcess :ohtml:ValByName("nome_usuario", Capital( UsrFullName( __CUSERID ) ) )
	oProcess :ohtml:ValByName("frase_link", "Clique no número da Solicitação de Compras para mais detalhes: " )
	oProcess :ohtml:ValByName("cod_sc", cNumSol ) 
	oProcess :ohtml:ValByName("proc_link", AllTrim( GetMV("ZE_WFLINK") ) + "messenger/emp" +cEmpAnt + "/siga/"+cMailID+".htm" ) 	      
	oProcess :cTo := cEmailCC
	oProcess :csubject := AllTrim( GetMV("ZE_WFTITSC") ) + " " + cNumSol
	oProcess :Start()

	// Adicione as informacoes a serem incluidas na rastreabilidade
	cTexto := "E-mail enviado."
	cCodStatus := "001130"
	oProcess:Track(cCodStatus, cTexto , cUsuSiga)

	// Adicione as informacoes a serem incluidas na rastreabilidade
	cTexto := "Aguarde retorno..."
	cCodStatus := "001140"
	oProcess:Track(cCodStatus, cTexto , cUsuSiga)
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A030RETORNO ³ Autor ³ Denis Rodrigues ³ Data ³  22/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao e executada no retorno da mensagem enviada     ³±±
±±³          ³ pelo destinatario. O Workflow recria o processo em que     ³±±
±±³          ³ parou anteriormente na funcao APVInicio e repassa a        ³±±
±±³          ³ variavel objeto oProcess por parametro.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A030Retorno(oExp)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oProcess = Objeto da classe TWFProcess                     ³±±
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
Static Function A030Retorno(oProcess)

	Local cNumSol		:= oProcess:oHtml:RetByName("C1_NUM")
	Local cObs		:= oProcess:oHtml:RetByName("C1_OBSERVACAO")		   
	Local cOpcao		:= oProcess:oHtml:RetByName("opcao")
	Local cUsuSiga	:= oProcess:oHtml:RetByName("C1_CODSOL")
	Local cCodStatus	:= ""
	Local cTexto		:= ""
	
	ConOut("Executando o RETORNO")
	
	// Adicione as informacoes a serem incluidas na rastreabilidade
	cTexto := "Executando funcao de retorno"
	cCodStatus := "001150"
	oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	
	// Localizar a solicitacao de compra
	dbSelectArea("SC1")
	dbSetOrder(1)// C1_FILIAL+C1_NUM+C1_ITEM+C1_ITEMGRD
	If dbSeek( xFilial("SC1") + cNumSol )
	
		While SC1->( !Eof() ) .And. AllTrim( SC1->C1_NUM ) == AllTrim( cNumSol ) 
		
			Do Case
				Case AllTrim( cOpcao ) == "1"
				
					RecLock( "SC1", .F. )
					    SC1->C1_APROV := "L"
				     MsUnLock()
				   
				Case AllTrim( cOpcao ) == "2"
				
					RecLock( "SC1", .F. )
						SC1->C1_APROV	:= "R"
						SC1->C1_OBS	:= AllTrim( cObs )
				     MsUnLock()				    				
			EndCase
					
			SC1->( dbSkip() )
		
		EndDo
		
		// Adicione as informacoes a serem incluidas na rastreabilidade.
		cTexto := "Atualizando Solicitacao de Compra: " + cNumSol
		cCodStatus := "001160"
		oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)
		
		//A030Notifica( oProcess,cOpcao,cNumSol,cUsuSiga )
			
	Else
	
		// Adicione as informacoes a serem incluidas na rastreabilidade.
		cTexto := "Não foi possível encontrar a solicitacao: " + cNumSol
		cCodStatus := "001170"
		oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)
		
	EndIf
		
	// Adicione as informacoes a serem incluidas na rastreabilidade.
	cTexto := "Processo Finalizado"
	cCodStatus := "001180" // Codigo do cadastro de status de processo
	oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom) // Rastreabilidade
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A030TIMEOUT ³ Autor ³ Denis Rodrigues ³ Data ³  22/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esta funcao sera executada a partir do Scheduler no tempo  ³±±
±±³          ³ estipulado pela propriedade :bTimeout da classe TWFProcess.³±±
±±³          ³ Caso o processo tenha sido respondido em tempo habil, essa ³±±
±±³          ³ execucao sera descartada automaticamente.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A030TimeOut(oExp,cExp)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oProcess = Objeto da classe TWFProcess                     ³±±
±±³          ³ cNumSol = Numero da Solicitacao de Compra                  ³±±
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
Static Function A030TimeOut(oProcess,cNumSol)

	Local nDias  		:= 0
	Local nHoras 		:= 0
	Local nMinutos	:= 10
	Local cCodStatus	:= ""
	Local cHtmlMod	:= ""
	Local cTexto		:= ""
	Local cTitulo		:= ""
	Local cEmailCC	:= ""
	
	cHtmlMod := AllTrim( GetMV("ZE_WFHTMLS") )
	cTitulo := "Solicitação de Compras - Zenvia"
		
	// Adicione as informacoes a serem incluidas na rastreabilidade.
	cTexto := "Executando Funcao de TIMEOUT..."
	cCodStatus := "001190"
		
	// A funcao APTimeOut e executada, automaticamente, pelo sistema.
	// Devido nao haver usuario associado a execucao, sera omitido o parametro
	// correspondente.
	oProcess:Track(cCodStatus, cTexto)
		
	// Na execucao da funcao de timeout, nao se caracteriza retorno de mensagem.
	// Neste caso, deve usar o metodo :ValByName() no lugar do metodo :RetByName()
	// para obter os valores contidos no html.
	cNumSol := oProcess:oHtml:ValByName("C1_NUM")
		
	// Finalize a tarefa anterior para nao ficar pendente.
	oProcess:Finish()
	
	dbSelectArea("SC1")
	dbSetOrder(1)// C1_FILIAL+C1_NUM+C1_ITEM+C1_ITEMGRD
	If dbSeek( xFilial("SC1") + cNumSol )
	
		dbSelectArea("CTT")
		dbSetOrder(1)//CTT_FILIAL+CTT_CUSTO
		If dbSeek( xFilial("CTT") + SC1->C1_CC )
			cEmailCC := AllTrim( CTT->CTT_MAILAP )//E-mail do aprovador			 
		EndIf
	
		// Crie uma nova tarefa, aproveitando o conteudo do html preenchido anteriormente
		// com o uso do terceiro parametro com o valor logico igual a .T. (verdadeiro)
		oProcess:NewTask(cTitulo, cHtmlMod, .T.)
		
		// Antes de assinalar o ID do processo no campo, verifique se realmente o campo existe na tabela:
		If SC1->(FieldPos("C1_WFID")) > 0
			If RecLock("SC1",.f.)
   				SC1->C1_WFID := oProcess:fProcessID
	   		   MsUnLock()
	  		EndIf
		EndIf
			
		// Acrescente a palavra "(REENVIO)" no inicio do assunto da mensagem para reportar que houve um timeout executado.
		If (Left(oProcess:cSubject,9) != "(REENVIO)")
			oProcess:cSubject := "(REENVIO)" + oProcess:cSubject
		EndIf
		
		//oProcess:cTo 		:= "denis.rodrigues@totvs.com.br;luciano.souza@zenvia.com"
		oProcess:cTo 		:= AllTrim( cEmailCC )
		oProcess:UserSiga	:= WFCodUser("BI")// Utilize a funcao WFCodUser para obter o codigo do usuario Protheus.
		oProcess:bReturn 	:= "U_ZENA030(1)"// Redefina a funcao de retorno a ser executada.	
		oProcess:bTimeOut	:= {"U_ZENA030(2)", nDias, nHoras, nMinutos}// Redefina a funcao de timeout a ser executada.

		cTexto := "Reenviando a solicitação..."// Adicione as informcoes a serem incluidas na rastreabilidade
		cCodStatus := "001200"
		oProcess:Track(cCodStatus, cTexto) 		
		oProcess:Start()		// Inicie o processo
		
	Else
	
		// Adicione as informacoes a serem incluidas na rastreabilidade.
		cTexto := "Não foi possível encontrar a solicitacao: " + cNumSol
		cCodStatus := "001170" // Codigo do cadastro de status de processo
		oProcess:Track(cCodStatus, cTexto) 
		
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A030Notifica ³ Autor ³ Denis Rodrigues ³ Data ³  06/04/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Notifica o usuario sobre o status da Solicitacao           ³±±
±±³          ³ de Compras apos a aprovacao/rejeicao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A030Notifica( ExpC01, ExpC02 )                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Opcao que retornou do Workflow                    ³±±
±±³          ³ ExpC02 = Numero da Solicitacao de Compras                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*Static Function  A030Notifica( oProcess,cOpcao,cNumSol,cUsuSiga )

	Local cHtmlMod 	:= AllTrim( GetMV("ZE_WFLHTML") )
	Local cTitulo 	:= "Retorno do Status da SC - Zenvia"
	Local cEmailSC	:= UsrRetMail(cUsuSiga)
	Local cStatusSC	:= ""
	
	Do Case
		Case cOpcao == "1"
			cStatusSC := "LIBERADA"
		
		Case cOpcao == "2"
			 cStatusSC := "BLOQUEADA"
		
		Case cOpcao == "3"
			cStatusSC := "REJEITADA"
	EndCase
	
	ConOut("ENVIANDO O E-MAIL PARA O USUARIO " + cUsuSiga )
	
	oProcess :ohtml:ValByName("titulo", "Status da Aprovação da Solicitação " + cNumSol )
	oProcess :ohtml:ValByName("paragrafo", "A solicitação foi ")
	oProcess :ohtml:ValByName("nome_usuario", cStatusSC )
	oProcess :ohtml:ValByName("frase_link", "." )
	oProcess :ohtml:ValByName("cod_sc", "." ) 
	
	oProcess:Finish()	
	oProcess:NewTask(cTitulo, cHtmlMod, .T.)
	oProcess:cTo := AllTrim( cEmailSC )		
	oProcess:Start()		// Inicie o processo
		
Return*/