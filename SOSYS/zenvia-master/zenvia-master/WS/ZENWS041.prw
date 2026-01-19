#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS040 ³ Autor ³ Denis Rodrigues     ³ Data ³ 16/02/2016 ³±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENCR                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENCR DESCRIPTION "API para Integração do Contas a Receber do Protheus."

	WSDATA E1_FILIAL	AS STRING
	WSDATA E1_PREFIXO	AS STRING
	WSDATA E1_NUM		AS STRING
	WSDATA E1_PARCELA	AS STRING
	WSDATA E1_NATUREZ	AS STRING
	WSDATA E1_CLIENTE	AS STRING
	WSDATA E1_LOJA	AS STRING
	WSDATA E1_EMISSAO	AS STRING
	WSDATA E1_VENCTO	AS STRING
	WSDATA E1_HIST	AS STRING
	WSDATA E1_MOEDA	AS STRING
	WSDATA E1_ZENIMP	AS STRING	
	WSDATA E1_ZENINCL	AS STRING
	WSDATA E1_ZENCTRO	AS STRING	
	WSDATA E1_ZENINTE	AS STRING
	WSDATA E1_ZENCHVU	AS STRING
	WSDATA E1_DTHRDE  AS STRING
	WSDATA E1_DTHRATE AS STRING	
	WSDATA E1_DELETED	AS STRING	

	WSMETHOD GET  	DESCRIPTION "Lista as entidades do Contas a Receber do Protheus."	WSSYNTAX "/e1_filial=0&e1_prefixo=1&e1_num=1234566754&e1_parcela=1&e1_tipo=nf"
	WSMETHOD POST 	DESCRIPTION "Insere as entidades no Contas a Receber do Protheus."	WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades no Contas a Receber do Protheus." 	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades no Contas a Receber do Protheus." 	WSSYNTAX "/e1_filial=0&e1_prefixo=1&e1_num=1234566754&e1_parcela=1&e1_tipo=nf"
 
