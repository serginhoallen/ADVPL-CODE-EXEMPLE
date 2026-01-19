#Include "Totvs.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GREEN020 ³ Autor ³  Denis Rodrigues     ³ Data ³ 30/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que envia o E-mail de Workflow na inclusao de       ³±±
±±³          ³ Pedido de Compra - Essa funcao e chamada pelo Ponto		 ³±±
±±³          ³ de Entrada MT120GRV                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_GREEN020( nOpcao,oProcess )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpcao = Opcao chamada pelo Retorno do Workflow            ³±±
±±³          ³ oProcess = Objeto utilizado pelas funcoes de Workflow      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente GREENCARD                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Função baseada na função ZENA040 (Zenvia) - Laise Oliviera - 11/04/24 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User function Teste_WF()

	Local cNumPC := '000303'

	RpcSetEnv('01','0101')

	dbSelectArea("SC7")
	dbSetOrder(1)//C7_FILIAL+C7_NUM+C7_ITEM+C1_SEQUEN
	If dbSeek( xFilial("SC7") + cNumPC )
		U_GREEN020(1)
	endif 

Return 

User Function GREEN020( nOpcao,oProcess )

	Default nOpcao := 0
	
	ConOut("Opcao: " + cValToChar( nOpcao ) )

	Do Case
		Case nOpcao == 0 .OR. nOpcao == 99  
			A040Inicio( SC7->C7_NUM, nOpcao)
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
±±³ Uso      ³ Especifico Cliente                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A040Inicio( cFilPC, nOpcao )

	Local nDias			:= 0
	Local nHoras		:= 0
	Local nMinutos		:= 10
	Local cCodProc 		:= "000002"
	Local cCodStatus 	:= ""
	Local cNumPC		:= cFilPC//SubStr( cFilPC, TamSX3("C7_FILIAL")[01]+1 )
	Local cAssunto 		:= AllTrim( GetMV("GR_WFTITPC") ) + " " + cNumPC 
	Local cHtmlMod 		:= AllTrim( GetMV("GR_WFHTMLC") )
	Local cUsuSiga		:= __CUSERID	 
	Local cTitulo		:= ""	
	Local cMailID		:= ""
	Local cRet			:= ""   
	Local cTexto 		:= ""
	Local cQuery		:= ""
	Local cAliasT		:= ''
	Local lIsAPW 		:= HttpIsAPW()
	Local nValTotal		:= 0
	Local nX     		:= 0
	Local aRet			:= {}
	Private nNivel		:= 1
	Private aEmail		:= {}
	Private aNivel		:= {}
	Private aUser 		:= {}
	
		
	If (lIsAPW)
		cRet := "Iniciado com StartWebEX ou StartWeb"
	Else
		cRet := "Chamado Via APL"
	EndIf
	
	ConOut(cRet)
	ConOut("A040Inicio - Processando Pedido " + cNumPC )

	aRet := A040WfMail(cNumPC, 'INICIO')//Funcao para retornar o e-mail e o nivel do usuario aprovador

	//LiberadorNoPCAtu( cNumPC ) // Atualiza o liberador no PC
    For nX := 1 to Len(aRet)
		cAliasT		:= GetNextAlias()
	    If !aRet[nX][1] == "OK"// Se nao tiver aprovadores nao gera o formulario
	    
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
	    		oProcess:oHtml:ValByName( "C7_NIVEL"		, aRet[nX][2] )		
	    		oProcess:oHtml:ValByName( "C7_CODUSR"	, cUsuSiga )
	    		oProcess:oHtml:ValByName( "C7_APROVADOR" , aRet[nX][3] )
	    	
	    	EndIf    
    
	    	// Busca cotações ligadas a esse pedido
	    	IIF( Select('T_SC8')  !=0, T_SC8->(DbCLoseArea()  ), ) 
	    	cQuery := "SELECT C8_NUM, C8_ITEM, C8_PRODUTO, C8_QUANT, C8_PRECO, C8_COND, C8_TOTAL, C8_FORNOME " 
	    	cQuery += "FROM " + RetSqlName("SC8") + " WITH (NOLOCK) WHERE D_E_L_E_T_ = '' AND "
        	cQuery += "C8_FILIAL = " + xFilial('SC8') + " AND C8_NUMPED = '" + cNumPC + "'" 
        	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SC8", .F., .T. )
        	ConOut(cQuery)
        
        	While T_SC8->(!eof())
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_NUM"    )) , T_SC8->C8_NUM)
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_ITEM"   )) , T_SC8->C8_ITEM)
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_PRODUTO")) , T_SC8->C8_PRODUTO)
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_QUANT"  )) , T_SC8->C8_QUANT)
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_PRECO"  )) , Transform(T_SC8->C8_PRECO, PesqPict("SC8","C8_PRECO")))
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_TOTAL"  )) , Transform(T_SC8->C8_TOTAL, PesqPict("SC8","C8_TOTAL")))
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_COND"   )) , T_SC8->C8_COND)
	    		aAdd( ( oProcess:oHtml:ValByName( "B.C8_FORNOME")) , T_SC8->C8_FORNOME)
	    		T_SC8->(DbSkip())
	    	EndDo
    
	    	oProcess:cSubject := cAssunto 		 
	    	oProcess:cTo := "siga"		
	    	oProcess:UserSiga := WFCodUser("BI")
	    
	    	oProcess:bReturn := "U_GREEN020(1)"
	    	oProcess:bTimeOut := {"U_GREEN020(2)", nDias, nHoras, nMinutos}		
	    	cTexto := "Enviando Pedido de Compra..."
	    	cCodStatus := "002120"
	    	oProcess:Track(cCodStatus, cTexto , cUsuSiga)                                     
	    	cMailID := oProcess:Start()
	    	
	    	// Envia o Numero do Processo para o formulario para ser solicitado no retorno
	    	oProcess:oHtml:ValByName( "C7_NUMPROC" , cMailID )
	    		
	    	oProcess :NewTask(cTitulo, AllTrim( GetMV("GR_WFLHTML") ) )
	    	oProcess :ohtml:ValByName("titulo", "Pedido de Compras - GreenCard" )
	    	oProcess :ohtml:ValByName("paragrafo", "Pedido incluído pelo usuário" )
	    	oProcess :ohtml:ValByName("nome_usuario", Capital( UsrFullName( cUsuSiga ) ) )
	    	oProcess :ohtml:ValByName("frase_link", "Clique no link do Pedido de Compra para mais detalhes: " )
	    	oProcess :ohtml:ValByName("proc_link", AllTrim( GetMV("GR_WFLINK ") ) + "messenger/emp" +cEmpAnt + "/siga/" + cMailID + ".htm" )
	    	oProcess :ohtml:ValByName("cod_sc", cNumPC )
	    	
	    	//oProcess :cTo := 'guilherme.barrios@sosys.com.br'// aRet[1] //Array com o e-mail do aprovador      
	    	oProcess :cTo := aRet[nX][1] //Array com o e-mail do aprovador     
	    	oProcess :csubject := AllTrim( GetMV("GR_WFTITPC") ) + " " + cNumPC
	    	oProcess :Start()
	    
	    	cTexto := "Enviando o E-mail WF."
	    	cCodStatus := "002130"
	    	oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	    	
	    	cTexto := "Aguarde retorno..."
	    	cCodStatus := "002140"
	    	oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	    
	    EndIf
	Next
	StartJob( "WFLauncher", GetEnvServer(), .F., { "WFSndMsgAll", { cEmpAnt, cFilAnt } } )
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
//User Function A040Retorno(oProcess)
Static Function A040Retorno(oProcess)

	Local cNumPC	:= oProcess:oHtml:RetByName("C7_NUM")        
	Local cObs		:= oProcess:oHtml:RetByName("C7_OBS")	     
	Local cOpcao	:= AllTrim(oProcess:oHtml:RetByName("opcao"))
	Local cNivelUsr	:= oProcess:oHtml:RetByName("C7_NIVEL")      
	Local cUsuSiga	:= oProcess:oHtml:RetByName("C7_CODUSR")     
	Local cUsuAprov	:= oProcess:oHtml:RetByName("C7_APROVADOR")  
	Local cAliasNew	:= GetNextAlias()
	Local lTudoOk   := .T.
	Local lCancela  := .F.
	Local cCodStatus:= ""
	Local cTPLib    := ""
	Local cTexto	:= ""
	Local cSeek		:= ""
	Local cQuery	:= ""
	Local cCRGrupo  := ""
	Local nRecSCR   := 0

	ConOut("Executando o RETORNO")	
	
	cTexto := "Executando funcao de retorno"
	cCodStatus := "002150"
	oProcess:Track(cCodStatus, cTexto , cUsuSiga)
	
	cSeek := xFilial("SCR")
	cSeek += PadR( "IP", TamSX3("CR_TIPO")[01] )
	cSeek += PadR( cNumPC, TamSX3("CR_NUM")[01] )

	dbSelectArea("SCR")
	dbSetOrder(1)// CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
	If dbSeek( cSeek )
		cTexto := "Atualizando Pedido de Compra: " + cNumPC
		cCodStatus := "002160"
		oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)
		
		nRecSCR := SCR->(Recno())
		//+-----------------------------------------------------+
		//| Verifica a alcada de Compras para reenviar o e-mail |
		//| de acordo com a selecao do usuario no retorno do    |
		//| formulario                                          |
		//+-----------------------------------------------------+
		If cOpcao == "1" // Se o usuario liberou o Pedido
			// Começo liberando todos os registros desse aprovador
			While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
				if cUsuAprov == SCR->CR_USER .AND. Empty(CR_USERLIB)
					cTPLib += Posicione("SAL", 4, xFilial("SAL") + SCR->CR_GRUPO + cUsuAprov, "AL_TPLIBER") // AL_FILIAL + AL_COD + AL_APROV
					cCRGrupo += AllTrim(SCR->CR_GRUPO) + '/'
					cNivelUsr += SCR->CR_NIVEL

					RecLock("SCR",.F.)
					    SCR->CR_STATUS	:= "03" /*Liberado*/
					    SCR->CR_DATALIB	:= Date()
					    SCR->CR_USERLIB	:= cUsuAprov
					    SCR->CR_LIBAPRO	:= cUsuAprov
					MsUnLock()
				endif 
				SCR->(DbSkip())
			enddo 
			// Atualizo todos os outros registros necessários
			// Se o usuário for tipo de liberação Documento (P) deve liberar todo o documento
			if 'P' $ cTPLib
				SCR->(DbGoTo(nRecSCR)) // Volto ao primeiro registro do pedido
				While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
					if cUsuAprov <> SCR->CR_USER .AND. Empty(CR_USERLIB)
						RecLock("SCR",.F.)
				            SCR->CR_STATUS	:= "05" /*Liberado outro aprovador*/
				            SCR->CR_DATALIB	:= Date()
				            SCR->CR_USERLIB	:= cUsuAprov
				            SCR->CR_LIBAPRO	:= cUsuAprov
				        MsUnLock()
					endif 
					SCR->(DbSkip())
				enddo
			// Se o usuário for nível (N) deve aprovar todo o nível do seu grupo e de outros níveis e grupos que esteja incluído
			elseif 'N' $ cTPLib .AND. !('P' $ cTPLib)
				SCR->(DbGoTo(nRecSCR)) // Volto ao primeiro registro do pedido
				While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
					if cUsuAprov <> SCR->CR_USER .AND. SCR->CR_NIVEL $ cNivelUsr .AND. SCR->CR_GRUPO $ cCRGrupo .AND. Empty(CR_USERLIB)
						RecLock("SCR",.F.)
				            SCR->CR_STATUS	:= "05" /*Liberado outro aprovador*/
				            SCR->CR_DATALIB	:= Date()
				            SCR->CR_USERLIB	:= cUsuAprov
				            SCR->CR_LIBAPRO	:= cUsuAprov
				        MsUnLock()
					endif 
					SCR->(DbSkip())
				enddo
			endif 
			
			// Começo a alterar os registros pendentes restantes 
			cQuery := "SELECT CR_GRUPO, CR_NIVEL, CR.R_E_C_N_O_ as RECNO "
			cQuery += "FROM " + RetSQLName("SCR") + " CR "
			cQuery += "where D_E_L_E_T_ = '' "
			cQuery += "AND CR_USERLIB = '' "
			cQuery += "AND CR_NUM = '" + cNumPC + "' "
			cQuery += "Order by CR_GRUPO, CR_NIVEL"
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.F.,.T. ) 
			
			if (cAliasNew)->( !Eof() )
				cCRGrupo := AllTrim((cAliasNew)->CR_GRUPO)
				cNivelUsr := AllTrim((cAliasNew)->CR_NIVEL)
			endif 

			While (cAliasNew)->( !Eof() )
				if cCRGrupo == AllTrim((cAliasNew)->CR_GRUPO)
					if cNivelUsr == AllTrim((cAliasNew)->CR_NIVEL)
						SCR->(DbGoTo((cAliasNew)->RECNO))
						RecLock("SCR",.F.)
				    	    SCR->CR_STATUS	:= "02" /*Pendente*/
				    	MsUnLock()
					else 
						SCR->(DbGoTo((cAliasNew)->RECNO))
						RecLock("SCR",.F.)
				    	    SCR->CR_STATUS	:= "01" /*Aguardando nivel anterior*/
				    	MsUnLock()
					endif 
				else 
					cCRGrupo := AllTrim((cAliasNew)->CR_GRUPO)
					cNivelUsr := AllTrim((cAliasNew)->CR_NIVEL)

					if cNivelUsr == AllTrim((cAliasNew)->CR_NIVEL)
						SCR->(DbGoTo((cAliasNew)->RECNO))
						RecLock("SCR",.F.)
				    	    SCR->CR_STATUS	:= "02" /*Pendente*/
				    	MsUnLock()
					else 
						SCR->(DbGoTo((cAliasNew)->RECNO))
						RecLock("SCR",.F.)
				    	    SCR->CR_STATUS	:= "01" /*Aguardando nivel anterior*/
				    	MsUnLock()
					endif 
				endif 
				(cAliasNew)->(DbSkip())
			enddo
		Else 
			While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
				if Empty(SCR->CR_USERLIB) // Valida se o pedido está pendente de aprovação
					lCancela := .T.
				endif 
				SCR->(DbSkip())
			endDo 

			if lCancela // Se nao liberou. Rejeitar todos os registros	
				SCR->(DbGoTo(nRecSCR)) // Volto ao primeiro registro do pedido
				While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
					if cUsuAprov == SCR->CR_USER 
						RecLock("SCR",.F.)
							SCR->CR_STATUS	:= "06" /*06=Rejeitado*/
							SCR->CR_DATALIB	:= Date()
							SCR->CR_USERLIB	:= cUsuAprov
							SCR->CR_LIBAPRO	:= cUsuAprov
						MsUnLock()
					elseif cUsuAprov <> SCR->CR_USER 
						RecLock("SCR",.F.)
							SCR->CR_STATUS	:= "07" /*07=Rej/Bloq outro aprov*/
							SCR->CR_DATALIB	:= Date()
							SCR->CR_USERLIB	:= cUsuAprov
							SCR->CR_LIBAPRO	:= cUsuAprov
						MsUnLock()
					endif 
					SCR->(DbSkip())
				endDo 
			endif 
		EndIf

		dbSelectArea("SCR")
		dbSetOrder(1)//CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
		If dbSeek( cSeek )
			While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
				if SCR->CR_STATUS <> '03' .AND. SCR->CR_STATUS <> '05' // 03 - Liberado e 05 - Liberado por outro aprovador
					lTudoOk := .F.
				endif 
				SCR->(DbSkip())
			EndDo 
		Endif 
		
		if cOpcao <> '1' // Rejeição
			dbSelectArea("SC7")
			dbSetOrder(1)// C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN
			If dbSeek( xFilial("SC7") + cNumPC )
				While SC7->( !Eof() ) .And. AllTrim( SC7->C7_NUM ) == AllTrim( cNumPC ) .AND. AllTrim(SC7->C7_CONAPRO) <> 'L'
					RecLock( "SC7", .F. )
						SC7->C7_CONAPRO	:= "R"
						SC7->C7_OBS	:=  cObs
					MsUnLock()
					SC7->(DbSkip())
				EndDo 
			endif 
		else // Aprovação
			if lTudoOk // Se todos os registros estão aprovados
				dbSelectArea("SC7")
				dbSetOrder(1)// C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN
				If dbSeek( xFilial("SC7") + cNumPC )
					While SC7->( !Eof() ) .And. AllTrim( SC7->C7_NUM ) == AllTrim( cNumPC ) 
						RecLock( "SC7", .F. )
							SC7->C7_CONAPRO	:= "L"
						MsUnLock()
						SC7->(DbSkip())
					EndDo 
				endif 
			endif 
		endif 
	Else
		cTexto := "Não foi possível encontrar o Pedido: " + cNumPC
		cCodStatus := "002170"
		oProcess:Track(cCodStatus, cTexto, oProcess:cRetFrom)		
	EndIf

	ConOut("Verificando novos aprovadores")
	A040Alcada( cNumPC,cUsuSiga )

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
Static Function A040TimeOut(oProcess)

	Local nDias  		:= 0
	Local nHoras 		:= 0
	Local nMinutos	:= 10
	Local cCodStatus	:= ""
	Local cHtmlMod	:= ""
	Local cTexto		:= ""
	Local cTitulo		:= ""
	Local aRet		:= A040WfMail(cNumPC, 'TIMEOUT')
	
	cHtmlMod := AllTrim( GetMV("GR_WFHTMLC") )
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
		oProcess:bReturn 	:= "U_GREEN020(1)"	
		oProcess:bTimeOut	:= {"U_GREEN020(2)", nDias, nHoras, nMinutos}// Redefina a funcao de timeout a ser executada.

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
±±³ Uso      ³ Especifico Cliente GreenCard                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function  A040WfMail(cNumPC, cTipo)
	
	Local aRet := {}
	Local cQuery := ""
	Local cAliasT := GetNextAlias()	
	Local cNivel := ''
	Local cEnvio := ''

	Default cTipo := ''
	ConOut("Verificando as alcadas")

	// Se for reenvio por alteração de valor o pedido deve recomeçar
	if cTipo == 'INICIO'
		dbSelectArea("SCR")
		dbSetOrder(1)// CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
		If dbSeek( xFilial("SCR") + PadR( "IP", TamSX3("CR_TIPO")[01]) + PadR(cNumPC, TamSX3("CR_NUM")[01]) )
			While SCR->( !Eof() ) .AND. cNumPC == AllTrim(SCR->CR_NUM)
				RecLock("SCR",.F.)
				    SCR->CR_WF	:= "" 
				MsUnLock()
				SCR->(DbSkip())
			enddo 
		endif 
	endif 
	
	cQuery := "SELECT CR_NUM, CR_USER, CR_APROV, CR_NIVEL, CR_STATUS, CR_WF, CR.R_E_C_N_O_ as CR_RECNO, "
	cQuery += "AL_TPLIBER "
	cQuery += "FROM " + RetSQLName("SCR") + " CR WITH (NOLOCK) "
	cQuery += "INNER JOIN " + RetSQLName("SAL")+ " AL WITH (NOLOCK) "
	cQuery += "ON CR_GRUPO = AL_COD AND  CR_USER = AL_USER "
	cQuery += "WHERE CR_FILIAL = '" + xFilial("SCR") + "' "
  	cQuery += "AND CR.CR_TIPO = 'IP' "
  	cQuery += "AND CR.CR_NUM = '" + cNumPC + "' "
  	cQuery += "AND CR.CR_DATALIB = '' "
  	cQuery += "AND CR.CR_USERLIB = '' "
	
	if cTipo == 'INICIO'
		cQuery += "AND CR.CR_WF = '' "
	endif 

  	cQuery += "AND CR.D_E_L_E_T_ = '' "
	cQuery += "AND AL.D_E_L_E_T_ = '' "
	cQuery += "ORDER BY CR_NIVEL"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	While (cAliasT)->(!EoF())
		cNivel := (cAliasT)->CR_NIVEL // Pego o primeiro nível pendente
		if (cAliasT)->CR_NIVEL == cNivel
			if (cAliasT)->CR_STATUS == '02' .AND. !((cAliasT )->CR_USER $ cEnvio) // 01=Aguardando nivel anterior;02=Pendente;03=Liberado;04=Bloqueado;05=Liberado outro aprov.;06=Rejeitado;07=Rej/Bloq outro aprov.
				cEnvio += (cAliasT )->CR_USER + '/'
				ConOut("Aprovador " + AllTrim(UsrRetMail((cAliasT)->CR_USER)))
				aAdd(aRet, {AllTrim(UsrRetMail((cAliasT)->CR_USER)),;
				            (cAliasT)->CR_NIVEL,;
						 	(cAliasT )->CR_USER})
				
				// Salvo a informação que o e-mail já foi enviado
				dbSelectArea('SCR')
				DbGoTo((cAliasT)->CR_RECNO)
				RecLock( "SCR", .F. )
					SCR->CR_WF := '1'
				MsUnLock()
			endif 
		endif 
		(cAliasT)->(DbSkip())
	Enddo

	if Empty(aRet)
		aadd(aRet, {'OK'})
	endif 
	( cAliasT )->( dbCloseArea() )
	
