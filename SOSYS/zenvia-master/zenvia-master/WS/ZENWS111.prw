#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS110      ³ Autor ³ Denis Rodrigues ³ Data ³15/08/2016 ³±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENNF                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENNF DESCRIPTION "API para Integração da Nota Fiscal do Protheus."

	WSDATA F2_FILIAL	AS STRING
	WSDATA F2_DOC		AS STRING
	WSDATA F2_SERIE	AS STRING
	WSDATA F2_CLIENTE	AS STRING
	WSDATA F2_LOJA	AS STRING
	WSDATA F2_TIPO	AS STRING
	WSDATA F2_EMISSAO	AS STRING
	WSDATA F2_DTHRDE	AS STRING
	WSDATA F2_DTHRATE	AS STRING
	WSDATA F2_DELETED	AS STRING	
	
	WSMETHOD GET DESCRIPTION "Lista as Notas Fiscais do Protheus."	WSSYNTAX "/f2_filial=0101&f2_doc=123123131211&f2_serie=rps&f2_cliente=433223&f2_serie=rps"

END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³15/08/2016    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para retorno das Notas Fiscais do Protheus          ³±±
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
WSMETHOD GET WSRECEIVE F2_FILIAL,F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA,F2_TIPO,F2_EMISSAO,F2_DTHRDE,F2_DTHRATE,F2_DELETED WSSERVICE ZENNF
					
	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg		:= ""
	Local cF2Fil	:= ""
	Local cNumNF	:= ""
	Local cNSerie	:= ""
	Local cCodCli	:= ""
	Local cCodLoj	:= ""
	Local cDataDe	:= ""
	Local cDataAte	:= ""
	Local cHoraDe	:= ""
	Local cHoraAte	:= ""
	Local cDataF3 	:= ""
	Local cHoraF3 	:= ""
	Local cDelet	:= ""	
	Local nX		:= 0
	Local nY		:= 0	
	Local lOK		:= .T.

	Local lParam    := ( ::F2_DTHRDE == NIL  .or. ::F2_DTHRATE == NIL )
	Local cAmbiente := GetEnvServer()        
	
	Local cLogJson  := ""
	
	RPCSetType(3)	
	
	__SetCentury( "ON" )

	::SetContentType("application/json")	// define o tipo de retorno do método

	// Duvida com o Emerson!!
	/*
	If len( ::aURLParms ) > 0
		varInfo( "::aURLParms", ::aURLParms )
		QOut( ::aURLParms )
		ConOut( "IF  ::aURLParms" )
	Else  
		ConOut( ::aURLParms )
		Qout( "ELSE  ::aURLParms" )
	EndIf
	*/
	
	ConOut( "[INFO][ZENVIA] [ZENNF GET RECEBIDO ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + If( !lParam, ::F2_DTHRDE + " - " + ::F2_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )

	/*
	ConOut("EXECUTANDO METODO GET NOTA FISCAL")
	ConOut(::F2_FILIAL)
	ConOut(::F2_DOC)
	ConOut(::F2_SERIE)
	ConOut(::F2_CLIENTE)
	ConOut(::F2_LOJA)
	ConOut(::F2_TIPO)
	ConOut(::F2_EMISSAO)
	ConOut(::F2_DTHRDE)
	ConOut(::F2_DTHRATE)
	ConOut(::F2_DELETED)
    */
    
    
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If	Empty( ::F2_FILIAL )

		lOK	:= .F.
		cMsg := "Informar Filial nos parametros."
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
		U_ZENA010("",;			// Campos Chave
				 "NOTAFISCAL",;	// Rotina executada
				 Date(),;			// Data da execucao
				 Time(),;			// Hora da execucao
				 cMsg,;			// Mensagem resumida
				 cMsg,;			// Mensagem detalhada
				 "GET",;			// Tipo de operacao
 	 	 		 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		 "") 			// Estrutura Json enviada na requisicao				 

		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar Filial nos parametros."')
		::SetResponse('}')
		//SetRestFault( 1, "Informar Filial nos parametros." )

	EndIf
	
	//+-----------------------------------------------------+
	//| Verifica se os dois campos de data foram informados |
	//+-----------------------------------------------------+
	Do Case
		Case ValType(::F2_DTHRDE) <> "U"
		
			If ValType( ::F2_DTHRATE ) == "U"

				lOK	:= .F.
				cMsg := "Informar sempre os dois parametros F2_DTHRDE e F2_DTHRATE nos parametros."
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				U_ZENA010("",;			// Campos Chave
						 "NOTAFISCAL",;	// Rotina executada
						 Date(),;			// Data da execucao
						 Time(),;			// Hora da execucao
						 cMsg,;			// Mensagem resumida
						 cMsg,;			// Mensagem detalhada
						 "GET",;			// Tipo de operacao
 	 	 		 		 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		          "") 			// Estrutura Json enviada na requisicao						 
		
				::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "Informar sempre em conjunto os dois parametros F2_DTHRDE e F2_DTHRATE no link."')
				::SetResponse('}')
				lOK := .F.
				//SetRestFault( 1, "Informar sempre em conjunto os dois parametros F2_DTHRDE e F2_DTHRATE no link." )
			
			EndIf

		Case ValType(::F2_DTHRATE) <> "U"
		
			If ValType( ::F2_DTHRDE ) == "U"

				lOK	:= .F.
				cMsg := "Informar sempre os dois parametros F2_DTHRDE e F2_DTHRATE nos parametros."
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				U_ZENA010("",;			// Campos Chave
						 "NOTAFISCAL",;	// Rotina executada
						 Date(),;			// Data da execucao
						 Time(),;			// Hora da execucao
						 cMsg,;			// Mensagem resumida
						 cMsg,;			// Mensagem detalhada
						 "GET",;			// Tipo de operacao
 	 	 		 		 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		          "") 			// Estrutura Json enviada na requisicao						 
		
				::SetResponse('{')
				::SetResponse('"errorCode": "3",')
				::SetResponse('"errorMessage": "Informar sempre em conjunto os dois parametros F2_DTHRDE e F2_DTHRATE no link."')
				::SetResponse('}')
				//SetRestFault( 3, "Informar sempre em conjunto os dois parametros F2_DTHRDE e F2_DTHRATE no link." )
			
			EndIf			
			
	EndCase

	If lOK

		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::F2_FILIAL ) == "0"
			cF2Fil := Space( TamSX3("F2_FILIAL")[01] )
		Else
			cF2Fil := PadR( ::F2_FILIAL, TamSX3("F2_FILIAL")[01] )
		EndIf

		cQuery := " SELECT SF2.F2_FILIAL, "
		cQuery += "        SF2.F2_DOC,"
		cQuery += "        SF2.F2_SERIE,"
		cQuery += "        SF2.F2_CLIENTE,"
		cQuery += "        SF2.F2_LOJA,"		
		cQuery += "        SF2.F2_VALFAT,"
		cQuery += "        SF2.F2_TIPO,"
		cQuery += "        SF2.F2_FIMP,"
		cQuery += "        SF2.F2_ESPECIE,"
		cQuery += "        SF2.F2_PREFIXO,"
		cQuery += "        SF2.F2_HORA,"
		cQuery += "        SF2.F2_MOEDA,"
		cQuery += "        SF2.F2_TXMOEDA,"
		cQuery += "        SF2.F2_NFSUBST,"
		cQuery += "        SF2.F2_SERSUBS,"
		cQuery += "        SF2.F2_COND,"
		cQuery += "        SF2.F2_DUPL,"		
		cQuery += "        SF2.F2_EMISSAO,"
		cQuery += "        SF2.F2_TIPOCLI,"
		cQuery += "        SF2.F2_ZENCHVU,"
		cQuery += "        SF2.F2_VALBRUT,"
		cQuery += "        SF2.F2_VALMERC,"		
		cQuery += "        SF2.F2_DESCONT,"
		cQuery += "        SF2.F2_ZENCTRO,"
		cQuery += "        SF2.F2_ZENDTHR,"
		cQuery += "        SF2.F2_CODNFE,"
		cQuery += "        SF2.D_E_L_E_T_ AS DELETED,"
								
		cQuery += "        SD2.D2_ITEM,"
		cQuery += "        SD2.D2_COD,"
		cQuery += "        SD2.D2_QUANT,"
		cQuery += "        SD2.D2_PRCVEN,"
		cQuery += "        SD2.D2_TOTAL,"
		cQuery += "        SD2.D2_TES,"
		cQuery += "        SD2.D2_DESC,"		
		cQuery += "        SD2.D2_PEDIDO,"		
		cQuery += "        SD2.D2_ITEMPV,"		
		cQuery += "        SD2.D2_CLIENTE,"
		cQuery += "        SD2.D2_LOJA,"
		cQuery += "        SD2.D2_DOC,"
		cQuery += "        SD2.D2_SERIE,"
		cQuery += "        SD2.D2_EMISSAO,"
		cQuery += "        SD2.D2_DESCON,"
		cQuery += "        SD2.D2_TIPO,"
		cQuery += "        SD2.D2_ESPECIE,"
		cQuery += "        SD2.D2_QTDAFAT,"
		cQuery += "        SD2.D2_QTDEFAT,"
		cQuery += "        SD2.D2_VALBRUT,"
																			
		cQuery += "        SF3.F3_OBSERV,"		
		cQuery += "        SF3.F3_DTLANC,"
		cQuery += "        SF3.F3_DTCANC,"		
		cQuery += "        SF3.F3_HORNFE,"
		cQuery += "        SF3.F3_NFELETR,"		
		cQuery += "        SF3.F3_EMINFE,"
		cQuery += "        SF3.F3_CODRSEF,"
		cQuery += "        SF3.F3_CODNFE,"		
		cQuery += "        SF3.F3_DESCRET,"
		cQuery += "        SF3.F3_CODRET,"
		cQuery += "        SF3.F3_CODNFE,"
		cQuery += "        SF3.F3_ZENDTHR,"
		
		cQuery += "        SF3.F3_ZENPINO"
	
		//cQuery += "        SFT.FT_OBSERV,"
		//cQuery += "        SFT.FT_DTCANC,"
		//cQuery += "        SFT.FT_PRODUTO,"		
		//cQuery += "        SFT.FT_TIPOMOV,"
		//cQuery += "        SFT.FT_NFELETR,"
		//cQuery += "        SFT.FT_EMINFE,"
		//cQuery += "        SFT.FT_HORNFE,"						
		//cQuery += "        SFT.FT_CODNFE"
							   	
		cQuery += " FROM " + RetSQLName("SF2") + " SF2,"
		cQuery +=            RetSQLName("SD2") + " SD2,"
		cQuery +=            RetSQLName("SF3") + " SF3"
		//cQuery +=            RetSQLName("SFT") + " SFT"
		cQuery += " WHERE SF2.F2_FILIAL = '" + cF2Fil + "'"
		
		If !Empty( ::F2_DOC )
			cQuery += "   AND SF2.F2_DOC = '" + ::F2_DOC + "'"
		EndIf
		
		If !Empty( ::F2_SERIE )
			cQuery += "   AND SF2.F2_SERIE = '" + Upper( ::F2_SERIE ) + "'"
		EndIf

		If !Empty( ::F2_CLIENTE )
			cQuery += "   AND SF2.F2_CLIENTE = '" + ::F2_CLIENTE + "'"
		EndIf
						
		If !Empty( ::F2_LOJA )
			cQuery += "   AND SF2.F2_LOJA = '" + ::F2_LOJA + "'"
		EndIf
								
		If !Empty( ::F2_TIPO )
			cQuery += "   AND SF2.F2_TIPO = '" + ::F2_TIPO + "'"
		EndIf

		If !Empty( ::F2_EMISSAO )
			cQuery += "   AND SF2.F2_EMISSAO = '" + ::F2_EMISSAO + "'"
		EndIf										

		If !Empty( ::F2_EMISSAO )
			cQuery += "   AND SF2.F2_EMISSAO = '" + ::F2_EMISSAO + "'"
		EndIf
			  			
		//Imprimir os registros deletados	   	
 		If !Empty( ::F2_DELETED ) .And. Upper( ::F2_DELETED ) == "FALSE"
  			cQuery += "   AND SF2.D_E_L_E_T_<>'*'"
  		EndIf			

 		If !Empty( ::F2_DELETED ) .And. Upper( ::F2_DELETED ) == "TRUE"
  			cQuery += "   AND SF2.D_E_L_E_T_ = '*'"
  		EndIf	  			
	   		   	
	   	cQuery += " AND SD2.D2_FILIAL  = SF2.F2_FILIAL"
	   	cQuery += " AND SD2.D2_DOC     = SF2.F2_DOC"
	   	cQuery += " AND SD2.D2_SERIE   = SF2.F2_SERIE"
	   	cQuery += " AND SD2.D2_CLIENTE = SF2.F2_CLIENTE"
	   	cQuery += " AND SD2.D2_LOJA    = SF2.F2_LOJA"

 		If !Empty( ::F2_DELETED ) .And. Upper( ::F2_DELETED ) == "FALSE"
  			cQuery += "   AND SD2.D_E_L_E_T_<>'*'"
  		EndIf			

 		If !Empty( ::F2_DELETED ) .And. Upper( ::F2_DELETED ) == "TRUE"
  			cQuery += "   AND SD2.D_E_L_E_T_ = '*'"
  		EndIf  		
	   	
	   	cQuery += " AND SF3.F3_FILIAL  = SF2.F2_FILIAL"
	   	cQuery += " AND SF3.F3_NFISCAL = SF2.F2_DOC"
	   	cQuery += " AND SF3.F3_SERIE   = SF2.F2_SERIE"
	   	cQuery += " AND SF3.F3_CLIEFOR = SF2.F2_CLIENTE"
	   	cQuery += " AND SF3.F3_LOJA    = SF2.F2_LOJA"
	   	cQuery += " AND SF3.F3_NFELETR <> ''"
	   	cQuery += " AND SF3.F3_CODNFE  <> ' ' "

	   	If !Empty( ::F2_DTHRDE ) .Or. !Empty( ::F2_DTHRATE )
	   	
			cDataDe	:= DtoS( CtoD( SubStr( "01/01/1993", 1, 10 ) ) )
	   		cDataAte	:= DtoS( CtoD( SubStr( ::F2_DTHRATE,1, 10 ) ) ) 
	   		cHoraDe	:= SubStr( "00:00:00", 11 ) 
	   		cHoraAte	:= SubStr( ::F2_DTHRATE, 11 )
	   		
	   		cDataDe	:= SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte	:= SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )
	   			   			   			   			   
	   		cQuery  += "  AND SF3.F3_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf

	   	// Novo PINO
	   	cQuery += "   AND rTrim( F3_ZENPINO ) = 'FALSE'"	   		
	   		   	
	   	cQuery += " AND SF3.D_E_L_E_T_<>'*'"