END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   16/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem dos Titulos Contas a Receber          ³±±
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
WSMETHOD GET WSRECEIVE E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA, E1_TIPO, ;
					   E1_ZENINTE, E1_ZENCTRO, E1_ZENCHVU, E1_DTHRDE, E1_DTHRATE, E1_DELETED ;
					   WSSERVICE ZENCR

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg		:= ""
	Local cE1Fil	:= ""
	Local cDataDe	:= ""
	Local cDataAte	:= ""
	Local cHoraDe	:= ""
	Local cHoraAte	:= ""	
	Local nX		:= 0
	Local lOK		:= .T.	
	Local cDelet	:= ""
	Local lTitBxLq	:= .F.
	Local cPrefTit 	:= ""
	Local cNumLiq 	:= ""
	Local cFatPref	:= ""
	Local cTipoFat	:= ""
	Local cTipoLiq	:= ""
	Local cFlagFat	:= ""
	Local cMotBx	:= ""
	Local cStatus	:= ""

	/*
	Local cHtmlInfo     := WEBINFO()
	
	QOut( "++++++++++++++++++++++++++++++++++++++++++++++++++++" )
	QOut( cHtmlInfo )
	QOut( "++++++++++++++++++++++++++++++++++++++++++++++++++++" )
    */
    
	RPCSetType(3)
	 
	__SetCentury( "ON" )

	// Define o tipo de retorno do método
	::SetContentType("application/json")	
                                                                                                              
	ConOut( "[INFO][ZENVIA] [ZENCR GET RECEBIDO ] [" + DtoC( Date() ) + "]" + " [" + ZENMS() + "] [" + IF( ::E1_DTHRDE == NIL, " NIL ", ::E1_DTHRDE + " " + ::E1_DTHRATE ) + "]" ) 
		
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If	Empty( ::E1_FILIAL ) 
	
		lOK	:= .F.
		
		cMsg := "Informar filial nos parametros."
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------
 		/*
		U_ZENA010("",;		// Campos Chave
				 "RECEBER",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
			 	 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	 "")		 	// Estrutura Json enviada na requisicao				 
		*/			 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar filial nos parametros."')
		::SetResponse('}')
		//SetRestFault( 1, "Informar filial nos parametros." )	
		
	EndIf
	
	If lOK
	
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::E1_FILIAL ) == "0"
			cE1Fil := Space( TamSX3("E1_FILIAL")[01] )
		Else
			cE1Fil := PadR( ::E1_FILIAL, TamSX3("E1_FILIAL")[01] )
		EndIf
        
		If AllTrim( GetEnvServer() ) == "H1UBCM_HOM_WS"  .or.  AllTrim( GetEnvServer() ) == "H1UBCM_WS"  .or.  AllTrim( GetEnvServer() ) == "H1UBCM_TESTE_WS" .or. AllTrim( GetEnvServer() ) == "TESTE_WS" .or. AllTrim( GetEnvServer() ) == "PROD_WS"
			Ce1fIL := PadR( "01", TamSX3("E1_FILIAL")[01] )
		Endif

		cQuery := " SELECT E1_FILIAL, "
		cQuery += "        E1_PREFIXO,"
		cQuery += "        E1_NUM,"
		cQuery += "        E1_PARCELA,"
      	cQuery += "        E1_TIPO,"
      	cQuery += "        E1_NATUREZ,"
	   	cQuery += "        E1_CLIENTE,"
	   	cQuery += "        E1_LOJA,"
	   	cQuery += "        E1_EMISSAO,"
	   	cQuery += "        E1_VENCTO,"
	   	cQuery += "        E1_VENCREA,"
	   	cQuery += "        E1_HIST,"
	   	cQuery += "        E1_MOEDA,"
	   	cQuery += "        E1_VLCRUZ,"
	   	cQuery += "        E1_VALOR,"	   		   	
	   	cQuery += "        E1_PORTADO,"	  
	   	cQuery += "        E1_MULTA,"
		cQuery += "        E1_JUROS,"	   	 	
	   	cQuery += "        E1_ZENIMP,"
	   	cQuery += "        E1_ZENINTE,"
		cQuery += "        E1_ZENINCL,"
		cQuery += "        E1_ZENCTRO,"
		cQuery += "        E1_ZENCHVU,"
		cQuery += "        E1_EMIS1,"
		cQuery += "        E1_VALLIQ,"
		cQuery += "        E1_FATURA,"
		cQuery += "        E1_PEDIDO,"
		cQuery += "        E1_ORIGEM,"
		cQuery += "        E1_NFELETR,"
		cQuery += "        E1_FATPREF,"
		cQuery += "        E1_FATURA,"
		cQuery += "        E1_NUMLIQ,"
		cQuery += "        E1_TIPOFAT,"
		cQuery += "        E1_TIPOLIQ,"
		cQuery += "        E1_FLAGFAT,"
		cQuery += "        E1_ACRESC,"
		cQuery += "        E1_ZENJUR,"
		cQuery += "        E1_ZENMULT,"
		cQuery += "        E1_VENCREN,"
		cQuery += "        E1_ZENOUAC,
		
		cQuery += "        E1_ZENBLOQ,"
		cQuery += "        E1_ZENENVB,"
		cQuery += "        E1_ZENCOB,"
		cQuery += "        E1_ZENFMRC,"
		
		cQuery += "        E1_BAIXA,"
		cQuery += "        E1_SALDO,"
		cQuery += "        E1_STATUS,"
		cQuery += "        E1_ZENMTBX,"				
		cQuery += "        E1_TIPOLIQ,"
		cQuery += "        E1_ZENPINO,"				
								
		cQuery += "        E1_ZENDTHR,"				
		
		cQuery += "        D_E_L_E_T_ AS DELETED"			   	
				
		cQuery += " FROM " + RetSQLName("SE1")
		cQuery += " WHERE E1_FILIAL = '" + cE1Fil + "'"
				
		If !Empty( ::E1_PREFIXO )
			cQuery += "   AND E1_PREFIXO = '" + Upper( ::E1_PREFIXO ) + "'"
		EndIf
		
		If !Empty( ::E1_NUM )
			cQuery += "   AND E1_NUM = '" + ::E1_NUM + "'"
		EndIf
		
		If !Empty( ::E1_PARCELA )
			
			If AllTrim( ::E1_PARCELA ) == "0"
				cQuery += "   AND E1_PARCELA = ' '"
			Else
				cQuery += "   AND E1_PARCELA = '" + Upper( ::E1_PARCELA ) + "'"
			EndIf 
			
		EndIf
				
		If !Empty( ::E1_NATUREZ )
			cQuery += "   AND E1_NATUREZ = '" + Upper( ::E1_NATUREZ ) + "'"
		EndIf
		
		If !Empty( ::E1_CLIENTE )
			cQuery += "   AND E1_CLIENTE = '" + ::E1_CLIENTE + "'"
		EndIf
		
		If !Empty( ::E1_LOJA )
			cQuery += "   AND E1_LOJA = '" + ::E1_LOJA + "'"
		EndIf
		
		If !Empty( ::E1_EMISSAO )
			cQuery += "   AND E1_EMISSAO = '" + ::E1_EMISSAO + "'"
		EndIf
		
		If !Empty( ::E1_VENCTO )
			cQuery += "   AND E1_VENCTO = '" + ::E1_VENCTO + "'"
		EndIf
		
		If !Empty( ::E1_HIST )
			cQuery += "   AND E1_HIST = '" + ::E1_HIST + "'"
		EndIf
		
		If !Empty( ::E1_MOEDA )
			cQuery += "   AND E1_MOEDA = '" + ::E1_MOEDA + "'"
		EndIf
		
		If !Empty( ::E1_ZENIMP )
			cQuery += "   AND E1_ZENIMP = '" + ::E1_ZENIMP + "'"
		EndIf
		
		If !Empty( ::E1_ZENINTE )
			cQuery += "   AND E1_ZENINTE = '" + ::E1_ZENINTE + "'"
		EndIf		
	   		
	   	If !Empty( ::E1_DTHRDE ) .Or. !Empty( ::E1_DTHRATE )
	   	
			cDataDe	:= DtoS( CtoD( SubStr( "01/01/1993", 1, 10 ) ) )
	   		cDataAte	:= DtoS( CtoD( SubStr( ::E1_DTHRATE,1, 10 ) ) ) 
	   		cHoraDe	:= SubStr( "00:00:00", 11 ) 
	   		cHoraAte	:= SubStr( ::E1_DTHRATE, 11 )
	   		
	   		cDataDe	:= SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte	:= SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )	   		
	   		
	   		cQuery  += "  AND E1_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf
	   	
	   	// Novo PINO
	   	cQuery += "   AND rTrim( E1_ZENPINO ) = 'FALSE'"	   		

		cQuery += "   AND E1_TIPO <> 'RA'"
		cQuery += "   AND E1_TIPO <> 'IR-'"
		cQuery += "   AND E1_TIPO <> 'CF-'"
		cQuery += "   AND E1_TIPO <> 'PI-'"
		cQuery += "   AND E1_TIPO <> 'CS-'"	

		cQuery += "   AND E1_PREFIXO = 'BOL' AND E1_TIPO = 'BOL' "	// Liberando somente os pré para retornarem 

  		// cQuery += "   AND D_E_L_E_T_<>'*'"				
 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "FALSE"
  			cQuery += "   AND D_E_L_E_T_<>'*'"
  		EndIf			

 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "TRUE"
  			cQuery += "   AND D_E_L_E_T_ = '*'"
  		EndIf  		
  		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		MemoWrite( "\Temp\ZENWS040_GET.SQL", cQuery )

		QOut( " QUERY ZENCR: " + cQuery )

		If ( cAliasT )->( !EOF() )

		  	::SetResponse('[')
	  		  		
		  	While ( cAliasT )->( !EOF() )

				// Retira Contratos Chargify com invoice do CRM // Fats de Chargify tem q ser devolvidas?
				If SubStr(( cAliasT )->E1_ZENCTRO,1,3) == 'ZS_'
					DbSelectArea("SC5")
					DbSetOrder(12)//Filial+Nota+Serie
					If dbseek( xFilial("SC5")+( cAliasT )->E1_NUM+( cAliasT )->E1_PREFIXO)
						If !Empty(SC5->C5_INVOICE)
							DbSelectArea("SE1")
							DbSetOrder(1)//Filial+Prefixo+Num+Parcela+Tipo
							If dbseek( xFilial("SE1")+(cAliasT)->E1_PREFIXO+(cAliasT)->E1_NUM+(cAliasT)->E1_PARCELA+(cAliasT)->E1_TIPO)
								RecLock("SE1",.F.)
									SE1->E1_ZENPINO := 'TRUE'
									//SE1->E1_LINKBOL := "http://protheus.zenvia360.com:15429/wsfatura/boletos/" + cBol + ".pdf"
								MsUnLock()
							EndIf 
							SE1->(dbCloseArea())
							( cAliasT )->( dbSkip() )
							SC5->(dbCloseArea())
							Loop
						EndIf 
					Else 
						DbSelectArea("FI7")
						DbSetOrder(2)//Filial+PRFDES+NUMDES
						If dbseek( xFilial("FI7")+'FAT'+( cAliasT )->E1_NUM)
							DbSelectArea("SC5")
							DbSetOrder(12)//Filial+Nota+Serie
							If dbseek( xFilial("SC5")+FI7->FI7_NUMORI+FI7->FI7_PRFORI)
								If !Empty(SC5->C5_INVOICE)
									DbSelectArea("SE1")
									DbSetOrder(1)//Filial+Prefixo+Num+Parcela+Tipo
									If dbseek( xFilial("SE1")+(cAliasT)->E1_PREFIXO+(cAliasT)->E1_NUM+(cAliasT)->E1_PARCELA+(cAliasT)->E1_TIPO)
										RecLock("SE1",.F.)
											SE1->E1_ZENPINO := 'TRUE'
										MsUnLock()
									EndIf 
									SE1->(dbCloseArea())
									( cAliasT )->( dbSkip() )
									FI7->(dbCloseArea())
									Loop
								EndIf 
							EndIf 
						EndIf 
					EndIf 
					
				EndIf 
				
				If nX >= 1
		      		::SetResponse(',')
		    	EndIf
		    	
				cDelet := If( ( cAliasT )->DELETED == "*", "true", "false")
		    		
				cDataDe	:= SubStr( ( cAliasT )->E1_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->E1_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->E1_ZENDTHR, 1,4 ) 
		   		cHoraDe	:= SubStr( ( cAliasT )->E1_ZENDTHR, 12 ) 		   				    		

		   		// Tratamento para titulos de liquidacao enviar dados para o CRM1 entender a opreação
	   			lTitBxLq	:= .F.
	   			cPrefTit	:= ""
	   			cNumLiq 	:= ""
	   			cFatPref	:= ""
		    	cTipoFat	:= ""
		    	cTipoLiq	:= ""
		    	cFlagFat	:= ""
		    	cMotBx		:= ""
		    	cStatus		:= "" 
		   		If ( cAliasT )->E1_TIPOLIQ == "LIQ" .And. !Empty( ( cAliasT )->E1_BAIXA ) // Títulos baixados pela Liquidacao - Pai
			   		SE5->( dbSetOrder(7) ) //E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
			   		If SE5->( dbSeek(cE1Fil+( cAliasT )->E1_PREFIXO+( cAliasT )->E1_NUM+( cAliasT )->E1_PARCELA+( cAliasT )->E1_TIPO+( cAliasT )->E1_CLIENTE+( cAliasT )->E1_LOJA) )
			   			While !SE5->( Eof() ) .And. SE5->E5_FILIAL 	== cE1Fil .And.;
			   										SE5->E5_PREFIXO == ( cAliasT )->E1_PREFIXO .And.;
			   										SE5->E5_NUMERO 	== ( cAliasT )->E1_NUM .And.;
			   										SE5->E5_PARCELA == ( cAliasT )->E1_PARCELA .And.;
			   										SE5->E5_TIPO 	== ( cAliasT )->E1_TIPO .And.;
			   										SE5->E5_CLIFOR 	== ( cAliasT )->E1_CLIENTE .And.;
			   										SE5->E5_LOJA 	== ( cAliasT )->E1_LOJA

				   			If SE5->E5_RECPAG  = 'R' .And. SE5->E5_TIPODOC = 'BA' .And. SE5->E5_SITUACA <> 'C'
				   				lTitBxLq	:= .T.
					   			// cFatPref	:= SE5->E5_PREFIXO
					   			
								// Luciano S. de Souza - 19/04/2017 - 21:25 
								// Todo : colocar tudo em uma query
					   			cNumLiq  := SubStr( Alltrim(SE5->E5_DOCUMEN), 1, TAMSX3("E1_NUMLIQ")[1] )				   								   							   			
					   			aAreaSE1 := SE1->( GetArea() )                                                                                					   							   			
								SE1->( dbSelectArea( "SE1" ) )
								SE1->( dbSetOrder( 15 ) ) // E1_FILIAL + E1_NUNLIQ
								If SE1->( dbSeek( cE1Fil + cNumLiq ) )        
									cNumLiq  := SE1->E1_NUM   // e aqui ser  FAT  + E1_NUM e não usar o E1_PREFIXO e sim cumbar FAT - Acho que não!!!
									cFatPref := "FAT"
									//cFatPref := SE1->E1_PREFIXO  // Será que aqui não ter que ser  FAT
								Endif
					   			RestArea( aAreaSE1 )
					   			
					   			cPrefTit	:= ( cAliasT )->E1_PREFIXO
						    	cTipoFat	:= SE5->E5_TIPO
						    	cTipoLiq	:= "   "
						    	cFlagFat	:= "S"
						    	cMotBx		:= "FAT"
						    	cStatus		:= "A"
						    	Exit
					    	EndIf

				    		SE5->( dbSkip() )
				    	EndDo
			   		EndIf
		   		ElseIf ( cAliasT )->E1_PREFIXO == "FAT" .And. !Empty( ( cAliasT )->E1_NUMLIQ ) // Títulos de Liquidação - Filho
	   				lTitBxLq	:= .T.
	   				cPrefTit	:= "FAT"
		   			cFatPref	:= "   "
		   			cNumLiq 	:= "NOTFAT"
			    	cTipoFat	:= "   "
			    	cTipoLiq	:= "   "
			    	cFlagFat	:= " "
			    	cMotBx		:= "   "
			    	cStatus		:= ( cAliasT )->E1_STATUS
			   	EndIf

				QOut( '{"E1_FILIAL":'	+ CHR(34)	 + "0" + CHR(34)	+;   //  IIF( Val( ( cAliasT )->E1_FILIAL	) == 0, "0", ( cAliasT )->E1_FILIAL	) 		+ CHR(34)	+;
							 ',"E1_PREFIXO":'	+ CHR(34)	 + Iif(lTitBxLq, cPrefTit, ( cAliasT )->E1_PREFIXO )	+ CHR(34)	+;
							 ',"E1_NUM":'		+ CHR(34)	 + ( cAliasT )->E1_NUM						+ CHR(34)	+;
							 ',"E1_PARCELA":'	+ CHR(34)	 + ( cAliasT )->E1_PARCELA					+ CHR(34)	+;
				    			 ',"E1_TIPO":'	+ CHR(34)	 + ( cAliasT )->E1_TIPO					+ CHR(34)	+;
				    			 ',"E1_NATUREZ":'	+ CHR(34)	 + ( cAliasT )->E1_NATUREZ					+ CHR(34)	+;
				    			 ',"E1_PORTADO":'	+ CHR(34)	 + ( cAliasT )->E1_PORTADO					+ CHR(34)	+;
				    			 ',"E1_CLIENTE":'	+ CHR(34)	 + ( cAliasT )->E1_CLIENTE 					+ CHR(34)	+;
				    			 ',"E1_LOJA":'	+ CHR(34)	 + ( cAliasT )->E1_LOJA 					+ CHR(34)	+;
				    			 ',"E1_EMISSAO":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->E1_EMISSAO ) )		+ CHR(34)	+;
				    			 ',"E1_VENCTO":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->E1_VENCTO ) )		+ CHR(34)	+;
				    			 ',"E1_HIST":'	+ CHR(34)	 + ( cAliasT )->E1_HIST					+ CHR(34)	+;
				    			 ',"E1_MOEDA":'	+ CHR(34)	 + cValToChar( ( cAliasT )->E1_MOEDA )		+ CHR(34)	+;
				    			 ',"E1_VLCRUZ":'	+ CHR(34)	 + cValToChar( ( cAliasT )->E1_VLCRUZ )		+ CHR(34)	+;
				    			 ',"E1_VALOR":'	+ CHR(34)	 + cValToChar( ( cAliasT )->E1_VALOR )		+ CHR(34)	+;				    			 							 	    					  			    	          	
				    			 ',"E1_MULTA":'	+ cValToChar( ( cAliasT )->E1_MULTA )				+;
							 	 ',"E1_JUROS":'	+ cValToChar( ( cAliasT )->E1_JUROS )				+;
				    	          ',"E1_VENCREA":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->E1_VENCREA ))  	+ CHR(34)	+;
				    	          ',"E1_ZENINTE":'	+ cValToChar( ( cAliasT )->E1_ZENINTE )				+;				    	          
				    	          ',"E1_ZENINCL":'	+ CHR(34)	 + ( cAliasT )->E1_ZENINCL					+ CHR(34)	+;
				    	          ',"E1_ZENCHVU":'	+ cValToChar( ( cAliasT )->E1_ZENCHVU )				+;
				    	          ',"E1_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->E1_ZENIMP					+ CHR(34)	+;
				    	          ',"E1_EMIS1":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->E1_EMIS1 ) )		+ CHR(34)	+;
				    	          ',"E1_VALLIQ":'	+ cValToChar( ( cAliasT )->E1_VALLIQ )				+;				    	          
				    	          ',"E1_FATURA":'	+ CHR(34)	 + Iif(lTitBxLq, Alltrim(cNumLiq), ( cAliasT )->E1_FATURA) + CHR(34)	+;
				    	          ',"E1_PEDIDO":'	+ CHR(34)	 + ( cAliasT )->E1_PEDIDO					+ CHR(34)	+;
				    	          ',"E1_ORIGEM":'	+ CHR(34)	 + ( cAliasT )->E1_ORIGEM					+ CHR(34)	+;		    	          
				    	          ',"E1_NFELETR":'	+ CHR(34)	 + substr(Alltrim(( cAliasT )->E1_NFELETR),7,9)					+ CHR(34)	+;					    	          	    	          		    	          		    	          		    	          		    	          				    	          
				    	          ',"E1_FATPREF":'	+ CHR(34)	 + Iif(lTitBxLq, cFatPref, ( cAliasT )->E1_FATPREF)					+ CHR(34)	+;
				    	          ',"E1_NUMLIQ":'	+ CHR(34)	 + "      "					+ CHR(34)	+;   // ',"E1_NUMLIQ":'	+ CHR(34)	 + ( cAliasT )->E1_NUMLIQ					+ CHR(34)	+;
				    	          ',"E1_TIPOFAT":'	+ CHR(34)	 + Iif(lTitBxLq, cTipoFat, ( cAliasT )->E1_TIPOFAT)					+ CHR(34)	+;
				    	          ',"E1_TIPOLIQ":'	+ CHR(34)	 + Iif(lTitBxLq, cTipoLiq, ( cAliasT )->E1_TIPOLIQ)					+ CHR(34)	+;
				    	          ',"E1_FLAGFAT":'	+ CHR(34)	 + Iif(lTitBxLq, cFlagFat, ( cAliasT )->E1_FLAGFAT)					+ CHR(34)	+;
				    	          ',"E1_ACRESC":'	+ cValToChar( ( cAliasT )->E1_ACRESC )				+;
				    	          ',"E1_ZENJUR":'	+ cValToChar( ( cAliasT )->E1_ZENJUR )				+;
				    	          ',"E1_ZENMULT":'	+ cValToChar( ( cAliasT )->E1_ZENMULT )				+;				    	          				    	          
				    	          ',"E1_ZENBLOQ":'	+ CHR(34)	 + ( cAliasT )->E1_ZENBLOQ					+ CHR(34)	+;
				    	          ',"E1_ZENENVB":'	+ CHR(34)	 + ( cAliasT )->E1_ZENENVB					+ CHR(34)	+;
				    	          ',"E1_ZENFMRC":'	+ CHR(34)	 + ( cAliasT )->E1_ZENFMRC					+ CHR(34)	+;
				    	          ',"E1_VENCREN":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->E1_VENCREN ) )	+ CHR(34)	+;
				    	          ',"E1_ZENOUAC":'	+ cValToChar( ( cAliasT )->E1_ZENOUAC )				+;				    	          				    	          	    	          		    	          		    	          		    	          		    	          				    	          
				    	          ',"E1_ZENCTRO":'	+ CHR(34)	 + ( cAliasT )->E1_ZENCTRO					+ CHR(34)	+;
				    	          ',"E1_BAIXA":'	+ CHR(34)	 + IIF(!empty( (cAliasT)->E1_ZENCOB),DtoC( StoD( ( cAliasT )->E1_ZENCOB ) ),DtoC( StoD( ( cAliasT )->E1_BAIXA ) ))		+ CHR(34)	+;
				    	          ',"E1_SALDO":'	+ cValToChar( ( cAliasT )->E1_SALDO )				+;
				    	          ',"E1_STATUS":'	+ CHR(34)	 + Iif(lTitBxLq, cStatus, ( cAliasT )->E1_STATUS	)	+ CHR(34)	+;
				    	          ',"E1_ZENMTBX":'	+ CHR(34)	 + Iif(lTitBxLq, cMotBx, ( cAliasT )->E1_ZENMTBX)		+ CHR(34)	+;
				    	          ',"E1_DELETED":'	+ CHR(34)	 + cDelet									+ CHR(34)	+;				    	          				    	          
				    	          ',"E1_ZENPINO":'	+ CHR(34)	 + Lower( ( cAliasT )->E1_ZENPINO )			+ CHR(34)	+;				    	          				    	          				    	          				    	          
				    	          ',"E1_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe						+ CHR(34)+'}' )
				    	          
			
			   	
				::SetResponse( '{"E1_FILIAL":'	+ CHR(34)	 + "0" + CHR(34)	+;   //  IIF( Val( ( cAliasT )->E1_FILIAL	) == 0, "0", ( cAliasT )->E1_FILIAL	) 		+ CHR(34)	+;
							 ',"E1_PREFIXO":'	+ CHR(34)	 + Iif(lTitBxLq, cPrefTit, ( cAliasT )->E1_PREFIXO )	+ CHR(34)	+;
							 ',"E1_NUM":'		+ CHR(34)	 + ( cAliasT )->E1_NUM						+ CHR(34)	+;
							 ',"E1_PARCELA":'	+ CHR(34)	 + ( cAliasT )->E1_PARCELA					+ CHR(34)	+;
				    			 ',"E1_TIPO":'	+ CHR(34)	 + ( cAliasT )->E1_TIPO					+ CHR(34)	+;
				    			 ',"E1_NATUREZ":'	+ CHR(34)	 + ( cAliasT )->E1_NATUREZ					+ CHR(34)	+;
				    			 ',"E1_PORTADO":'	+ CHR(34)	 + ( cAliasT )->E1_PORTADO					+ CHR(34)	+;
				    			 ',"E1_CLIENTE":'	+ CHR(34)	 + ( cAliasT )->E1_CLIENTE 					+ CHR(34)	+;
				    			 ',"E1_LOJA":'	+ CHR(34)	 + ( cAliasT )->E1_LOJA 					+ CHR(34)	+;
				    			 ',"E1_EMISSAO":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->E1_EMISSAO ) )		+ CHR(34)	+;
				    			 ',"E1_VENCTO":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->E1_VENCTO ) )		+ CHR(34)	+;
				    			 ',"E1_HIST":'	+ CHR(34)	 + ( cAliasT )->E1_HIST					+ CHR(34)	+;
				    			 ',"E1_MOEDA":'	+ CHR(34)	 + cValToChar( ( cAliasT )->E1_MOEDA )		+ CHR(34)	+;
				    			 ',"E1_VLCRUZ":'	+ CHR(34)	 + cValToChar( ( cAliasT )->E1_VLCRUZ )		+ CHR(34)	+;
				    			 ',"E1_VALOR":'	+ CHR(34)	 + cValToChar( ( cAliasT )->E1_VALOR )		+ CHR(34)	+;				    			 							 	    					  			    	          	
				    			 ',"E1_MULTA":'	+ cValToChar( ( cAliasT )->E1_MULTA )				+;
							 	 ',"E1_JUROS":'	+ cValToChar( ( cAliasT )->E1_JUROS )				+;
				    	          ',"E1_VENCREA":'	+ CHR(34)	 + DtoC(StoD( ( cAliasT )->E1_VENCREA ))  	+ CHR(34)	+;
				    	          ',"E1_ZENINTE":'	+ cValToChar( ( cAliasT )->E1_ZENINTE )				+;				    	          
				    	          ',"E1_ZENINCL":'	+ CHR(34)	 + ( cAliasT )->E1_ZENINCL					+ CHR(34)	+;
				    	          ',"E1_ZENCHVU":'	+ cValToChar( ( cAliasT )->E1_ZENCHVU )				+;
				    	          ',"E1_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->E1_ZENIMP					+ CHR(34)	+;
				    	          ',"E1_EMIS1":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->E1_EMIS1 ) )		+ CHR(34)	+;
				    	          ',"E1_VALLIQ":'	+ cValToChar( ( cAliasT )->E1_VALLIQ )				+;				    	          
				    	          ',"E1_FATURA":'	+ CHR(34)	 + Iif(lTitBxLq, Alltrim(cNumLiq), ( cAliasT )->E1_FATURA) + CHR(34)	+;
				    	          ',"E1_PEDIDO":'	+ CHR(34)	 + ( cAliasT )->E1_PEDIDO					+ CHR(34)	+;
				    	          ',"E1_ORIGEM":'	+ CHR(34)	 + ( cAliasT )->E1_ORIGEM					+ CHR(34)	+;		    	          
				    	          ',"E1_NFELETR":'	+ CHR(34)	 + substr(Alltrim(( cAliasT )->E1_NFELETR),7,9)					+ CHR(34)	+;					    	          	    	          		    	          		    	          		    	          		    	          				    	          
				    	          ',"E1_FATPREF":'	+ CHR(34)	 + Iif(lTitBxLq, cFatPref, ( cAliasT )->E1_FATPREF)					+ CHR(34)	+;
				    	          ',"E1_NUMLIQ":'	+ CHR(34)	 + "      "					+ CHR(34)	+;   // ',"E1_NUMLIQ":'	+ CHR(34)	 + ( cAliasT )->E1_NUMLIQ					+ CHR(34)	+;
				    	          ',"E1_TIPOFAT":'	+ CHR(34)	 + Iif(lTitBxLq, cTipoFat, ( cAliasT )->E1_TIPOFAT)					+ CHR(34)	+;
				    	          ',"E1_TIPOLIQ":'	+ CHR(34)	 + Iif(lTitBxLq, cTipoLiq, ( cAliasT )->E1_TIPOLIQ)					+ CHR(34)	+;
				    	          ',"E1_FLAGFAT":'	+ CHR(34)	 + Iif(lTitBxLq, cFlagFat, ( cAliasT )->E1_FLAGFAT)					+ CHR(34)	+;
				    	          ',"E1_ACRESC":'	+ cValToChar( ( cAliasT )->E1_ACRESC )				+;
				    	          ',"E1_ZENJUR":'	+ cValToChar( ( cAliasT )->E1_ZENJUR )				+;
				    	          ',"E1_ZENMULT":'	+ cValToChar( ( cAliasT )->E1_ZENMULT )				+;				    	          				    	          
				    	          ',"E1_ZENBLOQ":'	+ CHR(34)	 + ( cAliasT )->E1_ZENBLOQ					+ CHR(34)	+;
				    	          ',"E1_ZENENVB":'	+ CHR(34)	 + ( cAliasT )->E1_ZENENVB					+ CHR(34)	+;
				    	          ',"E1_ZENFMRC":'	+ CHR(34)	 + ( cAliasT )->E1_ZENFMRC					+ CHR(34)	+;
				    	          ',"E1_VENCREN":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->E1_VENCREN ) )	+ CHR(34)	+;
				    	          ',"E1_ZENOUAC":'	+ cValToChar( ( cAliasT )->E1_ZENOUAC )				+;				    	          				    	          	    	          		    	          		    	          		    	          		    	          				    	          
				    	          ',"E1_ZENCTRO":'	+ CHR(34)	 + ( cAliasT )->E1_ZENCTRO					+ CHR(34)	+;
				    	          ',"E1_BAIXA":'	+ CHR(34)	 + IIF(!empty( (cAliasT)->E1_ZENCOB),DtoC( StoD( ( cAliasT )->E1_ZENCOB ) ),DtoC( StoD( ( cAliasT )->E1_BAIXA ) ))		+ CHR(34)	+;
				    	          ',"E1_SALDO":'	+ cValToChar( ( cAliasT )->E1_SALDO )				+;
				    	          ',"E1_STATUS":'	+ CHR(34)	 + Iif(lTitBxLq, cStatus, ( cAliasT )->E1_STATUS	)	+ CHR(34)	+;
				    	          ',"E1_ZENMTBX":'	+ CHR(34)	 + Iif(lTitBxLq, cMotBx, ( cAliasT )->E1_ZENMTBX)		+ CHR(34)	+;
				    	          ',"E1_DELETED":'	+ CHR(34)	 + cDelet									+ CHR(34)	+;				    	          				    	          
				    	          ',"E1_ZENPINO":'	+ CHR(34)	 + Lower( ( cAliasT )->E1_ZENPINO )			+ CHR(34)	+;				    	          				    	          				    	          
				    	          ',"E1_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe						+ CHR(34)+'}')			    	          				    	          
				
			   	nX++

		  		// QOut( DtoC(StoD( ( cAliasT )->E1_EMISSAO ) ) )
		  					    	
		  		( cAliasT )->( dbSkip() )
		  			  			
		  	EndDo
	  	
	  		::SetResponse(']')
	  		
	  		( cAliasT )->( dbCloseArea() )
	  	
	  	Else
	  	
	  		lOK := .F.        

	  		//SetRestFault( 2, "Nenhum titulo a ser listado." )                  .
			
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nenhum titulo a ser listado."')
			::SetResponse('}')

			cMsg := "Nao existem titulos a serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de Contas a Receber esta vazia." + CRLF
			
	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			/*
	 		U_ZENA010("",;							// Campos Chave
 					 "RECEBER",;						// Rotina executada 
 					 Date(),;							// Data da execucao
 					 Time(),;							// Hora da execucao
 					 "Nenhum titulo a ser listado.",;	// Mensagem resumida
 					 cMsg,;							// Mensagem detalhada
 					 "GET",;							// Tipo de operacao
 					 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")	 							// Estrutura Json enviada na requisicao
			*/
	  	EndIf
	  	
	EndIf	

	ConOut( "[INFO][ZENVIA] [ZENCR GET RETORNADO] [" + DtoC( Date() ) + "]" + " [" + ZENMS() + "] [" + IF( ::E1_DTHRDE == NIL, " NIL ", ::E1_DTHRATE + " " + ::E1_DTHRDE ) + "]" ) 
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  17/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Contas a Receber      ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENCR

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog	:= ""
	Local cSeek		:= ""
	Local cE1Fil		:= ""
	Local cNumParc	:= ""
	Local aVetor		:= {}
	Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO POST CONTAS A RECEBER")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto
		
		//+-----------------------------------------------------+
		//| Valida os campos Numero do Titulo, Prefixo, Parcela |
		//+-----------------------------------------------------+
		If	Empty( oJson:E1_FILIAL )	.Or. Empty( oJson:E1_PREFIXO ) .Or. Empty( oJson:E1_NUM ) .Or. ;
			Empty( oJson:E1_PARCELA )	.Or. Empty( oJson:E1_TIPO )
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Os campos Filial, Prefixo, Numero do Titulo, Parcela e Tipo devem ser informados. Pois fazem parte da chave do Titulo." + CRLF
 			cMsg += "Caso o titulo NAO possua parcela, informar zero (0) no campo."
			U_ZENA010("",;							// Campos Chave
					 "RECEBER",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Campos obrigatorios vazios.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "POST",;							// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 						// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Os campos Filial, Prefixo, Numero do Titulo, Parcela e Tipo devem ser informados."')
			::SetResponse('}')*/
			
			SetRestFault( 1, "Os campos Filial, Prefixo, Numero do Titulo, Parcela e Tipo devem ser informados." )			
		
		EndIf
		
		//+----------------------+
		//| Valida o campo Valor |
		//+----------------------+
		If Empty( oJson:E1_VALOR ) .Or. oJson:E1_VALOR = 0
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Informar um valor para o Titulo."
			U_ZENA010("",;				// Campos Chave
					 "RECEBER",;			// Rotina executada
					 Date(),;				// Data da execucao
					 Time(),;				// Hora da execucao
					 "Informar Valor.",;	// Mensagem resumida
					 cMsg,;				// Mensagem detalhada
					 "POST",;				// Tipo de operacao
				 	 "2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 			// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Informar um valor ao titulo."')
			::SetResponse('}')*/
			SetRestFault( 2, "Informar um valor ao titulo." )			
		
		EndIf
		
		//+------------------------------------------------------------------+
		//| Valida os campos Emissao, Vencimento e Vencimento Real do titulo |
		//+------------------------------------------------------------------+
		If Empty( oJson:E1_EMISSAO ) .Or. Empty( oJson:E1_VENCTO ) .Or. Empty( oJson:E1_VENCREA )
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Informar os campos Emissao, Vencimento e Vencimento Real."
			U_ZENA010("",;								// Campos Chave
					 "RECEBER",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao informados.",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "POST",;								// Tipo de operacao
				 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 							// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Informar os campos Emissao, Vencimento e Vencimento Real."')
			::SetResponse('}')*/
			SetRestFault( 3, "Informar os campos Emissao, Vencimento e Vencimento Real." )			
		
		EndIf		
		
		//+---------------------------------+
		//| Verifica o campo tipo do Titulo |
		//+---------------------------------+
		dbSelectArea("SX5")
		dbSetOrder(1)//X5_TABELA+X5_CHAVE
		If !dbSeek( xFilial("SX5") + "05" + oJson:E1_TIPO )

			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Tipo do titulo invalido ou nao informado."
			U_ZENA010("",;						// Campos Chave
					 "RECEBER",;					// Rotina executada
					 Date(),;						// Data da execucao
					 Time(),;						// Hora da execucao
					 "Tipo do Titulo invalido.",;	// Mensagem resumida
					 cMsg,;						// Mensagem detalhada
					 "POST",;						// Tipo de operacao
				 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 					// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Tipo do Titulo invalido."')
			::SetResponse('}')*/
			SetRestFault( 4, "Tipo do Titulo invalido." )			
					
		EndIf
		
		//+------------------------------------------------+
		//| Valida se o cliente e a Loja estao cadastradas |
		//+------------------------------------------------+
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:E1_CLIENTE + oJson:E1_LOJA )
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Cliente informado nao cadastrado no sistema."
			U_ZENA010("",;						// Campos Chave
					 "RECEBER",;					// Rotina executada
					 Date(),;						// Data da execucao
					 Time(),;						// Hora da execucao
					 "Cliente nao cadastrado.",;	// Mensagem resumida
					 cMsg,;						// Mensagem detalhada
					 "POST",;						// Tipo de operacao
					 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 					// Estrutura Json enviada na requisicao
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "5",')
			::SetResponse('"errorMessage": "Cliente nao esta cadastrado no sistema."')
			::SetResponse('}')*/
			SetRestFault( 5, "Cliente nao esta cadastrado no sistema." )			
		
		EndIf
				
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( oJson:E1_FILIAL ) == "0"
			cE1Fil := Space( TamSX3("E1_FILIAL")[01] )
		Else
			cE1Fil := PadR( oJson:E1_FILIAL, TamSX3("E1_FILIAL")[01] )
		EndIf		
		
		//+--------------------------------------+
		//| Valida se o titulo existe no sistema |
		//+--------------------------------------+
		cSeek := cE1Fil
		cSeek += PadR( oJson:E1_PREFIXO, TamSX3("E1_PREFIXO")[01] )
		cSeek += PadR( oJson:E1_NUM, TamSX3("E1_NUM")[01] ) 
		cSeek += Iif( AllTrim( oJson:E1_PARCELA ) == "0", Space( TamSX3("E1_PARCELA")[01] ), PadR( oJson:E1_PARCELA, TamSX3("E1_PARCELA")[01] ) )
		cSeek += PadR( oJson:E1_TIPO, TamSX3("E1_TIPO")[01] )
			
		dbSelectArea("SE1")
		dbSetOrder(1)//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If dbSeek( cSeek )
			
			lOK := .F.
			
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Ja existe um registro com a chave informada (" + oJson:E1_PREFIXO + "-" + oJson:E1_NUM + "-" + oJson:E1_PARCELA + "-" + oJson:E1_TIPO + "). O POST foi cancelado."
	 		U_ZENA010(cE1Fil + oJson:E1_PREFIXO + oJson:E1_NUM + oJson:E1_PARCELA + oJson:E1_TIPO,;	// Campos Chave
 					 "RECEBER",;																// Rotina executada
 					 Date(),;																	// Data da execucao
 					 Time(),;																	// Hora da execucao
 					 "Titulo ja consta no sistema",;											// Mensagem resumida
 					 cMsg,;																	// Mensagem detalhada
 					 "POST",;																	// Tipo de operacao 				
				 	 "2",;																	// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 																// Estrutura Json enviada na requisicao 					 
	 					
			/*::SetResponse('{')
			::SetResponse('"errorCode": "7",')
			::SetResponse('"errorMessage": "Titulo ja cadastrado."')
			::SetResponse('}')*/
			SetRestFault( 7, "Titulo ja cadastrado." )					 								
			
		EndIf
		
		If lOK // Se as validacoes acima estiverem OK.
					
			If AllTrim( oJson:E1_PARCELA ) == "0"
				cNumParc := Space( TamSX3("E1_PARCELA")[01] )
			Else
				cNumParc := PadR( oJson:E1_PARCELA, TamSX3("E1_PARCELA")[01] )
			EndIf

			aAdd( aVetor, { "E1_FILIAL"		, cE1Fil 					, NIl } )							
			aAdd( aVetor, { "E1_PREFIXO"	, oJson:E1_PREFIXO			, NIL } )
	        	aAdd( aVetor, { "E1_NUM"    	, oJson:E1_NUM			, NIL } )
	        	aAdd( aVetor, { "E1_PARCELA"	, cNumParc				, NIL } )
	        	aAdd( aVetor, { "E1_TIPO"   	, oJson:E1_TIPO			, NIL } )
	        	aAdd( aVetor, { "E1_CLIENTE"	, oJson:E1_CLIENTE			, NIL } )
	        	aAdd( aVetor, { "E1_LOJA"		, oJson:E1_LOJA			, NIL } )
	        	aAdd( aVetor, { "E1_EMISSAO"	, CtoD( oJson:E1_EMISSAO )	, NIL } )
	        	aAdd( aVetor, { "E1_VENCTO"		, CtoD( oJson:E1_VENCTO )	, NIL } )
	        	aAdd( aVetor, { "E1_VENCREA"	, CtoD( oJson:E1_VENCREA )	, NIL } )
	        	aAdd( aVetor, { "E1_VALOR"		, oJson:E1_VALOR			, NIL } )	        	
		    	aAdd( aVetor, { "E1_MULTA"		, oJson:E1_MULTA			, NIL } )
		    	aAdd( aVetor, { "E1_JUROS"		, oJson:E1_JUROS			, NIL } )	        		        	
	        	aAdd( aVetor, { "E1_HIST"		, oJson:E1_HIST			, NIL } )
	        	aAdd( aVetor, { "E1_ZENIMP"		, oJson:E1_ZENIMP			, NIL } )
	        	aAdd( aVetor, { "E1_ZENINTE"	, oJson:E1_ZENINTE			, NIL } )	        	
	        	aAdd( aVetor, { "E1_ZENINCL"	, oJson:E1_ZENINCL			, NIL } )
	        	aAdd( aVetor, { "E1_ZENCTRO"	, oJson:E1_ZENCTRO			, NIL } )
	        	aAdd( aVetor, { "E1_ZENCHVU"	, oJson:E1_ZENCHVU			, NIL } )	     	        	
	        	  
	 		lMsErroAuto    := .F.    
			lAutoErrNoFile := .T.
			MsExecAuto( { |x,y| FINA040(x,y)} , aVetor, 3 )// 3 - Inclusao, 4 - Alteração, 5 - Exclusão
		 		
			If lMsErroAuto	
				
		 		aMsg := GetAutoGRLog()
		 		aEval(aMsg,{|x| cErrorLog += x + CRLF })
		 		
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+		 	
		 		U_ZENA010(oJson:E1_PREFIXO + oJson:E1_NUM + oJson:E1_PARCELA + oJson:E1_TIPO,;	// Campos Chave
	 					 "RECEBER",;														// Rotina executada
	 					 Date(),;															// Data da execucao
	 					 Time(),;															// Hora da execucao
	 					 "Erro ao incluir. Verifique o Log de Integracao",;					// Mensagem resumida
	 					 cErrorLog,;														// Mensagem detalhada
	 					 "POST",;															// Tipo de operacao
				 	 	 "2",;															// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 														// Estrutura Json enviada na requisicao	 					 
						
				/*::SetResponse('{')
				::SetResponse('"errorCode": "8",')
				::SetResponse('"errorMessage": "Erro ao incluir um titulo. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				SetRestFault( 8, "Erro ao incluir um titulo. Verifique o Log de Integracao do Protheus." )					
								 		
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Titulo incluido com sucesso."
		 		U_ZENA010(oJson:E1_PREFIXO + oJson:E1_NUM + oJson:E1_PARCELA + oJson:E1_TIPO,;	// Campos Chave
	 					 "RECEBER",;														// Rotina executada
	 					 Date(),;															// Data da execucao
	 					 Time(),;															// Hora da execucao
	 					 "Titulo incluido com sucesso.",;									// Mensagem resumida
	 					 cMsg,; 															// Mensagem detalhada
	 					 "POST",;															// Tipo de operacao
				 	 	 "1",;															// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 														// Estrutura Json enviada na requisicao	 
				 	 	 
				//+-------------------------------------------------+
				//|Se filial compartilhada retorna 0 senao a filial |                                 
				//+-------------------------------------------------+
				If Empty( SE1->E1_FILIAL )
					cE1Fil := "0"
				Else
					cE1Fil := SE1->E1_FILIAL
				EndIf				 	 	 					 

				::SetResponse('{')
				::SetResponse('"errorCode": "9",')
				::SetResponse('"errorMessage": "Titulo incluido com sucesso.",')
				//::SetResponse('"id_protheus": ' + CHR(34) + cE1Fil + "|" + SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_TIPO + "|" + SE1->E1_PARCELA + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA + CHR(34) )
				::SetResponse('"id_protheus": ' + CHR(34) + SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_TIPO + "|" + SE1->E1_PARCELA + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA + CHR(34) )
				::SetResponse('}')	 					
			 		
			EndIf	 		
																				
		EndIf

	Else
	
		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura jSon em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
	 	U_ZENA010("",;										// Campos Chave
 				 "RECEBER",;									// Rotina executada
 				 Date(),;										// Data da execucao
 				 Time(),;										// Hora da execucao
 				 "Nao foi possivel processar a estrutura Json.",;	// Mensagem resumida
 				 cMsg,; 										// Mensagem detalhada
 				 "POST",;										// Tipo de operacao
				 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 									// Estrutura Json enviada na requisicao 				 
	 						
		/*::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
		SetRestFault( 10, "Nao foi possivel processar a estrutura Json." )
				
	EndIf
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   17/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Contas a Receber     ³±±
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENCR

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cSeek		:= ""
	Local cNumParc	:= ""
	Local cE1Fil		:= ""
	Local aVetor		:= {}
	Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT CONTAS A RECEBER")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método

	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura Json para objeto
	
		//+-----------------------------------------------------+
		//| Valida os campos Numero do Titulo, Prefixo, Parcela |
		//+-----------------------------------------------------+
		If	Empty( oJson:E1_FILIAL )	.Or. Empty( oJson:E1_PREFIXO ) .Or. Empty( oJson:E1_NUM ) .Or. ;
			Empty( oJson:E1_PARCELA )	.Or. Empty( oJson:E1_TIPO )
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Os campos Filial, Prefixo, Numero do Titulo, Parcela e Tipo devem ser informados. Pois fazem parte da chave do Titulo." + CRLF
 			cMsg += "Caso o titulo NAO possua parcela, informar zero (0) no campo."
			U_ZENA010("",;							// Campos Chave
					 "RECEBER",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Campos obrigatorios vazios.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "PUT",;							// Tipo de operacao
				 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 						// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": " campos Filial, Prefixo, Numero do Titulo, Parcela e Tipo devem ser informados."')
			::SetResponse('}')*/
			SetRestFault( 1, "campos Filial, Prefixo, Numero do Titulo, Parcela e Tipo devem ser informados." )			
		
		EndIf
		
		//+----------------------+
		//| Valida o campo Valor |
		//+----------------------+
		If Empty( oJson:E1_VALOR ) .Or. oJson:E1_VALOR = 0
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Informar um valor para o Titulo."
			U_ZENA010("",;				// Campos Chave
					 "RECEBER",;			// Rotina executada
					 Date(),;				// Data da execucao
					 Time(),;				// Hora da execucao
					 "Informar Valor.",;	// Mensagem resumida
					 cMsg,;				// Mensagem detalhada
					 "PUT",;				// Tipo de operacao
				 	 "2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 			// Estrutura Json enviada na requisicao					 
		
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Informar um valor ao titulo."')
			::SetResponse('}')*/
			SetRestFault( 2, "Informar um valor ao titulo" )			
		
		EndIf
		
		//+------------------------------------------------------------------+
		//| Valida os campos Emissao, Vencimento e Vencimento Real do titulo |
		//+------------------------------------------------------------------+
		If Empty( oJson:E1_EMISSAO ) .Or. Empty( oJson:E1_VENCTO ) .Or. Empty( oJson:E1_VENCREA )
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Informar os campos Emissao, Vencimento e Vencimento Real."
			U_ZENA010("",;								// Campos Chave
					 "RECEBER",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao informados.",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "PUT",;								// Tipo de operacao
				 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 							// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Informar os campos Emissao, Vencimento e Vencimento Real."')
			::SetResponse('}')*/
			SetRestFault( 2, "Informar os campos Emissao, Vencimento e Vencimento Real." )			
		
		EndIf		
		
		//+---------------------------------+
		//| Verifica o campo tipo do Titulo |
		//+---------------------------------+
		dbSelectArea("SX5")
		dbSetOrder(1)//X5_TABELA+X5_CHAVE
		If !dbSeek( xFilial("SX5") + "05" + oJson:E1_TIPO )

			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Tipo do titulo invalido ou nao informado."
			U_ZENA010("",;						// Campos Chave
					 "RECEBER",;					// Rotina executada
					 Date(),;						// Data da execucao
					 Time(),;						// Hora da execucao
					 "Tipo do Titulo invalido.",;	// Mensagem resumida
					 cMsg,;						// Mensagem detalhada
					 "PUT",;						// Tipo de operacao
				 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 					// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Tipo do Titulo invalido."')
			::SetResponse('}')*/
			SetRestFault( 4, "Tipo do Titulo invalido." )			
					
		EndIf
		
		//+------------------------------------------------+
		//| Valida se o cliente e a Loja estao cadastradas |
		//+------------------------------------------------+
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:E1_CLIENTE + oJson:E1_LOJA )
		
			lOK := .F.

	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
 			cMsg := "Cliente informado nao cadastrado no sistema."
			U_ZENA010("",;						// Campos Chave
					 "RECEBER",;					// Rotina executada
					 Date(),;						// Data da execucao
					 Time(),;						// Hora da execucao
					 "Tipo do Titulo invalido.",;	// Mensagem resumida
					 cMsg,;						// Mensagem detalhada
					 "PUT",;						// Tipo de operacao
				 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 					// Estrutura Json enviada na requisicao					 
						 			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "5",')
			::SetResponse('"errorMessage": "Cliente nao cadastrado no sistema."')
			::SetResponse('}')*/
			SetRestFault( 5, "Cliente nao cadastrado no sistema." )			
		
		EndIf
				
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( oJson:E1_FILIAL ) == "0"
			cE1Fil := Space( TamSX3("E1_FILIAL")[01] )
		Else
			cE1Fil := PadR( oJson:E1_FILIAL, TamSX3("E1_FILIAL")[01] )
		EndIf
		
		//+--------------------------------------+
		//| Valida se o titulo existe no sistema |
		//+--------------------------------------+
		cSeek := cE1Fil
		cSeek += PadR( oJson:E1_PREFIXO, TamSX3("E1_PREFIXO")[01] )
		cSeek += PadR( oJson:E1_NUM, TamSX3("E1_NUM")[01] ) 
		cSeek += Iif( AllTrim( oJson:E1_PARCELA ) == "0", Space( TamSX3("E1_PARCELA")[01] ), PadR( oJson:E1_PARCELA, TamSX3("E1_PARCELA")[01] ) )
		cSeek += PadR( oJson:E1_TIPO, TamSX3("E1_TIPO")[01] )
			
		dbSelectArea("SE1")
		dbSetOrder(1)//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If !dbSeek( cSeek )
			
			lOK := .F.
	
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := " Nao foi possivel localizar o titulo com a chave " + cSeek + " o PUT nao foi realizada."
	 		U_ZENA010(cSeek,;					// Campos Chave
 					 "RECEBER",;				// Rotina executada
 					 Date(),;					// Data da execucao
 					 Time(),;					// Hora da execucao
 					 "Titulo nao encontrado",;	// Mensagem resumida
 					 cMsg,;					// Mensagem detalhada
 					 "PUT",;					// Tipo de operacao
 					 "2")					// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 					
			/*::SetResponse('{')
			::SetResponse('"errorCode": "7",')
			::SetResponse('"errorMessage": "Titulo nao encontrado no sistema."')
			::SetResponse('}')*/
			SetRestFault( 7, "Titulo nao encontrado no sistema." )				 								
			
		EndIf	
		
		If lOK// Se todas as validacoes estiverem OK
		
			If AllTrim( oJson:E1_PARCELA ) == "0"
				cNumParc := Space( TamSX3("E1_PARCELA")[01] )
			Else
				cNumParc := PadR( oJson:E1_PARCELA, TamSX3("E1_PARCELA")[01] )
			EndIf
						
			aAdd( aVetor, { "E1_FILIAL"		, cE1Fil 											, NIl } )							
			aAdd( aVetor, { "E1_PREFIXO"	, PadR( oJson:E1_PREFIXO, TamSX3("E1_PREFIXO")[01] )	, NIL } )
	        	aAdd( aVetor, { "E1_NUM"    	, PadR( oJson:E1_NUM, TamSX3("E1_NUM")[01] )			, NIL } )
	        	aAdd( aVetor, { "E1_PARCELA"	, cNumParc										, NIL } )
	        	aAdd( aVetor, { "E1_TIPO"   	, PadR( oJson:E1_TIPO, TamSX3("E1_TIPO")[01] )		, NIL } )
	        	aAdd( aVetor, { "E1_CLIENTE"	, oJson:E1_CLIENTE									, NIL } )
	        	aAdd( aVetor, { "E1_LOJA"		, oJson:E1_LOJA									, NIL } )
	        	aAdd( aVetor, { "E1_EMISSAO"	, CtoD( oJson:E1_EMISSAO )							, NIL } )
	        	aAdd( aVetor, { "E1_VENCTO"		, CtoD( oJson:E1_VENCTO )							, NIL } )
	        	aAdd( aVetor, { "E1_VENCREA"	, CtoD( oJson:E1_VENCREA )							, NIL } )
	        	aAdd( aVetor, { "E1_VALOR"		, oJson:E1_VALOR									, NIL } )
	        	aAdd( aVetor, { "E1_HIST"		, oJson:E1_HIST									, NIL } )
	        	aAdd( aVetor, { "E1_VALOR"		, oJson:E1_VALOR									, NIL } )	        	
		    	aAdd( aVetor, { "E1_MULTA"		, oJson:E1_MULTA									, NIL } )	        	
	        	aAdd( aVetor, { "E1_ZENIMP"		, oJson:E1_ZENIMP									, NIL } )
	        	aAdd( aVetor, { "E1_ZENINTE"	, oJson:E1_ZENINTE									, NIL } )	        	
	        	aAdd( aVetor, { "E1_ZENINCL"	, oJson:E1_ZENINCL									, NIL } )
	        	aAdd( aVetor, { "E1_ZENCTRO"	, oJson:E1_ZENCTRO									, NIL } )
	        	aAdd( aVetor, { "E1_ZENCHVU"	, oJson:E1_ZENCHVU									, NIL } )	        		        	
  
	 		lMsErroAuto    := .F.    
			lAutoErrNoFile := .T.				
			MsExecAuto( { |x,y| FINA040(x,y)} , aVetor, 4 )// 3 - Inclusao, 4 - Alteração, 5 - Exclusão
		 		
			If lMsErroAuto	
			
		 		aMsg := GetAutoGRLog()
		 		aEval(aMsg,{|x| cErrorLog += x + CRLF })
		 		
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		U_ZENA010(cSeek,;						// Campos Chave
	 					 "RECEBER",;					// Rotina executada
	 					 Date(),;						// Data da execucao
	 					 Time(),;						// Hora da execucao
	 					 "Erro ao alterar o Titulo",;	// Mensagem resumida
	 					 cErrorLog,;					// Mensagem detalhada
	 					 "PUT",;						// Tipo de operacao
				 	 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 					// Estrutura Json enviada na requisicao		 				 
		 		
				/*::SetResponse('{')
				::SetResponse('"errorCode": "8",')
				::SetResponse('"errorMessage": "Erro ao alterar o titulo. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				lOK := .F.
				SetRestFault( 8, "Erro ao alterar o titulo. Verifique o Log de Integracao do Protheus." )				
			 											 		
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Titulo " + cSeek + " alterado com sucesso."
		 		U_ZENA010(cSeek,;							// Campos Chave
	 					 "RECEBER",;						// Rotina executada
	 					 Date(),;							// Data da execucao
	 					 Time(),;							// Hora da execucao
	 					 "Titulo alterado com sucesso",;	// Mensagem resumida
	 					 cMsg,;							// Mensagem detalhada
	 					 "PUT",;							// Tipo de operacao
				 	 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao	 					 

				::SetResponse('{')
				::SetResponse('"errorCode": "9",')
				::SetResponse('"errorMessage": "Titulo alterado com sucesso."')
				::SetResponse('}')	 					 
					
			 EndIf		
						
		EndIf

	Else

		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+	
		cMsg := "Nao foi possivel converter a estrutura jSon em objeto. Verifique se a estrutura esta correta." + CRLF + CRLF
		cMSg += cBody
		U_ZENA010("",;										// Campos Chave
				 "RECEBER",;									// Rotina executada
				 Date(),;										// Data da execucao
				 Time(),;										// Hora da execucao
				 "Nao foi possivel processar a estrutura Json.",;	// Mensagem resumida
				 cMsg,; 										// Mensagem detalhada
				 "PUT",;										// Tipo de operacao
				 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 									// Estrutura Json enviada na requisicao				 

		lOK := .F.					

		::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel converter os dados."')
		::SetResponse('}')		
		
	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³17/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades no Contas a Receber      ³±±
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
WSMETHOD DELETE WSRECEIVE E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO WSSERVICE ZENCR

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cSeek		:= ""
	Local cNumParc	:= ""
	Local cE1Fil		:= ""
	Local aVetor		:= {}
	//Local oJson 
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO DELETE CONTAS A RECEBER")

	::SetContentType("application/json")	// define o tipo de retorno do método

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::E1_FILIAL ) .And. Empty( ::E1_PREFIXO ) .And. Empty( ::E1_NUM ) .And. Empty( ::E1_PARCELA ) .And. Empty( ::E1_TIPO )		
		
		cMsg := "Nao foi informado nenhum parametro."
		lOK := .F.

 		U_ZENA010("",;		// Campos Chave
				 "RECEBER",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "DELETE",;	// Tipo de operacao
				 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 "")	 		// Estrutura Json enviada na requisicao				 
 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Nao foi informado nenhum parametro."')
		::SetResponse('}')*/
		SetRestFault( 1, "Nao foi informado nenhum parametro." )		

	Else
	
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::E1_FILIAL ) == "0"
			cE1Fil := Space( TamSX3("E1_FILIAL")[01] )
		Else
			cE1Fil := PadR( ::E1_FILIAL, TamSX3("E1_FILIAL")[01] )
		EndIf	
	
		//+-----------------------------+
		//| Verifica se existe o titulo |
		//+-----------------------------+ 
		cSeek := cE1Fil	
		cSeek += PadR( Upper( ::E1_PREFIXO ), TamSX3("E1_PREFIXO")[01] )	//E1_PREFIXO
		cSeek += PadR( ::E1_NUM, TamSX3("E1_NUM")[01] ) 					//E1_NUM
		cSeek += Iif( AllTrim( ::E1_PARCELA ) == "0", Space( TamSX3("E1_PARCELA")[01] ), PadR( Upper( ::E1_PARCELA ) , TamSX3("E1_PARCELA")[01] ) )//E1_PARCELA
		cSeek += PadR( Upper( ::E1_TIPO ), TamSX3("E1_TIPO")[01] ) 			//E1_TIPO
			
		dbSelectArea("SE1")
		dbSetOrder(1)//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If !dbSeek( cSeek )
		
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
	 				 "RECEBER",;				// Rotina executada
	 				 Date(),;					// Data da execucao
	 				 Time(),;					// Hora da execucao
	 				 "Titulo nao encontrado",;	// Mensagem resumida
	 				 cMsg,;					// Mensagem detalhada
	 				 "DELETE",;				// Tipo de operacao
				 	 "2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")	 					// Estrutura Json enviada na requisicao	 				 
		
		EndIf
					
	EndIf
			
	If lOK// Se estiver tudo OK nas validacoes acima
	
		If AllTrim( ::E1_PARCELA ) == "0"
			cNumParc := Space( TamSX3("E1_PARCELA")[01] )
		Else
			cNumParc := PadR( ::E1_PARCELA, TamSX3("E1_PARCELA")[01] )
		EndIf
					
		aAdd( aVetor, { "E1_FILIAL"		, cE1Fil 												, NIl } )
		aAdd( aVetor, { "E1_PREFIXO"	, PadR( Upper( ::E1_PREFIXO ), TamSX3("E1_PREFIXO")[01] )	, NIL } )
		aAdd( aVetor, { "E1_NUM"    	, PadR( ::E1_NUM, TamSX3("E1_NUM")[01] )					, NIL } )
		aAdd( aVetor, { "E1_PARCELA"  	, Upper( cNumParc )									, NIL } )
		aAdd( aVetor, { "E1_TIPO"   	, PadR( Upper( ::E1_TIPO ), TamSX3("E1_TIPO")[01] )		, NIL } )
      	          	  
	 	lMsErroAuto    := .F.    
		lAutoErrNoFile := .T.							
		MsExecAuto( { |x,y| FINA040(x,y)} , aVetor, 5 )// 3 - Inclusao, 4 - Alteração, 5 - Exclusão
					
		If lMsErroAuto	
			
			aMsg := GetAutoGRLog()
			aEval(aMsg,{|x| cErrorLog += x + CRLF })
			 	
		 	//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
		 	U_ZENA010( cSeek,;											// Campos Chave
	 				 "RECEBER",;										// Rotina executada
	 				 Date(),;											// Data da execucao
	 				 Time(),;											// Hora da execucao
	 				 "Erro ao excluir. Verifique o Log de Integracao",;	// Mensagem resumida
	 				 cErrorLog,;										// Mensagem detalhada
	 				 "DELETE",;										// Tipo de operacao
				 	 "2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")					 							// Estrutura Json enviada na requisicao	 				 
	 		
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Erro ao excluir o Titulo. Vertifique o Log de Integracao do Protheus."')
			::SetResponse('}')*/
			lOK := .F.
			SetRestFault( 3, "Erro ao excluir o Titulo. Verifique o Log de Integracao do Protheus." )
			 						
		Else
	
			//+--------------------------------------------+
			//| Grava o processamento em uma tabela de LOG |
			//+--------------------------------------------+
		 	cMsg := "Titulo excluido com sucesso."
		 	U_ZENA010( cSeek,;							// Campos Chave
	 				 "RECEBER",;						// Rotina executada
	 				 Date(),;							// Data da execucao
	 				 Time(),;							// Hora da execucao
	 				 "Titulo excluido com sucesso",;	// Mensagem resumida
	 				 cMsg,;							// Mensagem detalhada
	 				 "DELETE",;						// Tipo de operacao
				 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")		 						// Estrutura Json enviada na requisicao	 				 
	 				 
			/*::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Titulo excluido com sucesso."')
			::SetResponse('}')*/
			SetRestFault( 4, "Titulo excluido com sucesso." )	 				 
					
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

