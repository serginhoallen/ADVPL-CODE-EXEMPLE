#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS090   ³ Autor ³ Denis Rodrigues   ³ Data ³ 31/03/2016 ³±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA -ZENCTOCONT                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENCTOCONT DESCRIPTION "API para Integração Contrato X Contato Protheus."

	WSDATA Z2_FILIAL	AS STRING
	WSDATA Z2_CODIGO	AS STRING
	WSDATA Z2_NR_CTRO	AS STRING
	WSDATA Z2_CD_CONT	AS STRING
	WSDATA Z2_STATUS	AS STRING
	WSDATA Z2_ZENIMP	AS STRING
	WSDATA Z2_ZENINTE	AS STRING
	WSDATA Z2_DTHRDE	AS STRING
	WSDATA Z2_DTHRATE	AS STRING
	WSDATA Z2_DELETED	AS STRING	

	WSMETHOD GET		DESCRIPTION "Lista as entidades do Cadastro de Contratos X Contatos do Protheus."  WSSYNTAX "/zenctocont?z2_filial=0&z2_nr_ctro=0000000087654321&z2_cd_cont=000001"
	WSMETHOD POST		DESCRIPTION "Insere as entidades do Cadastro de Contratos X Contatos do Protheus." WSSYNTAX "/"
	WSMETHOD PUT		DESCRIPTION "Altera as entidades do Cadastro de Contratos X Contatos do Protheus." WSSYNTAX "/"
	WSMETHOD DELETE	    DESCRIPTION "Exclui as entidades do Cadastro de Contratos X Contatos do Protheus." WSSYNTAX "/zenctocont?z2_filial=0&z2_nr_ctro=0000000087654321&z2_cd_cont=000001"

