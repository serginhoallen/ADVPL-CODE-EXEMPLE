#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

#DEFINE INCLUSAO  .T.
#DEFINE ALTERACAO .F.

#DEFINE TRUE  .T.
#DEFINE FALSE .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS030 ³ Autor ³ Denis Rodrigues     ³ Data ³ 12/02/2016 ³±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA - PEDIDO DE VENDA                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Leandro M  ³ Jun/16 ³ Adicao da funcao de geracao de Nota Fiscal      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL INVOICES DESCRIPTION "API para Integração do Pedido de Venda do Protheus."
	
	WSDATA InvoiceId AS STRING
	
	WSMETHOD GET  	DESCRIPTION "Lista entidades no Pedido de Venda do Protheus."	WSSYNTAX "/INVOICES?InvoiceId=123456"
	WSMETHOD POST 	DESCRIPTION "Insere entidades no Pedido de Venda do Protheus."	WSSYNTAX "/"	
	WSMETHOD PUT  	DESCRIPTION "Altera entidades no Pedido de Venda do Protheus."	WSSYNTAX "/"	
	WSMETHOD DELETE	DESCRIPTION "Exclui entidades no Pedido de Veda do Protheus." 	WSSYNTAX "/INVOICES?InvoiceId=123456"	
 
END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   12/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem do Pedido de Vendas do Protheus       ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ //C5_NATUREZ,
WSMETHOD GET WSRECEIVE InvoiceId WSSERVICE INVOICES

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg		:= ""
	Local cNumPed	:= ""
	Local cC5Fil	:= ""
	//Local cDelet	:= ""	
	//Local cLine		:= ""
	//Local cObsNFE	:= ""
	//Local cDataDe	:= ""
	//Local cDataAte	:= ""
	//Local cHoraDe	:= ""
	//Local cHoraAte	:= ""	
	//Local nLine		:= 0
	//Local nCont		:= 0		
	Local nX		:= 0
	Local nY		:= 0
	Local lOK		:= .T.	
	//Local aArquivo 	:= {}
	                
	Local cAmbiente := GetEnvServer()
                                
	RPCSetType(3)

	// Para exibir a data em formato  DD/MM/AAAA	 
	__SetCentury( "ON" )

	// define o tipo de retorno do método
	::SetContentType("application/json")	
	
	ConOut( "[INFO][ZENVIA] [INVOICES GET RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cAmbiente + "]" )	


	//+--------------------------------------------------------+
	//| Verificar se passou pelo menos a filial como parametro |
	//+--------------------------------------------------------+
	If Empty( ::InvoiceId )
	
		lOK := .F.
		
		cMsg := "Informar InvoiceId nos parametros."

		//+-------------------------------------------+
		//| Grava o processamento em uma tabela de LOG|
		//+-------------------------------------------+
		U_ZENA010("",;		// Campos Chave
				 "PEDVENCHAR",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
				 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 "")	 		// Estrutura Json enviada na requisicao				 
					 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar filial nos parametros."')
		::SetResponse('}')
		//SetRestFault( 1, "Informar filial nos parametros." )
	
	Else
	
		cC5Fil := Space( TamSX3("C5_FILIAL")[01] )
		
		cQuery := " SELECT SC5.C5_FILIAL,"
		cQuery += "        SC5.C5_NUM,"
      	cQuery += "        SC5.C5_TIPO,"
	   	cQuery += "        SC5.C5_CLIENTE,"
	  	cQuery += "        SC5.C5_LOJACLI,"
	  	cQuery += "        SC5.C5_EMISSAO,"
	  	cQuery += "        SC5.C5_TIPOCLI,"
	   	cQuery += "        SC5.C5_CONDPAG,"
	   	cQuery += "        SC5.C5_MOEDA,"
	   	//cQuery += "        SC5.C5_NATUREZ,"
	   	cQuery += "        SC5.C5_MOEDTIT,"
	  	cQuery += "        SC5.C5_ZENIMP,"
	  	cQuery += "        SC5.C5_ZENINTE," 
	  	cQuery += "        SC5.C5_ZENCTRO,"
		cQuery += "        SC5.C5_ZENCHVU,"
		cQuery += "        SC5.C5_ZENINCL,"
		cQuery += "        SC5.C5_BANCO,"
		cQuery += "        SC5.C5_ZENDTCM,"
		cQuery += "        SC5.C5_ZENDTHR,"
		cQuery += "        SC5.C5_ZENFPGT,"
		
		cQuery += "        SC5.C5_NOTA,"
		cQuery += "        SC5.C5_SERIE,"
		cQuery += "        SC5.C5_NFSUBST,"
		cQuery += "        SC5.C5_SERSUBS,"		
		
		cQuery += "        SC5.D_E_L_E_T_ AS DELETED,"
		cQuery += "        SC6.C6_FILIAL,"		
	   	cQuery += "        SC6.C6_ITEM,"
	   	cQuery += "        SC6.C6_NUM,"
	   	cQuery += "        SC6.C6_PRODUTO,"
	   	cQuery += "        SC6.C6_DESCRI,"
	   	cQuery += "        SC6.C6_QTDVEN,"
	   	cQuery += "        SC6.C6_PRCVEN,"
	   	cQuery += "        SC6.C6_QTDLIB,"
	   	cQuery += "        SC6.C6_VALDESC,"
	   	cQuery += "        SC6.C6_VALOR,"
	   	cQuery += "        SC6.C6_TES,"
	   	cQuery += "        SC6.C6_UM,"

		cQuery += "        SC6.C6_NOTA,"
		cQuery += "        SC6.C6_SERIE,"
		cQuery += "        SC6.C6_DATFAT"
	   	
		cQuery += " FROM " + RetSQLName("SC5") + " SC5, "
		cQuery +=            RetSQLName("SC6") + " SC6" 
		cQuery += " WHERE SC5.C5_FILIAL = '" + xFilial("SC5") + "'"
		
	  	If !Empty( ::InvoiceId ) 	  	
	  		cQuery += "   AND SC5.C5_NUM  = '" + ::InvoiceId + "'"	  		
	  	EndIf
	  	
  		cQuery += "   AND SC6.C6_FILIAL  = SC5.C5_FILIAL"
  		cQuery += "   AND SC6.C6_NUM     = SC5.C5_NUM"
  		
  		cQuery += " ORDER BY SC5.C5_NUM"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )       
		
		QOut( cQuery )
		
		MemoWrite( cQuery, "\Temp\ZENWS030.SQL" )

		If ( cAliasT )->( !EOF() )
				
			::SetResponse('[')
							
			While ( cAliasT )->( !EOF() )
			
				cNumPed := ( cAliasT )->C5_NUM

				If nY >= 1
					::SetResponse(',')
				EndIf
								
				//cDelet := If( ( cAliasT )->DELETED == "*", "true", "false")
				
				/*cDataDe	:= SubStr( ( cAliasT )->C5_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->C5_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->C5_ZENDTHR, 1,4 ) 
		   		cHoraDe	:= SubStr( ( cAliasT )->C5_ZENDTHR, 12 )		   		 
																						
				::SetResponse('{"C5_NUM":'		+ CHR(34)	 + cNumPed							+ CHR(34)	+;
							',"C5_FILIAL":'	+ CHR(34)	 + AllTrim( ( cAliasT )->C5_FILIAL )		+ CHR(34)	+;
							',"C5_TIPO":'		+ CHR(34)	 + ( cAliasT )->C5_TIPO				+ CHR(34)	+;														
							',"C5_CLIENTE":'	+ CHR(34)	 + ( cAliasT )->C5_CLIENTE 				+ CHR(34)	+;
							',"C5_LOJACLI":'	+ CHR(34)	 + ( cAliasT )->C5_LOJACLI 				+ CHR(34)	+;							
							',"C5_TIPOCLI":'	+ CHR(34)	 + ( cAliasT )->C5_TIPOCLI 				+ CHR(34)	+;
							',"C5_CONDPAG":'	+ CHR(34) + ( cAliasT )->C5_CONDPAG 				+ CHR(34)	+;
							',"C5_MOEDA":'	+ CHR(34)	 + cValToChar( ( cAliasT )->C5_MOEDA )	+ CHR(34)	+;
							',"C5_MOEDTIT":'	+ CHR(34)	 + cValToChar( ( cAliasT )->C5_MOEDTIT )	+ CHR(34)	+;
							',"C5_EMISSAO":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->C5_EMISSAO ))	+ CHR(34)	+;														
							',"C5_ZENCTRO":'	+ CHR(34)	 + AllTrim( ( cAliasT )->C5_ZENCTRO )	+ CHR(34)	+;
							',"C5_ZENCHVU":'	+ cValToChar( ( cAliasT )->C5_ZENCHVU )			+ ;
							',"C5_ZENINTE":'	+ cValToChar( ( cAliasT )->C5_ZENINTE )			+ ;
							',"C5_ZENINCL":'	+ CHR(34)	 + ( cAliasT )->C5_ZENINCL 				+ CHR(34)	+;
							',"C5_BANCO":'	+ CHR(34)	 + ( cAliasT )->C5_BANCO 				+ CHR(34)	+;
							',"C5_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->C5_ZENIMP				+ CHR(34)	+;
							',"C5_ZENDTCM":'	+ CHR(34)	 + ( cAliasT )->C5_ZENDTCM 	+ CHR(34)	+;														// ',"C5_ZENDTCM":'	+ CHR(34)	 + SubStr( DtoC(StoD( ( cAliasT )->C5_ZENDTCM ) ), 4)	+ CHR(34)	+;
							',"C5_DELETED":'	+ CHR(34)	 + cDelet								+ CHR(34)	+;
							',"C5_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe	 				+ CHR(34)+;							
							',"C5_NOTA":'		+ CHR(34)	 + ( cAliasT )->C5_NOTA				+ CHR(34)	+;
							',"C5_SERIE":'	+ CHR(34)	 + ( cAliasT )->C5_SERIE				+ CHR(34)	+;
							',"C5_NFSUBST":'	+ CHR(34)	 + ( cAliasT )->C5_NFSUBST				+ CHR(34)	+;
							',"C5_SERSUBS":'	+ CHR(34)	 + ( cAliasT )->C5_SERSUBS				+ CHR(34)	+',')
																													
				::SetResponse('"itens":[')
  		  		// ',"C5_NATUREZ":'	+ CHR(34)	 + AllTrim( ( cAliasT )->C5_NATUREZ )	+ CHR(34)	+; removido ^^^
				While ( cAliasT )->( !EOF() ) .And. AllTrim( cNumPed ) == AllTrim( ( cAliasT )->C5_NUM )
				
					If nX >= 1
						::SetResponse(',')
					EndIf					

					::SetResponse('{"C6_ITEM":'		+ CHR(34)	+ ( cAliasT )->C6_ITEM 				+ CHR(34)	+;
								',"C6_NUM":'		+ CHR(34)	+ ( cAliasT )->C6_NUM 					+ CHR(34)	+;	
								',"C6_FILIAL":'	+ CHR(34)	+ ( cAliasT )->C6_FILIAL				+ CHR(34)	+;
								',"C6_PRODUTO":'	+ CHR(34)	+ AllTrim( ( cAliasT )->C6_PRODUTO )		+ CHR(34)	+;
								',"C6_DESCRI":'	+ CHR(34)	+ AllTrim( ( cAliasT )->C6_DESCRI )		+ CHR(34)	+;
								',"C6_PRCVEN":'	+ cValToChar( ( cAliasT )->C6_PRCVEN )			+;
								',"C6_QTDLIB":'	+ cValToChar( ( cAliasT )->C6_QTDLIB )			+;
								',"C6_QTDVEN":'	+ cValToChar( ( cAliasT )->C6_QTDVEN )			+;
								',"C6_VALOR":'	+ cValToChar( ( cAliasT )->C6_VALOR )			+;																
								',"C6_TES":'		+ CHR(34)	+ ( cAliasT )->C6_TES 					+ CHR(34)	+;
								',"C6_VALDESC":'	+ cValToChar( ( cAliasT )->C6_VALDESC )			+;
								',"C6_UM":'		+ CHR(34)	+ ( cAliasT )->C6_UM					+ CHR(34)	+;								
								',"C6_NOTA":'		+ CHR(34)	+ ( cAliasT )->C6_NOTA					+ CHR(34)	+;
								',"C6_SERIE":'	+ CHR(34)	+ ( cAliasT )->C6_SERIE				+ CHR(34)	+;
								',"C6_DATFAT":'	+ CHR(34)	+ DtoC(StoD( ( cAliasT )->C6_DATFAT ) ) 	+ CHR(34)	+'}')
											    			
			   		nX++
			   	 	
					( cAliasT )->( dbSkip() )
		  			
				EndDo
								*/
				::SetResponse(']')
				
				nX := 0
				nY++
	  	
	  			::SetResponse('}')
	  			
	  		EndDo
	  		
	  		nY := 0
	  		::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
					  	
		Else
							
			lOK	:= .F.
			cMsg := "Nao existem pedidos para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de pedidos esta vazia." + CRLF
			cMsg += " - Os registros estao marcados como enviados C5_ZENIMP = 'S'" + CRLF
			
	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "PEDVENCHAR",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhum Pedido a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")	 							// Estrutura Json enviada na requisicao					 
					 
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nao existem Pedidos de venda a serem listados."')
			::SetResponse('}')
			//SetRestFault( 2, "Nao existem Pedidos de venda a serem listados." )			
			
		EndIf
		
  	EndIf	

	ConOut( "[INFO][ZENVIA] [INVOICES GET RETORNADO] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "][" + cAmbiente + "]" )	
	//ConOut(::C5_DTHRDE)
	//ConOut(::C5_DTHRATE)
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  15/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inserir Pedidos de Vendas no Protheus          ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE INVOICES

	Local lOK		    := .T.
	Local cBody		    := ::GetContent()
	Local cPrdRsp       := GETMV("MV_PRDCHAR") // Recebe os produtos 100% SVA do CRM
	Local cExteri       := ''
	Local cMsg		    := ''
	Local cErrorLog	    := ''
	Local cDoc		    := ''
	Local cCliente	    := ''
	Local cRangeFrom    := ''
	Local cRangeAt      := ''
	Local cPedido       := ''
	Local cValUnit      := ''
	Local cInvoice      := ''
	Local cProdSVA      := '001748' // Faturamento SVA
	Local cProdRSP      := '001750' // Licensa Plataforma
	Local cProdExt      := '001751' // Licensa plataforma Exterior
	Local cNaturez      := ''
	Local aCabec	    := {}
	Local aItens	    := {}
	Local aLinha	    := {}
	Local aMsgDoc	    := {}
	Local aProdutosSMS  := {}
	Local nX,nI,nJ,nK   := 0
	Local nMoedaSZ1     := 0
	Local nQtdLiberada  := 0
	Local nInd          := 1
	Local nLockTime     := 10
	Local nSVA          := 0
	Local nValLic       := 0
	Local nTotSva       := 0
	Local nTotPed       := 0
	Local nQuantity     := 0
	Local nUnitPrice    := 0

	Local lSVA          := .F.
	Local oJson
	
	Private cObsNfe     := ''
	Private lMsErroAuto := .F.
    
	
    cHoraInicio := TIME() // Armazena hora de inicio do processamento
   	
   	ConOut( "[INFO][ZENVIA] [INVOICES POST RECEBIDO] [" + DtoC( Date() ) + "] [" + ZENMS() + "]" + " - EXECUTANDO POST PEDIDO VENDA" )
	::SetContentType("application/json") // Define o tipo de retorno do método
	
	If FWJsonDeserialize( cBody, @oJson ) // Converte a estrutura Json em Objeto		
		If	Empty( oJson:invoiceIntegrationId ) .OR. Empty( oJson:dueDate ) .OR. Empty( oJson:issueDate) .OR. Empty( oJson:subscriptionIntegrationId )    		
			lOK	:= .F. 
			SetRestFault( 1, "Campos obrigatorios nao preenchidos." ,.T.,400)								 	
		EndIf

	    ConOut( "[INFO][ZENVIA] [INVOICES POST RECEBIDO MATA410] [" + DtoC( Date() ) + "] [" + ZENMS() + "]" + " [" + oJson:subscriptionIntegrationId + "] [" + oJson:invoiceIntegrationId + "]" )
		ConOut("Contrato: "+Alltrim(oJson:subscriptionIntegrationId))
		ConOut("Invoice: "+Alltrim(oJson:invoiceIntegrationId))

		dbselectarea("SZ1")
		dbsetorder(1)
		If dbseek(xFilial("SZ1")+PADR( Alltrim(oJson:subscriptionIntegrationId), TAMSX3("Z1_CODIGO")[1] ))
			lOK := .T.
			cCliente  := SZ1->Z1_CLIENTE
			nMoedaSZ1 := SZ1->Z1_MOEDA 
			
			// Busca os produtos do pedido se possui SMS
			aProdutosSMS := StrTokArr2(cPrdRsp,',')
			nX := 1 
			While nX <= Len(oJson:products) .AND. lSVA == .F. 
				nI := 1
				While nI <= Len(aProdutosSMS) .AND. lSVA == .F.
					lSVA := IIF(AllTrim(oJson:products[nX]:sku) == aProdutosSMS[nI],.T.,.F.)
					nI++
				EndDo
				nX++
			EndDo 

		    If nMoedaSZ1 == 0
			   nMoedaSZ1 := 1
		    EndIf
		Else
			lOK := .F.
			SetRestFault(2, "Contrato nao cadastrado",.T.,400)
		EndIf

		dbselectarea("SA1")
		dbsetorder(1)
		If dbseek(xFilial("SA1")+PADR( Alltrim(cCliente), TAMSX3("A1_COD")[1] ))
			cExteri := SA1->A1_EST
			cNaturez := AllTrim(SA1->A1_NATUREZ)
		Else 
			SetRestFault(3, "Cliente nao cadastrado",.T.,400)
		EndIf
		SA1->(dbCloseArea())

		If cExteri <> 'EX' .AND. lSVA == .T. // Gera SVA e RSP para nacional com SMS
			nI := 2 // Quantidade de Pedidos de Venda 
		Else // Gera só RSP para Nacional (sem SMS) e internacional
			nI := 1 // Quantidade de Pedidos de Venda 
		EndIf 

		While nInd < nLockTime .and. !GlbLock() // Ativar o semaforo
        	ConOut('Instância aguardando, tentativa ' + AllTrim(str(nInd)))
        	sleep(500) // 500 milissegungos
        	nInd++
    	EndDo

		IIF( Select('TMPSC5')  !=0, TMPSC5->(DbCLoseArea()  ), )
		cQuery := " SELECT * "
		cQuery += " FROM "+RetSqlName("SC5")
		cQuery += " WHERE C5_INVOICE = '"+Alltrim(oJson:invoiceIntegrationId)+"' "
		cQuery += " AND D_E_L_E_T_ != '*' "
		TCQuery cQuery ALIAS "TMPSC5" NEW 
		If TMPSC5->(!Eof())
			lOK	:= .F.
			SetRestFault(4, "Invoice ja cadastrada." ,.T.,400)	
		EndIf

		cInvoice := PADR(Alltrim(oJson:invoiceIntegrationId), TAMSX3("C5_INVOICE")[1])

		If lOK // Se as validacoes acima estiverem todas OK
			For nJ := 1 to nI
				aCabec    := {}
				aLinha    := {}
				aItens    := {}
				cObsNfe   := ''
				nTotPed   := 0
				nTotFatu  := 0
				lValMenor := .F.
				
				aAdd( aCabec,{"C5_TIPO"    , "N"			    													  , Nil})
				aAdd( aCabec,{"C5_CLIENTE" , PADR(cCliente, TAMSX3("C5_CLIENTE")[1] )								  , Nil})
				aAdd( aCabec,{"C5_LOJACLI" , "01"									 								  , Nil})
				aAdd( aCabec,{"C5_CONDPAG" , "519" 									 								  , Nil})			
				aAdd( aCabec,{"C5_ZENIMP"  , "S" 									 								  , Nil})
				aAdd( aCabec,{"C5_ZENINTE" , 000000 								 								  , Nil})
				aAdd( aCabec,{"C5_ZENCTRO" , PADR( Alltrim(oJson:subscriptionIntegrationId), TAMSX3("C5_ZENCTRO")[1] ), Nil})
				aAdd( aCabec,{"C5_ZENCHVU" , 000000																	  , Nil})
				aAdd( aCabec,{"C5_MOEDTIT" , nMoedaSZ1   															  , Nil})
				aAdd( aCabec,{"C5_MOEDA"   , nMoedaSZ1																  , Nil})
				aAdd( aCabec,{"C5_EMISSAO" , StoD( strtran(oJson:issueDate,"-","") )								  , Nil})
				aAdd( aCabec,{"C5_ZENVENC" , StoD( strtran(oJson:dueDate,"-","") )									  , Nil})
				aAdd( aCabec,{"C5_ZENINCL" , "C" 																	  , Nil})
				aAdd( aCabec,{"C5_BANCO"   , ""  																	  , Nil})
				aAdd( aCabec,{"C5_ZENDTCM" , ""																		  , Nil})
				aAdd( aCabec,{"C5_ZENFPGT" , SZ1->Z1_FORMPAG  														  , Nil})
				aAdd( aCabec,{"C5_INVOICE" , cInvoice															 	  , Nil})
				aAdd( aCabec,{"C5_ESTPRES" , "SP" 	      															  , Nil})
				aAdd( aCabec,{"C5_MUNPRES" , "50308  " 	  															  , Nil})
				aAdd( aCabec,{"C5_NATUREZ" , ''													 	 			 	  , Nil})

				For nX := 1 To Len( oJson:products )
					If oJson:products[nX]:unitPrice > 0
						aLinha := {}
						nSVA := SZ1->Z1_SVA // Valor do SVA
						nQuantity  := oJson:products[nX]:quantity
						nUnitPrice := oJson:products[nX]:unitPrice

						// Verifica se o valor do produto tem mais casas decimais além da segunda
						cValUnit := StrTran(AllTrim(Str(nUnitPrice,,5)),'.',',')
						lValNum := .F.
						
						For nK := 1 to Len( SubStr(cValUnit,At(',',cValUnit)+3,3) )
							lValNum := SubStr(SubStr(cValUnit,At(',',cValUnit)+3,3),nK,1) <> '0'
							If lValNum == .T.
								nK := 6
							EndIf
						Next nK

						// Valida os valores de SVA e Preço de Licença 
						If lSVA == .T. .AND. AllTrim(oJson:products[nX]:sku) <> 'znv-cmp-msg-sms-zenvia' // Caso seja SMS
							If nSVA >= (nUnitPrice*nQuantity)/(val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity) // Calcula o valor unitário do pacote
								nValLic := round((0.01 * nSVA),5)
								nSVA    := round((((nUnitPrice*nQuantity)/(val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity)) - nValLic),5)
							Else
								nValLic := (nUnitPrice*nQuantity)/(val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity) - nSVA 
							EndIf
							
							nTotSva := Round((val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity)*(nUnitPrice*nQuantity)/(val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity),2) - round(nValLic*(val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity),2) // Total - SVA
		            		nSVA := round((nTotSva / (val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity) ) ,5 )
						Else // Outros Serviços e SMS Excedido
							If nSVA >= nUnitPrice
								nValLic := round((0.01 * nSVA),5)
								nSVA    := round((nUnitPrice - nValLic),5)
							Else
								nValLic := nUnitPrice - nSVA 
							EndIf
							
							nTotSva := Round(nQuantity*nUnitPrice,2) - round(nValLic*nQuantity,2) // Total - SVA
		            		nSVA := round((nTotSva / nQuantity ) ,5 )
						EndIf 

						IIF( Select('TMPZZ1')  !=0, TMPZZ1->(DbCLoseArea()  ), ) // Tabela amarrando produto x SKU
						cQuery := "SELECT * "
						cQuery += "FROM ZZ1010 WHERE D_E_L_E_T_ <> '*' AND ZZ1_SKU = '"+AllTrim(oJson:products[nX]:sku)+"'"
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPZZ1", .T., .T. )		

						If TMPZZ1->(!eof()) 
            	    	    // Se moeda diferente de Real, não libera o produto do pedido
							//nQtdLiberada := IIF(nMoedaSZ1 == 1, nQuantity, 0)
							If nMoedaSZ1 == 1 // Pedidos nacionais
								If At(AllTrim(oJson:products[nX]:sku), cPrdRsp) <> 0 .AND. AllTrim(oJson:products[nX]:sku) == 'znv-cmp-msg-sms-zenvia' // Pedido de SMS excedente
									nQtdLiberada := nQuantity
								ElseIf At(AllTrim(oJson:products[nX]:sku), cPrdRsp) <> 0 .AND. AllTrim(oJson:products[nX]:sku) <> 'znv-cmp-msg-sms-zenvia' // Pedido de SMS pacote
									nQtdLiberada := val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity
								Else 
									nQtdLiberada := nQuantity
								EndIf 
							Else // Pedidos internacioanis não são liberados
								nQtdLiberada := 0
							EndIf 

							If nJ == 1 // Primeiro pedido RSP							
								If At(AllTrim(oJson:products[nX]:sku), cPrdRsp) <> 0 // Pedido de SMS
									If cExteri <> 'EX' // Nacional
										aAdd( aLinha,{"C6_ITEM"	  , strzero(nX,2)												  			  , Nil})
										aAdd( aLinha,{"C6_PRODUTO", cProdRSP			    									  			  , Nil})
										If AllTrim(oJson:products[nX]:sku) == 'znv-cmp-msg-sms-zenvia' // Valida se o SMS é Pacote ou Excesso 
											aAdd( aLinha,{"C6_QTDVEN" , nQuantity 						      			 			  	  	  , Nil})
											aAdd( aLinha,{"C6_PRCVEN" , round(nValLic	,5)	   									  			  , Nil})
											aAdd( aLinha,{"C6_QTDLIB" , nQtdLiberada                							  			  , Nil})
											aAdd( aLinha,{"C6_VALOR"  , round(nValLic*nQuantity,2)			  			 			  	 	  , Nil})
											aAdd( aLinha,{"C6_TES"    ,	'501' 									 				  			  , Nil})
											
											If cNaturez == '1001'
												aCabec[20][2] := '1001'
											Else
												aCabec[20][2] := '1000'
											EndIf 

											cObsNfe += 'Excedente ' + AllTrim(Str(nQuantity)) + ' '
											If lValNum
												cObsNfe += AllTrim(TMPZZ1->ZZ1_DESC) + ": VALOR UNITARIO: R$"+ cValUnit
											Else 
												cObsNfe += AllTrim(TMPZZ1->ZZ1_DESC) + ": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,2)),'.',',')
											EndIf
											cObsNfe += " TOTAL: R$"+StrTran(AllTrim(Str((nQuantity*nUnitPrice),,2)),'.',',')+CHR(13)+CHR(10)
										Else 
											aAdd( aLinha,{"C6_QTDVEN" , val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity			 	 	  , Nil})
											aAdd( aLinha,{"C6_PRCVEN" , round(nValLic	,5)	   									  			  , Nil})
											aAdd( aLinha,{"C6_QTDLIB" , nQtdLiberada						  					  			  , Nil})
											aAdd( aLinha,{"C6_VALOR"  , round(nValLic*(val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity),2), Nil})
											aAdd( aLinha,{"C6_TES"    ,	'501' 									 				  			  , Nil})
											
											If cNaturez == '1001'
												aCabec[20][2] := '1001'
											Else
												aCabec[20][2] := '1000'
											EndIf	

											cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)
											
											If nQuantity > 1
												If lValNum
													cObsNfe += ": VALOR UNITARIO: R$"+ cValUnit
												Else 
													cObsNfe += ": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,2)),'.',',')
												EndIf
											Endif 
			
											cObsNfe += " TOTAL: R$"+StrTran(AllTrim(Str((nQuantity*nUnitPrice),,2)),'.',',')+CHR(13)+CHR(10)
										EndIf 							
									Else // Internacional
										aAdd( aLinha,{"C6_ITEM"	  , strzero(nX,2)												  			  , Nil})
										aAdd( aLinha,{"C6_PRODUTO", cProdExt			    									  			  , Nil})
										aAdd( aLinha,{"C6_QTDVEN" , nQuantity 						      		 	 				          , Nil})
										aAdd( aLinha,{"C6_PRCVEN" , nUnitPrice			   									  		 	      , Nil})
						    			aAdd( aLinha,{"C6_QTDLIB" , nQtdLiberada                							  		 	      , Nil})
										aAdd( aLinha,{"C6_VALOR"  , round(nUnitPrice*nQuantity,2)			  		 	 				      , Nil})
										aAdd( aLinha,{"C6_TES"    ,	'503' 									 				  		 	      , Nil})
										aCabec[20][2] := '1005'
										//cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)+":"
										If lValNum
											cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ cValUnit
										Else 
											cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,2)),'.',',')
										EndIf 
										cObsNfe += " TOTAL: R$"+StrTran(AllTrim(Str((nQuantity*nUnitPrice),,2)),'.',',')+CHR(13)+CHR(10)
									EndIf 
								Else // Outros Serviços
									aAdd( aLinha,{"C6_ITEM"	  , strzero(nX,2)												      			  , Nil})
									aAdd( aLinha,{"C6_PRODUTO", TMPZZ1->ZZ1_COD	    										 	  			  , Nil})
									aAdd( aLinha,{"C6_QTDVEN" , nQuantity 								      			 				 	  , Nil})
									aAdd( aLinha,{"C6_PRCVEN" , nUnitPrice									  			 				 	  , Nil})
						    		aAdd( aLinha,{"C6_QTDLIB" , nQtdLiberada																  , Nil})
									aAdd( aLinha,{"C6_VALOR"  , Round(nQuantity*nUnitPrice,2) 			 									  , Nil})
									aAdd( aLinha,{"C6_TES"    ,	AllTrim(TMPZZ1->ZZ1_TES) 									 	  			  , Nil})
									
									If cNaturez == '1001'
										aCabec[20][2] := '1001'
									Else
										aCabec[20][2] := AllTrim(TMPZZ1->ZZ1_NATURE)
									EndIf
									
									If lValNum
										cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ cValUnit
									Else 
										cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,2)),'.',',')
									EndIf 
									cObsNfe += " TOTAL: R$"+StrTran(AllTrim(Str((nQuantity*nUnitPrice),,2)),'.',',')+CHR(13)+CHR(10)
								EndIf 
							ElseIf nJ == 2 .AND. At(AllTrim(oJson:products[nX]:sku), cPrdRsp) <> 0// Segundo pedido SVA
								aAdd( aLinha,{"C6_ITEM"	  , strzero(nX,2)													 	  			  , Nil})
								aAdd( aLinha,{"C6_PRODUTO", cProdSVA														 	  			  , Nil})
								
								If AllTrim(oJson:products[nX]:sku) == 'znv-cmp-msg-sms-zenvia'
									aAdd( aLinha,{"C6_QTDVEN" , nQuantity 			 			  											  , Nil})
									cObsNfe += 'Excedente ' + AllTrim(Str(nQuantity)) + ' '
									//cObsNfe += AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,5)),'.',',')
									If lValNum
										cObsNfe += AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ cValUnit
									Else 
										cObsNfe += AllTrim(TMPZZ1->ZZ1_DESC)+": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,2)),'.',',')
									EndIf 
									cObsNfe += " TOTAL: R$"+StrTran(AllTrim(Str((nQuantity*nUnitPrice),,2)),'.',',')+CHR(13)+CHR(10)
								Else 
									aAdd( aLinha,{"C6_QTDVEN" , val(SubStr(oJson:products[nX]:sku,29,10))*nQuantity 			 			  , Nil})
									cObsNfe += AllTrim(Str(nQuantity)) + ' ' + AllTrim(TMPZZ1->ZZ1_DESC)
									If nQuantity > 1
										//cObsNfe += ": VALOR UNITARIO: R$" + StrTran(AllTrim(Str(nUnitPrice,,5)),'.',',') + ' '
										If lValNum
											cObsNfe += ": VALOR UNITARIO: R$"+ cValUnit
										Else 
											cObsNfe += ": VALOR UNITARIO: R$"+ StrTran(AllTrim(Str(nUnitPrice,,2)),'.',',')
										EndIf 
									Endif 
									cObsNfe += " TOTAL: R$"+StrTran(AllTrim(Str((nQuantity*nUnitPrice),,2)),'.',',')+CHR(13)+CHR(10)
								EndIf 

								aAdd( aLinha,{"C6_PRCVEN" , nSVA																  			  , Nil})			
						    	aAdd( aLinha,{"C6_QTDLIB" , nQtdLiberada                									 	  			  , Nil})	
								aAdd( aLinha,{"C6_VALOR"  , round(nTotSva,2)													  			  , Nil})
								aAdd( aLinha,{"C6_TES"    ,	'504' 															 	  			  , Nil})
								aCabec[20][2] := '1017'	
							EndIf
						
							// Trata a Data de cada produto
							cRangeFrom := AllTrim(oJson:products[nX]:referenceRangeFrom)
							cRangeAt   := AllTrim(oJson:products[nX]:referenceRangeAt)

							If Len(aLinha) <> 0		
								nTotPed := nTotPed + aLinha[6][2]			
								aAdd( aItens,aLinha )
							EndIf 
						Else
							lOK:=.F.
							SetRestFault(3, "Produto nao encontrado. SKU:"+oJson:products[nX]:sku,.T.,400)
						EndIf	
					EndIf 			
				Next nX

				If nTotPed <= 2.00 // Pedidos com valor menor de R$2.00 serão cancelados após gerados
					If SZ1->Z1_MODALID <> "2" // 2 = Pré, Não apaga pedidos valores menores de 2 reais
						lValMenor := .T.
					EndIf
				EndIf 

				// Adiciona descrições de Instruções de Pagamento e campo memo
				If !Empty(AllTrim(oJson:paymentInstructions))
					cObsNfe += 'Instrucoes de Pagamento: ' + DecodeUTF8(AllTrim(oJson:paymentInstructions)) +CHR(13)+CHR(10)
				EndIf 

				If !Empty(AllTrim(oJson:memo))
					cObsNfe += 'Obs: ' + AllTrim(oJson:memo) +CHR(13)+CHR(10)
				EndIf 

				// Adiciona a data de referencia do último item
				If !Empty(cRangeFrom) .OR. !Empty(cRangeAt)
					cObsNfe += 'REF.: ' + SubStr(cRangeFrom,9,2) + '/' + SubStr(cRangeFrom,6,2) + '/' + SubStr(cRangeFrom,3,2) + ' A ' 
					cObsNfe += SubStr(cRangeAt,9,2) + '/' + SubStr(cRangeAt,6,2) + '/' + SubStr(cRangeAt,3,2) +CHR(13)+CHR(10)
				EndIf 

				// Trata a string para corrigir a acentuação 
				cObsNfe := U_TRATA_CARACTER_ESP(cObsNfe, .F., .F., .F.,.T., .T.) // String, .-/\, CHR(13), CHR(9), Caracteres especiais, UpperCase

				aAdd( aCabec,{"C5_OBSNFSE"	, cObsNfe       , Nil} ) // Recebe as descrições para impressão
				

	 			lMsErroAuto    := .F.    
				lAutoErrNoFile := .T.   

				If lOK
					//MATA410( aCabec,aItens,3 ) //3- Inclusão, 4- Alteração, 5- Exclusão
					ZENMATA410(aCabec, aItens, lMsErroAuto, cInvoice, lValMenor)
				Else
					Return lOK
				EndIf

				If lMsErroAuto	
					ConOut( "[ERRO ][ZENVIA] [FINALIZANDO COM ERRO MATA410] [" + DtoC( Date() ) + "] [" + Time() + "]" + " - EXECUTANDO POST PEDIDO VENDA" + " [" + oJson:subscriptionIntegrationId + "] [" + oJson:invoiceIntegrationId + "]" )

					aMsg := GetAutoGRLog()
					aEval(aMsg,{|x| cErrorLog += x + CRLF })

					ConOut(cErrorLog)

		 			cMsg := "Erro ao incluir. Verifique o Log de Integracao."

					// Grava o processamento em uma tabela de LOG
		 			U_ZENA010("",;		// Campos Chave
	 					"PEDVENCHAR",;	// Rotina executada
	 					Date(),;		// Data da execucao
	 					Time(),;		// Hora da execucao
	 					cMsg,;			// Mensagem resumida
	 					cErrorLog,;		// Mensagem detalhada
	 					"POST",;		// Tipo de operacao
					 	"2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	cBody)			// Estrutura Json enviada na requisicao	 					 	 
 					lOK := .F.				 				

					SetRestFault( 6, "Erro ao incluir o Pedido de Venda. Verifique o Log de Integracao do Protheus.",.T.,400)																	 		
				Else				

					aMsgDoc := {}

					If !Empty(cDoc) // Se incluir o Doc de Saida
						aAdd( aMsgDoc,	"Pedido e Documento de Saida incluidos com sucesso." )
						aAdd( aMsgDoc,	"Pedido de Venda " + SC5->C5_NUM + " incluido com sucesso." + CRLF +;
										"Documento de Saída " + cDoc + " incluido com sucesso." )
						aAdd( aMsgDoc,	"Pedido de Venda " + SC5->C5_NUM + " e Documento de Saida incluidos com sucesso." )
					Else
						aAdd( aMsgDoc,	"Pedido incluido com sucesso." )
						aAdd( aMsgDoc,	"Pedido de Venda " + SC5->C5_NUM + " incluido com sucesso." )
						aAdd( aMsgDoc,	"Pedido incluido " + SC5->C5_NUM + " com sucesso. Problema na geracao do Documento de Saida." )
					EndIf

				 	U_ZENA010(SC5->C5_NUM,;	// Campos Chave
		 				"PEDVENCHAR",;		// Rotina executada
		 				Date(),;			// Data da execucao
		 				Time(),;			// Hora da execucao
		 				aMsgDoc[1],;		// Mensagem resumida
		 				aMsgDoc[2],;		// Mensagem detalhada
		 				"POST",;			// Tipo de operacao
					 	"1",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	cBody)	 			// Estrutura Json enviada na requisicao			 	 	 		 				 

					QOut( VarInfo( "RECNO 6", SC5->( Recno() ) ) )			 				 
					
					If nJ == 2
						cPedido += ',' + SC5->C5_NUM
					else
						cPedido := SC5->C5_NUM
					EndIf 
						 				 		 							 				 		
		 		EndIf
			Next nJ	 	
			::SetResponse('{')
			::SetResponse('"errorCode": "7",')
			::SetResponse('"errorMessage": ' + CHR(34) + aMsgDoc[ 2 ] + CHR(34)+',')
			::SetResponse('"protheusId": ' + CHR(34) + cPedido + CHR(34))								
			::SetResponse('}')					
		EndIf
		GlbUnlock() // Liberar o semaforo
		HTTPSetStatus(201, "OK" )
		ConOut( "[INFO][ZENVIA] [INVOICES POST RETORNADO] [" + DtoC( Date() ) + "] [" + ZENMS() + "]" + " [" + oJson:subscriptionIntegrationId + "] [" + oJson:invoiceIntegrationId + "]" + " - Tempo: " + ElapTime( cHoraInicio, TIME() ) + " [" + SC5->C5_NUM + "]"  )
	Else
		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
		U_ZENA010("",;		// Campos Chave
	  		"PEDVENCHAR",;	// Rotina executada
			Date(),;		// Data da execucao
			Time(),;		// Hora da execucao
			cMsg,;			// Mensagem resumida
			cMsg,; 			// Mensagem detalhada
			"POST",;		// Tipo de operacao
			"2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
			cBody)	 		// Estrutura Json enviada na requisicao				 
		SetRestFault( 8, "Nao foi possivel processar a estrutura Json." ,.T.,400)			
	EndIf
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   15/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alterar Pedidos de Vendas no Protheus          ³±±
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE INVOICES

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local aCabec		:= {}
	Local aItens		:= {}
	Local aLinha		:= {}
	Local nX			:= 0
	Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT PEDIDO VENDA")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto
		
		//+--------------------------------------------------+
		//| Verifica se o Numero do Pedido existe no sistema |
		//+--------------------------------------------------+
		dbSelectArea("SC5")
		dbSetOrder(1)//C5_FILIAL+C5_NUM
		If !dbSeek( xFilial("SC5") + oJson:C5_NUM )
			
			lOK := .F.
			SetRestFault( 1, "Pedido de Venda nao encontrado no sistema." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Pedido de Venda nao encontrado no sistema."')
			::SetResponse('}')*/				
			
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Pedido de Venda informado, nao encontrado no sistema (" + oJson:C5_NUM + "). O POST foi cancelado."
	 		U_ZENA010(oJson:C5_NUM,;			// Campos Chave
	 				 "PEDVENCHAR",;				// Rotina executada
	 				 Date(),;					// Data da execucao
	 				 Time(),;					// Hora da execucao
	 				 "Pedido nao encontrado",;	// Mensagem resumida
	 				 cMsg,;					// Mensagem detalhada
	 				 "PUT",;					// Tipo de operacao
				 	 "2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 				// Estrutura Json enviada na requisicao	 				 
		
		EndIf
			
		//+---------------------------------------+
		//| Verifica se o cliente esta cadastrado |
		//+---------------------------------------+
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:C5_CLIENTE + oJson:C5_LOJACLI )
			
			lOK := .F.
						
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Codigo do cliente nao encontrado no sistema (" + oJson:C5_CLIENTE + " - " + oJson:C5_LOJACLI + "). O POST foi cancelado."
	 		U_ZENA010(oJson:C5_CLIENTE + " - " + oJson:C5_LOJACLI,;	// Campos Chave
 					 "PEDVENCHAR",;									// Rotina executada
 					 Date(),;										// Data da execucao
 					 Time(),;										// Hora da execucao
 					 "Cliente nao encontrado no sistema",;			// Mensagem resumida
 					 cMsg,;										// Mensagem detalhada
 					 "PUT",;										// Tipo de operacao
				 	 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 									// Estrutura Json enviada na requisicao 					 
	 				
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Cliente nao esta cadastrado no sistema."')
			::SetResponse('}')*/	 		
			SetRestFault( 2, "Cliente nao esta cadastrado no sistema." )
	 					
		EndIf
			
		//+----------------------------------------------+
		//| Verifica se a Condicao de pagamento e valida |
		//+----------------------------------------------+
		dbSelectArea("SE4")
		dbSetOrder(1)//E4_FILIAL+E4_CODIGO
		If !dbSeek( xFilial("SE4") + oJson:C5_CONDPAG )
		
			lOK := .F.
			
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Cond. Pagamento invalida (" + oJson:C5_CONDPAG + "). O POST foi cancelado."
	 		U_ZENA010(oJson:C5_CONDPAG,;				// Campos Chave
 					 "PEDVENCHAR",;						// Rotina executada
 					 Date(),;							// Data da execucao
 					 Time(),;							// Hora da execucao
 					 "Cond. Pagamento nao cadastrada",;	// Mensagem resumida
 					 cMsg,;							// Mensagem detalhada
 					 "PUT",;							// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 						// Estrutura Json enviada na requisicao 					 
	 		
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Condicao de pagamento nao cadastrada no sistema."')
			::SetResponse('}')*/
			SetRestFault( 3, "Condicao de pagamento nao cadastrada no sistema." )		 		
		
		EndIf
		
		//+-------------------------+
		//| Valida o Tipo do Pedido |
		//+-------------------------+
		If !AllTrim( oJson:C5_TIPO ) $ "NCIPDB"
		
			lOK := .F.
			
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Tipo do Pedido informado (" + oJson:C5_TIPO + ") e invalido. O POST foi cancelado."
	 		U_ZENA010(oJson:C5_TIPO,;				// Campos Chave
 					 "PEDVENCHAR",;					// Rotina executada
 					 Date(),;						// Data da execucao
 					 Time(),;						// Hora da execucao
 					 "Tipo de Pedido invalido",;	// Mensagem resumida
 					 cMsg,;						// Mensagem detalhada
 					 "PUT",;						// Tipo de operacao
				 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 					// Estrutura Json enviada na requisicao 					 
	 		
			/*::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Tipo do Pedido informado e invalido."')
			::SetResponse('}')*/
			SetRestFault( 4, "Tipo do Pedido informado e invalido." )
		
		EndIf
					
		If lOK// Se as validacoes acima estiverem OK
											
			aAdd( aCabec,{"C5_NUM"		, oJson:C5_NUM			, Nil} )
			aAdd( aCabec,{"C5_TIPO" 	, oJson:C5_TIPO			, Nil} )
			aAdd( aCabec,{"C5_CLIENTE"	, oJson:C5_CLIENTE			, Nil} )
			aAdd( aCabec,{"C5_LOJACLI"	, oJson:C5_LOJACLI			, Nil} )
			aAdd( aCabec,{"C5_CONDPAG"	, oJson:C5_CONDPAG			, Nil} )			
			aAdd( aCabec,{"C5_ZENIMP"	, oJson:C5_ZENIMP			, Nil} )
			aAdd( aCabec,{"C5_ZENINTE"	, oJson:C5_ZENINTE			, Nil} )
			aAdd( aCabec,{"C5_OBSNFSE"	, oJson:C5_OBSNFSE 		, Nil} )
			aAdd( aCabec,{"C5_ZENCTRO"	, oJson:C5_ZENCTRO			, Nil} )
			aAdd( aCabec,{"C5_ZENCHVU"	, oJson:C5_ZENCHVU			, Nil} )
			aAdd( aCabec,{"C5_MOEDA"	, Val( oJson:C5_MOEDA )	, Nil} )
			aAdd( aCabec,{"C5_MOEDTIT"	, Val( oJson:C5_MOEDTIT )	, Nil} )
			aAdd( aCabec,{"C5_EMISSAO"	, CtoD( oJson:C5_EMISSAO )	, Nil} )
			aAdd( aCabec,{"C5_ZENINCL"	, oJson:C5_ZENINCL 		, Nil} )
			aAdd( aCabec,{"C5_BANCO"	, oJson:C5_BANCO 			, Nil} )
			aAdd( aCabec,{"C5_ZENDTCM"	, oJson:C5_ZENDTCM			, Nil} )
			aAdd( aCabec,{"C5_ZENFPGT"	, oJson:C5_ZENFPGT			, Nil} )			
				
			For nX := 1 To Len( oJson:itens )
				
				aLinha := {}
				aAdd( aLinha,{"C6_ITEM"	, oJson:itens[nX]:C6_ITEM		, Nil} )
				aAdd( aLinha,{"C6_PRODUTO"	, oJson:itens[nX]:C6_PRODUTO	, Nil} )			
				aAdd( aLinha,{"C6_QTDVEN"	, oJson:itens[nX]:C6_QTDVEN 	, Nil} )			
				aAdd( aLinha,{"C6_PRCVEN"	, oJson:itens[nX]:C6_PRCVEN		, Nil} )	
				aAdd( aLinha,{"C6_VALOR"	, oJson:itens[nX]:C6_VALOR 		, Nil} )	
				aAdd( aLinha,{"C6_QTDLIB"	, oJson:itens[nX]:C6_QTDLIB		, Nil} )		
				aAdd( aLinha,{"C6_VALDESC"	, oJson:itens[nX]:C6_VALDESC	, Nil} )		
				aAdd( aItens,aLinha )
					
			Next nX
			
	 		lMsErroAuto    := .F.    
			lAutoErrNoFile := .T.
	 		MATA410( aCabec,aItens,4 ) //3- Inclusão, 4- Alteração, 5- Exclusão
		 		
			If lMsErroAuto	
				
		 		aMsg := GetAutoGRLog()
		 		aEval(aMsg,{|x| cErrorLog += x + CRLF })
		 		
		 		ConOut(cErrorLog)
			 		
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+		 	
		 		U_ZENA010(oJson:C5_NUM,;				// Campos Chave
	 					 "PEDVENCHAR",;					// Rotina executada
	 					 Date(),;						// Data da execucao
	 					 Time(),;						// Hora da execucao
	 					 "Erro ao alterar o Pedido ",;	// Mensagem resumida
	 					 cErrorLog,;					// Mensagem detalhada
	 					 "PUT",;						// Tipo de operacao
	 					 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 					// Estrutura Json enviada na requisicao
	 					 
				/*::SetResponse('{')
				::SetResponse('"errorCode": "6",')
				::SetResponse('"errorMessage": "Erro ao alterar o Pedido de Venda. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				lOK := .F.				
				SetRestFault( 6, "Tipo do Pedido informado e invalido." )									 
			 														 		
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Pedido de Venda "+ oJson:C5_NUM + " alterado com sucesso."
		 		U_ZENA010(oJson:C5_NUM,;					// Campos Chave
	 					 "PEDVENCHAR",;						// Rotina executada
	 					 Date(),;							// Data da execucao
	 					 Time(),;							// Hora da execucao
	 					 "Pedido alterado com sucesso",;	// Mensagem resumida
	 					 cMsg,; 							// Mensagem detalhada
	 					 "PUT",;							// Tipo de operacao
				 	 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao	 					 

				::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Pedido de Venda alterado com sucesso."')
				::SetResponse('}')	 					 
			 									 				 		
			 EndIf	 		
								
		EndIf
	
	Else
	
		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
 		U_ZENA010("",;										// Campos Chave
				 "PEDVENCHAR",;									// Rotina executada
				 Date(),;										// Data da execucao
				 Time(),;										// Hora da execucao
				 "Nao foi possivel processar a estrutura Json",;	// Mensagem resumida
				 cMsg,; 										// Mensagem detalhada
				 "PUT",;										// Tipo de operacao
				 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 									// Estrutura Json enviada na requisicao				 
 						
		/*::SetResponse('{')
		::SetResponse('"errorCode": "8",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
		SetRestFault( 8, "Nao foi possivel processar a estrutura Json." )		
				
	EndIf	
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³15/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para excluir Pedidos de Vendas no Protheus          ³±±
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
WSMETHOD DELETE WSRECEIVE C5_FILIAL,C5_NUM WSSERVICE INVOICES

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cC5Fil		:= ""
	Local aCabec		:= {}
	Local aItens		:= {}
	Local aLinha		:= {}
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO DELETE PEDIDO DE VENDA")

	::SetContentType("application/json")	// define o tipo de retorno do método

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::C5_FILIAL ) .Or. Empty( ::C5_NUM )
		
		cMsg := "Nao foi informado nenhum parametro."
		lOK := .F.

 		U_ZENA010("",;		// Campos Chave
				 "PEDVENCHAR",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "DELETE",;	// Tipo de operacao
				 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 "")	 		// Estrutura Json enviada na requisicao				 
 		
		SetRestFault( 1, "Nao foi informado nenhum parametro." )		

	Else
	
		//+------------------------------------------------+
		//| Testa o campo Filial - Compartilhado/Exclusivo |
		//+------------------------------------------------+
		If AllTrim( ::C5_FILIAL ) == "0"
			cC5Fil := Space( TamSX3("C5_FILIAL")[01] )
		Else
			cC5Fil := AllTrim( ::C5_FILIAL )
		EndIf
	
		//+------------------------------------+
		//| Verifica se existe Pedido de Venda |
		//+------------------------------------+ 	
		dbSelectArea("SC5")
		dbSetOrder(1)//C5_FILIAL+C5_NUM
		If !dbSeek( cC5Fil + ::C5_NUM )
			
			lOK := .F.
			SetRestFault( 2, "Pedido de Venda nao encontrado." )
			
			//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	cMsg := "Nao foi possivel localizar um pedido de venda "+ ::C5_NUM + " a exclusao nao foi realizada."
			 					
		 	U_ZENA010(::C5_NUM,;				// Campos Chave
		 			 "PEDVENCHAR",;				// Rotina executada
		 			 Date(),;					// Data da execucao
		 			 Time(),;					// Hora da execucao
		 			 "Pedido nao encontrado",;	// Mensagem resumida
		 			 cMsg,;					// Mensagem detalhada
		 			 "DELETE",;				// Tipo de operacao
				 	 "2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 				// Estrutura Json enviada na requisicao		 			 		
		EndIf
					
	EndIf
	
	
	If lOK // Se todas as validacoes acima estiverem OK
	
		dbSelectArea("SC5")
		dbSetOrder(1)//C5_FILIAL+C5_NUM
		dbSeek( cC5Fil + ::C5_NUM )

		aAdd( aCabec,{"C5_FILIAL"	, ::C5_FILIAL		, Nil} )
		aAdd( aCabec,{"C5_NUM"		, ::C5_NUM		, Nil} )
		aAdd( aCabec,{"C5_TIPO" 	, SC5->C5_TIPO	, Nil} )
		aAdd( aCabec,{"C5_CLIENTE"	, SC5->C5_CLIENTE	, Nil} )
		aAdd( aCabec,{"C5_LOJACLI"	, SC5->C5_LOJACLI	, Nil} )
		aAdd( aCabec,{"C5_CONDPAG"	, SC5->C5_CONDPAG	, Nil} )
				
		dbSelectArea("SC6")
		dbSetOrder(1)//C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
		While SC6->( !Eof() ) .And. AllTrim( SC6->C6_NUM ) == AllTrim( ::C5_NUM ) 
				
			aLinha := {}
			aAdd( aLinha,{"C6_ITEM"	, SC6->C6_ITEM	, Nil} )
			aAdd( aLinha,{"C6_PRODUTO"	, SC6->C6_PRODUTO	, Nil} )			
			aAdd( aLinha,{"C6_QTDVEN"	, SC6->C6_QTDVEN 	, Nil} )			
			aAdd( aLinha,{"C6_PRCVEN"	, SC6->C6_PRCVEN	, Nil} )											
			aAdd( aLinha,{"C6_VALOR"	, SC6->C6_VALOR 	, Nil} )						
			aAdd( aItens,aLinha )
			
			SC6->( dbSkip() )
					
		EndDo
		 	
 		lMsErroAuto    := .F.    
		lAutoErrNoFile := .T.
 		MATA410( aCabec,aItens,5 ) //3- Inclusão, 4- Alteração, 5- Exclusão
					
		If lMsErroAuto	
			
			aMsg := GetAutoGRLog()
		 	aEval(aMsg,{|x| cErrorLog += x + CRLF })
		 	
		 	ConOut(cErrorLog)
			 	
		 	//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	cMsg := "Erro ao excluir. Verifique o Log de Integracao."
		 	U_ZENA010(::C5_NUM,;	// Campos Chave
	 				 "PEDVENCHAR",;	// Rotina executada
	 				 Date(),;		// Data da execucao
	 				 Time(),;		// Hora da execucao
	 				 cMsg,;		// Mensagem resumida
	 				 cErrorLog,;	// Mensagem detalhada
	 				 "DELETE",;	// Tipo de operacao
	 				 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 	// Estrutura Json enviada na requisicao
	 		
			lOK := .F.
			SetRestFault( 2, "Erro ao excluir." )					 
				
		Else
	
			//+--------------------------------------------+
			//| Grava o processamento em uma tabela de LOG |
			//+--------------------------------------------+
		 	cMsg := "Pedido de Venda " + ::C5_NUM + " excluido com sucesso."
		 	U_ZENA010(::C5_NUM,;							// Campos Chave
		 			 "PEDVENCHAR",;							// Rotina executada
		 			 Date(),;								// Data da execucao
		 			 Time(),;								// Hora da execucao
		 			 "Pedido de Venda excluido com sucesso",;	// Mensagem resumida
		 			 cMsg,;								// Mensagem detalhada
		 			 "DELETE",;							// Tipo de operacao
				 	 "1",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 							// Estrutura Json enviada na requisicao		 			 
		 				 
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Pedido de Venda excluido com sucesso."')
			::SetResponse('}')		 				 
			 						
		EndIf			 						
		 							
	EndIf	
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Z030DOC  ³ Autor ³ Leandro Marquardt     ³ Data ³31/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que gera o Documento de Saida.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Z030DOC( nExp01,cExp01,aExp01 )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Opcao de inclusao                                 ³±±
±±³          ³ cExp01 - Numero do PV                                      ³±±
±±³          ³ aExp01 - Array com os itens do PV                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cNota - Numero da NF                                       ³±±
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
Static Function Z030DOC( nOpc,cNumPed,aItens )

	Local aPvlNfs := {}
	Local nI      := 0
	//Local nQtd    := 0
	Local cNota   := ""
	Local cSerie  := AllTrim( SuperGetMV( "ES_SERNF",.F.,"" ) ) // Parametro com a Serie da NF
	
	nOpc := Iif( nOpc == Nil,3,nOpc )
	
	If nOpc == 3
	
		For nI := 1 to Len( aItens )

	    		SC9->(dbSetOrder(1))
			SC9->(dbSeek(xFilial("SC9") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
			SC5->(dbSetOrder(1))
			SC5->(dbSeek(xFilial("SC5") + cNumPed ) )                             //FILIAL+NUMERO
			SC6->(dbSetOrder(1))
			SC6->(dbSeek(xFilial("SC6") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
			SE4->(dbSetOrder(1))
			SE4->(dbSeek(xFilial("SE4") + SC5->C5_CONDPAG) )                      //FILIAL+CONDPAG
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1") + aItens[nI][2][2]) )                     //FILIAL+PRODUTO
			SB2->(dbSetOrder(1))
			SB2->(dbSeek(xFilial("SB2") + aItens[nI][2][2] + SC6->C6_LOCAL) )     //FILIAL+PRODUTO+LOCAL
			SF4->(dbSetOrder(1))
			SF4->(dbSeek(xFilial("SF4") + SC6->C6_TES ))                          //FILIAL+CODIGO
						
			aAdd( aPvlNfs , { cNumPed      ,;     //NUMERO PEDIDO
			                  aItens[nI][1][2] ,; //ITEM PEDIDO
			                  aItens[nI][1][2] ,; //SEQUENCIA
			                  aItens[nI][3][2] ,; //QUANTIDADE
			                  aItens[nI][4][2] ,; //PRECO VENDA
			                  aItens[nI][2][2] ,; //PRODUTO
			                  .F.              ,;
			                  SC9->(RecNo())   ,;
			                  SC5->(RecNo())   ,;
			                  SC6->(RecNo())   ,;
			                  SE4->(RecNo())   ,;
			                  SB1->(RecNo())   ,;
			                  SB2->(RecNo())   ,;
			                  SF4->(RecNo()) })			
                                                                           
		Next nI
		
		// Gera Documento
		cNota   := MaPvlNfs(aPvlNfs,cSerie,.F.,.F.,.F.,.F.,.F.,0,0,.F.,.F.)
		aPvlNfs := {}

	EndIf

Return( cNota )


Static Function ZENMATA410( aCabec, aItens, lMsErroAuto, cInvoice, lValMenor )

	Local aArea     := GetArea()
	Local nX        := 1
	Local cPedido   := ""
	Local aPed      := {}
	Local aLinha    := {}
	Local aProd     := {}
	Local cContrato := ''
	Local nSeqSC9   := 0
	//Local nItemSC6  := 0

	BEGIN TRANSACTION
	
	SC5->( DbSelectArea("SC5") )
	SC5->( DbGotop() )
	If SC5->( RecLock("SC5", INCLUSAO ) )           
	
		cPedido         := GetSxeNum("SC5","C5_NUM")
                       
		SC5->C5_FILIAL  := FWxFilial( "SC5" )
		SC5->C5_NUM     := cPedido
		SC5->C5_TIPO    := aCabec[1][2]
		SC5->C5_CLIENTE := aCabec[2][2]
		SC5->C5_CLIENT  := aCabec[2][2]
		SC5->C5_LOJACLI := aCabec[3][2]
		SC5->C5_LOJAENT := aCabec[3][2]
		SC5->C5_CONDPAG := aCabec[4][2]
		SC5->C5_ZENIMP  := aCabec[5][2]
		SC5->C5_INVOICE := aCabec[17][2]
		SC5->C5_OBSNFSE := aCabec[21][2]
		SC5->C5_ZENCTRO := aCabec[7][2]   
		SC5->C5_NATUREZ := aCabec[20][2]
		
		//Campos Numericos
		SC5->C5_MOEDTIT := aCabec[9][2]
		SC5->C5_MOEDA   := aCabec[10][2]  
		// Tipo Data
		SC5->C5_EMISSAO := aCabec[11][2] 
		SC5->C5_ZENVENC := aCabec[12][2] 
		// 
		SC5->C5_ZENDTCM := aCabec[15][2]
		SC5->C5_ZENFPGT := aCabec[16][2]

		SA1->( DbSelectArea("SA1") )
		SA1->( DbSetOrder(1) )
		If SA1->( DbSeek( FWxFilial("SA1") + aCabec[2][2] ) )		
			SC5->C5_TIPOCLI := SA1->A1_TIPO
		Endif

		SC5->C5_TIPLIB  := "1"                  
		SC5->C5_INCISS  := "S"
		SC5->C5_TXMOEDA := RecMoeda( aCabec[11][2], aCabec[10][2] )
		SC5->C5_TPCARGA := "2"
		SC5->C5_GERAWMS := "1"
		
		If AllTrim(SA1->A1_EST) <> 'EX' // Cliente Nacional
			SC5->C5_ESTPRES := "SP"
			SC5->C5_MUNPRES := "50308  "
		Else // Cliente Estrangeiro
			SC5->C5_ESTPRES := "EX"
			SC5->C5_MUNPRES := "99999  "
		EndIf 

		SC5->C5_SOLOPC  := "1" 
		SC5->C5_MSBLQL  := "2"
		
		SZ1->( DbSelectArea("SZ1") )
		SZ1->( DbSetOrder(1) )               
		cContrato := Stuff( aCabec[7][2], Len( AllTrim( aCabec[7][2] ) ) + 1, 0, space( 17 - Len( AllTrim( aCabec[7][2] ) ) ) )
	//	If SZ1->( DbSeek( FWxFilial("SZ1") + cContrato + aCabec[2][2] ) ) 
		If SZ1->( dbseek(xFilial("SZ1")+PADR( Alltrim(cContrato), TAMSX3("Z1_CODIGO")[1] ) ))
			SC5->C5_ZENPCOM := SZ1->Z1_PEDCOMR
			SC5->C5_ZENAUTO := SZ1->Z1_AUTORIZ
			SC5->C5_ZENMODL := SZ1->Z1_MODALID
			SC5->C5_ZENTPPG := SZ1->Z1_FORMPAG 
		Endif

		SC5->C5_ZENINCL := aCabec[13][2]

		SC6->( DbSelectArea("SC6") )
		SC6->( DbGotop() )
		For nX := 1 To Len( aItens )
			If SC6->( RecLock("SC6", INCLUSAO ) )
			
				SC6->C6_FILIAL  := FWxFilial( "SC6" )
				SC6->C6_NUM     := cPedido
				SC6->C6_ITEM    := aItens[ nX ][1][2]
				SC6->C6_PRODUTO := aItens[ nX ][2][2] 

				If aItens[ nX ][2][2] == '001748'
					SC5->C5_PREFPED := 'SVA' // Indica o Prefixo que deve ser faturado
				Else
					SC5->C5_PREFPED := 'RSP'
				EndIf  

				// Tipos Numericos
				SC6->C6_QTDVEN  := aItens[ nX ][3][2]
				SC6->C6_PRCVEN  := aItens[ nX ][4][2]
				SC6->C6_QTDLIB  := aItens[ nX ][5][2]
				SC6->C6_VALOR   := aItens[ nX ][6][2]
				SC6->C6_TES     := aItens[ nX ][7][2]
				
				SB1->( DbSelectArea("SB1") )
				SB1->( DbSetOrder(1) )
				If SB1->( DbSeek( FWxFilial("SB1") + aItens[ nX ][2][2] ) )
					SC6->C6_ITEMCTB	:= IF( Subs( SB1->B1_UNEGOC, 1, 1 ) == "9", "99" + SB1->B1_UNEGOC , "00" + SB1->B1_UNEGOC )
					SC6->C6_UM      := SB1->B1_UM
					SC6->C6_DESCRI  := SB1->B1_DESC
					SC6->C6_CODISS  := SB1->B1_CODISS
					SC6->C6_LOCAL   := SB1->B1_LOCPAD
				Endif

				SF4->( DbSelectArea("SF4") )
				SF4->( DbSetOrder(1) )
				If SF4->( DbSeek( FWxFilial("SF4") + SC6->C6_TES ) )
					if SA1->(DbSeek(FWxFilial('SA1')+aCabec[2][2]+aCabec[3][2]))
						If SA1->A1_EST <> 'SP'
							SC6->C6_CF  :='6'+SUBSTR(SF4->F4_CF,2)
						ElseIf SA1->A1_EST == 'EX'
							SC6->C6_CF  :='7'+SUBSTR(SF4->F4_CF,2)
						Else
							SC6->C6_CF      := SF4->F4_CF
						ENDIF 
					Endif 
						
					// SC6->C6_CLASFIS := CodSitTri()  				// SC6->C6_CLASFIS := "0"  // Subs(SB1->B1_ORIGEM,1,1)+SF4->F4_SITTRIB
					SC6->C6_CLASFIS	:= subs( SB1->B1_ORIGEM, 1, 1 ) + SF4->F4_SITTRIB
				Endif

				SC6->C6_PRUNIT  := aItens[ nX ][4][2]
				SC6->C6_ENTREG  := aCabec[11][2]
				SC6->C6_CLI     := aCabec[2][2]
				SC6->C6_LOJA    := aCabec[3][2]
				SC6->C6_TPOP    := "F"
				// SC6->C6_QTDEMP  := 0   // Somente quando liberado o pedido
				SC6->C6_SUGENTR := aCabec[11][2]
				SC6->C6_DTFIMNT := aCabec[11][2]
				SC6->C6_RATEIO  := "2" 
				SC6->C6_TPPROD  := "1"                                  

	            SC6->( MsUnlock() )             

				// Liberando o pedido! Qtde Liberada  maior  que  0    e   o  retorno do parametro for igual a  .T.
				If aItens[ nX ][5][2]  >  0  .and.  GetMV( "MV_ZENLIBER" ) .AND. lValMenor == .F.
					SC9->( DbSelectArea("SC9") )
					SC9->( DbGotop() )
					If SC9->( RecLock("SC9", INCLUSAO ) )
						SC9->C9_FILIAL  := FWxFilial( "SC9" )
						SC9->C9_PEDIDO  := cPedido
						SC9->C9_ITEM    := aItens[ nX ][1][2]          				//  aItens[ nX ][1][2]
						SC9->C9_CLIENTE := aCabec[2][2]
						SC9->C9_LOJA    := aCabec[3][2]
						SC9->C9_PRODUTO := aItens[ nX ][2][2]   			
						SC9->C9_QTDLIB  := aItens[ nX ][5][2]
						SC9->C9_DATALIB := dDataBase
						SC9->C9_SEQUEN  := strzero( ++nSeqSC9, 2 )
						SC9->C9_GRUPO   := SB1->B1_GRUPO
						SC9->C9_PRCVEN  := aItens[ nX ][4][2]
						SC9->C9_LOCAL   := SB1->B1_LOCPAD
						SC9->C9_TPCARGA := "2"
						SC9->C9_TPOP    := "1"
						SC9->C9_DATENT  := dDataBase
						SC9->C9_CODISS  := SB1->B1_CODISS
						SC9->C9_ZENCTRO := aCabec[7][2]   
						SC9->C9_RETOPER := "1"		// ???              						
						SC9->( MsUnlock() )  			

						// Só quando o pedido é pra liberar
						SC6->( RecLock("SC6", ALTERACAO ) )
						SC6->C6_QTDEMP  := aItens[ nX ][5][2]
						SC6->( MsUnlock() )  			

						SC5->C5_LIBEROK := "S"				

					Else
						lMsErroAuto := .T.   
					Endif

				Endif				

            Else           
				lMsErroAuto := .T.
            Endif          

		Next nX
		
        SC5->( MsUnlock() )

	Else
		lMsErroAuto := .T. 	
	Endif

	END TRANSACTION	

	If lValMenor
		dbSelectArea("SC5")
		dbSetOrder(1) // C5_FILIAL+C5_NUM
		dbSeek( FWxFilial( "SC5" ) + cPedido )
		aAdd( aPed,{"C5_FILIAL"	, FWxFilial( "SC5" ) , Nil} )
		aAdd( aPed,{"C5_NUM"	, cPedido		     , Nil} )
		aAdd( aPed,{"C5_TIPO" 	, SC5->C5_TIPO	     , Nil} )
		aAdd( aPed,{"C5_CLIENTE", SC5->C5_CLIENTE    , Nil} )
		aAdd( aPed,{"C5_LOJACLI", SC5->C5_LOJACLI    , Nil} )
		aAdd( aPed,{"C5_CONDPAG", SC5->C5_CONDPAG    , Nil} )
				
		dbSelectArea("SC6")
		dbSetOrder(1)//C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
		While SC6->( !Eof() ) .And. AllTrim( SC6->C6_NUM ) == AllTrim( cPedido ) 	
			aLinha := {}
			aAdd( aLinha,{"C6_ITEM"	  , SC6->C6_ITEM   , Nil} )
			aAdd( aLinha,{"C6_PRODUTO", SC6->C6_PRODUTO, Nil} )			
			aAdd( aLinha,{"C6_QTDVEN" , SC6->C6_QTDVEN , Nil} )			
			aAdd( aLinha,{"C6_PRCVEN" , SC6->C6_PRCVEN , Nil} )											
			aAdd( aLinha,{"C6_VALOR"  , SC6->C6_VALOR  , Nil} )						
			aAdd( aProd,aLinha )
			SC6->( dbSkip() )
		EndDo
		 	
 		lMsErroAuto    := .F.    
		lAutoErrNoFile := .T.
 		MATA410( aPed,aProd,5 ) // 3- Inclusão, 4- Alteração, 5- Exclusão
		If lMsErroAuto
			ConOut("Erro ao deletar pedido com valor inferior a 2.00")
		Else 
			ConOut("Sucesso ao deletar pedido com valor inferior a 2.00")
		EndIf 
	EndIf 
	
RestArea( aArea )
Return 


// Verifica se já tem pedido inserido pesquisando pelo  ZENINTE que é ID Fatura do CRM
Static Function JaTemPedidoInserido_Pelo_ZENINTE( cChaveUnica )
Local aArea       := GetArea()
Local aAreaSC5    := SC5->( GetArea() ) 
Local Retorno     := .F.
//Local cChaveUnica := str( cChaveUnica, 10, 0 )
              
	SC5->( dbSelectArea( "SC5" ) )
	SC5->( dbGoTop() )                         

	QOut( VarInfo( "RECNO 1", SC5->( Recno() ) ) )	
	
	SC5->( DBOrderNickname( "SZ1_IDCRM" ) )

	QOut( cValToChar( Retorno ) )
	
	If SC5->( dbSeek( xFilial("SC5") + cChaveUnica ) )
		Retorno := .T.
	endif            

	QOut( VarInfo( "RECNO 2", SC5->( Recno() ) ) )	

	lTemIndce   := SC5->( DBOrderNickname( "SZ1_IDCRM" ) )
	nIdxOrd     := SC5->( IndexOrd() )
	cMsgIndice  := "Ordem de índice ativo: " + cValToChar( nIdxOrd ) + chr(13)+chr(10) + "Chave de índice ativo: " + SC5->( IndexKey( nIdxOrd ) ) 
		
	ConOut( "[INFO][ZENVIA] [INVOICES POST PDV DUPLICADO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cMsgIndice + "] [" + cChaveUnica + "]" + "] [" + cValToChar( Retorno ) + "]"  )
	
	QOut( cValToChar( Retorno ) )
	QOut( cValToChar( lTemIndce ) )

	QOut( VarInfo( "Ja tem um PDV", Retorno ) )
	QOut( VarInfo( "Achou o indice ZENINTE", lTemIndce ) )	
	
	QOut( VarInfo( "RECNO 3", SC5->( Recno() ) ) )	

RestArea( aArea )
RestArea( aAreaSC5 )
	
Return Retorno
													
Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 
