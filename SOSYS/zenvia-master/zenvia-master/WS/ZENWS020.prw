#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS020 ³ Autor ³ Denis Rodrigues     ³ Data ³ 11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico Web service para integracao do Protheus com o CRM1 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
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
WSRESTFUL ZENFORNECEDOR DESCRIPTION "API para Integração do Cadastro de Fornecedores do Protheus."

	WSMETHOD GET  	DESCRIPTION "Lista entidades do Cadastros de Fornecedores do Protheus."	WSSYNTAX "/[codForn]/[codloja]"
	WSMETHOD POST 	DESCRIPTION "Insere entidades do Cadastro de Fornecedores do Protheus."	WSSYNTAX "/"	
	WSMETHOD PUT  	DESCRIPTION "Altera entidades do Cadastro de Fornecedores do Protheus."	WSSYNTAX "/"	
	WSMETHOD DELETE	DESCRIPTION "Exclui entidades do Cadastro de Fornecedores do Protheus." 	WSSYNTAX "/[codforn]/[codloja]"	
 
END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem do Cadastro do Fornecedor do Protheus ³±±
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
WSMETHOD GET WSRECEIVE NULLPARAM WSSERVICE ZENFORNECEDOR

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg	:= ""
	Local nX		:= 0
	Local lOK		:= .T.
	 
	::SetContentType("application/json")	// define o tipo de retorno do método

	ConOut("EXECUTANDO METODO GET FORNECEDOR")
	 
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Len( ::aURLParms ) = 0
	
		lOK	:= .F.
		cMsg := "Nao foi informado nenhum parametro."
		
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
 		U_ZENA010("",;			// Campos Chave
				 "FORNECEDOR",;	// Rotina executada
				 Date(),;			// Data da execucao
				 Time(),;			// Hora da execucao
				 cMsg,;			// Mensagem resumida
				 cMsg,;			// Mensagem detalhada
				 "GET",;			// Tipo de operacao
				 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 "")	 			// Estrutura Json enviada na requisicao				 
 									
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')*/		
		SetRestFault( 1, "Nao foi informado nenhum parametro." )
		
	EndIf
	
	If lOK// Se as validacoes acima estiverem OK
			
	  	cQuery := " SELECT A2_COD,"
	  	cQuery += "        A2_LOJA,"
	  	cQuery += "        A2_NOME,"
	  	cQuery += "        A2_NREDUZ,"
	  	cQuery += "        A2_END,"	  	
	  	cQuery += "        A2_EST,"
	  	cQuery += "        A2_MUN,"
	  	cQuery += "        A2_TIPO,"
	  	cQuery += "        A2_ZENIMP"
		cQuery += " FROM "+RetSQLName("SA2")
		cQuery += " WHERE A2_FILIAL = '"+ xFilial("SA2") +"'"
		  	
	  	If Len( ::aURLParms ) > 1
	  	
	  		cQuery += " AND A2_COD  = '"+ Upper( ::aURLParms[1] )+"'"
	  		cQuery += " AND A2_LOJA = '"+ Upper( ::aURLParms[2] )+"'"
	  		
	  	EndIf
		  	
		cQuery += "	AND A2_ZENIMP = 'N' "
		cQuery += "	AND A2_MSBLQL = '2' "		
	  	cQuery += "	AND D_E_L_E_T_<>'*'"
	  	cQuery += " ORDER BY A2_COD"
  		cQuery := ChangeQuery( cQuery )
	  	dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
		
			::SetResponse('[')
	  		  		
		  	While ( cAliasT )->( !EOF() )
		  		
				If nX >= 1
		   			::SetResponse(',')
		    		EndIf
		    		
				::SetResponse('{"A2_COD":'		+ CHR(34)	+ ( cAliasT )->A2_COD				+ CHR(34)	+;
			    				',"A2_LOJA":'		+ CHR(34)	+ ( cAliasT )->A2_LOJA				+ CHR(34)	+;
				    			',"A2_NOME":'		+ CHR(34)	+ AllTrim( ( cAliasT )->A2_NOME )	+ CHR(34)	+;
				    			',"A2_NREDUZ":'	+ CHR(34)	+ AllTrim( ( cAliasT )->A2_NREDUZ )	+ CHR(34)	+;
				    			',"A2_END":'		+ CHR(34)	+ AllTrim( ( cAliasT )->A2_END )	+ CHR(34)	+;
				    			',"A2_EST":'		+ CHR(34)	+ ( cAliasT )->A2_EST				+ CHR(34)	+;
				    			',"A2_MUN":'		+ CHR(34)	+ AllTrim( ( cAliasT )->A2_MUN )	+ CHR(34)	+;
							',"A2_TIPO":'		+ CHR(34)	+ ( cAliasT )->A2_TIPO				+ CHR(34)	+;	    					  			    	          	
			    	          	',"A2_ZENIMP":'	+ CHR(34)	+ ( cAliasT )->A2_ZENIMP			+ CHR(34)	+ '}')
			    	
			   nX++
			    	
				( cAliasT )->( dbSkip() )
		  			
			EndDo
	  	
			::SetResponse(']')
	  		
	  		( cAliasT )->( dbCloseArea() )
	  	
	  	Else
	  	
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Nenhum fornecedor a ser exibido."')
			::SetResponse('}')*/
			lOK := .F.
			SetRestFault( 3, "Nenhum fornecedor a ser exibido." )			

			cMsg := "Nao existem fornecedores para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de fornecedores esta vazia." + CRLF
			cMsg += " - Os registros estao marcados como enviado A2_ZENIMP = 'S'" + CRLF
			cMsg += " - Os fornecedores estao bloqueados. A2_MSBLQL = 1" + CRLF
			
	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
	 		U_ZENA010("",;								// Campos Chave
 					 "FORNECEDOR",;						// Rotina executada
 					 Date(),;								// Data da execucao
 					 Time(),;								// Hora da execucao
 					 "Nenhum fornecedor a ser listado.",;	// Mensagem resumida
 					 cMsg,;								// Mensagem detalhada
 					 "GET",;								// Tipo de operacao
				 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")	 								// Estrutura Json enviada na requisicao 					 			
			
	  	EndIf
  	
  	EndIf			

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Cadastro Fornecedores ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENFORNECEDOR

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog	:= ""
	Local cA2Fil		:= ""
	Local aVetor		:= {}
	Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO POST FORNECEDOR")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto

		//+-------------------------------------------+
		//| Verifica se existe o codigo do Fornecedor |
		//+-------------------------------------------+		
		dbSelectArea("SA2")
		dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
		If dbSeek( xFilial("SA2") + oJson:A2_COD + oJson:A2_LOJA )
						
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Ja existe um registro com a chave informada (" + oJson:A2_COD + "-" + oJson:A2_LOJA + "). O POST foi cancelado."
		 	U_ZENA010(AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 				 "FORNECEDOR",;									// Rotina executada
	 				 Date(),;											// Data da execucao
	 				 Time(),;											// Hora da execucao
	 				 "Fornecedor ja consta no cadastro",;				// Mensagem resumida
	 				 cMsg,;											// Mensagem detalhada
	 				 "POST",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao	 				 

			lOK := .F.
			SetRestFault( 1, "Fornecedor ja cadastrado." )			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Fornecedor ja cadastrado."')
			::SetResponse('}')*/					 				 			
			
		EndIf
		
		//+---------------------------------------------------------------+
		//| Valida se os campos Razao Social e Fantasia estao preenchidos |
		//+---------------------------------------------------------------+
		If Empty( oJson:A2_NOME ) .Or. Empty( oJson:A2_NREDUZ ) .Or. Empty( oJson:A2_END )
		
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Razao Social, Nome Fantasia ou Endereco nao informados."
		 	U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 				 "FORNECEDOR",;									// Rotina executada
	 				 Date(),;											// Data da execucao
	 				 Time(),;											// Hora da execucao
	 				 "Campos Vazios",;									// Mensagem resumida
	 				 cMsg,;											// Mensagem detalhada
	 				 "POST",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao	 				 

			lOK := .F.
			SetRestFault( 2, "Razao Social, Nome Fantasia ou Endereco nao informados." )			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
			::SetResponse('}')*/						
			
		EndIf	 
		

		//+-----------------------------+
		//| Valida se o estado e valido |
		//+-----------------------------+
		dbSelectArea("SX5")
		dbSetOrder(1)//X5_TABELA+X5_CHAVE
		If !dbSeek( xFilial("SX5") + "12" + oJson:A2_EST )
		
			cMsg := "O Estado informado na estrutura esta invalido."
			U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
					 "FORNECEDOR",;									// Rotina executada
					 Date(),;											// Data da execucao
					 Time(),;											// Hora da execucao
					 "Estado informado invalido",;						// Mensagem resumida
					 cMsg,;											// Mensagem detalhada
					 "POST",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao					 
									
			lOK := .F.
			SetRestFault( 3, "Estado informado invalido." )			
/*			::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Estado informado invalido."')
			::SetResponse('}')*/
		
		EndIf			

		//+----------------------------+
		//| Valida o nome do municipio |
		//+----------------------------+
		dbSelectArea("CC2")
		dbSetOrder(2)//CC2_FILIAL+CC2_CC2_MUN
		If !dbSeek( xFilial("CC2") + Upper( FwNoAccent( DecodeUTF8( oJson:A2_MUN ) ) ) )
						
			cMsg := "Nome do municipio nao encontrado na tabela de municipios."
			U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
					 "FORNECEDOR",;									// Rotina executada
					 Date(),;											// Data da execucao
					 Time(),;											// Hora da execucao
					 "Municipio invalido",;							// Mensagem resumida
					 cMsg,;											// Mensagem detalhada
					 "POST",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			SetRestFault( 4, "Municipio informado invalido." )			
/*			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Municipio informado invalido."')
			::SetResponse('}')*/										 						 
	 		
	 	EndIf		
	 	
		//+-----------------------------------+
		//| Valida o campo tipo do fornecedor |
		//+-----------------------------------+
		If !AllTrim( oJson:A2_TIPO ) $ "FJX"
		
			cMsg := "A informacao do campo tipo do fornecedor esta invalida."
			U_ZENA010(AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
					 "FORNECEDOR",;									// Rotina executada
					 Date(),;											// Data da execucao
					 Time(),;											// Hora da execucao
					 "Tipo Fornecedor invalido",;						// Mensagem resumida
					 cMsg,;											// Mensagem detalhada
					 "POST",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			SetRestFault( 5, "O Tipo Fornecedor invalido." )			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "5",')
			::SetResponse('"errorMessage": "O Tipo Fornecedor invalido."')
			::SetResponse('}')*/
		
		EndIf	 	
				
		If lOK
							
			aAdd( aVetor, {"A2_COD"	, oJson:A2_COD	, Nil} ) // Codigo
	 		aAdd( aVetor, {"A2_LOJA"	, oJson:A2_LOJA  	, Nil} ) // Loja				 				 
	 		aAdd( aVetor, {"A2_NOME"	, oJson:A2_NOME	, Nil} ) // Nome				 
	 		aAdd( aVetor, {"A2_NREDUZ"	, oJson:A2_NREDUZ	, Nil} ) // Nome Reduz.
			aAdd( aVetor, {"A2_END"	, oJson:A2_END	, Nil} ) // Endereco
			aAdd( aVetor, {"A2_EST"	, oJson:A2_EST	, Nil} ) // Estado		 						 				
			aAdd( aVetor, {"A2_TIPO"	, oJson:A2_TIPO	, Nil} ) // Tipo				
	 		aAdd( aVetor, {"A2_ZENIMP"	, oJson:A2_ZENIMP	, Nil} ) // Controle de gravacao
		 	
	 		lMsErroAuto    := .F.    
			lAutoErrNoFile := .T.
	 		MSExecAuto( {|x,y| Mata020(x,y)},aVetor,3 ) //3- Inclusão, 4- Alteração, 5- Exclusão
		 		
			If lMsErroAuto	
				
		 		aMsg := GetAutoGRLog()
		 		aEval(aMsg,{|x| cErrorLog += x + CRLF })
			 		
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+		 	
		 		cMsg :="Erro ao incluir. Verifique o Log de Integracao."
		 		U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 					 "FORNECEDOR",;									// Rotina executada
	 					 Date(),;											// Data da execucao
	 					 Time(),;											// Hora da execucao
	 					 cMsg,;											// Mensagem resumida
	 					 cErrorLog,;										// Mensagem detalhada
	 					 "POST",;											// Tipo de operacao
				 	 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 										// Estrutura Json enviada na requisicao	 					 
				
				/*::SetResponse('{')
				::SetResponse('"errorCode": "6",')
				::SetResponse('"errorMessage": "Erro ao incluir o fornecedor. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				lOK := .F.
				SetRestFault( 6, "Erro ao incluir o fornecedor. Verifique o Log de Integracao do Protheus." )				
			Else
	
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Fornecedor "+ oJson:A2_COD +"-"+ oJson:A2_LOJA + " incluido com sucesso."
		 		U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 				 	 "FORNECEDOR",;									// Rotina executada
	 					 Date(),;											// Data da execucao
	 					 Time(),;											// Hora da execucao
	 					 "Fornecedor incluido com sucesso",;					// Mensagem resumida
	 					 cMsg,; 											// Mensagem detalhada
	 					 "POST",;											// Tipo de operacao
				 	 	 "1",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 										// Estrutura Json enviada na requisicao
				 	 	 	 					 
				//+-------------------------------------------------+
				//|Se filial compartilhada retorna 0 senao a filial |                                 
				//+-------------------------------------------------+
				If Empty( SA2->A2_FILIAL )
					cA2Fil := "0"
				Else
					cA2Fil := SA2->A2_FILIAL
				EndIf				 	 	 	 					 
		 												 	
				::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Fornecedor incluido com sucesso.",')
				::SetResponse('"id_protheus": ' + CHR(34) + cA2Fil  + "|" + SA2->A2_COD + " | " + SA2->A2_LOJA + CHR(34))
				::SetResponse('}')						 	
			 		
			EndIf	 		
								
		EndIf
	
	Else
	
		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura jSon em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
 		U_ZENA010("",;								// Campos Chave
				 "FORNECEDOR",;						// Rotina executada
				 Date(),;								// Data da execucao
				 Time(),;								// Hora da execucao
				 "Nao foi possivel converter o Json",;	// Mensagem resumida
				 cMsg,; 								// Mensagem detalhada
				 "POST",;								// Tipo de operacao
				 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 							// Estrutura Json enviada na requisicao				 
 						
 		SetRestFault( 8, "Nao foi possivel processar a estrutura Json." )
		/*::SetResponse('{')
		::SetResponse('"errorCode": "8",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/		
			
	EndIf
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   12/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro Fornecedores³±±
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENFORNECEDOR

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog	:= ""
	Local aVetor		:= {}
	Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT FORNECEDOR")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
	 
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura Json para objeto
	
		//+--------------------------------------------+
		//| Verifica se existe o Fornecedor no sistema |
		//+--------------------------------------------+	
		dbSelectArea("SA2")
		dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
		If !dbSeek( xFilial("SA2") + oJson:A2_COD + oJson:A2_LOJA )
		
			lOK := .F.
			SetRestFault( 8, "Fornecedor nao encontrado." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "8",')
			::SetResponse('"errorMessage": "Fornecedor nao encontrado."')
			::SetResponse('}')*/
		
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
			cMsg :=  "Nao foi possivel localizar o fornecedor com a chave "+ oJson:A2_COD +"-"+ oJson:A2_LOJA +;
						" a alteracao nao foi realizada."
			U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
					 "FORNECEDOR",;									// Rotina executada
					 Date(),;											// Data da execucao
					 Time(),;											// Hora da execucao
					 "Fornecedor nao encontrado",;						// Mensagem resumida
					 cMsg,;									 		// Mensagem detalhada
					 "PUT",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao					 
		
		EndIf
		
		//+---------------------------------------------------------------+
		//| Valida se os campos Razao Social e Fantasia estao preenchidos |
		//+---------------------------------------------------------------+
		If Empty( oJson:A2_NOME ) .Or. Empty( oJson:A2_NREDUZ ) .Or. Empty( oJson:A2_END )
		
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Razao Social, Nome Fantasia ou Endereco nao informados."
		 	U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 				 "FORNECEDOR",;									// Rotina executada
	 				 Date(),;											// Data da execucao
	 				 Time(),;											// Hora da execucao
	 				 "Campos Vazios",;									// Mensagem resumida
	 				 cMsg,;											// Mensagem detalhada
	 				 "PUT",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao	 				 

			lOK := .F.
			SetRestFault( 2, "Razao Social, Nome Fantasia ou Endereco nao informados." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
			::SetResponse('}')*/						
			
		EndIf	 
		
		//+-----------------------------+
		//| Valida se o estado e valido |
		//+-----------------------------+
		dbSelectArea("SX5")
		dbSetOrder(1)//X5_TABELA+X5_CHAVE
		If !dbSeek( xFilial("SX5") + "12" + oJson:A2_EST )
		
			cMsg := "O Estado informado na estrutura esta invalido."
			U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
					 "FORNECEDOR",;									// Rotina executada
					 Date(),;											// Data da execucao
					 Time(),;											// Hora da execucao
					 "Estado informado invalido",;						// Mensagem resumida
					 cMsg,;											// Mensagem detalhada
					 "PUT",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao					 
									
			lOK := .F.
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Estado informado invalido."')
			::SetResponse('}')*/
			SetRestFault( 2, "Razao Social, Nome Fantasia ou Endereco nao informados." )			
		
		EndIf			
	 	
		//+-----------------------------------+
		//| Valida o campo tipo do fornecedor |
		//+-----------------------------------+
		If !AllTrim( oJson:A2_TIPO ) $ "FJX"
		
			cMsg := "A informacao do campo tipo do fornecedor esta invalida."
			U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
					 "FORNECEDOR",;									// Rotina executada
					 Date(),;											// Data da execucao
					 Time(),;											// Hora da execucao
					 "Tipo Fornecedor invalido",;						// Mensagem resumida
					 cMsg,;											// Mensagem detalhada
					 "PUT",;											// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 										// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			/*::SetResponse('{')
			::SetResponse('"errorCode": "5",')
			::SetResponse('"errorMessage": "O Tipo Fornecedor invalido."')
			::SetResponse('}')*/
			SetRestFault( 5, "O Tipo do Fornecedor invalido." )				
		
		EndIf
	
		If lOK
							
			aAdd( aVetor, {"A2_COD"	, oJson:A2_COD		,Nil} ) // Codigo
	 		aAdd( aVetor, {"A2_LOJA"	, oJson:A2_LOJA  		,Nil} ) // Loja				 				 
	 		aAdd( aVetor, {"A2_NOME"	, oJson:A2_NOME		,Nil} ) // Nome				 
	 		aAdd( aVetor, {"A2_NREDUZ"	, oJson:A2_NREDUZ		,Nil} ) // Nome Reduz.
			aAdd( aVetor, {"A2_END"	, oJson:A2_END		,Nil} ) // Endereco
			aAdd( aVetor, {"A2_EST"	, oJson:A2_EST		,Nil} ) // Estado		 						 				
			aAdd( aVetor, {"A2_TIPO"	, oJson:A2_TIPO		,Nil} ) // Tipo				
	 		aAdd( aVetor, {"A2_ZENIMP"	, oJson:A2_ZENIMP		,Nil} ) // Controle de gravacao
		 	
	 		lMsErroAuto    := .F.    
			lAutoErrNoFile := .T.
	 		MSExecAuto( {|x,y| Mata020(x,y)},aVetor,4 ) //3- Inclusão, 4- Alteração, 5- Exclusão
		 		
			If lMsErroAuto	
			
		 		aMsg := GetAutoGRLog()
		 		aEval(aMsg,{|x| cErrorLog += x + CRLF })
			 		
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 					"FORNECEDOR",;									// Rotina executada
	 					Date(),;											// Data da execucao
	 					Time(),;											// Hora da execucao
	 					"Erro ao alterar. Verifique o Log integracao.",;		// Mensagem resumida
	 					cErrorLog,;										// Mensagem detalhada
	 					"PUT",;											// Tipo de operacao
				 	 	"2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	cBody)	 										// Estrutura Json enviada na requisicao	 					
				
				/*::SetResponse('{')
				::SetResponse('"errorCode": "6",')
				::SetResponse('"errorMessage": "Erro ao alterar o fornecedor. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				SetRestFault( 6, "Erro ao alterar o fornecedor. Verifique o Log de Integracao do Protheus." )
								 		
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Fornecedor "+ oJson:A2_COD +"-"+ oJson:A2_LOJA + " alterado com sucesso."
		 		U_ZENA010( AllTrim( oJson:A2_COD ) + AllTrim( oJson:A2_LOJA ),;	// Campos Chave
	 					 "FORNECEDOR",;									// Rotina executada
	 					 Date(),;											// Data da execucao
	 					 Time(),;											// Hora da execucao
	 					 "Fornecedor alterado com sucesso",;					// Mensagem resumida
	 					 cMsg,;											// Mensagem detalhada
	 					 "PUT",;											// Tipo de operacao
				 	 	 "1",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 										// Estrutura Json enviada na requisicao	 					 

				::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Fornecedor alterado com sucesso."')
				::SetResponse('}')
							 								 				 		
			 EndIf		
	
		EndIf
		
	Else
		
		/*::SetResponse('{')
		::SetResponse('"errorCode": "8",')
		::SetResponse('"errorMessage": "Não foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
		lOK := .F.
		SetRestFault( 8, "Nao foi possivel processar a estrutura Json." )		

		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+	
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
 		U_ZENA010("",;								// Campos Chave
	 			 "FORNECEDOR",;						// Rotina executada
				 Date(),;								// Data da execucao
				 Time(),;								// Hora da execucao
				 "Nao foi possivel converter o Json",;	// Mensagem resumida
				 cMsg,; 								// Mensagem detalhada
				 "PUT",;								// Tipo de operacao	
				 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 							// Estrutura Json enviada na requisicao				 					
		
	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³12/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades no Cadastro Fornecedores ³±±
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
WSMETHOD DELETE WSRECEIVE NULLPARAM WSSERVICE ZENFORNECEDOR

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local aVetor		:= {}
	Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO DELETE FORNECEDOR")

	::SetContentType("application/json")	// define o tipo de retorno do método

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Len( ::aURLParms ) = 0
		
		lOK := .F.
		cMsg := "Nao foi informado nenhum parametro."
 		U_ZENA010("",;			// Campos Chave
				 "FORNECEDOR",;	// Rotina executada
				 Date(),;			// Data da execucao
				 Time(),;			// Hora da execucao
				 cMsg,;			// Mensagem resumida
				 cMsg,;			// Mensagem detalhada
				 "DELETE",;		// Tipo de operacao
			 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	 "")		 		// Estrutura Json enviada na requisicao				 
 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')*/
		SetRestFault( 1, "Nao foi informado nenhum parametro." )				

	Else

		//+---------------------------------+
		//| Verifica se existe o fornecedor |
		//+---------------------------------+ 	
		dbSelectArea("SA2")
		dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
		If !dbSeek( xFilial("SA2") + ::aURLParms[1] + ::aURLParms[2] )
		
			lOK := .F.
			SetRestFault( 2, "Fornecedor nao encontrado." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Fornecedor nao encontrado."')
			::SetResponse('}')*/			
		
			//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	cMsg := "Nao foi possivel localizar um fornecedor com a chave "+ ::aURLParms[1] +"-"+ ::aURLParms[2] +;
		 			  " a exclusao nao foi realizada."
		 					
		 	U_ZENA010(::aURLParms[1] + ::aURLParms[2],;	// Campos Chave
	 				 "FORNECEDOR",;					// Rotina executada
	 				 Date(),;							// Data da execucao
	 				 Time(),;							// Hora da execucao
	 				 "Fornecedor nao encontrado",;		// Mensagem resumida
	 				 cMsg,;							// Mensagem detalhada
	 				 "DELETE",;						// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 						// Estrutura Json enviada na requisicao	 				 
		
		EndIf
						
	EndIf

	If lOK// Se estiver tudo OK nas validacoes acima
	
		aAdd( aVetor, {"A2_COD" , ::aURLParms[1]	,Nil} ) // Codigo
		aAdd( aVetor, {"A2_LOJA", ::aURLParms[2]	,Nil} ) // Loja				 
		 	
		lMsErroAuto    := .F.    
		lAutoErrNoFile := .T.
		MSExecAuto( {|x,y| Mata020(x,y)},aVetor,5 ) //3- Inclusão, 4- Alteração, 5- Exclusão
					
		If lMsErroAuto	
			
			aMsg := GetAutoGRLog()
			aEval(aMsg,{|x| cErrorLog += x + CRLF })
			 	
		 	//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	cMsg := "Erro ao excluir. Verifique o Log de Integracao."
		 	U_ZENA010(::aURLParms[1] + ::aURLParms[2],;	// Campos Chave
	 				 "FORNECEDOR",;					// Rotina executada
	 				 Date(),;							// Data da execucao
	 				 Time(),;							// Hora da execucao
	 				 cMsg,;							// Mensagem resumida
	 				 cErrorLog,;						// Mensagem detalhada
	 				 "DELETE",;						// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 						// Estrutura Json enviada na requisicao	 				 

			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Erro na exclusao do Fornecedor. Verifique o Log de Integracao do Protheus."')
			::SetResponse('}')*/
			lOK := .F.
			SetRestFault( 3, "Erro na exclusao do Fornecedor. Verifique o Log de Integracao do Protheus." )			
			
		Else
	
			//+--------------------------------------------+
			//| Grava o processamento em uma tabela de LOG |
			//+--------------------------------------------+
		 	cMsg := "Fornecedor "+ ::aURLParms[1] +"-"+ ::aURLParms[2] + " excluido com sucesso."
		 	U_ZENA010(::aURLParms[1] + ::aURLParms[2],;	// Campos Chave
	 				 "FORNECEDOR",;					// Rotina executada
	 				 Date(),;							// Data da execucao
	 				 Time(),;							// Hora da execucao
	 				 "Fornecedor excluido com sucesso",;	// Mensagem resumida
	 				 cMsg,;							// Mensagem detalhada
	 				 "DELETE",;						// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 						// Estrutura Json enviada na requisicao	 				 

			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Fornecedor excluido com sucesso."')
			::SetResponse('}')		 				 
			 											
		EndIf			 						
		 								
	EndIf	
	
Return( lOK )