END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   31/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem da tabela de Contratos                ³±±
±±³          ³ X Contatos do Protheus                                     ³±±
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
WSMETHOD GET WSRECEIVE Z2_FILIAL,Z2_CODIGO,Z2_NR_CTRO,Z2_CD_CONT,Z2_STATUS,Z2_ZENIMP,Z2_ZENINTE,Z2_DTHRDE,Z2_DTHRATE,Z2_DELETED WSSERVICE ZENCTOCONT

	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()
	Local cMsg		    := ""
	Local cZ2Fil		:= ""
	Local cDataDe		:= ""
	Local cDataAte	    := ""
	Local cHoraDe		:= ""
	Local cHoraAte	    := ""	
	Local cDelet		:= ""
	Local nX			:= 0
	Local lOK			:= .T.

	Local lParam    := ( ::Z2_DTHRDE == NIL  .or. ::Z2_DTHRATE == NIL )
	Local cAmbiente := GetEnvServer()
	
	RPCSetType(3)	
	 
	::SetContentType("application/json")	// define o tipo de retorno do método

	/*
	ConOut("EXECUTANDO METODO GET CONTRATO X CONTATOS")
	ConOUt(::Z2_FILIAL)
	ConOut(::Z2_CODIGO)
	ConOUt(::Z2_NR_CTRO)
	ConOUt(::Z2_CD_CONT)
	ConOUt(::Z2_STATUS)
	ConOUt(::Z2_ZENIMP)
	ConOUt(::Z2_ZENINTE)
	ConOut(::Z2_DTHRDE)
	ConOut(::Z2_DTHRATE)
	ConOut(::Z2_DELETED)
    */
    
	ConOut( "[INFO][ZENVIA] [ZENCTOCONT GET RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + If( !lParam, ::Z2_DTHRDE + " - " + ::Z2_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )	
	
	//+-------------------------------------------------+
	//| Verifica se a filial foi informada no parametro |
	//+-------------------------------------------------+
	If Empty( ::Z2_FILIAL )
	
		cMsg	:= "Informar Filial no parametro."
		lOK	:= .F.

		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		U_ZENA010("",;		// Campos Chave
				 "CONTATO",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
 	 	 		 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		 "") 		// Estrutura Json enviada na requisicao				 
					 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar filial no parametro."')
		::SetResponse('}')
		//SetRestFault( 1, "Informar ao menos Filial no parametro." )		
		
	EndIf
	
	If lOK// Se as validacoes acima estiverem OK

		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::Z2_FILIAL ) == "0"
			cZ2Fil := Space( TamSX3("Z2_FILIAL")[01] )
		Else
			cZ2Fil := PadR( ::Z2_FILIAL, TamSX3("Z2_FILIAL")[01] )
		EndIf
			
		cQuery := " SELECT Z2_FILIAL,"
		cQuery += "        Z2_CODIGO,"
		cQuery += "        Z2_NR_CTRO,"
		cQuery += "        Z2_CD_CONT,"
		cQuery += "        Z2_STATUS,"
		cQuery += "        Z2_ZENIMP,"
		cQuery += "        Z2_ZENINTE,"
		cQuery += "        Z2_ZENDTHR,"
		cQuery += "        D_E_L_E_T_ AS DELETED"
		cQuery += " FROM " + RetSQLName("SZ2")
		cQuery += " WHERE Z2_FILIAL = '" + cZ2Fil + "'"
		  	
		If !Empty( ::Z2_CODIGO )	  	
			cQuery += "   AND Z2_CODIGO  = '" + ::Z2_CODIGO + "'"	  		
		EndIf		
		
		If !Empty( ::Z2_NR_CTRO )
			cQuery += "   AND Z2_NR_CTRO  = '" + ::Z2_NR_CTRO + "'"
		EndIf
		
		If !Empty( ::Z2_CD_CONT )
			cQuery += "   AND Z2_CD_CONT  = '" + ::Z2_CD_CONT + "'"
		EndIf
		
		If !Empty( ::Z2_STATUS )
			cQuery += "   AND Z2_STATUS  = '" + ::Z2_STATUS + "'"
		EndIf

		If !Empty( ::Z2_ZENIMP )
			cQuery += "   AND Z2_ZENIMP  = '" + ::Z2_ZENIMP + "'"
		EndIf

		If !Empty( ::Z2_ZENINTE )
			cQuery += "   AND Z2_ZENINTE  = '" + ::Z2_ZENINTE + "'"
		EndIf

	   	If !Empty( ::Z2_DTHRDE ) .Or. !Empty( ::Z2_DTHRATE )
	   	
			cDataDe	:= DtoS( CtoD( SubStr( ::Z2_DTHRDE, 1, 10 ) ) )
	   		cDataAte	:= DtoS( CtoD( SubStr( ::Z2_DTHRATE,1, 10 ) ) ) 
	   		cHoraDe	:= SubStr( ::Z2_DTHRDE, 11 ) 
	   		cHoraAte	:= SubStr( ::Z2_DTHRATE, 11 )
	   		
	   		cDataDe	:= SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte := SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )
	   		
	   		cQuery  += "  AND Z2_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf

 		If !Empty( ::Z2_DELETED ) .And. Upper( ::Z2_DELETED ) == "FALSE"
  			cQuery += "   AND D_E_L_E_T_<>'*'"
  		EndIf			

 		If !Empty( ::Z2_DELETED ) .And. Upper( ::Z2_DELETED ) == "TRUE"
  			cQuery += "   AND D_E_L_E_T_ = '*'"
  		EndIf	   	
				
		cQuery += " ORDER BY Z2_CODIGO"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
		
			::SetResponse('[')
	  		  		
			While ( cAliasT )->( !EOF() )
		  		
				If nX >= 1
					::SetResponse(',')
				EndIf

				cDelet := If( ( cAliasT )->DELETED == "*", "true", "false")
				
				cDataDe	:= SubStr( ( cAliasT )->Z2_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->Z2_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->Z2_ZENDTHR, 1,4 ) 
		   		cHoraDe	:= SubStr( ( cAliasT )->Z2_ZENDTHR, 12 )			   		
   				
				::SetResponse('{"Z2_FILIAL":'	+ CHR(34)	 + ( cAliasT )->Z2_FILIAL		+ CHR(34) +;
						 	',"Z2_CODIGO":'	+ CHR(34)	 + ( cAliasT )->Z2_CODIGO		+ CHR(34) +;
						 	',"Z2_NR_CTRO":'	+ CHR(34)	 + ( cAliasT )->Z2_NR_CTRO		+ CHR(34) +;
						 	',"Z2_CD_CONT":'	+ CHR(34)	 + ( cAliasT )->Z2_CD_CONT 		+ CHR(34) +;
						 	',"Z2_STATUS":'	+ CHR(34)	 + ( cAliasT )->Z2_STATUS		+ CHR(34) +;
						 	',"Z2_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->Z2_ZENIMP 		+ CHR(34) +;
						 	',"Z2_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe	 		+ CHR(34) +;
						 	',"Z2_DELETED":'	+ CHR(34)	 + cDelet						+ CHR(34)	 +;
						 	',"Z2_ZENINTE":'	+ cValToChar( ( cAliasT )->Z2_ZENINTE )	+ '}')
			    	
				nX++
			    	
				( cAliasT )->( dbSkip() )
		  			
			EndDo
	  	
			::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
	  	
		Else
	  			
	  		lOK := .F.	
	  		//SetRestFault( 2, "Nenhum cadastro a ser exibido." )
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nenhum cadastro a ser exibido."')
			::SetResponse('}')
			
			cMsg := "Nao existem Contratos para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de Contratos x Contatos esta vazia." + CRLF
			
	 		//+-------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG|
 			//+-------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "CTOXCONT",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhum registro a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
	 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 		 "") 							// Estrutura Json enviada na requisicao					 
			
		EndIf		
	
	EndIf

	ConOut( "[INFO][ZENVIA] [ZENCTOCONT GET RETORNADO] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + If( !lParam, ::Z2_DTHRDE + " - " + ::Z2_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )				 

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  31/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Cadastro de Contratos ³±±
±±³          ³ x Contatos do Protheus                                     ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENCTOCONT

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cZ2Fil		:= ""
	Local oJson
		
	ConOut("EXECUTANDO POST CONTRATOS X CONTATOS")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	If FWJsonDeserialize(cBody,@oJson)
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de contatos |
		//+-----------------------------------------------------------+
		If	Empty( oJson:Z2_FILIAL )	.Or. Empty( oJson:Z2_NR_CTRO )	.Or. Empty( oJson:Z2_CD_CONT )	.Or.;
		  	Empty( oJson:Z2_STATUS )	.Or. Empty( oJson:Z2_ZENIMP )	.Or. Empty( oJson:Z2_ZENINTE )
			
			lOK := .F.
					
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "Z2_FILIAL " 	+ CRLF
			cMsg += "Z2_NR_CTRO " 	+ CRLF
			cMsg += "Z2_CD_CONT " 	+ CRLF
			cMsg += "Z2_STATUS "	+ CRLF
			cMsg += "Z2_ZENIMP "	+ CRLF
			cMsg += "Z2_ZENINTE"	+ CRLF
			
			U_ZENA010( "",;								// Campos Chave
					 "CTOXCONT",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao preenchidos",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "POST",;								// Tipo de operacao
	 	 	 		 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 		 cBody) 								// Estrutura Json enviada na requisicao					 
					 					 
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Campos obrigatorios nao preenchidos."')
			::SetResponse('}')*/
			SetRestFault( 1, "Campos obrigatorios nao preenchidos." )
					
		Else// Se os campos obrigatorios estiverem preenchidos
		
			//+--------------------------------------------+
			//| Controle da filial compartilhada/exclusiva |
			//+--------------------------------------------+
			If AllTrim( oJson:Z2_FILIAL ) == "0"
				cZ2Fil := Space( TamSX3("Z2_FILIAL")[01] )
			Else
				cZ2Fil := PadR( oJson:Z2_FILIAL, TamSX3("Z2_FILIAL")[01] )
			EndIf		
						
			//+-------------------------------------+
			//| Valida se o contato esta cadastrado |
			//+-------------------------------------+
			dbSelectArea("SU5")
			dbSetOrder(1)//U5_FILIAL+U5_CODCONT
			If !dbSeek( xFilial("SU5") + oJson:Z2_CD_CONT )

		 		//+--------------------------------------------+
			 	//| Grava o processamento em uma tabela de LOG |
			 	//+--------------------------------------------+
				cMsg := "Nao foi localizado um Contato com a chave informada (" + oJson:Z2_CD_CONT + "). O POST foi cancelado."
				U_ZENA010( oJson:Z2_CD_CONT,;				// Campos Chave
						 "CTOXCONT",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Contato nao consta no cadastro",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "POST",;							// Tipo de operacao
		 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 		 cBody) 							// Estrutura Json enviada na requisicao						 
						 
				lOK := .F.		
				SetRestFault( 3, "Contato nao contra no cadastro." )				 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "3",')
				::SetResponse('"errorMessage": "Contato nao consta no cadastro."')
				::SetResponse('}')*/						
				
			EndIf			
		
			If lOK// Se as validacoes acima estiverem OK
			
				cCodSZ2 := GetSXENum("SZ2","Z2_CODIGO")
				
				dbSelectArea("SZ2")
				RecLock( "SZ2",.T. )
					SZ2->Z2_FILIAL 	:= cZ2Fil
					SZ2->Z2_CODIGO 	:= cCodSZ2
					SZ2->Z2_NR_CTRO	:= oJson:Z2_NR_CTRO 
					SZ2->Z2_CD_CONT	:= oJson:Z2_CD_CONT
					SZ2->Z2_STATUS	:= oJson:Z2_STATUS
					SZ2->Z2_ZENIMP	:= oJson:Z2_ZENIMP 
					SZ2->Z2_ZENINTE	:= oJson:Z2_ZENINTE
				Msunlock()
				
				ConfirmSX8()
				
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMSg := "Contato " + cCodSZ2 + " incluido com sucesso."
				U_ZENA010(cCodSZ2,;						// Campos Chave
						 "CTOXCONT",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Registro incluido com sucesso",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "POST",;							// Tipo de operacao
	 	 	 		 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 		 	 cBody) 							// Estrutura Json enviada na requisicao						 
				
				::SetResponse('{')
				::SetResponse('"errorCode": "4",')
				::SetResponse('"errorMessage": "Amarracao Contrato x Contato realizada com sucesso.",')
				//::SetResponse('"id_protheus": ' + CHR(34) + xFilial("SZ2") + "|" + cCodSZ2 + CHR(34) )
				::SetResponse('"id_protheus": ' + CHR(34) + cCodSZ2 + CHR(34) )				
				::SetResponse('}')
				
			EndIf
		
		EndIf
	
	Else

		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+		
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		U_ZENA010( "",;								// Campos Chave
				  "CTOXCONT",;						// Rotina executada
				  Date(),;							// Data da execucao
				  Time(),;							// Hora da execucao
				  "Nao foi possivel converter o Json",;	// Mensagem resumida
				  cMsg,; 								// Mensagem detalhada
				  "POST",;							// Tipo de operacao
 	 		 	  "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 		 	  cBody) 								// Estrutura Json enviada na requisicao				  

		lOK := .F.
		SetRestFault( 5, "Nao foi possivel processar a estrutura Json." )
		/*::SetResponse('{')
		::SetResponse('"errorCode": "5",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/		
				
	EndIf	
	
Return( lOK )	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   01/04/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao da entidade Contrato X Contatos      ³±±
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENCTOCONT 

	Local lOK		:= .T.
	Local cBody	:= ::GetContent()
	Local cMsg	:= ""
	Local cZ2Fil	:= ""
	Local oJson
	
	ConOut("EXECUTANDO PUT CONTRATO X CONTATOS")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	If FWJsonDeserialize(cBody,@oJson)
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de contatos |
		//+-----------------------------------------------------------+
		If	Empty( oJson:Z2_FILIAL )	.And. Empty( oJson:Z2_CODIGO )	.And. Empty( oJson:Z2_NR_CTRO )	.And. ;
	   		Empty( oJson:Z2_CD_CONT )	.And. Empty( oJson:Z2_STATUS )	.And. Empty( oJson:Z2_ZENIMP )	.And. Empty( oJson:Z2_ZENINTE )
			
			lOK := .F.
					
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "Z2_FILIAL " 	+ CRLF
			cMsg += "Z2_CODIGO " 	+ CRLF
			cMsg += "Z2_NR_CTRO " 	+ CRLF
			cMsg += "Z2_CD_CONT " 	+ CRLF
			cMsg += "Z2_STATUS "	+ CRLF
			cMsg += "Z2_ZENIMP "	+ CRLF
			cMsg += "Z2_ZENINTE"	+ CRLF
			
			U_ZENA010("",;								// Campos Chave
					 "CTOXCONT",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao preenchidos",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "PUT",;								// Tipo de operacao
	 	 		 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 		 	 cBody) 								// Estrutura Json enviada na requisicao					 
					 
			SetRestFault( 1, "Campos obrigatorios nao preenchidos." )					 
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Campos obrigatorios nao preenchidos."')
			::SetResponse('}')*/
		
		Else// Se os campos obrigatorios estiverem preenchidos
		
			//+--------------------------------------------+
			//| Controle da filial compartilhada/exclusiva |
			//+--------------------------------------------+
			If AllTrim( oJson:Z2_FILIAL ) == "0"
				cZ2Fil := Space( TamSX3("Z2_FILIAL")[01] )
			Else
				cZ2Fil := PadR( oJson:Z2_FILIAL, TamSX3("Z2_FILIAL")[01] )
			EndIf		

			//+------------------------------------------------+
			//| Valida se o Codido do Contrato esta cadastrado |
			//+------------------------------------------------+
			dbSelectArea("SZ2")
			dbSetOrder(1)//Z2_FILIAL+Z2_CODIGO
			If !dbSeek( PadR( cZ2Fil, TamSX3("Z2_FILIAL")[01] ) + PadR( oJson:Z2_CODIGO, TamSX3("Z2_CODIGO")[01] ) )

		 		//+--------------------------------------------+
			 	//| Grava o processamento em uma tabela de LOG |
			 	//+--------------------------------------------+
				cMsg := "Nao existe Codigo do Contato com a chave informada (" + oJson:Z2_CODIGO + ")."
				U_ZENA010( cZ2Fil + oJson:Z2_CODIGO,;					// Campos Chave
						 "CTOXCONT",;									// Rotina executada
						 Date(),;										// Data da execucao
						 Time(),;										// Hora da execucao
						 "Codigo do Contrato nao consta no cadastro",;	// Mensagem resumida
						 cMsg,;										// Mensagem detalhada
						 "PUT",;										// Tipo de operacao
 	 		 	  		 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 		 	  		 cBody) 										// Estrutura Json enviada na requisicao						 
						 
				lOK := .F.		
				SetRestFault( 2, "Codigo do Contrato nao consta no cadastro." )				 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "Codigo do Contrato nao consta no cadastro."')
				::SetResponse('}')*/				
						
			EndIf
									
			//+-------------------------------------+
			//| Valida se o contato esta cadastrado |
			//+-------------------------------------+
			dbSelectArea("SU5")
			dbSetOrder(1)//U5_FILIAL+U5_CODCONT
			If !dbSeek( xFilial("SU5") + oJson:Z2_CD_CONT )

		 		//+--------------------------------------------+
			 	//| Grava o processamento em uma tabela de LOG |
			 	//+--------------------------------------------+
				cMsg := "Codigo do Contato informado, nao encontrado (" + oJson:Z2_CD_CONT + ")."
				U_ZENA010( oJson:Z2_CD_CONT,;			// Campos Chave
						 "CTOXCONT",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Contato nao encontrado.",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "PUT",;						// Tipo de operacao
 	 		 	  		 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 		 	  		 cBody) 						// Estrutura Json enviada na requisicao						 
						 
				lOK := .F.		
				SetRestFault( 4, "Contato nao encontrado no cadastro." )				 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "4",')
				::SetResponse('"errorMessage": "Contato nao encontrado no cadastro."')
				::SetResponse('}')*/				
						
			EndIf
						
			If lOK// Se as validacoes acima estiverem OK
			
				dbSelectArea("SZ2")
				dbSetOrder(1)//Z2_FILIAL+Z2_CODIGO
				If dbSeek( PadR( cZ2Fil, TamSX3("Z2_FILIAL")[01] ) + PadR( oJson:Z2_CODIGO, TamSX3("Z2_CODIGO")[01] ) )
				
					RecLock( "SZ2",.F. )
						SZ2->Z2_FILIAL 	:= cZ2Fil
						SZ2->Z2_NR_CTRO	:= oJson:Z2_NR_CTRO 
						SZ2->Z2_CD_CONT	:= oJson:Z2_CD_CONT
						SZ2->Z2_STATUS	:= oJson:Z2_STATUS
						SZ2->Z2_ZENIMP	:= oJson:Z2_ZENIMP 
					Msunlock()
					
					//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMSg := "Contrato "+ oJson:Z2_CODIGO +" alterado com sucesso."
					U_ZENA010(oJson:Z2_CODIGO,;					// Campos Chave
							 "CTOXCONT",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Amarracao alterada com sucesso",;	// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "PUT",;							// Tipo de operacao
 	 		 	  			 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 		 	  			 cBody) 							// Estrutura Json enviada na requisicao							 
				
					::SetResponse('{')
					::SetResponse('"errorCode": "5",')
					::SetResponse('"errorMessage": "Amarracao alterada com sucesso."')
					::SetResponse('}')					
				
				EndIf
								
			EndIf
		
		EndIf
	
	Else

		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+		
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		U_ZENA010( "",;								// Campos Chave
				  "CTOXCONT",;						// Rotina executada
				  Date(),;							// Data da execucao
				  Time(),;							// Hora da execucao
				  "Nao foi possivel converter o Json",;	// Mensagem resumida
				  cMsg,; 								// Mensagem detalhada
				  "PUT",;								// Tipo de operacao
 	  			  "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	  			  cBody) 								// Estrutura Json enviada na requisicao				  

		lOK := .F.
		SetRestFault( 6, "Nao foi possivel processar a estrutura Json." )
		/*::SetResponse('{')
		::SetResponse('"errorCode": "6",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/		
				
	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³ 01/04/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro de          ³±±
±±³          ³ Contratos X Contatos                                       ³±±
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
WSMETHOD DELETE WSRECEIVE Z2_FILIAL,Z2_CODIGO WSSERVICE ZENCTOCONT

	Local lOK		:= .T.
	Local cMsg	    := ""
	Local cZ2Fil	:= ""                                                      
	Local cSeek	    := ""
	Local oJson
	
	ConOut("EXECUTANDO DELETE CONTRATO X CONTATOS")
	ConOut(::Z2_FILIAL)
	ConOUt(::Z2_CODIGO)
	
	::SetContentType("application/json")	// define o tipo de retorno do método
	
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::Z2_FILIAL ) .And. Empty( ::Z2_CODIGO )
		
		lOK := .F.

		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
 		cMsg := "Para realizar a exclusao de um Contrato a chave a ser informada nos parametros devera ser: " + CRLF
 		cMsg += " Z2_FILIAL + Z2_CODIGO"
 		
		U_ZENA010( "",;									// Campos Chave
				  "CTOXCONT",;							// Rotina executada
				  Date(),;								// Data da execucao
				  Time(),;								// Hora da execucao
				  "Parametros necessarios nao informados",;	// Mensagem resumida
				  cMsg,;									// Mensagem detalhada
				  "DELETE",;								// Tipo de operacao
 	  			  "2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	  			  "") 									// Estrutura Json enviada na requisicao				  
 							
		SetRestFault( 1, "Parametros necessarios para exclusao nao informados." ) 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Parametros necessarios para exclusao nao informados."')
		::SetResponse('}')*/		
		
	Else
	
		//+------------------------------------------------+
		//| Testa o campo Filial - Compartilhado/Exclusivo |
		//+------------------------------------------------+
		If AllTrim( ::Z2_FILIAL ) == "0"
			cZ2Fil := Space( TamSX3("Z2_FILIAL")[01] )
		Else
			cZ2Fil := AllTrim( ::Z2_FILIAL )
		EndIf

		//+--------------------------------------+
		//| Valida se o Contrato esta cadastrado |
		//+--------------------------------------+
		cSeek := PadR( cZ2Fil, TamSX3("Z2_FILIAL")[01] )
		cSeek += PadR( ::Z2_ZENINTE, TamSX3("Z2_ZENINTE")[01] )

		dbSelectArea("SZ2")
		dbSetOrder(3)//Z2_FILIAL+Z2_CODIGO
		If !dbSeek( cSeek )

	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Nao existe Contrato com a chave informada (" + ::Z2_CODIGO + " - " + ::Z2_ZENINTE + ")."
			U_ZENA010( ::Z2_CODIGO,;					// Campos Chave
					 "CTOXCONT",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Contrato nao consta no cadastro",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "DELETE",;						// Tipo de operacao
 	  			  	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	  			  	 "") 							// Estrutura Json enviada na requisicao					 
					 
			lOK := .F.		
			SetRestFault( 2, cMsg )				 
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Contrato nao consta no cadastro."')
			::SetResponse('}')*/	
			
		EndIf
							
		If lOK// Se as validacoes acima estiverem OK

			dbSelectArea("SZ2")
			dbSetOrder(3)//Z2_FILIAL+Z2_ZENINTE
			If dbSeek( PadR( cZ2Fil, TamSX3("Z2_FILIAL")[01] ) + PadR( ::Z2_ZENINTE, TamSX3("Z2_ZENINTE")[01] ) )
			
				RecLock( "SZ2",.F. )
					dbDelete() 
				Msunlock()
						
			EndIf

			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Contrato "+ ::Z2_CODIGO +" excluido com sucesso."
			U_ZENA010(::Z2_CODIGO,;					// Campos Chave
					 "CONTATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Contrato excluido com sucesso",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "DELETE",;						// Tipo de operacao
 	  			  	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	  			  	 "") 							// Estrutura Json enviada na requisicao					 
		
			::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Contrato excluido com sucesso."')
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

