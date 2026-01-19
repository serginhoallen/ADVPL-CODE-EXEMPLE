#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

#DEFINE  INCLUSAO  .T.  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS080 ³ Autor ³ Denis Rodrigues     ³ Data ³ 16/03/2016 ³±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENCONTATO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENCONTATO DESCRIPTION "API para Integração dos Contatos do Protheus."

	WSDATA U5_FILIAL	AS STRING
	WSDATA U5_CONTAT	AS STRING
	WSDATA U5_EMAIL	AS STRING
	WSDATA U5_MSBLQL	AS STRING
	WSDATA U5_ZENINTE	AS STRING
	WSDATA U5_ZENIMP	AS STRING
	WSDATA U5_CPF		AS STRING
	WSDATA U5_CODCONT	AS STRING
	WSDATA U5_DTHRDE	AS STRING
	WSDATA U5_DTHRATE	AS STRING		
	
	WSMETHOD GET  	DESCRIPTION "Lista as entidades do Cadastro de Contatos do Protheus."	WSSYNTAX "/zencontato?u5_filial=0&u5_zeninte=0014785236"
	WSMETHOD POST 	DESCRIPTION "Insere as entidades do Cadastro de Contatos do Protheus."	WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades do Cadastro de Contatos do Protheus." 	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades do Cadastro de Contatos do Protheus." 	WSSYNTAX "/zencontato?u5_filial=0&u5_zeninte=0014785236"

