#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS060 ³ Autor ³ Denis Rodrigues     ³ Data ³ 24/02/2016 ³±±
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
WSRESTFUL ZENCONTRATO DESCRIPTION "API para Integração da tabela de Contratos Customizado do Protheus."
	
	WSDATA Z1_FILIAL 	AS STRING
	WSDATA Z1_CODIGO  	AS STRING
	WSDATA Z1_CLIENTE	AS STRING
	WSDATA Z1_LOJA	AS STRING
	WSDATA Z1_STATUS	AS STRING
	WSDATA Z1_ZENIMP	AS STRING
	WSDATA Z1_DTHRDE	AS STRING
	WSDATA Z1_DTHRATE	AS STRING
	WSDATA Z1_DELETED	AS STRING
	
	WSMETHOD GET  	DESCRIPTION "Lista  as entidades do Contrato customizado do Protheus."	WSSYNTAX "/zencontrato?z1_filial=01&z1_cod=000123&z1_cliente=147852&z1_loja=01"
	WSMETHOD POST 	DESCRIPTION "Insere as entidades no Contrato customizado do Protheus."	WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades no Contrato customizado do Protheus."	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades no Contrato customizado do Protheus." 	WSSYNTAX "/zencontrato?z1_filial=01&z1_cod=000123"
 
