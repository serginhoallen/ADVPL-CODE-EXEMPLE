#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS010 ³ Autor ³ Denis Rodrigues     ³ Data ³ 11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico Web service para integracao do Protheus com o CRM1 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENCLIENTE                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

WSRESTFUL CUSTOMERS DESCRIPTION "API para Integração do Cadastro do Cliente do Protheus."

	WSDATA protheusId	AS STRING
	
	WSMETHOD GET  	DESCRIPTION "Lista entidades do Cadastros de Clientes do Protheus."		WSSYNTAX "/customers?protheusId=12312312312"
	WSMETHOD POST 	DESCRIPTION "Insere entidades no Cadastro de Clientes do Protheus." 	WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades no Cadastro de Clientes do Protheus." 	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades no Cadastro de Clientes do Protheus." 	WSSYNTAX "/customers?protheusId=12312312312"
 
END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem do Cadastro de clientes do Protheus   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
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

WSMETHOD GET WSRECEIVE protheusId WSSERVICE CUSTOMERS					

	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()
	Local cMsg		:= ""
	Local cA1Fil		:= ""
	Local nX			:= 0
	Local lOK			:= .T.
	Local cDataDe		:= ""
	Local cDataAte	:= ""
	Local cHoraDe		:= ""
	Local cHoraAte	:= ""
	Local cAmbiente := GetEnvServer()
	
	RPCSetType(3)	
		 
	::SetContentType("application/json")	// define o tipo de retorno do método

	ConOut( "[INFO][ZENVIA] [CUSTOMERS GET RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cAmbiente + "]" )	
			
	//+--------------------------------------------------------+
	//| Verificar se passou pelo menos a filial como parametro |
	//+-------------------------	-------------------------------+
	If Empty( ::protheusId )
	
		lOK := .F.	
		cMsg := "Informar protheusId nos parametros."
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
		U_ZENA010("",;		// Campos Chave
				 "CLIENTE",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
				 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 "")	 		// Estrutura Json enviada na requisicao
				 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar protheusId nos parametros"')
		::SetResponse('}')
		//SetRestFault( 1, "Informar filial nos parametros." )			
		
	EndIf
						
	If lOK
	
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		
		cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
			
		cQuery := " SELECT A1_FILIAL,"
		cQuery += "        A1_COD,"
		cQuery += "        A1_LOJA,"
		cQuery += "        A1_NOME,"
		cQuery += "        A1_PESSOA,"
		cQuery += "        A1_END,
		cQuery += "        A1_NREDUZ,"
		cQuery += "        A1_BAIRRO,"
		cQuery += "        A1_TIPO,"
		cQuery += "        A1_EST,"
		cQuery += "        A1_ESTADO,"
		cQuery += "        A1_CEP,"
		cQuery += "        A1_COD_MUN,"
		cQuery += "        A1_MUN,"
		cQuery += "        A1_DDD,"
		cQuery += "        A1_TEL,"
		cQuery += "        A1_CGC,"
		cQuery += "        A1_INSCR,"
		cQuery += "        A1_INSCRM,"
		cQuery += "        A1_PAIS,"
		cQuery += "        A1_RECISS,"
		cQuery += "        A1_CODPAIS,"
		cQuery += "        A1_TPESSOA,"
		cQuery += "        A1_HPAGE,"
		cQuery += "        A1_MSBLQL,"
		cQuery += "        A1_ZENIMP,"
		cQuery += "        A1_ZENINCL,"
		cQuery += "        A1_ZENCRM,"
		cQuery += "        A1_ZENINTE,"		
		cQuery += "        A1_ZENDTHR, "
		cQuery += "        A1_CGCEX "				
		cQuery += " FROM "+RetSQLName("SA1")
		cQuery += " WHERE A1_FILIAL = '" + cA1Fil + "'"
		
		If !Empty( ::protheusId )
			cQuery += "	AND A1_COD = '" + ::protheusId + "'"
		EndIf

		cQuery += "	AND D_E_L_E_T_<>'*'"
		cQuery += " ORDER BY A1_COD"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
		
			::SetResponse('[')
	  		  		
			While ( cAliasT )->( !EOF() )
		  			
				If nX >= 1
					::SetResponse(',')
				EndIf
				::SetResponse('')	    		
				::SetResponse( '{"protheusId":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_COD)			+ CHR(34)+;
				',"integrationId":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_ZENCRM)			+ CHR(34)+;
				',"name":'	+ CHR(34)	 + Alltrim((cAliasT )->A1_NOME)			+ CHR(34)+;
				',"shortName":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_NREDUZ)			+ CHR(34)+;
				',"cpfCnpj":'	+ CHR(34)	 + IIF(Alltrim(( cAliasT )->A1_EST)=="EX",Alltrim(( cAliasT )->A1_CGCEX),Alltrim(( cAliasT )->A1_CGC))			+ CHR(34)+;
				',"address":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_END)			+ CHR(34)+;
				',"neighborhood":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_BAIRRO)			+ CHR(34)+;
				',"postalCode":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_CEP)			+ CHR(34)+;
				',"ibgeCityCode":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_COD_MUN)			+ CHR(34)+;
				',"state":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_EST)			+ CHR(34)+;
				',"countryId":'	+ CHR(34)	 + Alltrim(( cAliasT )->A1_PAIS)			+ CHR(34)+'}')
		 							 							 											 							 							 							 			
				nX++
			    	
				( cAliasT )->( dbSkip() )
		  			
			EndDo
	  	
			::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
	  	
		Else
			
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nenhum cliente a ser exibido."')
			::SetResponse('}')
			lOK := .F.
			//SetRestFault( 2, "Nenhum cliente a ser exibido." )
								
			cMsg := "Nao existem clientes para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de clientes esta vazia." + CRLF
			
	 		//+-------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG|
 			//+-------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "CLIENTE",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhum cliente a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
					 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")	 							// Estrutura Json enviada na requisicao					 
			
		EndIf

	EndIf

	ConOut( "[INFO][ZENVIA] [CUSTOMERS GET RETORNADO] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cAmbiente + "]" )	  	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Pietro Lopes ³ Data ³  11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Cadastro de Clientes  ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE CUSTOMERS

	Local lOK		:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog := ""
	Local cA1Fil	:= ""
	Local cPaisBac	:= ""
	Local aVetor	:= {}
	Local aTxt   := {}
	Local nI := 0
	Local nInd  	:= 1
    Local nLockTime := 10
	Local oJson
	
	
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.
			
	ConOut("EXECUTANDO POST CLIENTE")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	//Luciano S. de Souza - 25/01/2017 - 15:30
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		If FErase( "XX4010.DTC", NIL, .T. ) == -1
			QOut( "[INFO][ZENVIA] [CUSTOMERS POST FERASE XX4] [FALHA] [" + str( ferror(), 4 ) + "]" )
		Else
			QOut( "[INFO][ZENVIA] [CUSTOMERS POST FERASE XX4] [SUCESSO]" )
		Endif
		FErase( "XX4010.CDX", NIL, .T. )
		FErase( "xx4010.dtc", NIL, .T. )
		FErase( "xx4010.cdx", NIL, .T. )
		// FErase( "XX4_LSS.DTC", NIL, .T. )
		// QOut( "[INFO][ZENVIA] [CUSTOMERS PUT FERASE XX4]" )
		
	Endif
	
	If FWJsonDeserialize(cBody,@oJson)

		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		/*
		If AllTrim( oJson:A1_FILIAL ) == "0"
			cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
		Else
			cA1Fil := PadR( oJson:A1_FILIAL, TamSX3("A1_FILIAL")[01] )
		EndIf	
		*/
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de clientes |
		//+-----------------------------------------------------------+
		If	Empty( oJson:integrationId )	.Or.	Empty( oJson:name )		.Or. Empty( oJson:shortName )	.Or. ;
			Empty( oJson:cpfCnpj )		.Or.	Empty( oJson:address )	.Or. Empty( oJson:neighborhood )	.Or. ;
			Empty( oJson:postalCode )		.Or.	Empty( oJson:ibgeCityCode )		.Or. Empty( oJson:state ) .Or. Empty( oJson:countryId )
			
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 11, "Campos obrigatorios nao preenchidos." )			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "11",')
			::SetResponse('"errorMessage": "Campos obrigatorios nao preenchidos."')
			::SetResponse('}')*/			
						
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "integrationId" 	+ CRLF
	        	cMsg += "name" 		+ CRLF
	        	cMsg += "shortName" 	+ CRLF
	        	cMsg += "cpfCnpj" 		+ CRLF
	        	cMsg += "address" 	+ CRLF
	        	cMsg += "neighborhood" 	+ CRLF
	        	cMsg += "postalCode" 		+ CRLF
	        	cMsg += "ibgeCityCode" 		+ CRLF
	        	cMsg += "state" 		+ CRLF
	        	cMsg += "countryId" 		+ CRLF
			
			U_ZENA010( oJson:shortName,;					// Campos Chave
					 "CLIENTE",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao preenchidos",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "POST",;								// Tipo de operacao
				 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 							// Estrutura Json enviada na requisicao					 
		
		Else// Se os campos obrigatorios estiverem preenchidos		
			
			While nInd < nLockTime .and. !GlbLock() // Ativar o semaforo 
        	    ConOut('Instância aguardando, tentativa ' + AllTrim(str(nInd)))
        	    sleep(500) // 500 milissegungos
        	    nInd++
        	EndDo

			IIF( Select('TMPSA1')  !=0, TMPSA1->(DbCLoseArea()  ), )
			cQuery := " SELECT * "
			cQuery += " FROM "+RetSqlName("SA1")
			cQuery += " WHERE A1_ZENCRM = '"+substr(Alltrim(oJson:integrationId),1,10)+"' "
			cQuery += " AND D_E_L_E_T_ != '*' "
			TCQuery cQuery ALIAS "TMPSA1" NEW 
			If TMPSA1->(!Eof())
				lOK	:= .F.
				SetRestFault( 2, "IntegrationId ja cadastrado." ,.T.,400)	
			EndIf
			
			If Alltrim(oJson:countryId)=="105"
				IIF( Select('TMPSA1')  !=0, TMPSA1->(DbCLoseArea()  ), )
				cQuery := " SELECT * "
				cQuery += " FROM "+RetSqlName("SA1")
				cQuery += " WHERE A1_CGC = '"+Alltrim(oJson:cpfCnpj)+"' "
				cQuery += " AND D_E_L_E_T_ != '*' "
				TCQuery cQuery ALIAS "TMPSA1" NEW 
				If TMPSA1->(!Eof())
					lOK	:= .F.
					SetRestFault( 2, "cpfCnpj ja cadastrado." ,.T.,400)	
				EndIf
			Else
				IIF( Select('TMPSA1')  !=0, TMPSA1->(DbCLoseArea()  ), )
				cQuery := " SELECT * "
				cQuery += " FROM "+RetSqlName("SA1")
				cQuery += " WHERE A1_CGCEX = '"+Alltrim(oJson:cpfCnpj)+"' "
				cQuery += " AND D_E_L_E_T_ != '*' "
				TCQuery cQuery ALIAS "TMPSA1" NEW 
				If TMPSA1->(!Eof())
					lOK	:= .F.
					SetRestFault( 2, "cpfCnpj ja cadastrado." ,.T.,400)	
				EndIf
			EndIf
			
			//+-----------------------------+
			//| Valida se o estado e valido |
			//+-----------------------------+
			dbSelectArea("SX5")
			dbSetOrder(1)//X5_TABELA+X5_CHAVE
			If !dbSeek( xFilial("SX5") + "12" + oJson:state )
			
				cMsg := "O Estado informado na estrutura esta invalido."
				U_ZENA010(oJson:shortName,;				// Campos Chave
						 "CLIENTE",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Estado informado invalido",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "POST",;						// Tipo de operacao
					 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 cBody)	 					// Estrutura Json enviada na requisicao						 
										
				lOK := .F.
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 4, "Estado informado invalido." )
				/*::SetResponse('{')
				::SetResponse('"errorCode": "4",')
				::SetResponse('"errorMessage": "Estado informado invalido."')
				::SetResponse('}')*/
			
			EndIf	
			
			
					
			
			//+-----------------------------------------+
			//| Valida o codigo do municipio do cliente |
			//+-----------------------------------------+
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			If !dbSeek( xFilial("CC2") + oJson:state + substr(oJson:ibgeCityCode,3,5) )
			
				cMsg := "Codigo do municipio do cliente e invalida."
				U_ZENA010(oJson:shortName,;					// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Codigo do municipio invalido",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "POST",;							// Tipo de operacao
				 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao						 
				
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "5",')
				::SetResponse('"errorMessage": "Codigo do Municipio informado e invalido."')
				::SetResponse('}')*/
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 5, "O Codigo do Municipio informado e invalido." )	
			
			EndIf	
			
			If Empty( oJson:countryId )
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "País em branco."
			 	U_ZENA010(oJson:shortName,;	// Campos Chave
		 				 "CLIENTE",;		// Rotina executada
		 				 Date(),;			// Data da execucao
		 				 Time(),;			// Hora da execucao
		 				 "Campos Vazios",;	// Mensagem resumida
		 				 cMsg,;			// Mensagem detalhada
		 				 "POST",;			// Tipo de operacao
				 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
	
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
				::SetResponse('}')*/
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 8, EncodeUtf8("Código ["+oJson:countryId+"] não é um valor válido para o campo CountryId.") )	
			Else
				IIF( Select('TMPCCH')  !=0, TMPCCH->(DbCLoseArea()  ), )
				cQuery := " SELECT top 1 * "
				cQuery += " FROM "+RetSqlName("CCH")
				cQuery += " WHERE substring(CCH_CODIGO,2,3) = '"+Alltrim(oJson:countryId)+"' "
				cQuery += " AND CCH_FILIAL='"+xFilial("CCH")+"' "
				cQuery += " AND D_E_L_E_T_ != '*' "
				TCQuery cQuery ALIAS "TMPCCH" NEW 
				If TMPCCH->(!Eof())
					cPaisBac:=Alltrim(TMPCCH->CCH_CODIGO)
				Else
					cMsg := EncodeUtf8("Código ["+oJson:countryId+"] não é um valor válido para o campo CountryId.")
				 	U_ZENA010(oJson:shortName,;	// Campos Chave
			 				 "CLIENTE",;		// Rotina executada
			 				 Date(),;			// Data da execucao
			 				 Time(),;			// Hora da execucao
			 				 "Campos Vazios",;	// Mensagem resumida
			 				 cMsg,;			// Mensagem detalhada
			 				 "POST",;			// Tipo de operacao
					 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
		
					lOK := .F.
					/*::SetResponse('{')
					::SetResponse('"errorCode": "7",')
					::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
					::SetResponse('}')*/
					HTTPSetStatus(400, "ERRO" )
					SetRestFault( 7, EncodeUtf8("Código ["+oJson:countryId+"] não é um valor válido para o campo CountryId." ))
				EndIf
			If Alltrim(oJson:countryId)=="105"
				If !CGC(Alltrim(oJson:cpfCnpj))
					lOK	:= .F.
					SetRestFault( 3, "cpfCnpj invalido." ,.T.,400)
				EndIf
			EndIf

			EndIf
			
			If Alltrim(oJson:countryId)<>"105" .AND. Alltrim(oJson:state)<>"EX"
				lOK	:= .F.
				SetRestFault( 4, "state deve ser EX para exterior." ,.T.,400)
			EndIf
					 	
		 	//+---------------------------------------------------------------+
			//| Valida se os campos Razao Social e Fantasia estao preenchidos |
			//+---------------------------------------------------------------+
			If Empty( oJson:name ) .Or. Empty( oJson:shortName ) .Or. Empty( oJson:address )
			
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Razao Social, Nome Fantasia ou Endereco nao informados."
			 	U_ZENA010(oJson:shortName,;	// Campos Chave
		 				 "CLIENTE",;		// Rotina executada
		 				 Date(),;			// Data da execucao
		 				 Time(),;			// Hora da execucao
		 				 "Campos Vazios",;	// Mensagem resumida
		 				 cMsg,;			// Mensagem detalhada
		 				 "POST",;			// Tipo de operacao
				 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
	
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
				::SetResponse('}')*/
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 7, "Razao Social, Nome Fantasia ou Endereco nao informados." )	
				
			EndIf		
		
		EndIf
			
		

		If lOK// Se todas as validacoes acima estiverem OK
            // Elimina caracteres especiais e gráficos dos campos
			
			__Nome_Cliente := DecodeUTF8(oJson:name)
			__Nome_Cliente := U_TRATA_CARACTER_ESP(__Nome_Cliente   , .F., .T., .T.,.T.,.T.) // String, .-/\, CHR(13), CHR(9), Caracteres especiais, UpperCase
            
			__Ende_Cliente := DecodeUTF8(oJson:address)
            __Ende_Cliente := U_TRATA_CARACTER_ESP(__Ende_Cliente   , .F., .T., .T.,.T.,.T.)
			
			__City_Cliente := DecodeUTF8(oJson:city)
			__City_Cliente := U_TRATA_CARACTER_ESP(__City_Cliente   , .F., .T., .T.,.T.,.T.)
			
			__Nome_Reduzid := DecodeUTF8(oJson:shortName)
			__Nome_Reduzid := U_TRATA_CARACTER_ESP(__Nome_Reduzid   , .F., .T., .T.,.T.,.T.)
			
			__Bairro       := DecodeUTF8(oJson:neighborhood)
			__Bairro       := U_TRATA_CARACTER_ESP(__Bairro         , .F., .T., .T.,.T.,.T.)

			__Cep          := U_TRATA_CARACTER_ESP(oJson:postalCode , .T., .F., .F.,.F.,.F.)

			aAdd( aVetor, {"A1_NOME"	, rTrim( Upper( __Nome_Cliente)	), Nil} ) // Nome   // Luciano S. de Souza - 27/12/2017 - Vem com  um espaço em branco   no inicio do nome,  e isso não é permitido pelo PTH

			If Alltrim(oJson:countryId)<>"105"
				aAdd( aVetor, {"A1_PESSOA"	, "J"	 		, Nil} ) // Fisica/Juridica
			Else
				If len(Alltrim(oJson:cpfCnpj))==11
					aAdd( aVetor, {"A1_PESSOA"	, "F"	 		, Nil} ) // Fisica/Juridica
				Else
					aAdd( aVetor, {"A1_PESSOA"	, "J"	 		, Nil} ) // Fisica/Juridica
				EndIf
			EndIf

			aAdd( aVetor, {"A1_END"	   , __Ende_Cliente  	                    , Nil} ) // Endereco
			aAdd( aVetor, {"A1_NREDUZ" , __Nome_Reduzid                         , Nil} ) // Nome Reduz.
			aAdd( aVetor, {"A1_BAIRRO" , __Bairro	                            , Nil} ) // Bairro
			aAdd( aVetor, {"A1_TIPO"   , "F"	 		                        , Nil} ) // Tipo			
			aAdd( aVetor, {"A1_EST"	   , Upper( oJson:state )                   , Nil} ) // Estado
			aAdd( aVetor, {"A1_CEP"	   , __Cep                                  , Nil} ) // Cep		
			
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			dbSeek( xFilial("CC2") + oJson:state + substr(oJson:ibgeCityCode,3,5) )
					
			If Upper( oJson:state ) == "EX"
				aAdd( aVetor, {"A1_COD_MUN"	, substr(oJson:ibgeCityCode,0,5) 		, Nil} ) // Codigo do Municipio
				aAdd( aVetor, {"A1_MUN"	, __City_Cliente 		, Nil} ) // Nome do Municipio
			Else 
				aAdd( aVetor, {"A1_COD_MUN"	, substr(oJson:ibgeCityCode,3,5) 		, Nil} ) // Codigo do Municipio
			EndIf
						
			//aAdd( aVetor, {"A1_DDD"	, oJson:A1_DDD	 		, Nil} ) // DDD
			//aAdd( aVetor, {"A1_TEL"	, oJson:A1_TEL	 		, Nil} ) // Telefone			
			If Alltrim(oJson:countryId)=="105"
				aAdd( aVetor, {"A1_CGC"	, Alltrim(oJson:cpfCnpj)	 		, Nil} ) // CNPJ/CPF
			Else
				aAdd( aVetor, {"A1_CGC"	, Alltrim("00000000000000")	 		, Nil} ) // CNPJ/CPF
				aAdd( aVetor, {"A1_CGCEX"	, Alltrim(oJson:cpfCnpj)	 		, Nil} ) // CNPJ/CPF
			EndIf	
			//aAdd( aVetor, {"A1_INSCR"	, oJson:A1_INSCR	 		, Nil} ) // Insc. Estadual
			//aAdd( aVetor, {"A1_INSCRM"	, oJson:A1_INSCRM	 		, Nil} ) // Insc. Municipal
			aAdd( aVetor, {"A1_PAIS"	, Alltrim(substr(oJson:countryId,1,3)) 		, Nil} ) // Pais
			aAdd( aVetor, {"A1_RECISS"	, "2"/*oJson:A1_RECISS*/	 		, Nil} ) // Recolhe ISS
			aAdd( aVetor, {"A1_CODPAIS"	, Alltrim(cPaisBac)/*"01058"*/	 		, Nil} ) // Codigo do Pais			
			//aAdd( aVetor, {"A1_TPESSOA"	, /*oJson:A1_TPESSOA*/	 		, Nil} ) // Tipo Pessoa
			//aAdd( aVetor, {"A1_HPAGE"	, oJson:A1_HPAGE	 		, Nil} ) // Home Page
			//aAdd( aVetor, {"A1_MSBLQL"	, oJson:A1_MSBLQL	 		, Nil} ) // Bloqueado?
			aAdd( aVetor, {"A1_ZENIMP"	, "N"/*oJson:A1_ZENIMP*/	 		, Nil} ) // Controle de gravacao
			//aAdd( aVetor, {"A1_ZENINCL"	, oJson:A1_ZENINCL	 		, Nil} ) 
			aAdd( aVetor, {"A1_ZENCRM"	, oJson:integrationId	 		, Nil} )
			aAdd( aVetor, {"A1_ZENINTE"	, VAL(oJson:integrationId)	 		, Nil} ) // Codigo de integracao CRM 
			aAdd( aVetor, {"A1_INCISS"	, "S"			 		, Nil} ) // ISS no Preço
			aAdd( aVetor, {"A1_RECINSS"	, "N"			 		, Nil} ) // Recolhe INSS
			aAdd( aVetor, {"A1_RECCOFI"	, "S"			 		, Nil} ) // Rec.COFINS
			aAdd( aVetor, {"A1_RECCSLL"	, "S"			 		, Nil} ) // Rec.CSLL
			aAdd( aVetor, {"A1_RECPIS"	, "S"			 		, Nil} ) // Rec.PIS
			
			lMsErroAuto    := .F.
			lAutoErrNoFile := .T.						
			MSExecAuto( {|x,y| Mata030(x,y)},aVetor,3 ) //3- Inclusão, 4- Alteração, 5- Exclusão
			GlbUnlock() // Liberar o semaforo
			If lMsErroAuto
			
				aMsg := GetAutoGRLog()
				aEval(aMsg,{|x| cErrorLog += x + CRLF })
				ConOut(cErrorLog)

		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Erro ao incluir. Verifique o Log de Integracao."		 	
				U_ZENA010( oJson:shortName,;	// Campos Chave
						 "CLIENTE",;		 	// Rotina executada
						 Date(),;				// Data da execucao
						 Time(),;				// Hora da execucao
						 cMsg,;				// Mensagem resumida
						 cErrorLog,;			// Mensagem detalhada
						 "POST",;				// Tipo de operacao
				 	 	 "2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 			// Estrutura Json enviada na requisicao						 
		 		
				/*::SetResponse('{')
				::SetResponse('"errorCode": "8",')
				::SetResponse('"errorMessage": "Erro ao incluir o cliente. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				lOK := .F.
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 8, "Erro ao incluir o cliente. Verifique o Log de Integracao do Protheus. Detalhe: "+cErrorLog )					
										 		
			Else

				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				U_ZENA010(oJson:shortName,;					// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Cliente incluido com sucesso",;	// Mensagem resumida
						 "Cliente incluido com sucesso.",;	// Mensagem detalhada
						 "POST",;							// Tipo de operacao
				 	 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	      cBody)	 						// Estrutura Json enviada na requisicao
				 	      
				//+----------------------------------------+
				//|Se filial compartilhada retorna 0 senao | 
				//|a filial                                |
				//+----------------------------------------+
				If Empty( SA1->A1_FILIAL )
					cA1Fil := "0"
				Else
					cA1Fil := SA1->A1_FILIAL
				EndIf
				HTTPSetStatus(201, "Incluido" )						
				::SetResponse('{')
				::SetResponse('"errorCode": "9",')
				::SetResponse('"errorMessage": "Cliente incluido com sucesso.",')
				//::SetResponse('"id_protheus": ' + CHR(34) + cA1Fil + "|" + SA1->A1_COD + "|" + SA1->A1_LOJA + CHR(34))
				::SetResponse('"protheusId": ' + CHR(34) + SA1->A1_COD + CHR(34))				
				::SetResponse('}')				
				
			EndIf
												
		EndIf
		
	Else

		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		
		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+
		U_ZENA010("",;								// Campos Chave
				 "CLIENTE",;							// Rotina executada
				 Date(),;								// Data da execucao
				 Time(),;								// Hora da execucao
				 "Nao foi possivel converter o Json",;	// Mensagem resumida
				 cMsg,; 								// Mensagem detalhada
				 "POST",;								// Tipo de operacao				 
				 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 							// Estrutura Json enviada na requisicao				 

/*		::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
		
		lOK := .F.
		HTTPSetStatus(400, "ERRO" )
		SetRestFault( 10, "Nao foi possivel processa a estrutura Json." ) 						
						
	EndIf
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro de Clientes ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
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
WSMETHOD PUT WSRECEIVE protheusId WSSERVICE CUSTOMERS

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cA1Fil		:= ""
	Local cCodCli		:= ""
	Local cCodLoja	:= ""
	Local cPaisBac := ""
	Local cAliasT		:= GetNextAlias()
	Local cQuery		:= ""
	Local aVetor		:= {}
	Local oJson
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT CLIENTE")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
		 

	//Luciano S. de Souza - 25/01/2017 - 15:30
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		FErase( "XX4010.DTC" )
		FErase( "XX4010.CDX" )
		QOut( "[INFO][ZENVIA] [CUSTOMERS PUT FERASE XX4]" )
		
	Endif
	
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto ADVPL
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de clientes |
		//+-----------------------------------------------------------+
		If	Empty( ::protheusId )	.Or. Empty( oJson:integrationId )	.Or.	Empty( oJson:name )		.Or. Empty( oJson:shortName )	.Or. ;
			Empty( oJson:address )	.Or. Empty( oJson:neighborhood )	.Or. ;
			Empty( oJson:postalCode )		.Or.	Empty( oJson:ibgeCityCode )		.Or. Empty( oJson:state ) 	.Or. Empty( oJson:countryId )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "11",')
			::SetResponse('"errorMessage": "Campos obrigatorios nao preenchidos."')
			::SetResponse('}')*/			
			
			lOK := .F.
			SetRestFault( 11, "Campos obrigatorios nao preenchidos." )
			
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "integrationId" 	+ CRLF
	        	cMsg += "name" 		+ CRLF
	        	cMsg += "shortName" 	+ CRLF
	        	cMsg += "address" 	+ CRLF
	        	cMsg += "neighborhood" 	+ CRLF
	        	cMsg += "postalCode" 		+ CRLF
	        	cMsg += "ibgeCityCode" 		+ CRLF
	        	cMsg += "state" 		+ CRLF
	        	cMsg += "countryId" 		+ CRLF
			
			U_ZENA010( oJson:shortName,;					// Campos Chave
					 "CLIENTE",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao preenchidos",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "POST",;								// Tipo de operacao
				 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 							// Estrutura Json enviada na requisicao					 
		
		Else// Se os campos obrigatorios estiverem preenchidos		
			
			//+------------------------------------------------------------------+
			//| Encontra o codigo do cliente e loja a partir do campo A1_ZENINTE |
			//+------------------------------------------------------------------+
			cQuery := " SELECT A1_COD,"
			cQuery += "        A1_LOJA"
			cQuery += " FROM "+RetSQLName("SA1")
			cQuery += "   WHERE A1_COD = '" + ::protheusId + "'"
			cQuery += "   AND D_E_L_E_T_ <>'*'" 
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )
			
			If ( cAliasT )->( !Eof() )
			
				cCodCli := ( cAliasT )->A1_COD
				cCodLoja:= ( cAliasT )->A1_LOJA
				
			Else

/*				::SetResponse('{')
				::SetResponse('"errorCode": "1",')
				::SetResponse('"errorMessage": "Codigo interno nao encontrado na tabela de clientes."')
				::SetResponse('}')*/

				lOK := .F.
				SetRestFault( 1, "Codigo interno nao encontrado na tabela de clientes." )				
				
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				cMsg :=  " Foi realizada sem sucesso uma busca pelo cliente com o numero " + oJson:protheusId + "." + CRLF
				cMsg += "Informar um codigo existente vinculado ao cliente. " 
				U_ZENA010(alltrim( ::protheusId ),;	// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Codigo Interno nao encontrado",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "PUT",;							// Tipo de operacao
				 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao
				 	 	 						 			
			EndIf
			( cAliasT )->( dbCloseArea() )					
			
			
			//+-----------------------------+
			//| Valida se o estado e valido |
			//+-----------------------------+
			dbSelectArea("SX5")
			dbSetOrder(1)//X5_TABELA+X5_CHAVE
			If !dbSeek( xFilial("SX5") + "12" + oJson:state )
			
				cMsg := "O Estado informado na estrutura esta invalido."
				U_ZENA010(oJson:shortName,;				// Campos Chave
						 "CLIENTE",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Estado informado invalido",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "POST",;						// Tipo de operacao
					 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 cBody)	 					// Estrutura Json enviada na requisicao						 
										
				lOK := .F.
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 4, "Estado informado invalido." )
				/*::SetResponse('{')
				::SetResponse('"errorCode": "4",')
				::SetResponse('"errorMessage": "Estado informado invalido."')
				::SetResponse('}')*/
			
			EndIf		
			
			//+-----------------------------------------+
			//| Valida o codigo do municipio do cliente |
			//+-----------------------------------------+
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			If !dbSeek( xFilial("CC2") + oJson:state + substr(oJson:ibgeCityCode,3,5) )
			
				cMsg := "Codigo do municipio do cliente e invalida."
				U_ZENA010(oJson:shortName,;					// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Codigo do municipio invalido",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "POST",;							// Tipo de operacao
				 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao						 
				
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "5",')
				::SetResponse('"errorMessage": "Codigo do Municipio informado e invalido."')
				::SetResponse('}')*/
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 5, "O Codigo do Municipio informado e invalido." )	
			
			EndIf	
			
			If Empty( oJson:countryId )
			
					//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "País em branco."
			 	U_ZENA010(oJson:shortName,;	// Campos Chave
		 				 "CLIENTE",;		// Rotina executada
		 				 Date(),;			// Data da execucao
		 				 Time(),;			// Hora da execucao
		 				 "Campos Vazios",;	// Mensagem resumida
		 				 cMsg,;			// Mensagem detalhada
		 				 "PUT",;			// Tipo de operacao
				 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
	
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
				::SetResponse('}')*/
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 8, EncodeUtf8("Código ["+oJson:countryId+"] não é um valor válido para o campo CountryId." ))	
			Else
				IIF( Select('TMPCCH')  !=0, TMPCCH->(DbCLoseArea()  ), )
				cQuery := " SELECT top 1 * "
				cQuery += " FROM "+RetSqlName("CCH")
				cQuery += " WHERE substring(CCH_CODIGO,2,3) = '"+Alltrim(oJson:countryId)+"' "
				cQuery += " AND CCH_FILIAL='"+xFilial("CCH")+"' "
				cQuery += " AND D_E_L_E_T_ != '*' "
				TCQuery cQuery ALIAS "TMPCCH" NEW 
				If TMPCCH->(!Eof())
					cPaisBac:=Alltrim(TMPCCH->CCH_CODIGO)
				Else
					cMsg := EncodeUtf8("Código ["+oJson:countryId+"] não é um valor válido para o campo CountryId.")
				 	U_ZENA010(oJson:shortName,;	// Campos Chave
			 				 "CLIENTE",;		// Rotina executada
			 				 Date(),;			// Data da execucao
			 				 Time(),;			// Hora da execucao
			 				 "Campos Vazios",;	// Mensagem resumida
			 				 cMsg,;			// Mensagem detalhada
			 				 "POST",;			// Tipo de operacao
					 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
		
					lOK := .F.
					/*::SetResponse('{')
					::SetResponse('"errorCode": "7",')
					::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
					::SetResponse('}')*/
					HTTPSetStatus(400, "ERRO" )
					SetRestFault( 7, EncodeUtf8("Código ["+oJson:countryId+"] não é um valor válido para o campo CountryId." ))
				EndIf
				If Alltrim(oJson:countryId)=="105"
					If !CGC(Alltrim(oJson:cpfCnpj))
						lOK	:= .F.
						SetRestFault( 3, "cpfCnpj invalido." ,.T.,400)
					EndIf
				EndIf
			EndIf
					 	
		 	//+---------------------------------------------------------------+
			//| Valida se os campos Razao Social e Fantasia estao preenchidos |
			//+---------------------------------------------------------------+
			If Empty( oJson:name ) .Or. Empty( oJson:shortName ) .Or. Empty( oJson:address )
			
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Razao Social, Nome Fantasia ou Endereco nao informados."
			 	U_ZENA010(oJson:shortName,;	// Campos Chave
		 				 "CLIENTE",;		// Rotina executada
		 				 Date(),;			// Data da execucao
		 				 Time(),;			// Hora da execucao
		 				 "Campos Vazios",;	// Mensagem resumida
		 				 cMsg,;			// Mensagem detalhada
		 				 "POST",;			// Tipo de operacao
				 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
	
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
				::SetResponse('}')*/
				HTTPSetStatus(400, "ERRO" )
				SetRestFault( 7, "Razao Social, Nome Fantasia ou Endereco nao informados." )	
				
			EndIf		
		
		EndIf
				
		If lOK
				
            // Elimina caracteres especiais e gráficos dos campos
			__Nome_Cliente := DecodeUTF8(oJson:name)
			__Nome_Cliente := U_TRATA_CARACTER_ESP(__Nome_Cliente , .F., .T., .T.,.T.,.T.) // String, .-/\, CHR(13), CHR(9), Caracteres especiais, UpperCase
            
			__Ende_Cliente := DecodeUTF8(oJson:address)
            __Ende_Cliente := U_TRATA_CARACTER_ESP(__Ende_Cliente , .F., .T., .T.,.T.,.T.)
			
			__City_Cliente := DecodeUTF8(oJson:city)
			__City_Cliente := U_TRATA_CARACTER_ESP(__City_Cliente , .F., .T., .T.,.T.,.T.)
			
			__Nome_Reduzid := DecodeUTF8(oJson:shortName)
			__Nome_Reduzid := U_TRATA_CARACTER_ESP(__Nome_Reduzid , .F., .T., .T.,.T.,.T.)
			
			__Bairro       := DecodeUTF8(oJson:neighborhood)
			__Bairro       := U_TRATA_CARACTER_ESP(__Bairro       , .F., .T., .T.,.T.,.T.)

			__Cep          := U_TRATA_CARACTER_ESP(oJson:postalCode , .T., .F., .F.,.F.,.F.)

			aAdd( aVetor, {"A1_COD"	    , cCodCli	 		 		       		   , Nil} ) // Codigo
			aAdd( aVetor, {"A1_LOJA"	, cCodLoja 		 		       			   , Nil} ) // Loja
			aAdd( aVetor, {"A1_NOME"	, __Nome_Cliente			               , Nil} ) // Nome   // Luciano S. de Souza - 27/12/2017 - Vem com  um espaço em branco   no inicio do nome,  e isso não é permitido pelo PTH
			aAdd( aVetor, {"A1_END"	    , __Ende_Cliente       			           , Nil} ) // Endereco
			aAdd( aVetor, {"A1_NREDUZ"	, __Nome_Reduzid	                       , Nil} ) // Nome Reduz.
			aAdd( aVetor, {"A1_BAIRRO"	, __Bairro                                 , Nil} ) // Bairro
			aAdd( aVetor, {"A1_TIPO"	, /*oJson:A1_TIPO*/"F"	 				   , Nil} ) // Tipo			
			aAdd( aVetor, {"A1_EST"	    , Upper( oJson:state )					   , Nil} ) // Estado
  		  //aAdd( aVetor, {"A1_ESTADO"	, Upper( oJson:A1_ESTADO )				   , Nil} ) // Nome do Estado do Fornecedor
			aAdd( aVetor, {"A1_CEP"	    , __Cep                                    , Nil} ) // Cep		
			
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			dbSeek( xFilial("CC2") + oJson:state + substr(oJson:ibgeCityCode,3,5) )
					
			If Upper( oJson:state ) == "EX"
				aAdd( aVetor, {"A1_COD_MUN"	, substr(oJson:ibgeCityCode,0,5) 		, Nil} ) // Codigo do Municipio
				aAdd( aVetor, {"A1_MUN"	, __City_Cliente 		, Nil} ) // Nome do Municipio
			Else 
				aAdd( aVetor, {"A1_COD_MUN"	, substr(oJson:ibgeCityCode,3,5) 		, Nil} ) // Codigo do Municipio
			EndIf
						
			//aAdd( aVetor, {"A1_DDD"	, oJson:A1_DDD	 		, Nil} ) // DDD
			//aAdd( aVetor, {"A1_TEL"	, oJson:A1_TEL	 		, Nil} ) // Telefone			
			//aAdd( aVetor, {"A1_CGC"	, oJson:cpfCnpj	 		, Nil} ) // CNPJ/CPF
			//aAdd( aVetor, {"A1_INSCR"	, oJson:A1_INSCR	 		, Nil} ) // Insc. Estadual
			//aAdd( aVetor, {"A1_INSCRM"	, oJson:A1_INSCRM	 		, Nil} ) // Insc. Municipal
			aAdd( aVetor, {"A1_PAIS"	, Alltrim(substr(oJson:countryId,1,3)) 		, Nil} ) // Pais
			aAdd( aVetor, {"A1_RECISS"	, "2"/*oJson:A1_RECISS*/	 		, Nil} ) // Recolhe ISS
			aAdd( aVetor, {"A1_CODPAIS"	, Alltrim(cPaisBac)/*"01058"*/	 		, Nil} ) // Codigo do Pais	
			//aAdd( aVetor, {"A1_TPESSOA"	, /*oJson:A1_TPESSOA*/	 		, Nil} ) // Tipo Pessoa
			//aAdd( aVetor, {"A1_HPAGE"	, oJson:A1_HPAGE	 		, Nil} ) // Home Page
			//aAdd( aVetor, {"A1_MSBLQL"	, oJson:A1_MSBLQL	 		, Nil} ) // Bloqueado?
			aAdd( aVetor, {"A1_ZENIMP"	, "N"/*oJson:A1_ZENIMP*/	 		, Nil} ) // Controle de gravacao
			//aAdd( aVetor, {"A1_ZENINCL"	, oJson:A1_ZENINCL	 		, Nil} ) 
			aAdd( aVetor, {"A1_ZENCRM"	, oJson:integrationId	 		, Nil} )
			aAdd( aVetor, {"A1_ZENINTE"	, VAL(oJson:integrationId)	 		, Nil} ) // Codigo de integracao CRM 
			aAdd( aVetor, {"A1_INCISS"	, "S"			 		, Nil} ) // ISS no Preço
			aAdd( aVetor, {"A1_RECINSS"	, "N"			 		, Nil} ) // Recolhe INSS
			aAdd( aVetor, {"A1_RECCOFI"	, "S"			 		, Nil} ) // Rec.COFINS
			aAdd( aVetor, {"A1_RECCSLL"	, "S"			 		, Nil} ) // Rec.CSLL
			aAdd( aVetor, {"A1_RECPIS"	, "S"			 		, Nil} ) // Rec.PIS
						
			// -->> Faltou ajustar o gatilho no  A1_SIMPNAC  pra  não  mudar
	 	
			lMsErroAuto    := .F.
			lAutoErrNoFile := .T.
			MSExecAuto( {|x,y| Mata030(x,y)},aVetor,4 ) //3- Inclusão, 4- Alteração, 5- Exclusão
		 		
			If lMsErroAuto
			
				aMsg := GetAutoGRLog()
				aEval(aMsg,{|x| cErrorLog += x + CRLF + CRLF })
				
		 		//+--------------------------------------------+
	 			//| Grava o processamento em uma tabela de LOG |
	 			//+--------------------------------------------+
				U_ZENA010( cCodCli + cCodLoja,;					// Campos Chave
						 "CLIENTE",;							// Rotina executada
						 Date(),;								// Data da execucao
						 Time(),;								// Hora da execucao
					 	 "Erro ao alterar. Verifique o Log.",;	// Mensagem resumida
					 	 cErrorLog,;							// Mensagem detalhada
					 	 "PUT",;								// Tipo de operacao
				 	 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 							// Estrutura Json enviada na requisicao					 	 				
				
				lOK := .F.
				SetRestFault( 8, "Erro ao alterar o cliente. Verifique o Log de Integracao no Protheus. Detalhe: "+cErrorLog )
/*				::SetResponse('{')
				::SetResponse('"errorCode": "8",')
				::SetResponse('"errorMessage": "Erro ao alterar o cliente. Verifique o Log de Integracao no Protheus."')
				::SetResponse('}')*/
		 							
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				cMsg := "Cliente "+ cCodCli +"-"+ cCodLoja + " alterado com sucesso."
				U_ZENA010(cCodCli + cCodLoja,;				// Campos Chave
			 			 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Cliente alterado com sucesso",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "PUT",;							// Tipo de operacao
				 	 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 						// Estrutura Json enviada na requisicao						 

				::SetResponse('{')
				::SetResponse('"errorCode": "9",')
				::SetResponse('"errorMessage": "Cliente alterado com sucesso.",')
				::SetResponse('"protheusId": '+alltrim(cCodCli))
				::SetResponse('}')				
							 									 		
			EndIf
																				
		EndIf
		
	Else
	
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+		
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
		U_ZENA010( "",;								// Campos Chave
				  "CLIENTE",;							// Rotina executada
				  Date(),;							// Data da execucao
				  Time(),;							// Hora da execucao
				  "Nao foi possivel converter o Json",;	// Mensagem resumida
				  cMsg,; 								// Mensagem detalhada
				  "PUT",;								// Tipo de operacao
				  "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				  cBody)	 							// Estrutura Json enviada na requisicao

		lOK := .F.
		SetRestFault( 10, "Nao foi possivel processar a estrutura Json." )				  				  

		/*::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
					 			
	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades no Cadastro de Clientes ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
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
WSMETHOD DELETE WSRECEIVE A1_FILIAL,A1_COD,A1_LOJA WSSERVICE CUSTOMERS

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cA1Fil		:= ""
	Local aVetor		:= {}
	Local oJson
	
	Private lMsErroAuto    := .F.
	Private lAutoErrNoFile := .T.
	
	ConOut("EXECUTANDO DELETE CUSTOMERS")
	ConOUt( ::A1_FILIAL )
	ConOUt( ::A1_COD )
	ConOut( ::A1_LOJA )

	::SetContentType("application/json")	// define o tipo de retorno do método
	
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::A1_FILIAL ) .Or. Empty( ::A1_COD ) .Or. Empty( ::A1_LOJA )
		
		lOK := .F.

		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
 		cMsg := "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros:"
 		cMsg += "A1_FILIAL + A1_COD + A1_LOJA"
 		
		U_ZENA010( "",;									// Campos Chave
				  "CLIENTE",;								// Rotina executada
				  Date(),;								// Data da execucao
				  Time(),;								// Hora da execucao
				  "Parametros necessarios nao informados",;	// Mensagem resumida
				  cMsg,;									// Mensagem detalhada
				  "DELETE",;								// Tipo de operacao
		 	 	  "2",;				                       // Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	  	  "")	 			                       // Estrutura Json enviada na requisicao				  
 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros: A1_FILIAL + A1_COD + A1_LOJA "')
		::SetResponse('}')*/
		SetRestFault( 1, "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros: A1_FILIAL + A1_COD + A1_LOJA" )				
		
	Else
	
		//+------------------------------------------------+
		//| Testa o campo Filial - Compartilhado/Exclusivo |
		//+------------------------------------------------+
		If AllTrim( ::A1_FILIAL ) == "0"
			cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
		Else
			cA1Fil := AllTrim( ::A1_FILIAL )
		EndIf
	
		//+------------------------------+
		//| Verifica se existe o cliente |
		//+------------------------------+	
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( PadR( cA1Fil, TamSX3("A1_FILIAL")[01] ) + ::A1_COD + ::A1_LOJA )
			
			lOK := .F.		
			SetRestFault( 2, "Cliente nao encontrado." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Cliente nao encontrado."')
			::SetResponse('}')*/
		
		 	//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
			cMsg := "Nao foi possivel localizar um cliente com a chave " + cA1Fil +"-"+ ::A1_COD +"-"+ ::A1_LOJA + " a exclusao nao foi realizada."
			 					
			U_ZENA010( cA1Fil + ::A1_COD + ::A1_LOJA,;	// Campos Chave
				 	  "CLIENTE",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  "Cliente nao encontrado",;		// Mensagem resumida
					  cMsg,;							// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
			 	 	  "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	  	  "")	 						// Estrutura Json enviada na requisicao					  
			 					
		EndIf
		 					
	EndIf		
		 							 			 							 	
	If lOK// Se estiver tudo OK com as validacoes
	
		aAdd( aVetor, {"A1_FILIAL"	, cA1Fil		, Nil } ) // Filial
		aAdd( aVetor, {"A1_COD"   	, ::A1_COD	, Nil } ) // Codigo
		aAdd( aVetor, {"A1_LOJA"	, ::A1_LOJA	, Nil } ) // Loja
	 	
		lMsErroAuto    := .F.
		lAutoErrNoFile := .T.
		MSExecAuto( {|x,y| Mata030(x,y)},aVetor,5 ) //3- Inclusão, 4- Alteração, 5- Exclusão
	 		
		If lMsErroAuto
			
			aMsg := GetAutoGRLog()
			aEval(aMsg,{|x| cErrorLog += x + CRLF + CRLF })
		 		
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Erro na exclusao do cliente. Verifique o Log de Integracao do Protheus. Detalhe: "+ cErrorLog
			U_ZENA010( cA1Fil + ::A1_COD + ::A1_LOJA,;	// Campos Chave
					  "CLIENTE",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  cMsg,;							// Mensagem resumida
					  cErrorLog,;						// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
				 	  "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  "")	 						// Estrutura Json enviada na requisicao					  
					  
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Erro na exclusao do cliente. Verifique o Log de Integracao do Protheus."')
			::SetResponse('}')*/
			lOK := .F.
			SetRestFault( 3, "Erro na exclusao do cliente. Verifique o Log de Integracao do Protheus." )				
				
		Else

			//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
			cMsg := "Cliente " + cA1Fil + ::A1_COD + ::A1_LOJA + " excluido com sucesso."
			U_ZENA010( cA1Fil + ::A1_COD + ::A1_LOJA,;	// Campos Chave
					  "CLIENTE",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  "Cliente excluido com sucesso",;	// Mensagem resumida
					  cMsg,;							// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
				 	  "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  "")	 						// Estrutura Json enviada na requisicao					  
		 						
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Cliente excluido com sucesso."')
			::SetResponse('}')						
		 		
		EndIf
		
	EndIf
	
Return( lOK )

													
Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 