Return aRet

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
±±³ Uso      ³ Especifico Cliente GreenCard                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function  A040Alcada( cNumPC,cUsuSiga )

	Local nDias		:= 0
	Local nHoras		:= 0
	Local nMinutos	:= 10
	Local cCodProc 	:= "000002"
	Local cCodStatus 	:= ""
	Local cAssunto 	:= AllTrim( GetMV("GR_WFTITPC") ) + " " + cNumPC 
	Local cHtmlMod 	:= AllTrim( GetMV("GR_WFHTMLC") ) 
	Local cTitulo		:= ""
	Local cMailID		:= ""
	Local cRet		:= ""   
	Local cTexto 		:= ""
	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()
	Local nValTotal	:= 0
	Local aRet 		:= {}
	Local lSetCentury	:= __SetCentury()
	Local nI := 1

	If	!lSetCentury
		__SetCentury("ON")
	EndIf	
	
	ConOut("A040Alcada - Processando Pedido " + cNumPC )
	
	aRet := A040WfMail(cNumPC, 'ALCADA') // Funcao para retornar o e-mail e o nivel do usuario aprovador
	
	For nI := 1 to Len(aRet)
		If !aRet[nI][1] == "OK"// Se houver aprovadores envia o formulario
		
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
				oProcess:oHtml:ValByName( "C7_NIVEL"		, aRet[nI][2] )		
				oProcess:oHtml:ValByName( "C7_CODUSR"	, cUsuSiga )
				oProcess:oHtml:ValByName( "C7_APROVADOR" , aRet[nI][3] )
			
			EndIf    
			
			// Busca cotações ligadas a esse pedido
			IIF( Select('T_SC8')  !=0, T_SC8->(DbCLoseArea()  ), ) // Busca os últimos 7 dias
			cQuery := "SELECT C8_NUM, C8_ITEM, C8_PRODUTO, C8_QUANT, C8_PRECO, C8_COND, C8_TOTAL, C8_FORNOME " 
			cQuery += "FROM " + RetSqlName("SC8") + " WITH (NOLOCK) WHERE D_E_L_E_T_ = '' AND "
			cQuery += "C8_FILIAL = " + xFilial('SC8') + " AND C8_NUMPED = '" + cNumPC + "'" 
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SC8", .T., .T. )
			ConOut(cQuery)
			
			While T_SC8->(!eof())
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_NUM"    )) , T_SC8->C8_NUM)
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_ITEM"   )) , T_SC8->C8_ITEM)
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_PRODUTO")) , T_SC8->C8_PRODUTO)
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_QUANT"  )) , T_SC8->C8_QUANT)
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_PRECO"  )) , Transform(T_SC8->C8_PRECO, PesqPict("SC8","C8_PRECO")))
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_TOTAL"  )) , Transform(T_SC8->C8_TOTAL, PesqPict("SC8","C8_TOTAL")))
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_COND"   )) , T_SC8->C8_COND)
				aAdd( ( oProcess:oHtml:ValByName( "B.C8_FORNOME")) , T_SC8->C8_FORNOME)
				T_SC8->(DbSkip())
			EndDo

			oProcess:cSubject := cAssunto 		 
			oProcess:cTo := "siga"		
			oProcess:UserSiga	:= WFCodUser("BI")
		
			oProcess:bReturn	:= "U_GREEN020(1)"
			oProcess:bTimeOut	:= {"U_GREEN020(2)", nDias, nHoras, nMinutos}		
			cTexto := "Enviando Pedido de Compra..."
			cCodStatus := "002120"
			oProcess:Track(cCodStatus, cTexto , cUsuSiga)                                     
			cMailID := oProcess:Start()
			
			// Envia o Numero do Processo para o formulario para ser solicitado no retorno
			oProcess:oHtml:ValByName( "C7_NUMPROC" , cMailID )
				
			oProcess :NewTask(cTitulo, AllTrim( GetMV("GR_WFLHTML") ) )
			oProcess :ohtml:ValByName("titulo", "Pedido de Compras - GreenCard" )
			oProcess :ohtml:ValByName("paragrafo", "Pedido incluído pelo usuário" )
			oProcess :ohtml:ValByName("nome_usuario", Capital( UsrFullName( cUsuSiga ) ) )
			oProcess :ohtml:ValByName("frase_link", "Clique no número do Pedido de Compra para mais detalhes: " )
			oProcess :ohtml:ValByName("cod_sc", cNumPC )
			oProcess :ohtml:ValByName("proc_link", AllTrim( GetMV("GR_WFLINK ") ) + "messenger/emp" +cEmpAnt + "/siga/" + cMailID + ".htm" )
			
			//oProcess :cTo := 'guilherme.barrios@sosys.com.br'// aRet[1] //Array com o e-mail do aprovador     
			oProcess :cTo := aRet[nI][1] //Array com o e-mail do aprovador     
			oProcess :csubject := AllTrim( GetMV("GR_WFTITPC") ) + " " + cNumPC
			oProcess :Start()
		
			cTexto := "Enviando o E-mail WF."
			cCodStatus := "002130"
			oProcess:Track(cCodStatus, cTexto , cUsuSiga)
			
			cTexto := "Aguarde retorno..."
			cCodStatus := "002140"
			oProcess:Track(cCodStatus, cTexto , cUsuSiga)
		EndIf
	Next nI 
	StartJob( "WFLauncher", GetEnvServer(), .F., { "WFSndMsgAll", { cEmpAnt, cFilAnt } } )
Return