/*	   	cQuery += " AND SFT.FT_FILIAL  = SF2.F2_FILIAL"
	   	cQuery += " AND SFT.FT_NFISCAL = SF2.F2_DOC"
	   	cQuery += " AND SFT.FT_SERIE   = SF2.F2_SERIE"
	   	cQuery += " AND SFT.FT_CLIEFOR = SF2.F2_CLIENTE"
	   	cQuery += " AND SFT.FT_LOJA    = SF2.F2_LOJA"
	   	cQuery += " AND SFT.D_E_L_E_T_<>'*'"*/	   		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
				
			::SetResponse('[')
							
			While ( cAliasT )->( !EOF() )
			
				cNumNF  := ( cAliasT )->F2_DOC
				cNSerie := ( cAliasT )->F2_SERIE
				cCodCli := ( cAliasT )->F2_CLIENTE
				cCodLoj := ( cAliasT )->F2_LOJA
				
				cLogJson := ""

				If nY >= 1
					::SetResponse(',')
				EndIf

				cDelet := If( ( cAliasT )->DELETED == "*", "true", "false")
												
				cDataF3	:= SubStr( ( cAliasT )->F3_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->F3_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->F3_ZENDTHR, 1,4 ) 
		   		cHoraF3	:= SubStr( ( cAliasT )->F3_ZENDTHR, 12 )
		   																																		
				::SetResponse('{"F2_FILIAL":'	+ CHR(34)	 + ( cAliasT )->F2_FILIAL					+ CHR(34)	+;
							',"F2_DOC":'		+ CHR(34)	 + cNumNF									+ CHR(34)	+;														
							',"F2_SERIE":'	+ CHR(34)	 + ( cAliasT )->F2_SERIE 					+ CHR(34)	+;
							',"F2_CLIENTE":'	+ CHR(34)	 + ( cAliasT )->F2_CLIENTE 					+ CHR(34)	+;							
							',"F2_LOJA":'		+ CHR(34)	 + ( cAliasT )->F2_LOJA 					+ CHR(34)	+;
							',"F2_VALFAT":'	+ cValToChar( ( cAliasT )->F2_VALFAT ) 				+;
							',"F2_TIPO":'		+ CHR(34)	 + ( cAliasT )->F2_TIPO 					+ CHR(34)	+;
							',"F2_FIMP":'		+ CHR(34)	 + ( cAliasT )->F2_FIMP					+ CHR(34)	+;
							',"F2_ESPECIE":'	+ CHR(34)	 + ( cAliasT )->F2_ESPECIE 					+ CHR(34)	+;
							',"F2_PREFIXO":'	+ CHR(34)	 + ( cAliasT )->F2_PREFIXO 					+ CHR(34)	+;														
							',"F2_HORA":'		+ CHR(34)	 + ( cAliasT )->F2_HORA 					+ CHR(34)	+;
							',"F2_MOEDA":'	+ cValToChar( ( cAliasT )->F2_MOEDA )				+;
							',"F2_TXMOEDA":'	+ cValToChar( ( cAliasT )->F2_TXMOEDA ) 				+;
							',"F2_NFSUBST":'	+ CHR(34)	 + ( cAliasT )->F2_NFSUBST					+ CHR(34)	+;
							',"F2_SERSUBS":'	+ CHR(34)	 + ( cAliasT )->F2_SERSUBS					+ CHR(34)	+;
							',"F2_COND":'		+ CHR(34)	 + ( cAliasT )->F2_COND					+ CHR(34)	+;
							',"F2_DUPL":'		+ CHR(34)	 + ( cAliasT )->F2_DUPL 					+ CHR(34)	+;
							',"F2_EMISSAO":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->F2_EMISSAO ) )	+ CHR(34)	+;
							',"F2_TIPOCLI":'	+ CHR(34)	 + ( cAliasT )->F2_TIPOCLI					+ CHR(34)+;		
							',"F2_VALBRUT":'	+ cValToChar( ( cAliasT )->F2_VALBRUT )				+;
							',"F2_VALMERC":'	+ cValToChar( ( cAliasT )->F2_VALMERC )				+;
							',"F2_DESCONT":'	+ cValToChar( ( cAliasT )->F2_DESCONT )				+;
							',"F2_DELETED":'	+ CHR(34)	 + cDelet									+ CHR(34)	 +;
							',"F2_ZENCTRO":'	+ CHR(34) + ( cAliasT )->F2_ZENCTRO 					+ CHR(34) +;
							',"F2_ZENCHVU":'	+ cValToChar( ( cAliasT )->F2_ZENCHVU )				+;
							',"F3_ZENDTHR":'	+ CHR(34) + cDataF3 + cHoraF3 						+ CHR(34) +;																					
							',"F3_OBSERV":'	+ CHR(34) + ( cAliasT )->F3_OBSERV 					+ CHR(34) +;
							',"F3_DTCANC":'	+ CHR(34) + DtoC( StoD( ( cAliasT )->F3_DTCANC ) ) 	+ CHR(34) +;
							',"F3_HORNFE":'	+ CHR(34) + ( cAliasT )->F3_HORNFE 					+ CHR(34) +;
							',"F3_NFELETR":'	+ CHR(34) + ( cAliasT )->F3_NFELETR 					+ CHR(34) +;
							',"F3_EMINFE":'	+ CHR(34) + DtoC( StoD( ( cAliasT )->F3_EMINFE) )   	+ CHR(34) +;
							',"F3_CODRSEF":'	+ CHR(34) + ( cAliasT )->F3_CODRSEF 					+ CHR(34) +;
							',"F3_CODNFE":'	+ CHR(34) + ( cAliasT )->F3_CODNFE 					+ CHR(34) +;
							',"F3_DESCRET":'	+ CHR(34) + ( cAliasT )->F3_DESCRET 					+ CHR(34) +;							
							',"F3_CODRET":'	+ CHR(34) + ( cAliasT )->F3_CODRET 					+ CHR(34) +',')
							
				::SetResponse('"itens":[')
  		  		
				cLogJson := '{"F2_FILIAL":'	+ CHR(34)	 + ( cAliasT )->F2_FILIAL					+ CHR(34)	+;
							',"F2_DOC":'		+ CHR(34)	 + cNumNF									+ CHR(34)	+;														
							',"F2_SERIE":'	+ CHR(34)	 + ( cAliasT )->F2_SERIE 					+ CHR(34)	+;
							',"F2_CLIENTE":'	+ CHR(34)	 + ( cAliasT )->F2_CLIENTE 					+ CHR(34)	+;							
							',"F2_LOJA":'		+ CHR(34)	 + ( cAliasT )->F2_LOJA 					+ CHR(34)	+;
							',"F2_VALFAT":'	+ cValToChar( ( cAliasT )->F2_VALFAT ) 				+;
							',"F2_TIPO":'		+ CHR(34)	 + ( cAliasT )->F2_TIPO 					+ CHR(34)	+;
							',"F2_FIMP":'		+ CHR(34)	 + ( cAliasT )->F2_FIMP					+ CHR(34)	+;
							',"F2_ESPECIE":'	+ CHR(34)	 + ( cAliasT )->F2_ESPECIE 					+ CHR(34)	+;
							',"F2_PREFIXO":'	+ CHR(34)	 + ( cAliasT )->F2_PREFIXO 					+ CHR(34)	+;														
							',"F2_HORA":'		+ CHR(34)	 + ( cAliasT )->F2_HORA 					+ CHR(34)	+;
							',"F2_MOEDA":'	+ cValToChar( ( cAliasT )->F2_MOEDA )				+;
							',"F2_TXMOEDA":'	+ cValToChar( ( cAliasT )->F2_TXMOEDA ) 				+;
							',"F2_NFSUBST":'	+ CHR(34)	 + ( cAliasT )->F2_NFSUBST					+ CHR(34)	+;
							',"F2_SERSUBS":'	+ CHR(34)	 + ( cAliasT )->F2_SERSUBS					+ CHR(34)	+;
							',"F2_COND":'		+ CHR(34)	 + ( cAliasT )->F2_COND					+ CHR(34)	+;
							',"F2_DUPL":'		+ CHR(34)	 + ( cAliasT )->F2_DUPL 					+ CHR(34)	+;
							',"F2_EMISSAO":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->F2_EMISSAO ) )	+ CHR(34)	+;
							',"F2_TIPOCLI":'	+ CHR(34)	 + ( cAliasT )->F2_TIPOCLI					+ CHR(34)+;		
							',"F2_VALBRUT":'	+ cValToChar( ( cAliasT )->F2_VALBRUT )				+;
							',"F2_VALMERC":'	+ cValToChar( ( cAliasT )->F2_VALMERC )				+;
							',"F2_DESCONT":'	+ cValToChar( ( cAliasT )->F2_DESCONT )				+;
							',"F2_DELETED":'	+ CHR(34)	 + cDelet									+ CHR(34)	 +;
							',"F2_ZENCTRO":'	+ CHR(34) + ( cAliasT )->F2_ZENCTRO 					+ CHR(34) +;
							',"F2_ZENCHVU":'	+ cValToChar( ( cAliasT )->F2_ZENCHVU )				+;
							',"F3_ZENDTHR":'	+ CHR(34) + cDataF3 + cHoraF3 						+ CHR(34) +;																					
							',"F3_OBSERV":'	+ CHR(34) + ( cAliasT )->F3_OBSERV 					+ CHR(34) +;
							',"F3_DTCANC":'	+ CHR(34) + DtoC( StoD( ( cAliasT )->F3_DTCANC ) ) 	+ CHR(34) +;
							',"F3_HORNFE":'	+ CHR(34) + ( cAliasT )->F3_HORNFE 					+ CHR(34) +;
							',"F3_NFELETR":'	+ CHR(34) + ( cAliasT )->F3_NFELETR 					+ CHR(34) +;
							',"F3_EMINFE":'	+ CHR(34) + DtoC( StoD( ( cAliasT )->F3_EMINFE) )   	+ CHR(34) +;
							',"F3_CODRSEF":'	+ CHR(34) + ( cAliasT )->F3_CODRSEF 					+ CHR(34) +;
							',"F3_CODNFE":'	+ CHR(34) + ( cAliasT )->F3_CODNFE 					+ CHR(34) +;
							',"F3_DESCRET":'	+ CHR(34) + ( cAliasT )->F3_DESCRET 					+ CHR(34) +;							
							',"F3_ZENPINO":'	+ CHR(34) + ( cAliasT )->F3_ZENPINO 					+ CHR(34) +;														
							',"F3_CODRET":'	+ CHR(34) + ( cAliasT )->F3_CODRET 					+ CHR(34) +','
							
				cLogJson += '"itens":['


				While ( cAliasT )->( !EOF() )	.And. AllTrim( cNumNF )  == AllTrim( ( cAliasT )->F2_DOC );
											.And. AllTrim( cNSerie ) == AllTrim( ( cAliasT )->F2_SERIE );
											.And. AllTrim( cCodCli ) == AllTrim( ( cAliasT )->F2_CLIENTE );
											.And. AllTrim( cCodLoj ) == AllTrim( ( cAliasT )->F2_LOJA )
				
					If nX >= 1
						::SetResponse(',')
					EndIf

					::SetResponse('{"D2_ITEM":'		+ CHR(34)	+ ( cAliasT )->D2_ITEM 					+ CHR(34)	+;
								',"D2_COD":'		+ CHR(34)	+ ( cAliasT )->D2_COD 						+ CHR(34)	+;	
								',"D2_QUANT":'	+ cValToChar( ( cAliasT )->D2_QUANT )				+;
								',"D2_PRCVEN":'	+ cValToChar( ( cAliasT )->D2_PRCVEN )				+;
								',"D2_TOTAL":'	+ cValToChar( ( cAliasT )->D2_TOTAL )				+;
								',"D2_TES":'		+ CHR(34)	+ ( cAliasT )->D2_TES 						+ CHR(34)	+;
								',"D2_DESC":'		+ cValToChar( ( cAliasT )->D2_DESC ) 				+;																							
								',"D2_PEDIDO":'	+ CHR(34)	+ ( cAliasT )->D2_PEDIDO 					+ CHR(34)	+;
								',"D2_ITEMPV":'	+ CHR(34)	+ ( cAliasT )->D2_ITEMPV 					+ CHR(34)	+;
								',"D2_CLIENTE":'	+ CHR(34)	+ ( cAliasT )->D2_CLIENTE 					+ CHR(34)	+;																
								',"D2_LOJA":'		+ CHR(34)	+ ( cAliasT )->D2_LOJA 					+ CHR(34)	+;
								',"D2_DOC":'		+ CHR(34)	+ ( cAliasT )->D2_DOC 						+ CHR(34)	+;
								',"D2_SERIE":'	+ CHR(34)	+ ( cAliasT )->D2_SERIE 					+ CHR(34)	+;
								',"D2_EMISSAO":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->D2_EMISSAO ) )	+ CHR(34)	+;
								',"D2_DESCON":'	+ cValToChar( ( cAliasT )->D2_DESCON )				+;
								',"D2_TIPO":'		+ CHR(34)	+ ( cAliasT )->D2_TIPO 					+ CHR(34)	+;																
								',"D2_ESPECIE":'	+ CHR(34)	+ ( cAliasT )->D2_ESPECIE					+ CHR(34)	+;
								',"D2_QTDAFAT":'	+ cValToChar( ( cAliasT )->D2_QTDAFAT )				+;
								',"D2_QTDEFAT":'	+ cValToChar( ( cAliasT )->D2_QTDEFAT )				+;																
								',"D2_VALBRUT":'	+ cValToChar( ( cAliasT )->D2_VALBRUT )				+'}')
							/*	',"FT_OBSERV":'	+ CHR(34)	+ ( cAliasT )->FT_OBSERV					+ CHR(34)	+;
								',"FT_DTCANC":'	+ CHR(34)	+ DtoC( StoD( ( cAliasT )->FT_DTCANC ) )		+ CHR(34)	+;
								',"FT_PRODUTO":'	+ CHR(34)	+ AllTrim( ( cAliasT )->FT_PRODUTO )			+ CHR(34)	+;
								',"FT_TIPOMOV":'	+ CHR(34)	+ ( cAliasT )->FT_TIPOMOV					+ CHR(34)	+;
								',"FT_NFELETR":'	+ CHR(34)	+ ( cAliasT )->FT_NFELETR					+ CHR(34)	+;
								',"FT_EMINFE":'	+ CHR(34)	+ DtoC( StoD( ( cAliasT )->FT_EMINFE ) )		+ CHR(34)	+;
								',"FT_HORNFE":'	+ CHR(34)	+ ( cAliasT )->FT_HORNFE					+ CHR(34)	+;
								',"FT_CODNFE":'	+ CHR(34)	+ ( cAliasT )->FT_CODNFE					+ CHR(34)	+'}')*/
																											    			
					cLogJson +='{"D2_ITEM":'		+ CHR(34)	+ ( cAliasT )->D2_ITEM 					+ CHR(34)	+;
								',"D2_COD":'		+ CHR(34)	+ ( cAliasT )->D2_COD 						+ CHR(34)	+;	
								',"D2_QUANT":'	+ cValToChar( ( cAliasT )->D2_QUANT )				+;
								',"D2_PRCVEN":'	+ cValToChar( ( cAliasT )->D2_PRCVEN )				+;
								',"D2_TOTAL":'	+ cValToChar( ( cAliasT )->D2_TOTAL )				+;
								',"D2_TES":'		+ CHR(34)	+ ( cAliasT )->D2_TES 						+ CHR(34)	+;
								',"D2_DESC":'		+ cValToChar( ( cAliasT )->D2_DESC ) 				+;																							
								',"D2_PEDIDO":'	+ CHR(34)	+ ( cAliasT )->D2_PEDIDO 					+ CHR(34)	+;
								',"D2_ITEMPV":'	+ CHR(34)	+ ( cAliasT )->D2_ITEMPV 					+ CHR(34)	+;
								',"D2_CLIENTE":'	+ CHR(34)	+ ( cAliasT )->D2_CLIENTE 					+ CHR(34)	+;																
								',"D2_LOJA":'		+ CHR(34)	+ ( cAliasT )->D2_LOJA 					+ CHR(34)	+;
								',"D2_DOC":'		+ CHR(34)	+ ( cAliasT )->D2_DOC 						+ CHR(34)	+;
								',"D2_SERIE":'	+ CHR(34)	+ ( cAliasT )->D2_SERIE 					+ CHR(34)	+;
								',"D2_EMISSAO":'	+ CHR(34)	 + DtoC( StoD( ( cAliasT )->D2_EMISSAO ) )	+ CHR(34)	+;
								',"D2_DESCON":'	+ cValToChar( ( cAliasT )->D2_DESCON )				+;
								',"D2_TIPO":'		+ CHR(34)	+ ( cAliasT )->D2_TIPO 					+ CHR(34)	+;																
								',"D2_ESPECIE":'	+ CHR(34)	+ ( cAliasT )->D2_ESPECIE					+ CHR(34)	+;
								',"D2_QTDAFAT":'	+ cValToChar( ( cAliasT )->D2_QTDAFAT )				+;
								',"D2_QTDEFAT":'	+ cValToChar( ( cAliasT )->D2_QTDEFAT )				+;																
								',"D2_VALBRUT":'	+ cValToChar( ( cAliasT )->D2_VALBRUT )				+'}'


			   		nX++
			   	 	
					( cAliasT )->( dbSkip() )
		  			
				EndDo
								
				::SetResponse(']')
				
				nX := 0
				nY++
	  	
	  			::SetResponse('}')
	  			
	  		EndDo
	  		
	  		nY := 0
	  		::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
					  	
		Else
							
			cMsg := "RPS ainda nao recebeu retorno da prefeitura. Gerando uma NFS-e."
			
	 		//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "NOTAFISCAL",;					// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhuma Nota a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
 	 	 		 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		 	 "") 							// Estrutura Json enviada na requisicao					 
					 
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "RPS ainda nao recebeu retorno da prefeitura. Gerando uma NFS-e."')
			::SetResponse('}')
			lOK := .F.
			//SetRestFault( 2, "RPS ainda nao recebeu retorno da prefeitura. Gerando uma NFS-e." )			
			
		EndIf

	EndIf

	ConOut( "[INFO][ZENVIA] [ZENNF GET RETORNADO] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + If( !lParam, ::F2_DTHRDE + " - " + ::F2_DTHRATE, " SEM PARAMETRO" ) + "]" + "] [" + cAmbiente + "]" )
	
Return( .T. )


													
Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 

