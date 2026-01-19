#Include 'Totvs.ch'
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS050 ³ Autor ³ William Gasparetto  ³ Data ³ 25/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄ´±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENCONTAPAGAR DESCRIPTION "API para Integração do Contas a Pagar do Protheus."

	WSMETHOD GET  	DESCRIPTION "Lista entidades do Contas a Pagar do Protheus."		WSSYNTAX "/[prefixo]/[titulo]/[parcela]/[tipo]"
	WSMETHOD POST 	DESCRIPTION "Insere entidades no Contas a Pagar do Protheus."		WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades no Contas a Pagar do Protheus." 	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades no Contas a Pagar do Protheus." 	WSSYNTAX "/[prefixo]/[titulo]/[parcela]/[tipo]"

END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ William Gasparetto ³ Data ³25/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem dos Titulos Contas a Pagar            ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD GET WSRECEIVE NULLPARAM WSSERVICE ZENCONTAPAGAR

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg	:= ""
	Local nX		:= 0
	Local lOK		:= .T.

	::SetContentType("application/json")	// define o tipo de retorno do método

	ConOut("EXECUTANDO METODO GET CONTAS A PAGAR")

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Len( ::aURLParms ) = 0

		cMsg := "Nao foi informado nenhum parametro."
		lOK	:= .F.

		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		U_ZENA010("",;		// Campos Chave
				 "PAGAR",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
		 	 	 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 "")	 		// Estrutura Json enviada na requisicao				 

		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')*/
		SetRestFault( 1, "Nao foi informado nenhum parametro." )

	Else

		//+------------------------------------------------+
		//| Testa de todos os parametros foram preenchidos |
		//+------------------------------------------------+
		If !Len( ::aURLParms ) == 4 .And. !AllTrim( ::aURLParms[1] ) == "0"

			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Algum dos parametros esta vazio, favor verificar."')
			::SetResponse('}')*/
			SetRestFault( 4, "Algum dos parametros esta vazio, favor verificar." )			
			
			lOK := .F.

			U_ZENA010("",;										// Campos Chave
 					 "PAGAR",;									// Rotina executada
 					 Date(),;										// Data da execucao
 					 Time(),;										// Hora da execucao
 					 "Parâmetro vazio.",;							// Mensagem resumida
					 "Alguns dos parâmetros passados está vazio.",;	// Mensagem detalhada
 					 "GET",;										// Tipo de operacao
		 	 	 	 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 	 "")	 										// Estrutura Json enviada na requisicao 					 
		EndIf

	EndIf

	If lOK// Se todas as validacoes acima estiverem OK

		cQuery := " SELECT E2_PREFIXO, "
      	cQuery += "        E2_TIPO,"
		cQuery += "        E2_FORNECE,"
		cQuery += "        E2_LOJA,"
		cQuery += "        E2_NUM,"
		cQuery += "        E2_VALOR,"
		cQuery += "        E2_EMISSAO,"
		cQuery += "        E2_VENCTO,"
		cQuery += "        E2_VENCREA,"
		cQuery += "        E2_NATUREZ,"
		cQuery += "        E2_PARCELA"
		cQuery += " FROM " + RetSQLName("SE2")
		cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"

		//+----------------------------+
		//| Lista um titulo especifico |
		//+----------------------------+
	  	If !AllTrim( ::aURLParms[1] ) == "0"

	  		cQuery += "	AND E2_PREFIXO	= '"+ ::aURLParms[1] +"'"
	  		cQuery += "	AND E2_NUM		= '"+ ::aURLParms[2] +"'"
	  		cQuery += "	AND E2_PARCELA 	= '"+ Iif( AllTrim( ::aURLParms[3] ) == "0" , "" , ::aURLParms[3] ) +"'"
	  		cQuery += "	AND E2_TIPO 		= '"+ ::aURLParms[4] +"'"

	  	EndIf

  		cQuery += "   AND D_E_L_E_T_<>'*'"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )

			::SetResponse('[')

			While ( cAliasT )->( !EOF() )

				If nX >= 1
			      	::SetResponse(',')
		    		EndIf

				::SetResponse(	'{"E2_NUM":'		+ CHR(34)	+ ( cAliasT )->E2_NUM					+ CHR(34)	+;
					    			',"E2_PREFIXO":'	+ CHR(34)	+ ( cAliasT )->E2_PREFIXO				+ CHR(34)	+;
					    			',"E2_TIPO":'		+ CHR(34)	+ AllTrim( ( cAliasT )->E2_TIPO )		+ CHR(34)	+;
				   	 			',"E2_FORNECE":'	+ CHR(34)	+ AllTrim( ( cAliasT )->E2_FORNECE)		+ CHR(34)	+;
				    				',"E2_LOJA":'		+ CHR(34)	+ AllTrim( ( cAliasT )->E2_LOJA )		+ CHR(34)	+;
				    				',"E2_VALOR":'	+ CHR(34)	+ cValToChar( ( cAliasT )->E2_VALOR )	+ CHR(34)	+;
				    				',"E2_EMISSAO":'	+ CHR(34)	+ DtoC(StoD( ( cAliasT )->E2_EMISSAO ))  + CHR(34)	+;
								',"E2_VENCTO":'	+ CHR(34)	+ DtoC(StoD( ( cAliasT )->E2_VENCTO ))	+ CHR(34)	+;
					    	         ',"E2_VENCREA":'	+ CHR(34)	+ DtoC(StoD( ( cAliasT )->E2_VENCREA ))	+ CHR(34)	+;
					    	         ',"E2_NATUREZ":'	+ CHR(34)	+ ( cAliasT )->E2_NATUREZ				+ CHR(34)	+;
					    	         ',"E2_PARCELA":'	+ CHR(34)	+ ( cAliasT )->E2_PARCELA				+ CHR(34)	+ '}')

				nX++

				( cAliasT )->( dbSkip() )

			EndDo

		  	::SetResponse(']')

		  	( cAliasT )->( dbCloseArea() )

		Else
						
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Nenhum titulo a ser listado."')
			::SetResponse('}')*/
			SetRestFault( 3, "Nenhum titulo a ser listado." )					

			cMsg := "Nao existem titulos a serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de Contas a Pagar esta vazia." + CRLF
			cMsg += " - Algum dos parâmetros passados é inválido." + CRLF
			cMsg += " - Os registros estao marcados como enviado E2_ZENIMP = 'S'" + CRLF

			//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
	 		U_ZENA010("",;							// Campos Chave
 					 "PAGAR",;						// Rotina executada
 					 Date(),;							// Data da execucao
 					 Time(),;							// Hora da execucao
 					 "Nenhum titulo a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
 					 "GET",;							// Tipo de operacao
		 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 	 "")	 							// Estrutura Json enviada na requisicao 					 

		EndIf //( cAliasT )->( !EOF() )

  	EndIf //lOk

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ William Gasparetto³ Data ³25/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Contas a Pagar        ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENCONTAPAGAR

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog	:= ""
	Local cSeek		:= ""
	Local cNumParc	:= ""
	Local cE2Fil		:= ""
	Local aVetor		:= {}
	Local aTeste		:= {}
	Local oJson

	Private lMsErroAuto := .F.

	ConOut("EXECUTANDO POST CONTAS A PAGAR")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método

	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto

		aTeste := WS050VAL(oJson)
		If aTeste[1] //Função que valida os campos obrigatórios

			//+--------------------------------------+
			//| Valida se o titulo existe no sistema |
			//+--------------------------------------+
			cSeek := PadR( oJson:E2_PREFIXO, TamSX3("E2_PREFIXO")[01] )
			cSeek += PadR( oJson:E2_NUM, TamSX3("E2_NUM")[01] )
			cSeek += PadR( oJson:E2_PARCELA, TamSX3("E2_PARCELA")[01] )
			cSeek += PadR( oJson:E2_TIPO, TamSX3("E2_TIPO")[01] )

			dbSelectArea("SE2")
			dbSetOrder(1)//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
			If dbSeek( xFilial("SE2") + cSeek )

				lOK := .F.

				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Ja existe um registro com a chave informada (" + oJson:E2_PREFIXO + "-" + oJson:E2_NUM + "-" + oJson:E2_PARCELA + "-" + oJson:E2_TIPO + "). O POST foi cancelado."
		 		U_ZENA010( oJson:E2_PREFIXO + oJson:E2_NUM + oJson:E2_PARCELA + oJson:E2_TIPO,;	// Campos Chave
	 					 "PAGAR",;														// Rotina executada
	 					 Date(),;															// Data da execucao
	 					 Time(),;															// Hora da execucao
	 					 "Titulo ja consta no sistema",;									// Mensagem resumida
	 					 cMsg,;															// Mensagem detalhada
	 				 	 "POST",;															// Tipo de operacao
		 	 	 		 "2",;															// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 		 cBody)	 														// Estrutura Json enviada na requisicao	 					 

				/*::SetResponse('{')
				::SetResponse('"errorCode": "1",')
				::SetResponse('"errorMessage": "Titulo ja cadastrado."')
				::SetResponse('}')*/
				SetRestFault( 1, "Titulo ja cadastrado." )				

			Else

				If AllTrim( oJson:E2_PARCELA ) == "0"
					cNumParc := Space( TamSX3("E2_PARCELA")[01] )
				Else
					cNumParc := PadR( oJson:E2_PARCELA, TamSX3("E2_PARCELA")[01] )
				EndIf

				aAdd( aVetor, { "E2_PREFIXO"	, oJson:E2_PREFIXO			, NIL } )
		        	aAdd( aVetor, { "E2_NUM"    	, oJson:E2_NUM			, NIL } )
		        	aAdd( aVetor, { "E2_PARCELA"  	, cNumParc				, NIL } )
		        	aAdd( aVetor, { "E2_TIPO"   	, oJson:E2_TIPO			, NIL } )
		        	aAdd( aVetor, { "E2_NATUREZ"	, oJson:E2_NATUREZ			, NIL } )
		        	aAdd( aVetor, { "E2_FORNECE"	, oJson:E2_FORNECE			, NIL } )
		        	aAdd( aVetor, { "E2_LOJA"		, oJson:E2_LOJA			, NIL } )
		        	aAdd( aVetor, { "E2_EMISSAO"	, CtoD( oJson:E2_EMISSAO )	, NIL } )
		    		aAdd( aVetor, { "E2_VENCTO"		, CtoD( oJson:E2_VENCTO )	, NIL } )
		        	aAdd( aVetor, { "E2_VENCREA"	, CtoD( oJson:E2_VENCREA )	, NIL } )
		        	aAdd( aVetor, { "E2_VALOR"		, oJson:E2_VALOR			, NIL } )
		        	aAdd( aVetor, { "E2_ZENIMP"		, oJson:E2_ZENIMP			, NIL } )

		 		lMsErroAuto    := .F.
				lAutoErrNoFile := .T.
				MsExecAuto( { |x,y,z| FINA050(x,y,z)} , aVetor,, 3 )// 3 - Inclusao, 4 - Alteração, 5 - Exclusão

				If lMsErroAuto

			 		aMsg := GetAutoGRLog()
			 		aEval(aMsg,{|x| cErrorLog += x + CRLF })

			 		lOK := .F.

			 		//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		U_ZENA010(oJson:E2_PREFIXO + oJson:E2_NUM + oJson:E2_PARCELA + oJson:E2_TIPO,;	// Campos Chave
		 					 "PAGAR",;														// Rotina executada
		 					 Date(),;															// Data da execucao
		 					 Time(),;															// Hora da execucao
		 					 "Erro ao incluir um titulo",;										// Mensagem resumida
		 					 cErrorLog,;														// Mensagem detalhada
		 					 "POST",;															// Tipo de operacao
					 	 	 "2",;															// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 	 cBody)													 		// Estrutura Json enviada na requisicao		 					 
		 					 					
					/*::SetResponse('{')
					::SetResponse('"errorCode": "14",')
					::SetResponse('"errorMessage": "Erro ao incluir um titulo. Verifique o Log de Integracao do Protheus."')
					::SetResponse('}')*/
					SetRestFault( 14, "Erro ao incluir um titulo. Verifique o Log de Integracao do Protheus." )

				Else

					//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		U_ZENA010(oJson:E2_PREFIXO + oJson:E2_NUM + oJson:E2_PARCELA + oJson:E2_TIPO,;	// Campos Chave
		 					 "PAGAR",;														// Rotina executada
		 					 Date(),;															// Data da execucao
		 					 Time(),;															// Hora da execucao
		 					 "Titulo incluido com sucesso",;									// Mensagem resumida
		 					 cMsg,; 															// Mensagem detalhada
		 					 "POST",;															// Tipo de operacao
		 	 	 			 "1",;															// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 			 cBody)	 														// Estrutura Json enviada na requisicao
		 	 	 			 
					//+-------------------------------------------------+
					//|Se filial compartilhada retorna 0 senao a filial |                                 
					//+-------------------------------------------------+
					If Empty( SE2->E2_FILIAL )
						cE2Fil := "0"
					Else
						cE2Fil := SE2->E1_FILIAL
					EndIf		 	 	 			 		 					 
		 					 
					::SetResponse('{')
					::SetResponse('"errorCode": "15",')
					::SetResponse('"errorMessage": "Titulo incluido com sucesso."')
					::SetResponse('"id_protheus": ' + CHR(34) + cE2Fil + "|" + SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + CHR(34) )
					::SetResponse('}')		 					 

			 	EndIf //lMsErroAuto

			EndIf //dbSeek( xFilial("SE2") + cSeek )

		Else

			lOK := .F.

			cMsg := "Algum dos seguintes campos é inválido: " + CRLF
			cMsg += "E2_PREFIXO: "	+ oJson:E2_PREFIXO 			+ Iif(aTeste[2] == 2,	"  <==","")	+ CRLF
		   	cMsg += "E2_NUM: "    	+ oJson:E2_NUM 				+ Iif(aTeste[2] == 3,	"  <==","")	+ CRLF
		   	cMsg += "E2_PARCELA: " + oJson:E2_PARCELA 			+ Iif(aTeste[2] == 4,	"  <==","")	+ CRLF
			cMsg += "E2_TIPO: "   	+ oJson:E2_TIPO 				+ Iif(aTeste[2] == 5,	"  <==","")	+ CRLF
			cMsg += "E2_NATUREZ: "	+ oJson:E2_NATUREZ 			+ Iif(aTeste[2] == 9,	"  <==","")	+ CRLF
			cMsg += "E2_FORNECE: "	+ oJson:E2_FORNECE 			+ Iif(aTeste[2] == 10,	"  <==","")	+ CRLF
			cMsg += "E2_LOJA: "	+ oJson:E2_LOJA 				+ Iif(aTeste[2] == 6,	"  <==","")	+ CRLF
			cMsg += "E2_EMISSAO: "	+ oJson:E2_EMISSAO 			+ Iif(aTeste[2] == 11,	"  <==","")	+ CRLF
		   	cMsg += "E2_VENCTO: "	+ oJson:E2_VENCTO  			+ Iif(aTeste[2] == 12,	"  <==","")	+ CRLF
			cMsg += "E2_VENCREA: "	+ oJson:E2_VENCREA  			+ Iif(aTeste[2] == 13,	"  <==","")	+ CRLF
			cMsg += "E2_VALOR: "	+ cValToChar(oJson:E2_VALOR)	+ Iif(aTeste[2] == 7,	"  <==","")	+ CRLF

			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		U_ZENA010("",;							// Campos Chave
 					 "PAGAR",;						// Rotina executada
 					 Date(),;							// Data da execucao
 					 Time(),;							// Hora da execucao
 					 "Campo inválido. Verifique Log.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
 					 "POST",;							// Tipo de operacao
		 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 	 cBody)	 							// Estrutura Json enviada na requisicao 			
		 	 	 	 
		 	SetRestFault( 14, "Campos obrigatorios nao preenchidos." )		 

		EndIf //WS050VAL

	Else

		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
 		U_ZENA010("",;								// Campos Chave
				 "PAGAR",;							// Rotina executada
				 Date(),;								// Data da execucao
				 Time(),;								// Hora da execucao
				 "Nao foi possivel converter o Json",;	// Mensagem resumida
				 cMsg,; 								// Mensagem detalhada
				 "POST",;								// Tipo de operacao
		 	 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 cBody) 								// Estrutura Json enviada na requisicao				 

		/*::SetResponse('{')
		::SetResponse('"errorCode": "16",')
		::SetResponse('"errorMessage": "Nao foi possivel converter os dados."')
		::SetResponse('}')*/
		SetRestFault( 16, "Nao foi possivel converter os dados." )		

	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ William Gasparetto ³ Data ³25/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Contas a Pagar       ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENCONTAPAGAR

	Local lOK			:= .F.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog	:= ""
	Local cSeek		:= ""
	Local cNumParc 	:= ""
	Local aVetor		:= {}
	Local oJson

	Private lMsErroAuto := .F.

	ConOut("EXECUTANDO PUT CONTAS A PAGAR")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método

	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura Json para objeto

		aTeste := WS050VAL(oJson)
		If aTeste[1] //Função que valida os campos obrigatórios

			//+--------------------------------------+
			//| Valida se o titulo existe no sistema |
			//+--------------------------------------+
			cSeek := PadR( oJson:E2_PREFIXO, TamSX3("E2_PREFIXO")[01] )
			cSeek += PadR( oJson:E2_NUM, TamSX3("E2_NUM")[01] )
			cSeek += Iif( AllTrim( oJson:E2_PARCELA ) == "0", Space( TamSX3("E2_PARCELA")[01] ), PadR( oJson:E2_PARCELA, TamSX3("E2_PARCELA")[01] ) )
			cSeek += PadR( oJson:E2_TIPO, TamSX3("E2_TIPO")[01] )

			dbSelectArea("SE2")
			dbSetOrder(1)//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
			If dbSeek( xFilial("SE2") + cSeek )

				lOK := .T.

				If AllTrim( oJson:E2_PARCELA ) == "0"
					cNumParc := Space( TamSX3("E2_PARCELA")[01] )
				Else
					cNumParc := PadR( oJson:E2_PARCELA, TamSX3("E2_PARCELA")[01] )
				EndIf

				aAdd( aVetor, { "E2_PREFIXO"	, PadR( oJson:E2_PREFIXO, TamSX3("E2_PREFIXO")[01] )	, NIL } )
	        		aAdd( aVetor, { "E2_NUM"    	, PadR( oJson:E2_NUM, TamSX3("E2_NUM")[01] )			, NIL } )
	        		aAdd( aVetor, { "E2_PARCELA"  	, cNumParc										, NIL } )
	        		aAdd( aVetor, { "E2_TIPO"   	, PadR( oJson:E2_TIPO, TamSX3("E2_TIPO")[01] )		, NIL } )
	        		aAdd( aVetor, { "E2_NATUREZ"	, oJson:E2_NATUREZ									, NIL } )
	        		aAdd( aVetor, { "E2_FORNECE"	, oJson:E2_FORNECE									, NIL } )
	        		aAdd( aVetor, { "E2_LOJA"		, oJson:E2_LOJA									, NIL } )
	    			aAdd( aVetor, { "E2_EMISSAO"	, CtoD( oJson:E2_EMISSAO )							, NIL } )
	        		aAdd( aVetor, { "E2_VENCTO"		, CtoD( oJson:E2_VENCTO )							, NIL } )
	        		aAdd( aVetor, { "E2_VENCREA"	, CtoD( oJson:E2_VENCREA )							, NIL } )
	        		aAdd( aVetor, { "E2_VALOR"		, oJson:E2_VALOR									, NIL } )
	        		aAdd( aVetor, { "E2_ZENIMP"		, oJson:E2_ZENIMP									, NIL } )

		 		lMsErroAuto    := .F.
				lAutoErrNoFile := .T.
				MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aVetor,, 4)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

				If lMsErroAuto

			 		aMsg := GetAutoGRLog()
			 		aEval(aMsg,{|x| cErrorLog += x + CRLF })

			 		//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		U_ZENA010( cSeek,;						// Campos Chave
		 					 "PAGAR",;					// Rotina executada
		 					 Date(),;						// Data da execucao
		 					 Time(),;						// Hora da execucao
		 					 "Erro ao alterar o Titulo",;	// Mensagem resumida
		 					 cErrorLog,;					// Mensagem detalhada
		 					 "PUT",;						// Tipo de operacao
		 	 	 			 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 			 cBody) 						// Estrutura Json enviada na requisicao		 					 

					/*::SetResponse('{')
					::SetResponse('"errorCode": "14",')
					::SetResponse('"errorMessage": "Erro ao alterar o titulo."')
					::SetResponse('}')*/
					
					SetRestFault( 14, "Erro ao alterar o titulo." )					
							
				Else

					//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMsg := "Titulo " + cSeek + " alterado com sucesso."
			 		U_ZENA010( cSeek,;							// Campos Chave
		 					 "PAGAR",;						// Rotina executada
		 					 Date(),;							// Data da execucao
		 					 Time(),;							// Hora da execucao
		 					 "Titulo alterado com sucesso",;	// Mensagem resumida
		 					 cMsg,;							// Mensagem detalhada
		 					 "PUT",;							// Tipo de operacao
		 	 	 			 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 			 cBody) 							// Estrutura Json enviada na requisicao		 					 

					/*::SetResponse('{')
					::SetResponse('"errorCode": "15",')
					::SetResponse('"errorMessage": "Titulo alterado com sucesso."')
					::SetResponse('}')*/
					SetRestFault( 15, "Titulo alterado com sucesso." )		 					 

			 	EndIf

			Else

				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "1",')
				::SetResponse('"errorMessage": "Titulo nao encontrado."')
				::SetResponse('}')*/
				
				SetRestFault( 1, "Titulo nao encontrado." )				

				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := " Nao foi possivel localizar o titulo com a chave " + cSeek + " a alteracao nao foi realizada."
		 		U_ZENA010( cSeek,;					// Campos Chave
	 					 "PAGAR",;				// Rotina executada
	 					 Date(),;					// Data da execucao
	 					 Time(),;					// Hora da execucao
	 					 "Titulo nao encontrado",;	// Mensagem resumida
	 					 cMsg,;					// Mensagem detalhada
	 					 "PUT",;					// Tipo de operacao
		 	 	 		 "2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 		 cBody) 					// Estrutura Json enviada na requisicao	 					 

			EndIf //dbSeek( xFilial("SE2") + cSeek )

		Else

			cMsg := "Algum dos seguintes campos é inválido: " + CRLF
			cMsg += "E2_PREFIXO: "	+ oJson:E2_PREFIXO 			+ Iif(aTeste[2] == 2,"  <==","")	+ CRLF
       		cMsg += "E2_NUM: "   	+ oJson:E2_NUM 				+ Iif(aTeste[2] == 3,"  <==","")	+ CRLF
		   	cMsg += "E2_PARCELA:"  + oJson:E2_PARCELA 			+ Iif(aTeste[2] == 4,"  <==","")	+ CRLF
			cMsg += "E2_TIPO: " 	+ oJson:E2_TIPO 				+ Iif(aTeste[2] == 5,"  <==","")	+ CRLF
			cMsg += "E2_NATUREZ: "	+ oJson:E2_NATUREZ 			+ Iif(aTeste[2] == 9,"  <==","")	+ CRLF
			cMsg += "E2_FORNECE: "	+ oJson:E2_FORNECE 			+ Iif(aTeste[2] == 10," <==","")	+ CRLF
			cMsg += "E2_LOJA: "	+ oJson:E2_LOJA 				+ Iif(aTeste[2] == 6,"  <==","")	+ CRLF
			cMsg += "E2_EMISSAO: "	+ oJson:E2_EMISSAO 			+ Iif(aTeste[2] == 11," <==","")	+ CRLF
		  	cMsg += "E2_VENCTO: "	+ oJson:E2_VENCTO  			+ Iif(aTeste[2] == 12," <==","")	+ CRLF
			cMsg += "E2_VENCREA: "	+ oJson:E2_VENCREA  			+ Iif(aTeste[2] == 13," <==","")	+ CRLF
			cMsg += "E2_VALOR: "	+ cValToChar(oJson:E2_VALOR)	+ Iif(aTeste[2] == 7,"	<==","")		+ CRLF

			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		U_ZENA010("",;							// Campos Chave
 					 "PAGAR",;						// Rotina executada
 					 Date(),;							// Data da execucao
 					 Time(),;							// Hora da execucao
 					 "Campo inválido. Verifique Log.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
 					 "PUT",;							// Tipo de operacao
		 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 	 cBody) 							// Estrutura Json enviada na requisicao 					 

		EndIf //WS050VAL

	Else

		/*::SetResponse('{')
		::SetResponse('"errorCode": "16",')
		::SetResponse('"errorMessage": "Nao foi possivel converter os dados."')
		::SetResponse('}')*/
		
		lOK := .F.
		SetRestFault( 16, "Nao foi possivel converter os dados." )		

		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+
		cMsg := "Nao foi possivel converter a estrutura jSon em objeto. Verifique se a estrutura esta correta." + CRLF + CRLF
		cMSg += cBody
 		U_ZENA010("",;								// Campos Chave
				 "PAGAR",;							// Rotina executada
				 Date(),;								// Data da execucao
				 Time(),;								// Hora da execucao
				 "Nao foi possivel converter o Json",;	// Mensagem resumida
				 cMsg,; 								// Mensagem detalhada
				 "PUT",;								// Tipo de operacao
	 	 	 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 cBody) 								// Estrutura Json enviada na requisicao				 
				 
	EndIf //FWJsonDeserialize(cBody,@oJson)

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ William Gasparetto³Data ³25/02/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades no Contas a Pagar        ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD DELETE WSRECEIVE NULLPARAM WSSERVICE ZENCONTAPAGAR

	Local lOK		 	:= .T.
	Local cMsg		:= ""
	Local cErrorLog	:= ""
	Local cSeek		:= ""
	Local cNumParc  	:= ""
	Local aVetor		:= {}
	Local oJson

	Private lMsErroAuto := .F.

	ConOut("EXECUTANDO DELETE CONTAS A PAGAR")

	::SetContentType("application/json")	// define o tipo de retorno do método

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Len( ::aURLParms ) = 0

		lOK := .F.
		cMsg := "Nao foi informado nenhum parametro."

 		U_ZENA010("",;		// Campos Chave
				 "PAGAR",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "DELETE",;	// Tipo de operacao
	 	 	 	 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 "") 		// Estrutura Json enviada na requisicao				 

		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')*/
		SetRestFault( 1, "Nao foi informado nenhum  parametro." )		

	EndIf

	//+-----------------------------+
	//| Verifica se existe o titulo |
	//+-----------------------------+
	If Len(::aURLParms) == 4

		cSeek := PadR( ::aURLParms[1], TamSX3("E2_PREFIXO")[01] ) 	//E2_PREFIXO
		cSeek += PadR( ::aURLParms[2], TamSX3("E2_NUM")[01] ) 	 	//E2_NUM
		cSeek += PadR( Iif( AllTrim( ::aURLParms[3] ) == "0", Space( TamSX3("E2_PARCELA")[01] ),::aURLParms[3] ) , TamSX3("E2_PARCELA")[01] )//E2_PARCELA
		cSeek += PadR( ::aURLParms[4], TamSX3("E2_TIPO")[01] ) 	//E2_TIPO

		dbSelectArea("SE2")
		dbSetOrder(1)//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If !dbSeek( xFilial("SE2") + cSeek )

			lOK := .F.
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Titulo nao encontrado."')
			::SetResponse('}')*/
			
			SetRestFault( 2, "Titulo nao encontrado." )			

			//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	cMsg := "Nao foi possivel localizar um titulo com a chave " +  cSeek + " a exclusao nao foi realizada."

		 	U_ZENA010( cSeek,;					// Campos Chave
	 				 "PAGAR",;				// Rotina executada
	 				 Date(),;					// Data da execucao
	 				 Time(),;					// Hora da execucao
	 				 "Titulo nao encontrado",;	// Mensagem resumida
	 				 cMsg,;					// Mensagem detalhada
	 				 "DELETE",;				// Tipo de operacao
		 	 	 	 "2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 	 "") 					// Estrutura Json enviada na requisicao	 				 

		EndIf

	Else

		lOK := .F.
		/*::SetResponse('{')
		::SetResponse('"errorCode": "3",')
		::SetResponse('"errorMessage": "Algum dos parametros esta vazio, favor verificar."')
		::SetResponse('}')*/
		SetRestFault( 3, "Algum dos parametros esta vazio, favor verificar." )		

	EndIf

	If lOK// Se todas as validacoes acima estiverem OK

		If AllTrim( ::aURLParms[3] ) == "0"
			cNumParc := Space( TamSX3("E2_PARCELA")[01] )
		Else
			cNumParc := PadR( ::aURLParms[3] , TamSX3("E2_PARCELA")[01] )
		EndIf

		aAdd( aVetor, { "E2_PREFIXO"	, PadR( ::aURLParms[1], TamSX3("E2_PREFIXO")[01] )	, NIL } )
		aAdd( aVetor, { "E2_NUM"    	, PadR( ::aURLParms[2], TamSX3("E2_NUM")[01] )	, NIL } )
		aAdd( aVetor, { "E2_PARCELA"	, cNumParc									, NIL } )
		aAdd( aVetor, { "E2_TIPO"   	, PadR( ::aURLParms[4], TamSX3("E2_TIPO")[01] )	, NIL } )

	 	lMsErroAuto    := .F.
		lAutoErrNoFile := .T.
		MsExecAuto( { |x,y,z| FINA050(x,y,z)} , aVetor,, 5 )// 3 - Inclusao, 4 - Alteração, 5 - Exclusão

		If lMsErroAuto

			aMsg := GetAutoGRLog()
		 	aEval(aMsg,{|x| cErrorLog += x + CRLF })

		 	//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	U_ZENA010( cSeek,;											// Campos Chave
	 				 "PAGAR",;										// Rotina executada
	 				 Date(),;											// Data da execucao
	 				 Time(),;											// Hora da execucao
	 				 "Erro ao excluir. Verifique o Log de Integracao",;	// Mensagem resumida
	 				 cErrorLog,;										// Mensagem detalhada
	 				 "DELETE",;										// Tipo de operacao
	 	 	 	 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 "") 											// Estrutura Json enviada na requisicao	 				 
			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Erro ao excluir o Titulo."')
			::SetResponse('}')*/
			
			SetRestFault( 4, "Erro ao excluir o Titulo." )						

		Else

			//+--------------------------------------------+
			//| Grava o processamento em uma tabela de LOG |
			//+--------------------------------------------+
		 	cMsg := "Titulo excluido com sucesso."
		 	U_ZENA010(cSeek,;							// Campos Chave
	 				 "PAGAR",;						// Rotina executada
	 				 Date(),;							// Data da execucao
	 				 Time(),;							// Hora da execucao
	 				 "Titulo excluido com sucesso",;	// Mensagem resumida
	 				 cMsg,;							// Mensagem detalhada
	 				 "DELETE",;						// Tipo de operacao
		 	 	 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 	 "") 							// Estrutura Json enviada na requisicao	 				 
	 				 
			/*::SetResponse('{')
			::SetResponse('"errorCode": "5",')
			::SetResponse('"errorMessage": "Titulo excluido com sucesso."')
			::SetResponse('}')*/
			SetRestFault( 5, "Titulo excluido com sucesso." )	 				 

		EndIf

	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WS050VAL ³ Autor ³ William Gasparetto ³ Data ³ 25/02/2016  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida os campos passados pela estrutura (POST/PUT)        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄaÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WS050VAL(oJson)

	Local lOk := .T.
	Local aReturn := {"",""}

	If Empty(oJson:E2_PREFIXO) .AND. lOk

		lOk := .F.
		SetRestFault( 002, "Prefixo Invalido." )
		aReturn[2] := 2

	EndIf

	If Empty(oJson:E2_NUM) .AND. lOk

		lOk := .F.
		SetRestFault( 003, "Numero do Titulo Invalido." )
		aReturn[2] := 3

	EndIf

	If Empty(oJson:E2_PARCELA) .AND. lOk

		lOk := .F.
		SetRestFault( 004, "Parcela Invalida." )
		aReturn[2] := 4

	EndIf

	If (Empty(oJson:E2_TIPO) .OR. !ExistCpo("SX5","05"+oJson:E2_TIPO)) .AND. lOk

		lOk := .F.
		SetRestFault( 005, "Tipo do titulo Invalido." )
		aReturn[2] := 5

	EndIf

	If Empty(oJson:E2_LOJA) .AND. lOk

		lOk := .F.
		SetRestFault( 006, "Loja Invalida." )
		aReturn[2] := 6

	EndIf

	If (Empty(oJson:E2_VALOR) .OR. (oJson:E2_VALOR < 0)) .AND. lOk

		lOk := .F.
		SetRestFault( 007, "Valor Invalido." )
		aReturn[2] := 7

	EndIf

	If (Empty(oJson:E2_NATUREZ) .OR. !ExistCpo("SED",oJson:E2_NATUREZ)) .AND. lOk

		lOk := .F.
		SetRestFault( 008, "Natureza Invalida." )
		aReturn[2] := 8

	EndIf

	If (Empty(oJson:E2_FORNECE) .OR. !ExistCpo("SA2", oJson:E2_FORNECE)) .AND. lOk

		lOk := .F.
		SetRestFault( 009, "Fornecedor Invalido." )
		aReturn[2] := 9

	EndIf

	If Empty(oJson:E2_EMISSAO) .AND. lOk

		lOk := .F.
		SetRestFault( 010, "Data de Emissao Invalida." )
		aReturn[2] := 10

	EndIf

	If Empty(oJson:E2_VENCTO) .AND. lOk

		lOk := .F.
		SetRestFault( 011, "Vencimento Nominal Invalido." )
		aReturn[2] := 11

	EndIf

	If Empty(oJson:E2_VENCREA) .AND. lOk

		lOk := .F.
		SetRestFault( 012, "Vencimento Real Invalido." )
		aReturn[2] := 12

	EndIf

	aReturn[1] := lOk

Return( aReturn )