END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   24/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem da tabela de Contratos customizada    ³±±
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
WSMETHOD GET WSRECEIVE Z1_FILIAL,Z1_CODIGO,Z1_CLIENTE,Z1_LOJA,Z1_STATUS,Z1_ZENIMP,Z1_DTHRDE,Z1_DTHRATE,Z1_DELETED WSSERVICE ZENCONTRATO

	Local cQuery		:= ""
	Local cAliasT		:= GetNextAlias()
	Local cMsg		:= ""
	Local cZ1Fil		:= ""
	Local cDataDe		:= ""
	Local cDataAte	:= ""
	Local cHoraDe		:= ""
	Local cHoraAte	:= ""
	Local cDelet		:= ""
	Local nX			:= 0
	Local lOK			:= .T.
	
	RPCSetType(3)	
	 
	::SetContentType("application/json")	// define o tipo de retorno do método

	ConOut("EXECUTANDO METODO GET CONTRATO")
	
	ConOUt( ::Z1_FILIAL )
	ConOUt( ::Z1_CODIGO )
	ConOUt( ::Z1_CLIENTE )
	ConOUt( ::Z1_LOJA )
	ConOUt( ::Z1_STATUS )
	ConOUt( ::Z1_ZENIMP )
	ConOut( ::Z1_DTHRDE )
	ConOut( ::Z1_DTHRATE )
	ConOut( ::Z1_DELETED )
		
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If 	Empty( ::Z1_FILIAL )	
	
		cMsg	:= "Informar Filial no Parametro"
		lOK	:= .F.

		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		U_ZENA010("",;		// Campos Chave
				 "CONTRATO",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
	 	 	 	 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 "") 		// Estrutura Json enviada na requisicao				 
					 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar Filial no parametro."')
		::SetResponse('}')
		//SetRestFault( 1, "Informar ao menos Filial no parametro." )		
		
	EndIf
						
	If lOK// Se as validacoes acima estiverem OK
	
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::Z1_FILIAL ) == "0"
			cZ1Fil := Space( TamSX3("Z1_FILIAL")[01] )
		Else
			cZ1Fil := PadR( ::Z1_FILIAL, TamSX3("Z1_FILIAL")[01] )
		EndIf
		 			
		cQuery := " SELECT SZ1.Z1_FILIAL,"
		cQuery += "        SZ1.Z1_CODIGO,"
		cQuery += "        SZ1.Z1_CLIENTE,"
		cQuery += "        SZ1.Z1_LOJA,"
		cQuery += "        SZ1.Z1_STATUS,"
		cQuery += "        SZ1.Z1_ZENIMP,"
		cQuery += "        SA1.A1_NOME,"
		cQuery += "        SZ1.Z1_ZENDTHR,"
		cQuery += "        SZ1.Z1_PEDCOMR,"
		cQuery += "        SZ1.Z1_AUTORIZ,"
		cQuery += "        SZ1.Z1_MODALID,"
		cQuery += "        SZ1.Z1_FORMPAG,"
		cQuery += "        SZ1.Z1_BANCO,"
		cQuery += "        SZ1.Z1_AGENCIA,"
		cQuery += "        SZ1.Z1_CONTA,"
		cQuery += "        SZ1.D_E_L_E_T_ AS DELETED"
		cQuery += " FROM " + RetSQLName("SZ1") + " SZ1,"
		cQuery +=	            RetSQLName("SA1") + " SA1"
		cQuery += " WHERE SZ1.Z1_FILIAL = '" + cZ1Fil + "'"
		  	
		If !Empty( ::Z1_CODIGO )	  	
			cQuery += "   AND SZ1.Z1_CODIGO  = '" + ::Z1_CODIGO + "'"	  		
		EndIf
		
		If !Empty( ::Z1_CLIENTE )
			cQuery += "   AND SZ1.Z1_CLIENTE  = '" + ::Z1_CLIENTE + "'"
		EndIf		 
		
		If !Empty( ::Z1_LOJA )
			cQuery += "   AND SZ1.Z1_LOJA  = '" + ::Z1_LOJA + "'"
		EndIf
		
		If !Empty( ::Z1_STATUS )
			cQuery += "   AND SZ1.Z1_STATUS  = '" + ::Z1_STATUS + "'"
		EndIf
		
		If !Empty( ::Z1_ZENIMP )
			cQuery += "   AND SZ1.Z1_ZENIMP  = '" + ::Z1_ZENIMP + "'"
		EndIf

	   	If !Empty( ::Z1_DTHRDE ) .Or. !Empty( ::Z1_DTHRATE )
	   	
			cDataDe	:= DtoS( CtoD( SubStr( ::Z1_DTHRDE, 1, 10 ) ) )
	   		cDataAte	:= DtoS( CtoD( SubStr( ::Z1_DTHRATE,1, 10 ) ) ) 
	   		cHoraDe	:= SubStr( ::Z1_DTHRDE, 11 ) 
	   		cHoraAte	:= SubStr( ::Z1_DTHRATE, 11 )

	   		cDataDe	:= SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte	:= SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )	   		
	   			   		
	   		cQuery  += "  AND Z1_ZENDTHR BETWEEN '" + cDataDe  + " " + cHoraDe  + "' AND '" + cDataAte  + " " + cHoraAte + "'"
	   		
	   	EndIf		
				
 		If !Empty( ::Z1_DELETED ) .And. Upper( ::Z1_DELETED ) == "FALSE"
  			cQuery += "   AND SZ1.D_E_L_E_T_<>'*'"
  		EndIf			

 		If !Empty( ::Z1_DELETED ) .And. Upper( ::Z1_DELETED ) == "TRUE"
  			cQuery += "   AND SZ1.D_E_L_E_T_ = '*'"
  		EndIf		
		
		cQuery += " AND SA1.A1_COD  = SZ1.Z1_CLIENTE"
		cQuery += " AND SA1.A1_LOJA = SZ1.Z1_LOJA"
		cQuery += " AND SA1.D_E_L_E_T_<>'*'"
		
		cQuery += " ORDER BY SZ1.Z1_CODIGO"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
		
			::SetResponse('[')
	  		  		
			While ( cAliasT )->( !EOF() )
		  		
				If nX >= 1
					::SetResponse(',')
				EndIf
				
				cDelet := If( ( cAliasT )->DELETED == "*", "true", "false")

				cDataDe	:= SubStr( ( cAliasT )->Z1_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->Z1_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->Z1_ZENDTHR, 1,4 ) 
		   		cHoraDe	:= SubStr( ( cAliasT )->Z1_ZENDTHR, 12 )		   			
		   					   				
				::SetResponse('{"Z1_FILIAL":'	+ CHR(34)	 + ( cAliasT )->Z1_FILIAL			+ CHR(34) +;
						 	',"Z1_CODIGO":'	+ CHR(34)	 + ( cAliasT )->Z1_CODIGO			+ CHR(34) +;
						 	',"Z1_CLIENTE":'	+ CHR(34)	 + ( cAliasT )->Z1_CLIENTE			+ CHR(34) +;
						 	',"Z1_LOJA":'		+ CHR(34)	 + ( cAliasT )->Z1_LOJA 			+ CHR(34) +;
						 	',"Z1_NOME":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_NOME )	+ CHR(34) +;
						 	',"Z1_STATUS":'	+ CHR(34)	 + ( cAliasT )->Z1_STATUS			+ CHR(34) +;						 	
						 	',"Z1_PEDCOMR":'	+ CHR(34)	 + ( cAliasT )->Z1_PEDCOMR			+ CHR(34) +;
						 	',"Z1_AUTORIZ":'	+ CHR(34)	 + ( cAliasT )->Z1_AUTORIZ			+ CHR(34) +;						 	
						 	',"Z1_MODALID":'	+ CHR(34)	 + ( cAliasT )->Z1_MODALID			+ CHR(34) +;
						 	',"Z1_FORMPAG":'	+ CHR(34)	 + ( cAliasT )->Z1_FORMPAG			+ CHR(34) +;						 									 						 	
						 	',"Z1_BANCO":'	+ CHR(34)	 + ( cAliasT )->Z1_BANCO			+ CHR(34) +;
						 	',"Z1_AGENCIA":'	+ CHR(34)	 + ( cAliasT )->Z1_AGENCIA			+ CHR(34) +;
						 	',"Z1_CONTA":'	+ CHR(34)	 + ( cAliasT )->Z1_CONTA			+ CHR(34) +;						 	
						 	',"Z1_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe	 			+ CHR(34) +;
						 	',"Z1_DELETED":'	+ CHR(34)	 + cDelet							+ CHR(34)	 +;						 	
						 	',"Z1_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->Z1_ZENIMP 			+ CHR(34) + '}')
						 							 	
				nX++
			    	
				( cAliasT )->( dbSkip() )
		  			
			EndDo
	  	
			::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
	  	
		Else
			
			lOK := .F.		
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nenhum contrato a ser exibido."')
			::SetResponse('}')
			//SetRestFault( 2, "Nenhum contrato a ser exibido." )						
			
			cMsg := "Nao existem Contratos para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de Contratos esta vazia." + CRLF
			
	 		//+-------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG|
 			//+-------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "CONTRATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhum contrato a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 "") 							// Estrutura Json enviada na requisicao					 
			
		EndIf

	EndIf
  	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  24/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao da entidade Contrato no Protheus      ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENCONTRATO

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cZ1Fil		:= ""
	Local aVetor		:= {}
	Local oJson

	// 
	// Local cConta655   := "10176570-8"   // Tava errado. Alterei em  03/01/2018 - Luciano S. de Souza
	Local cConta655   := "1017657-8"	
	Local cAgencia655 := "0001"
	Local cBanco655   := "XXX"
	
	Local lBanco655   := .F.
	Local lCtaBoleto  := .F.		
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO POST CONTRATO")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	If FWJsonDeserialize( cBody,@oJson )
			
		If AllTrim( oJson:Z1_FILIAL ) == "0"
			cZ1Fil := Space( TamSX3("Z1_FILIAL")[01] )
		Else
			cZ1Fil := PadR( oJson:Z1_FILIAL, TamSX3("Z1_FILIAL")[01] )
		EndIf
		
		//+------------------------------------------+
		//| Verifica se o contrato existe no sistema |
		//+------------------------------------------+		
		dbSelectArea("SZ1")
		dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
		If dbSeek( cZ1Fil + PadR( oJson:Z1_CODIGO, TamSX3("Z1_CODIGO")[01] ) )
		
			lOK := .F.
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Contrato ja cadastrado."')
			::SetResponse('}')*/
			SetRestFault( 1, "Contrato ja cadastrado." )			
			
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Ja existe um registro com a chave informada (" + oJson:Z1_CODIGO + "). O POST foi cancelado."
			U_ZENA010(oJson:Z1_CODIGO,;					// Campos Chave
					 "CONTRATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Contrato ja consta no cadastro.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "POST",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 							// Estrutura Json enviada na requisicao					 
		
		EndIf
					
		//+-----------------------------------+
		//| Valida se existe o cliente e loja |
		//+-----------------------------------+
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:Z1_CLIENTE + oJson:Z1_LOJA )
		
			cMsg := "O cliente informado nao foi encontrado no sistema."
			U_ZENA010(oJson:Z1_CLIENTE + oJson:Z1_LOJA,;	// Campos Chave
					 "CONTRATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Cliente nao encontrado",;			// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "POST",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 							// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			SetRestFault( 2, "O cliente informado nao foi encontrado no sistema." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "O cliente informado nao foi encontrado no sistema."')
			::SetResponse('}')*/
		
		EndIf
		
		//+---------------------------------------+
		//| Verifica se o status informado existe |
		//+---------------------------------------+
		If !AllTrim( oJson:Z1_STATUS ) $ "ASCI"
		
			cMsg := "Status informado nao e valido." + CRLF
			cMsg += "Os status validos sao:" + CRLF
			cMsg += "A=Ativo." + CRLF
			cMsg += "S=Suspenso." + CRLF
			cMsg += "C=Cancelado." + CRLF
			cMsg += "I=Inativo." + CRLF
			U_ZENA010(oJson:Z1_CLIENTE + oJson:Z1_LOJA,;	// Campos Chave
					 "CONTRATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Status invalido",;				// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "POST",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 							// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			SetRestFault( 3, "Status informado nao e valido." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Status informado nao e valido."')
			::SetResponse('}')*/			
					
		EndIf
												
		If lOK// Se todas as validacoes acima estiverem OK
		
			dbSelectArea("SZ1")
			RecLock( "SZ1",.T. )
				SZ1->Z1_FILIAL 	:= oJson:Z1_FILIAL
				SZ1->Z1_CODIGO 	:= oJson:Z1_CODIGO
				SZ1->Z1_CLIENTE	:= oJson:Z1_CLIENTE
				SZ1->Z1_LOJA	:= oJson:Z1_LOJA
				SZ1->Z1_ZENIMP 	:= oJson:Z1_ZENIMP
				SZ1->Z1_MODALID	:= oJson:Z1_MODALID				
				SZ1->Z1_PEDCOMR	:= oJson:Z1_PEDCOMR
				SZ1->Z1_AUTORIZ	:= oJson:Z1_AUTORIZ
				SZ1->Z1_FORMPAG	:= oJson:Z1_FORMPAG							
				SZ1->Z1_BANCO	:= oJson:Z1_BANCO

				lBanco655   := ( AllTrim( oJson:Z1_BANCO ) == "655"  .or.  oJson:Z1_BANCO == "655"  .or.  cBanco655 == "655"  .or.  AllTrim( cBanco655 ) == "655"  )
				lCtaBoleto  := ( AllTrim( oJson:Z1_CONTA ) == "01157-7"  .or.  oJson:Z1_CONTA == "01157-7" )
	
	
	 			If  lBanco655  .and. lCtaBoleto 
					SZ1->Z1_AGENCIA	:= cAgencia655
					SZ1->Z1_CONTA	:= cConta655
				Else					
				    SZ1->Z1_AGENCIA	:= oJson:Z1_AGENCIA
				    SZ1->Z1_CONTA	:= oJson:Z1_CONTA
				Endif
				
			Msunlock()

			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Contrato incluido com sucesso."
			U_ZENA010(oJson:Z1_CODIGO,;	// Campos Chave
					 "CONTRATO",;		// Rotina executada
					 Date(),;	  		// Data da execucao
					 Time(),;			// Hora da execucao
					 cMsg,;			// Mensagem resumida
					 cMsg,; 			// Mensagem detalhada
					 "POST",;			// Tipo de operacao
	 	 	 	 	 "1",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 			// Estrutura Json enviada na requisicao	
	 	 	 	 	 					 
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Contrato incluido com sucesso.",')
			::SetResponse('"id_protheus": ' + CHR(34) + xFilial("SZ1") + "|" + oJson:Z1_CODIGO + CHR(34) )
			::SetResponse('}')			

			// Envia para a função que trata o complemento do cadastro de cliente conforme contrato
			If Alltrim(oJson:Z1_MODALID	) == "2"
  			   GRAVA_CONTRACT_PRE(oJson:Z1_CLIENTE, PadR( "01", TamSX3("Z1_LOJA")[01] ))
            Endif		 
		 								 		
		EndIf
		
	Else

		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		
		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+
		U_ZENA010("",;										// Campos Chave
				 "CONTRATO",;									// Rotina executada
				 Date(),;										// Data da execucao
				 Time(),;										// Hora da execucao
				 "Nao foi possivel processar a estrutura Json",;	// Mensagem resumida
				 cMsg,; 										// Mensagem detalhada
				 "POST",;										// Tipo de operacao
 	 	 	 	 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 	 	 cBody) 										// Estrutura Json enviada na requisicao				 
 						
		/*::SetResponse('{')
		::SetResponse('"errorCode": "5",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
		SetRestFault( 5, "Nao foi possivel processar a estrutura Json." )		
						
	EndIf
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   24/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades na tabela de Contratos  ³±±
±±³          ³ Customizada                                                ³±±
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENCONTRATO

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cZ1Fil		:= ""
	Local aVetor		:= {}
	Local oJson
	
	// 
	// Local cConta655   := "10176570-8"   // Tava errado. Alterei em  03/01/2018 - Luciano S. de Souza
	Local cConta655   := "1017657-8"	
	Local cAgencia655 := "0001"
	Local cBanco655   := "XXX"
	
	Local lBanco655   := .F.
	Local lCtaBoleto  := .F.
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT CONTRATO")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
		 
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto ADPL
		
		If AllTrim( oJson:Z1_FILIAL ) == "0"
			cZ1Fil := Space( TamSX3("Z1_FILIAL")[01] )
		Else
			cZ1Fil := PadR( oJson:Z1_FILIAL, TamSX3("Z1_FILIAL")[01] )
		EndIf
		
		//+------------------------------------------+
		//| Verifica se o contrato existe no sistema |
		//+------------------------------------------+
		dbSelectArea("SZ1")
		dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
		If !dbSeek( cZ1Fil + oJson:Z1_CODIGO )
		
			lOK := .F.
			SetRestFault( 1, "Contrato nao encontrado no sistema." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Contrato nao encontrado no sistema."')
			::SetResponse('}')*/			
			
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Nao foi encontrado o Contrato com a chave informada (" + oJson:Z1_CODIGO + "). O PUT foi cancelado."
			U_ZENA010(oJson:Z1_CODIGO,;				// Campos Chave
					 "CONTRATO",;					// Rotina executada
					 Date(),;						// Data da execucao
					 Time(),;						// Hora da execucao
					 "Contrato nao encontrado.",;	// Mensagem resumida
					 cMsg,;						// Mensagem detalhada
					 "PUT",;						// Tipo de operacao
	 	 	 	 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 						// Estrutura Json enviada na requisicao					 
		
		EndIf
					
		//+-----------------------------------+
		//| Valida se existe o cliente e loja |
		//+-----------------------------------+
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:Z1_CLIENTE + oJson:Z1_LOJA )
		
			cMsg := "O cliente informado nao foi encontrado no sistema."
			U_ZENA010(oJson:Z1_CLIENTE + oJson:Z1_LOJA,;	// Campos Chave
					 "CONTRATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Cliente nao encontrado",;			// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "PUT",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 							// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			SetRestFault( 2, "O cliente informado nao foi encontrado no sistema." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "O cliente informado nao foi encontrado no sistema."')
			::SetResponse('}')*/			
		
		EndIf	
		
		//+---------------------------------------+
		//| Verifica se o status informado existe |
		//+---------------------------------------+
		If !AllTrim( oJson:Z1_STATUS ) $ "ASCI"
	
			cMsg := "Status informado nao e valido." + CRLF
			cMsg += "Os status validos sao:" + CRLF
			cMsg += "A=Ativo." + CRLF
			cMsg += "S=Suspenso." + CRLF
			cMsg += "C=Cancelado." + CRLF
			cMsg += "I=Inativo." + CRLF
			U_ZENA010(oJson:Z1_CLIENTE + oJson:Z1_LOJA,;	// Campos Chave
					 "CONTRATO",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Status invalido",;				// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "PUT",;							// Tipo de operacao
	 	 	 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 							// Estrutura Json enviada na requisicao					 
			
			lOK := .F.
			SetRestFault( 3, "Status informado nao e valido." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Status informado nao e valido."')
			::SetResponse('}')*/			
					
		EndIf			 		
			
		If lOK// Se todas as validacoes estiverem OK
                             
			dbSelectArea("SZ1")
			dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
			dbSeek( cZ1Fil + oJson:Z1_CODIGO )
			
			RecLock( "SZ1",.F. )
				SZ1->Z1_CLIENTE	:= oJson:Z1_CLIENTE
				SZ1->Z1_LOJA		:= oJson:Z1_LOJA
				SZ1->Z1_STATUS 	:= oJson:Z1_STATUS
				SZ1->Z1_ZENIMP 	:= oJson:Z1_ZENIMP	
				SZ1->Z1_MODALID	:= oJson:Z1_MODALID
				SZ1->Z1_PEDCOMR	:= oJson:Z1_PEDCOMR
				SZ1->Z1_AUTORIZ	:= oJson:Z1_AUTORIZ				
				SZ1->Z1_FORMPAG	:= oJson:Z1_FORMPAG	
				SZ1->Z1_BANCO		:= oJson:Z1_BANCO


	
				lBanco655   := ( AllTrim( oJson:Z1_BANCO ) == "655"  .or.  oJson:Z1_BANCO == "655"  .or.  cBanco655 == "655"  .or.  AllTrim( cBanco655 ) == "655"  )
				lCtaBoleto  := ( AllTrim( oJson:Z1_CONTA ) == "01157-7"  .or.  oJson:Z1_CONTA == "01157-7" )
	
	
	 			If  lBanco655  .and. lCtaBoleto 
					SZ1->Z1_AGENCIA	:= cAgencia655
					SZ1->Z1_CONTA	:= cConta655
				Else					
				    SZ1->Z1_AGENCIA	:= oJson:Z1_AGENCIA
				    SZ1->Z1_CONTA	:= oJson:Z1_CONTA
				Endif

			Msunlock()

			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Contrato alterado com sucesso."
			U_ZENA010(oJson:Z1_CODIGO,;	// Campos Chave
					 "CONTRATO",;		// Rotina executada
					 Date(),;			// Data da execucao
					 Time(),;			// Hora da execucao
					 cMsg,;			// Mensagem resumida
					 cMsg,; 			// Mensagem detalhada
					 "PUT",;			// Tipo de operacao
	 	 	 	 	 "1",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	 cBody) 			// Estrutura Json enviada na requisicao					 
					 
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Contrato alterado com sucesso."')
			::SetResponse('}')					 

			// Envia para a função que trata o complemento do cadastro de cliente conforme contrato
			If Alltrim(oJson:Z1_MODALID	) == "2"
  			   GRAVA_CONTRACT_PRE(oJson:Z1_CLIENTE, PadR( "01", TamSX3("Z1_LOJA")[01] ))
            Endif																									
		EndIf
		
	Else
	
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+		
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
		U_ZENA010( "",;										// Campos Chave
				  "CLIENTE",;									// Rotina executada
				  Date(),;									// Data da execucao
				  Time(),;									// Hora da execucao
				  "Nao foi possivel processar a estrutura Json",;	// Mensagem resumida
				  cMsg,; 										// Mensagem detalhada
				  "PUT",;										// Tipo de operacao
	 	 	 	  "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	  cBody) 										// Estrutura Json enviada na requisicao				  

		lOK := .F.
		SetRestFault( 5, "Nao foi possivel processar a estrutura Json." )
		/*::SetResponse('{')
		::SetResponse('"errorCode": "5",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/							 
					 			
	EndIf

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades do Contrato Customizado  ³±±
±±³          ³ no Protheus                                                ³±±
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
WSMETHOD DELETE WSRECEIVE Z1_FILIAL,Z1_CODIGO WSSERVICE ZENCONTRATO

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cZ1Fil		:= ""
	Local aVetor		:= {}
	Local oJson
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO DELETE CONTRATO")

	::SetContentType("application/json")	// define o tipo de retorno do método

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::Z1_FILIAL ) .And. Empty( ::Z1_CODIGO )
		
		lOK := .F.

		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
 		cMsg := "Nao foi informado nenhum parametro."
		U_ZENA010( "",;			// Campos Chave
				  "CONTRATO",;	// Rotina executada
				  Date(),;		// Data da execucao
				  Time(),;		// Hora da execucao
				  cMsg,;			// Mensagem resumida
				  cMsg,;			// Mensagem detalhada
				  "DELETE",;		// Tipo de operacao
	 	 	 	  "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	  "") 			// Estrutura Json enviada na requisicao				  
 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')*/
		SetRestFault( 1, "Nao foi informado nenhum parametro." )			
		
	Else
	
		If AllTrim( ::Z1_FILIAL ) == "0"
			cZ1Fil := Space( TamSX3("Z1_FILIAL")[01] )
		Else
			cZ1Fil := PadR( ::Z1_FILIAL, TamSX3("Z1_FILIAL")[01] )
		EndIf
			
		//+-------------------------------+
		//| Verifica se existe o Contrato |
		//+-------------------------------+	
		dbSelectArea("SZ1")
		dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
		If !dbSeek( cZ1Fil + ::Z1_CODIGO )
			
			lOK := .F.
			SetRestFault( 2, "Contrato nao encontrado no sistema." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Contrato nao encontrado no sistema."')
			::SetResponse('}')*/			
		
		 	//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
			cMsg := "Nao foi possivel localizar um contrado com o codigo " + ::Z1_CODIGO + " a exclusao nao foi realizada."
			 					
			U_ZENA010( cZ1Fil + ::Z1_CODIGO,;					// Campos Chave
				 	  "CONTRATO",;							// Rotina executada
					  Date(),;								// Data da execucao
					  Time(),;								// Hora da execucao
					  "Contrato nao encontrado no sistema.",;		// Mensagem resumida
					  cMsg,;									// Mensagem detalhada
					  "DELETE",;								// Tipo de operacao
	 	 	 	 	  "2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	 	  "") 									// Estrutura Json enviada na requisicao					  
			 					
		EndIf
		 					
	EndIf
		 							 			 							 	
	If lOK// Se estiver tudo OK com as validacoes
	
		dbSelectArea("SZ1")
		dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
		dbSeek( cZ1Fil + ::Z1_CODIGO )		
		RecLock("SZ1", .F. )
			dbDelete()
		Msunlock()
	
		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+
		cMsg := "Contrato "+ ::Z1_CODIGO + " excluido com sucesso."
		U_ZENA010( cZ1Fil + ::Z1_CODIGO,;			// Campos Chave
				  "CONTRATO",;					// Rotina executada
				  Date(),;						// Data da execucao
				  Time(),;						// Hora da execucao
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
	
Return( lOK )

// ------------------------------------------------------------------------------------------------- //
// Função que realiza a inclusão ou alteração dos dados do Cliente incluído (POST) ou Alterado (PUT) //
// referente ao tratamento de envio de PIX.                                                          //
// A Regra é:                                                                                        //
// Se pModalidade = 1, indica que é um contrato PÓS (AI0_RECPIX := 3 - Não Gera PIX)                 //
// Se pModalidade = 2, indica que é um contrato PRÉ (AI0_RECPIX := 1 - Gera PIX s/envio de Email)    //
// Se não existe o registro na tabela AI0 - Complemento do Cadastro de Cliente,o Inclui senão Altera //
// Parâmetros recebidos.: pCliente    -> Código do Cliente                                           //
//                        pLoja       -> Loja do Cliente                                             //
// ------------------------------------------------------------------------------------------------- //

Static Function GRAVA_CONTRACT_PRE(pCliente, pLoja)

   // Verifica existem dados de complemento para o Cliente na tabela AI0
   dBselectarea("AI0")
   dBsetorder(1)
   If dBseek(xFilial("AI0") + pCliente + pLoja)

      // Altera o registro quando encontra
	  RecLock( "AI0", .F. )
      AI0->AI0_RECPIX := "1" //  1 = Gera PIX sem envio de notificação via email
      Msunlock()

   Else

	  // Inclui registro quando não encontra
	  RecLock( "AI0", .T. )   
      AI0->AI0_CODCLI := pCliente
      AI0->AI0_LOJA   := pLoja
      AI0->AI0_INTEG  := "2 "
      AI0->AI0_RECPIX := "1" // 1 = Gera PIX sem envio de notificação via email
	  Msunlock()
   
   Endif

Return(.T.)   