END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   16/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem da tabela de Contatos do Protheus     ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD GET WSRECEIVE U5_FILIAL,U5_CONTAT,U5_EMAIL,U5_CPF,U5_MSBLQL,U5_ZENINTE,U5_ZENIMP,U5_CODCONT,;
					U5_DTHRDE,U5_DTHRATE WSSERVICE ZENCONTATO

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg		:= ""
	Local cU5Fil	:= ""
	Local nX		:= 0
	Local lOK		:= .T.
	Local cDataDe	:= ""
	Local cDataAte	:= ""
	Local cHoraDe	:= ""
	Local cHoraAte	:= ""	            
	
	Local lParam    := ( ::U5_DTHRDE == NIL  .or. ::U5_DTHRATE == NIL )
	Local cAmbiente := GetEnvServer() 
	
	RPCSetType(3)	
	
	 
	::SetContentType("application/json")	// define o tipo de retorno do método
                    
	/*
	ConOut("EXECUTANDO METODO GET CONTATOS")
	
	ConOUt(::U5_FILIAL)
	ConOut(::U5_CONTAT)
	ConOut(::U5_EMAIL)
	ConOut(::U5_MSBLQL)
	ConOut(::U5_ZENINTE)
	ConOut(::U5_ZENIMP)
	ConOut(::U5_CPF)
	ConOut(::U5_CODCONT)
	ConOut(::U5_DTHRDE)
	ConOut(::U5_DTHRATE)
    */

	ConOut( "[INFO][ZENVIA] [ZENCONTATO GET RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + If( !lParam, ::U5_DTHRDE + " - " + ::U5_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )	    
    
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If 	Empty( ::U5_FILIAL )	.And. Empty( ::U5_CONTAT )	.And. Empty( ::U5_EMAIL )	.And. ;
	   	Empty( ::U5_MSBLQL )	.And. Empty( ::U5_ZENIMP )	.And. Empty( ::U5_ZENIMP )	.And. ;
	   	Empty( ::U5_CPF )		.And. Empty( ::U5_CODCONT )
	
		cMsg	:= "Nao foi informado nenhum parametro."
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
				 "2")		// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')
		//SetRestFault( 1, "Nao foi informado nenhum parametro." )			
		
	EndIf
		
	If lOK// Se as validacoes acima estiverem OK

		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::U5_FILIAL ) == "0"
			cU5Fil := Space( TamSX3("U5_FILIAL")[01] )
		Else
			cU5Fil := PadR( ::U5_FILIAL, TamSX3("U5_FILIAL")[01] )
		EndIf
			
		cQuery := " SELECT U5_FILIAL,"
		cQuery += "        U5_CODCONT,"
		cQuery += "        U5_CONTAT,"
		cQuery += "        U5_CPF,"
		cQuery += "        U5_END,"
		cQuery += "        U5_BAIRRO,"
		cQuery += "        U5_RG,"
		cQuery += "        U5_MUN,"
		cQuery += "        U5_EST,"
		cQuery += "        U5_CEP,"
		cQuery += "        U5_DDD,"
		cQuery += "        U5_FONE,"
		cQuery += "        U5_EMAIL,"
		cQuery += "        U5_ATIVO,"
		cQuery += "        U5_ZENIMP,"
		cQuery += "        U5_ZENINTE,"
		cQuery += "        U5_ZENDTHR,"
		cQuery += "        U5_MSBLQL"
		cQuery += " FROM " + RetSQLName("SU5")
		cQuery += " WHERE U5_FILIAL = '" + cU5Fil + "'"

		If !Empty( ::U5_CODCONT )
			cQuery += "   AND U5_CODCONT  = '" + Upper( ::U5_CODCONT ) + "'"
		EndIf
					  			
		If !Empty( ::U5_CONTAT )
			cQuery += "   AND U5_CONTAT  = '" + Upper( ::U5_CONTAT ) + "'"
		EndIf
		
		If !Empty( ::U5_EMAIL )
			cQuery += "   AND U5_EMAIL  = '" + ::U5_EMAIL + "'"
		EndIf

		If !Empty( ::U5_CPF )
			cQuery += "   AND U5_CPF  = '" + ::U5_CPF + "'"
		EndIf
				
		If !Empty( ::U5_MSBLQL )
			cQuery += "   AND U5_MSBLQL  = '" + ::U5_MSBLQL + "'"
		EndIf				
				
		If !Empty( ::U5_ZENIMP )
			cQuery += "   AND U5_ZENIMP  = '" + ::U5_ZENIMP + "'"
		EndIf	
		
		If !Empty( ::U5_ZENINTE )
			cQuery += "   AND U5_ZENINTE  = '" + ::U5_ZENINTE + "'"
		EndIf

	   	If !Empty( ::U5_DTHRDE ) .Or. !Empty( ::U5_DTHRATE )
	   	
			cDataDe	:= DtoS( CtoD( SubStr( ::U5_DTHRDE, 1, 10 ) ) )
	   		cDataAte	:= DtoS( CtoD( SubStr( ::U5_DTHRATE,1, 10 ) ) ) 
	   		cHoraDe	:= SubStr( ::U5_DTHRDE, 11 ) 
	   		cHoraAte	:= SubStr( ::U5_DTHRATE, 11 )

	   		cDataDe	:= SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte	:= SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )
	   			   		
	   		cQuery  += "  AND U5_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf		
		
		cQuery += " AND D_E_L_E_T_<>'*'"
		cQuery += " ORDER BY U5_CODCONT"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
		
			::SetResponse('[')
	  		  		
			While ( cAliasT )->( !EOF() )
		  		
				If nX >= 1
					::SetResponse(',')
				EndIf

				cDataDe	:= SubStr( ( cAliasT )->U5_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->U5_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->U5_ZENDTHR, 1,4 ) 
		   		cHoraDe	:= SubStr( ( cAliasT )->U5_ZENDTHR, 12 )		   		 
		   		
				::SetResponse('{"U5_FILIAL":'	+ CHR(34)	 + ( cAliasT )->U5_FILIAL			+ CHR(34) +;
						 	',"U5_CODCONT":'	+ CHR(34)	 + ( cAliasT )->U5_CODCONT			+ CHR(34) +;
						 	',"U5_CONTAT":'	+ CHR(34)	 + ( cAliasT )->U5_CONTAT			+ CHR(34) +;
						 	',"U5_CPF":'		+ CHR(34)	 + ( cAliasT )->U5_CPF 			+ CHR(34) +;
						 	',"U5_END":'		+ CHR(34)	 + AllTrim( ( cAliasT )->U5_END )	+ CHR(34) +;
						 	',"U5_BAIRRO":'	+ CHR(34)	 + ( cAliasT )->U5_BAIRRO			+ CHR(34) +;
						 	',"U5_RG":'		+ CHR(34)	 + ( cAliasT )->U5_RG				+ CHR(34) +;
						 	',"U5_MUN":'		+ CHR(34)	 + ( cAliasT )->U5_MUN				+ CHR(34) +;
						 	',"U5_EST":'		+ CHR(34)	 + ( cAliasT )->U5_EST				+ CHR(34) +;
						 	',"U5_CEP":'		+ CHR(34)	 + ( cAliasT )->U5_CEP				+ CHR(34) +;
						 	',"U5_DDD":'		+ CHR(34)	 + ( cAliasT )->U5_DDD				+ CHR(34) +;
						 	',"U5_FONE":'		+ CHR(34)	 + ( cAliasT )->U5_FONE			+ CHR(34) +;
						 	',"U5_EMAIL":'	+ CHR(34)	 + ( cAliasT )->U5_EMAIL			+ CHR(34) +;
						 	',"U5_ATIVO":'	+ CHR(34)	 + ( cAliasT )->U5_ATIVO 			+ CHR(34) +;
						 	',"U5_ZENINTE":'	+  cValToChar( ( cAliasT )->U5_ZENINTE )		+;
						 	',"U5_MSBLQL":'	+ CHR(34)	 + ( cAliasT )->U5_MSBLQL 			+ CHR(34) +;
						 	',"U5_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe	 			+ CHR(34)	 +;
						 	',"U5_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->U5_ZENIMP 			+ CHR(34) + '}')						 	
			    	
				nX++
			    	
				( cAliasT )->( dbSkip() )
		  			
			EndDo
	  	
			::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
	  	
		Else
	  		
	  		lOK := .F.
	  		//SetRestFault( 2, "Nenhum contato a ser exibido." )
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nenhum contato a ser exibido."')
			::SetResponse('}')
			
			cMsg := "Nao existem Contatos para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de Contatos esta vazia." + CRLF
			cMsg += " - Os registros estao marcados como enviado U5_ZENIMP = 'S'" + CRLF
			
	 		//+-------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG|
 			//+-------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "CONTATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhum contato a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 "") 							// Estrutura Json enviada na requisicao					 
			
		EndIf		
	
	EndIf
			 
	ConOut( "[INFO][ZENVIA] [ZENCONTATO GET RETORNADO] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + If( !lParam, ::U5_DTHRDE + " - " + ::U5_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )	    

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  16/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Cadastro de Contatos  ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENCONTATO

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cU5Fil		:= ""
	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()	
	Local aMsg		:= {}
	Local aContato 	:= {}
	Local aEndereco 	:= {}
	Local aTelefone 	:= {}
	Local aAuxDados 	:= {}
	Local oJson
	
	Local cCodContato
	
	Private lMsErroAuto 	:= .F.
	Private lAutoErrNoFile := .T.

	// Protecao / Mitigar   o problema do  XX4 - [ http://tdn.totvs.com/pages/releaseview.action?pageId=268816127 ] - Luciano Souza - 03/01/2017
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		FErase( "XX4010.DTC", NIL, .T. )
		FErase( "XX4010.CDX", NIL, .T. )
		FErase( "xx4010.dtc", NIL, .T. )
		FErase( "xx4010.cdx", NIL, .T. )
		QOut( "[INFO][ZENVIA] [ZENCONTATO FERASE-1 XX4]" )
		
	Endif

	// Luciano S. de Souza - 11/01/17 - 15:25
	// Como ainda está dando problema de XX4 e apenas aqui no POST de Contato,  vou dar um SLEEP pra garantir que exclui mesmo!
	// E, ai reforço a exclusao!
	Sleep( 3000 )
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		FErase( "XX4010.DTC" )
		FErase( "XX4010.CDX" )
		QOut( "[INFO][ZENVIA] [ZENCONTATO FERASE-2 XX4]" )
		
	Endif
	
	
	//ConOut("EXECUTANDO POST CONTATOS")
	//ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método

	If FWJsonDeserialize(cBody,@oJson)
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de contatos |
		//+-----------------------------------------------------------+
		If	Empty( oJson:U5_FILIAL )	.Or. Empty( oJson:U5_ZENINTE )	.Or. Empty( oJson:U5_CONTAT )	.Or. ;
			Empty( oJson:U5_CPF )		.Or. Empty( oJson:U5_EMAIL )	.Or. Empty( oJson:U5_ATIVO )	.Or. ;
			Empty( oJson:U5_ZENIMP )	.Or. Empty( oJson:U5_RG )	

			lOK := .F.
					
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "U5_FILIAL " 	+ CRLF
			cMsg += "U5_ZENINTE " 	+ CRLF
			cMsg += "U5_CONTAT " 	+ CRLF
			cMsg += "U5_CPF " 		+ CRLF
			cMsg += "U5_EMAIL " 	+ CRLF
			cMsg += "U5_ATIVO " 	+ CRLF
			cMsg += "U5_ZENIMP " 	+ CRLF
			cMsg += "U5_RG " 		+ CRLF
			
			U_ZENA010( "",;								// Campos Chave
					 "CONTATO",;							// Rotina executada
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
			If AllTrim( oJson:U5_FILIAL ) == "0"
				cU5Fil := Space( TamSX3("U5_FILIAL")[01] )
			Else
				cU5Fil := PadR( oJson:U5_FILIAL, TamSX3("U5_FILIAL")[01] )
			EndIf		
			
			//+-------------------------------------+
			//| Valida se o contato esta cadastrado |
			//+-------------------------------------+
			cQuery := " SELECT COUNT(*) AS EXISTE"
			cQuery += " FROM " + RetSQLName("SU5")
			cQuery += " WHERE U5_FILIAL	  	= '" + cU5Fil + "'"
			cQuery += "   AND U5_ZENINTE	= '" + cValToChar( oJson:U5_ZENINTE ) + "'"
			cQuery += "   AND D_E_L_E_T_ <> '*'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
			
			If ( cAliasT )->EXISTE > 0
			
		 		//+--------------------------------------------+
			 	//| Grava o processamento em uma tabela de LOG |
			 	//+--------------------------------------------+
				cMsg := "Ja existe um registro com a chave informada (" + cValToChar( oJson:U5_ZENINTE ) + "). O POST foi cancelado."
				U_ZENA010( cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
						 "CONTATO",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Contato ja consta no cadastro",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "POST",;							// Tipo de operacao
	 	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 	 cBody) 							// Estrutura Json enviada na requisicao						 
						 
				lOK := .F.	
				SetRestFault( 2, "Contato ja consta no cadastro." )					 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "Contato ja consta no cadastro."')
				::SetResponse('}')*/		
								
			EndIf
			
			( cAliasT )->( dbCloseArea() )
			
			//+-----------------------------+
			//| Valida se o estado e valido |
			//+-----------------------------+
			
			If !Empty( oJson:U5_EST )
			
				dbSelectArea("SX5")
				dbSetOrder(1)//X5_TABELA+X5_CHAVE
				If !dbSeek( xFilial("SX5") + "12" + oJson:U5_EST )
				
					cMsg := "O Estado informado na estrutura esta invalido."
					U_ZENA010(cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Estado informado invalido",;		// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "POST",;							// Tipo de operacao
	 	 	 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao							 
											
					lOK := .F.
					SetRestFault( 3, "Estado informado invalido." )
					/*::SetResponse('{')
					::SetResponse('"errorCode": "3",')
					::SetResponse('"errorMessage": "Estado informado invalido."')
					::SetResponse('}')*/					
				
				EndIf
			
			EndIf
                       
			// Luciano Souza - Pra validar varios
			// lOK := .T. 
			
			If lOK// Se as validacoes acima estiverem OK
			
				aAdd( aContato,{ "U5_CONTAT"	, Upper( oJson:U5_CONTAT )	, Nil} )
				aAdd( aContato,{ "U5_CPF"		, oJson:U5_CPF			, Nil} )								
				aAdd( aContato,{ "U5_END"		, oJson:U5_END			, Nil} )
				aAdd( aContato,{ "U5_BAIRRO"	, oJson:U5_BAIRRO 			, Nil} )
				aAdd( aContato,{ "U5_MUN"		, oJson:U5_MUN			, Nil} )
				aAdd( aContato,{ "U5_EST"		, oJson:U5_EST			, Nil} )				
				aAdd( aContato,{ "U5_RG"		, oJson:U5_RG				, Nil} )								
				aAdd( aContato,{ "U5_CEP"		, oJson:U5_CEP			, Nil} )
				aAdd( aContato,{ "U5_DDD"		, oJson:U5_DDD			, Nil} )
				aAdd( aContato,{ "U5_FONE"		, oJson:U5_FONE			, Nil} )				
				aAdd( aContato,{ "U5_EMAIL"		, oJson:U5_EMAIL			, Nil} )
				aAdd( aContato,{ "U5_ATIVO"		, oJson:U5_ATIVO			, Nil} )
				aAdd( aContato,{ "U5_ZENIMP"	, oJson:U5_ZENIMP			, Nil} )
				aAdd( aContato,{ "U5_ZENINTE"	, oJson:U5_ZENINTE			, Nil} )
				aAdd( aContato,{ "U5_ZENINCL"	, oJson:U5_ZENINCL			, Nil} )
				aAdd( aContato,{ "U5_ZENDTHR"	, DtoS(Date()) + Time()	, Nil} ) // Data da Ultima Alteracao
				
				If !Empty( oJson:U5_END ) .And. !Empty( oJson:U5_CEP ) .And. !Empty( oJson:U5_BAIRRO ) .And. ;
				   !Empty( oJson:U5_MUN ) .And. !Empty( oJson:U5_EST )

					aAdd( aAuxDados, {"AGA_TIPO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGA_PADRAO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGA_END"		, oJson:U5_END 	, Nil} )
					aAdd( aAuxDados, {"AGA_CEP"		, oJson:U5_CEP 	, Nil} )
					aAdd( aAuxDados, {"AGA_BAIRRO"	, oJson:U5_BAIRRO	, Nil} )
					aAdd( aAuxDados, {"AGA_MUNDES"	, oJson:U5_MUN	, Nil} )
					aAdd( aAuxDados, {"AGA_EST"		, oJson:U5_EST 	, Nil} )
					aAdd( aEndereco, aAuxDados )				
					aAuxDados := {}

					aAdd( aAuxDados, {"AGB_TIPO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGB_PADRAO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGB_DDI"		, ""				, Nil} )
					aAdd( aAuxDados, {"AGB_DDD"		, oJson:U5_DDD	, Nil} )
					aAdd( aAuxDados, {"AGB_TELEFO"	, oJson:U5_FONE	, Nil} )
					aAdd( aTelefone, aAuxDados)
									
				EndIf

				lMsErroAuto    := .F.
				lAutoErrNoFile := .T.
             
				ConOut( "[INFO][ZENVIA] [ZENCONTATO POST RECEBIDO   ] [" + DtoC( Date() ) + "]" + " [" + ZENMS() + "] [" + cValToChar( aContato[ 14 ] ) + "]" )
				
				// Se o parametro retornar  .T.  (TRUE)  é pra rodar o ExecAuto padrao
				If GetMV( "MV_ZENTK70" )            
					MSExecAuto({|x,y,z,a,b|TMKA070(x,y,z,a,b)},aContato,3,aEndereco,aTelefone, .F.)//3- Inclusão, 4- Alteração, 5- Exclusão
				Else
		 			cCodContato := ZENTMK070( aContato ) 
				Endif
					
				ConOut( "[INFO][ZENVIA] [ZENCONTATO POST FINALIZADO ] [" + DtoC( Date() ) + "]" + " [" + ZENMS() + "] [" +cValToChar( aContato[ 13 ] ) + "]" )
								
				If lMsErroAuto
			
					aMsg := GetAutoGRLog()
					aEval(aMsg,{|x| cErrorLog += x + CRLF })
				
					ConOut(cErrorLog)
				
			 		//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMsg := "Erro ao incluir. Verifique o Log de Integracao."		 	
					U_ZENA010(cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 cMsg,;							// Mensagem resumida
							 cErrorLog,;						// Mensagem detalhada
							 "POST",;							// Tipo de operacao
	 	 	 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao							 
		 		
		 			lOK := .F.
		 			SetRestFault( 4, "Erro ao incluir o Contato. Verifique o Log de Integracao do Protheus." )
					/*::SetResponse('{')
					::SetResponse('"errorCode": "4",')
					::SetResponse('"errorMessage": "Erro ao incluir o Contato. Verifique o Log de Integracao do Protheus."')
					::SetResponse('}')*/					
										 		
				Else

					//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMSg := "Contato " + cValToChar( oJson:U5_ZENINTE ) + " incluido com sucesso."
					U_ZENA010(cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Contato incluido com sucesso",;	// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "POST",;							// Tipo de operacao
	 	 	 	 	 		 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao		
	 	 	 	 	 		 
	 	 	 	 	 		 					 
					//+-------------------------------------------------+
					//|Se filial compartilhada retorna 0 senao a filial |                                 
					//+-------------------------------------------------+
					If Empty( SU5->U5_FILIAL )
						cU5Fil := "0"
					Else
						cU5Fil := SU5->U5_FILIAL
					EndIf	 	 	 	 	 		 					 
				
					::SetResponse('{')
					::SetResponse('"errorCode": "5",')
					::SetResponse('"errorMessage": "Contato incluido com sucesso.",')
					//::SetResponse('"id_protheus": ' + CHR(34) + cU5Fil + "|" + SU5->U5_CODCONT + CHR(34) )
					If GetMV( "MV_ZENTK70" )            					
	                	::SetResponse('"id_protheus": ' + CHR(34) + SU5->U5_CODCONT + CHR(34) )					
	    			Else
						::SetResponse('"id_protheus": ' + CHR(34) + cCodContato + CHR(34) )					
					EndIf
					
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
				  "CONTATO",;							// Rotina executada
				  Date(),;							// Data da execucao
				  Time(),;							// Hora da execucao
				  "Nao foi possivel converter o Json",;	// Mensagem resumida
				  cMsg,; 								// Mensagem detalhada
				  "POST",;							// Tipo de operacao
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
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   16/03/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro de Contatos ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENCONTATO 

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cU5Fil		:= ""
	Local cCodCont	:= ""
	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias() 
	Local aMsg		:= {}
	Local aContato 	:= {}
	Local aEndereco 	:= {}
	Local aTelefone 	:= {}
	Local aAuxDados 	:= {}
	Local oJson
	
	Private lMsErroAuto 	:= .F.
	Private lAutoErrNoFile := .T.
	
	ConOut("EXECUTANDO PUT CONTATOS")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	If FWJsonDeserialize(cBody,@oJson)
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de contatos |
		//+-----------------------------------------------------------+
		If	Empty( oJson:U5_FILIAL )	.Or. Empty( oJson:U5_ZENINTE )	.Or. Empty( oJson:U5_CONTAT )	.Or. ;
			Empty( oJson:U5_CPF )		.Or. Empty( oJson:U5_EMAIL )	.Or. Empty( oJson:U5_ATIVO )	.Or. ;
			Empty( oJson:U5_ZENIMP )	.Or. Empty( oJson:U5_RG )
			
			lOK := .F.
					
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "U5_FILIAL " 	+ CRLF
			cMsg += "U5_ZENINTE " 	+ CRLF
			cMsg += "U5_CONTAT " 	+ CRLF
			cMsg += "U5_CPF " 		+ CRLF
			cMsg += "U5_EMAIL " 	+ CRLF
			cMsg += "U5_ATIVO " 	+ CRLF
			cMsg += "U5_ZENIMP " 	+ CRLF
			cMsg += "U5_RG " 		+ CRLF
			
			U_ZENA010("",;								// Campos Chave
					 "CONTATO",;							// Rotina executada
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
			If AllTrim( oJson:U5_FILIAL ) == "0"
				cU5Fil := Space( TamSX3("U5_FILIAL")[01] )
			Else
				cU5Fil := PadR( oJson:U5_FILIAL, TamSX3("U5_FILIAL")[01] )
			EndIf		
			
			//+-------------------------------------+
			//| Valida se o contato esta cadastrado |
			//+-------------------------------------+			
			cQuery := " SELECT COUNT(*) AS EXISTE,"
			cQuery += "        U5_CODCONT"
			cQuery += " FROM " + RetSQLName("SU5")
			cQuery += " WHERE U5_FILIAL	  	= '" + xFilial("SU5") + "'"
			cQuery += "   AND U5_ZENINTE	= '" + cValToChar( oJson:U5_ZENINTE ) + "'"
			cQuery += "   AND D_E_L_E_T_ <> '*'"
			cQuery += " GROUP BY U5_CODCONT "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
			
			If ( cAliasT )->EXISTE = 0//Se nao existir o registro			

		 		//+--------------------------------------------+
			 	//| Grava o processamento em uma tabela de LOG |
			 	//+--------------------------------------------+
				cMsg := "Codigo do Contato informado, nao encontrado (" + cValToChar( oJson:U5_ZENINTE ) + ")."
				U_ZENA010( cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
						 "CONTATO",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Contato nao encontrado.",;		// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "PUT",;							// Tipo de operacao
 	 	 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao						 
						 
				lOK := .F.		
				SetRestFault( 2, "Contato nao encontrado no cadastro." )				 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "Contato nao encontrado no cadastro."')
				::SetResponse('}')*/				
				
			Else
				cCodCont := ( cAliasT )->U5_CODCONT
			EndIf
			
			( cAliasT )->( dbCloseArea() )
			
			//+-----------------------------+
			//| Valida se o estado e valido |
			//+-----------------------------+
			If !Empty( oJson:U5_EST )
			
				dbSelectArea("SX5")
				dbSetOrder(1)//X5_TABELA+X5_CHAVE
				If !dbSeek( xFilial("SX5") + "12" + oJson:U5_EST )
				
					cMsg := "O Estado informado na estrutura esta invalido."
					U_ZENA010(cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Estado informado invalido",;		// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "PUT",;							// Tipo de operacao
	 	 	 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao							 
											
					lOK := .F.
					SetRestFault( 3, "Estado informado invalido." )
					/*::SetResponse('{')
					::SetResponse('"errorCode": "3",')
					::SetResponse('"errorMessage": "Estado informado invalido."')
					::SetResponse('}')*/					
				
				EndIf
			
			EndIf
			
			If lOK// Se as validacoes acima estiverem OK

				aAdd( aContato,{ "U5_FILIAL"	, cU5Fil					, Nil} )
				aAdd( aContato,{ "U5_CODCONT"	, cCodCont				, Nil} )
				aAdd( aContato,{ "U5_CONTAT"	, oJson:U5_CONTAT			, Nil} )
				aAdd( aContato,{ "U5_CPF"		, oJson:U5_CPF			, Nil} )				
				aAdd( aContato,{ "U5_RG"		, oJson:U5_RG				, Nil} )				
				aAdd( aContato,{ "U5_EMAIL"		, oJson:U5_EMAIL			, Nil} )
				aAdd( aContato,{ "U5_ATIVO"		, oJson:U5_ATIVO			, Nil} )
				aAdd( aContato,{ "U5_ZENIMP"	, oJson:U5_ZENIMP			, Nil} )
				aAdd( aContato,{ "U5_ZENINTE"	, oJson:U5_ZENINTE			, Nil} )
				aAdd( aContato,{ "U5_ZENINCL"	, oJson:U5_ZENINCL			, Nil} )
				aAdd( aContato,{ "U5_ZENDTHR"	, DtoS(Date()) + Time()	, Nil} ) // Data da Ultima Alteracao
				
				If !Empty( oJson:U5_END ) .And. !Empty( oJson:U5_CEP ) .And. !Empty( oJson:U5_BAIRRO ) .And. ;
				   !Empty( oJson:U5_MUN ) .And. !Empty( oJson:U5_EST )

					aAdd( aAuxDados, {"AGA_TIPO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGA_PADRAO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGA_END"		, oJson:U5_END 	, Nil} )
					aAdd( aAuxDados, {"AGA_CEP"		, oJson:U5_CEP 	, Nil} )
					aAdd( aAuxDados, {"AGA_BAIRRO"	, oJson:U5_BAIRRO	, Nil} )
					aAdd( aAuxDados, {"AGA_MUNDES"	, oJson:U5_MUN	, Nil} )
					aAdd( aAuxDados, {"AGA_EST"		, oJson:U5_EST 	, Nil} )
					aAdd( aEndereco, aAuxDados )				
					aAuxDados := {}

					aAdd( aAuxDados, {"AGB_TIPO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGB_PADRAO"	, "1"			, Nil} )
					aAdd( aAuxDados, {"AGB_DDI"		, ""				, Nil} )
					aAdd( aAuxDados, {"AGB_DDD"		, oJson:U5_DDD	, Nil} )
					aAdd( aAuxDados, {"AGB_TELEFO"	, oJson:U5_FONE	, Nil} )
					aAdd( aTelefone, aAuxDados)
									
				EndIf				
								
				lMsErroAuto    := .F.
				lAutoErrNoFile := .T.
				MSExecAuto({|x,y,z,a,b|TMKA070(x,y,z,a,b)},aContato,4,aEndereco,aTelefone, .F.)//3- Inclusão, 4- Alteração, 5- Exclusão
				
				If lMsErroAuto
			
					aMsg := GetAutoGRLog()
					aEval(aMsg,{|x| cErrorLog += x + CRLF })
				
					ConOut(cErrorLog)
				
			 		//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMsg := "Erro ao alterar. Verifique o Log de Integracao."		 	
					U_ZENA010(cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data d	a execucao
							 Time(),;							// Hora da execucao
							 cMsg,;							// Mensagem resumida
							 cErrorLog,;						// Mensagem detalhada
							 "PUT",;							// Tipo de operacao
	 	 	 	 	 		 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao							 
		 			
		 			lOK := .F.		
		 			SetRestFault( 4, "Erro ao alterar o Contato. Verifique o Log de Integracao do Protheus." )		
					/*::SetResponse('{')
					::SetResponse('"errorCode": "4",')
					::SetResponse('"errorMessage": "Erro ao alterar o Contato. Verifique o Log de Integracao do Protheus."')
					::SetResponse('}')*/										
										 		
				Else

					//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMSg := "Contato " + cValToChar( oJson:U5_ZENINTE ) + " alterado com sucesso."
					U_ZENA010(cValToChar( oJson:U5_ZENINTE ),;	// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Contato alterado com sucesso",;	// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "PUT",;							// Tipo de operacao
	 	 	 	 	 		 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 		 cBody) 							// Estrutura Json enviada na requisicao							 
				
					::SetResponse('{')
					::SetResponse('"errorCode": "5",')
					::SetResponse('"errorMessage": "Contato alterado com sucesso."')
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
				  "CONTATO",;							// Rotina executada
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
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³ 16/03/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro de Contatos ³±±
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
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD DELETE WSRECEIVE U5_FILIAL,U5_CODCONT WSSERVICE ZENCONTATO

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cU5Fil		:= ""
	Local aMsg		:= {}
	Local aContato 	:= {}
	Local aEndereco 	:= {}
	Local aTelefone 	:= {}
	Local aAuxDados 	:= {}
	Local oJson
	
	Private lMsErroAuto    := .F.
	Private lAutoErrNoFile := .T.
	
	ConOut("EXECUTANDO DELETE CONTATO")
	ConOUt( ::U5_FILIAL )
	ConOUt( ::U5_CODCONT )

	::SetContentType("application/json")	// define o tipo de retorno do método
	
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::U5_FILIAL ) .And. Empty( ::U5_CODCONT )
		
		lOK := .F.

		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
 		cMsg := "Para realizar a exclusao de um contato a chave deve ser informada nos parametros: " + CRLF
 		cMsg += " U5_FILIAL + U5_CODCONT"
 		
		U_ZENA010( "",;									// Campos Chave
				  "CONTATO",;								// Rotina executada
				  Date(),;								// Data da execucao
				  Time(),;								// Hora da execucao
				  "Parametros necessarios nao informados",;	// Mensagem resumida
				  cMsg,;									// Mensagem detalhada
				  "DELETE",;								// Tipo de operacao
 	 	 		  "2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		  "") 									// Estrutura Json enviada na requisicao				  

		SetRestFault( 1, "Parametros necessarios nao informados." ) 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Parametros necessarios nao informados."')
		::SetResponse('}')*/		
	Else
	
		//+------------------------------------------------+
		//| Testa o campo Filial - Compartilhado/Exclusivo |
		//+------------------------------------------------+
		If AllTrim( ::U5_FILIAL ) == "0"
			cU5Fil := Space( TamSX3("U5_FILIAL")[01] )
		Else
			cU5Fil := AllTrim( ::U5_FILIAL )
		EndIf
		
		//+-------------------------------------+
		//| Valida se o contato esta cadastrado |
		//+-------------------------------------+
		dbSelectArea("SU5")
		dbSetOrder(1)//U5_FILIAL+U5_CODCONT
		If !dbSeek( PadR( cU5Fil, TamSX3("U5_FILIAL")[01] ) + ::U5_CODCONT )

	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Codigo do Contato informado, nao encontrado (" + ::U5_CODCONT + ")."
			U_ZENA010( ::U5_CODCONT,;				// Campos Chave
					 "CONTATO",;					// Rotina executada
					 Date(),;						// Data da execucao
					 Time(),;						// Hora da execucao
					 "Contato nao encontrado.",;	// Mensagem resumida
					 cMsg,;						// Mensagem detalhada
					 "DELETE",;					// Tipo de operacao
 	 	 		  	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		  	 "") 						// Estrutura Json enviada na requisicao					 
						 
				lOK := .F.		
				SetRestFault( 2, "Contato nao encontrado no cadastro." )				 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "Contato nao encontrado no cadastro."')
				::SetResponse('}')*/						
				
		EndIf
		
		If lOK// Se as validacoes acima estiverem OK

				aAdd( aContato,{ "U5_FILIAL"	, cU5Fil			, Nil} )
				aAdd( aContato,{ "U5_CODCONT"	, ::U5_CODCONT	, Nil} )
				aAdd( aContato,{ "U5_CONTAT"	, "a"			, Nil} )
				aAdd( aContato,{ "U5_EMAIL"		, "a"			, Nil} )
								
				lMsErroAuto    := .F.
				lAutoErrNoFile := .T.
				MSExecAuto({|x,y,z,a,b|TMKA070(x,y,z,a,b)},aContato,5,aEndereco,aTelefone, .F.)//3- Inclusão, 4- Alteração, 5- Exclusão
				
				If lMsErroAuto
			
					aMsg := GetAutoGRLog()
					aEval(aMsg,{|x| cErrorLog += x + CRLF })
				
					ConOut(cErrorLog)
				
			 		//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMsg := "Erro ao alterar. Verifique o Log de Integracao."		 	
					U_ZENA010( ::U5_CODCONT,;	// Campos Chave
							 "CONTATO",;		// Rotina executada
							 Date(),;			// Data da execucao
							 Time(),;			// Hora da execucao
							 cMsg,;			// Mensagem resumida
							 cErrorLog,;		// Mensagem detalhada
							 "DELETE",;		// Tipo de operacao
 	 	 		  			 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		  			 "") 			// Estrutura Json enviada na requisicao							 
		 		
					/*::SetResponse('{')
					::SetResponse('"errorCode": "3",')
					::SetResponse('"errorMessage": "Erro ao excluir o Contato. Verifique o Log de Integracao do Protheus."')
					::SetResponse('}')*/
					lOK := .F.
					SetRestFault( 3, "Erro ao excluir o Contato. Verifique o Log de Integracao do Protheus." )										 		
					
				Else

					//+--------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG |
			 		//+--------------------------------------------+
			 		cMSg := "Contato "+ ::U5_CODCONT +" excluido com sucesso."
					U_ZENA010(::U5_CODCONT,;					// Campos Chave
							 "CONTATO",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Contato excluido com sucesso",;	// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "DELETE",;						// Tipo de operacao
			 	 	 		 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	 	 		 "") 							// Estrutura Json enviada na requisicao							 
				
					::SetResponse('{')
					::SetResponse('"errorCode": "4",')
					::SetResponse('"errorMessage": "Contato excluido com sucesso."')
					::SetResponse('}')
				
				EndIf		
		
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



Static Function  ZENTMK070( aContato )
Local cCodContato := "XX--XX"

	/*

	aAdd( aContato,{ "U5_CONTAT"	, Upper( oJson:U5_CONTAT )	, Nil} )
	aAdd( aContato,{ "U5_CPF"		, oJson:U5_CPF			, Nil} )								
	aAdd( aContato,{ "U5_END"		, oJson:U5_END			, Nil} )
	aAdd( aContato,{ "U5_BAIRRO"	, oJson:U5_BAIRRO 			, Nil} )
	aAdd( aContato,{ "U5_MUN"		, oJson:U5_MUN			, Nil} )
	aAdd( aContato,{ "U5_EST"		, oJson:U5_EST			, Nil} )				
	aAdd( aContato,{ "U5_RG"		, oJson:U5_RG				, Nil} )								
	aAdd( aContato,{ "U5_CEP"		, oJson:U5_CEP			, Nil} )
	aAdd( aContato,{ "U5_DDD"		, oJson:U5_DDD			, Nil} )
	aAdd( aContato,{ "U5_FONE"		, oJson:U5_FONE			, Nil} )				
	aAdd( aContato,{ "U5_EMAIL"		, oJson:U5_EMAIL			, Nil} )
	aAdd( aContato,{ "U5_ATIVO"		, oJson:U5_ATIVO			, Nil} )
	aAdd( aContato,{ "U5_ZENIMP"	, oJson:U5_ZENIMP			, Nil} )
	aAdd( aContato,{ "U5_ZENINTE"	, oJson:U5_ZENINTE			, Nil} )
	aAdd( aContato,{ "U5_ZENINCL"	, oJson:U5_ZENINCL			, Nil} )
	aAdd( aContato,{ "U5_ZENDTHR"	, DtoS(Date()) + Time()	, Nil} ) // Data da Ultima Alteracao

	
	*/

	If len( aContato ) > 0
	
		SU5->( dbSelectArea("SU5") )
		SU5->( dbGoBottom() ) 
		SU5->( RecLock( "SU5", INCLUSAO ) )
		
		SU5->U5_CODCONT := GetSXENum('SU5','U5_CODCONT')
		
		SU5->U5_CONTAT  := aContato[  1 ][2]
		SU5->U5_CPF     := aContato[  2 ][2]
		SU5->U5_END     := aContato[  3 ][2]
		SU5->U5_BAIRRO  := aContato[  4 ][2]
		SU5->U5_MUN     := aContato[  5 ][2]
		SU5->U5_EST     := aContato[  6 ][2]
		SU5->U5_RG      := aContato[  7 ][2]
		SU5->U5_CEP     := aContato[  8 ][2]
		SU5->U5_DDD     := aContato[  9 ][2]
		SU5->U5_FONE    := aContato[ 10 ][2]
		SU5->U5_EMAIL   := aContato[ 11 ][2]
		SU5->U5_ATIVO   := aContato[ 12 ][2]
		SU5->U5_ZENIMP  := aContato[ 13 ][2]
		SU5->U5_ZENINTE := aContato[ 14 ][2]
		SU5->U5_ZENINCL := aContato[ 15 ][2]	
		
		SU5->U5_ZENDTHR := aContato[ 16 ][2]
		
		SU5->U5_MSBLQL  := "2"
		// SU5->U5_AGBRES  := ""
					
		SU5->( MsUnLock() )
		
		cCodContato := SU5->U5_CODCONT 

    Endif

Return ( cCodContato )

