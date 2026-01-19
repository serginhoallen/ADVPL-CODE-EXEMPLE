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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENMONIT                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENMONIT DESCRIPTION "API para Monitoramento dos serviços do Protheus."

	WSDATA DATAHORA AS STRING	
	WSDATA ENTIDADE	AS STRING	

	WSMETHOD GET DESCRIPTION "Entrega dados para monitoramento"	WSSYNTAX "/ZENMONIT?ENTIDADE={CR | PDV | NF }&DATAHORA"
 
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
WSMETHOD GET WSRECEIVE ENTIDADE, DATAHORA WSSERVICE ZENMONIT

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cDataDe	:= ""
	Local cDataAte	:= ""
	Local cHoraDe	:= ""
	Local cHoraAte	:= ""	
	Local nX		:= 0
	Local lOK		:= .T.
	
	Private lConsoleLOG := GetNewPar( "MV_ZENCLOG", .T. )		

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
                                                                                                              
	ConOut( "[INFO][ZENVIA] [ZENMONIT REQUISICAO RECEBIDA ] [" + DtoC( Date() ) + "]" + " [" + ZENMS() + "]" ) 
		

	If ValidacaoOk()


		QueryPorEntidade( ::ENTIDADE, ::DATAHORA, @cQuery )

		cQuery := ChangeQuery( cQuery )

		MemoWrite( "\Temp\ZENWS130_GET.SQL", cQuery )
		QOut( " QUERY ZENMONIT: " + cQuery )

		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )


		If ( cAliasT )->( !EOF() )

		  	// ::SetResponse('[')
	  		  		
		  	While ( cAliasT )->( !EOF() )
		  		
				If nX >= 1
		      		//::SetResponse(',')
				Endif
				    	
				::SetResponse( '{"QTD_REGISTROS":'	+ CHR(34)	 + cValTochar( ( cAliasT )->QTD_REGISTROS ) + CHR(34)	+'}')			    	          				    	          
				
				QOut( '{"QTD_REGISTROS":'	+ CHR(34)	 + cValTochar( ( cAliasT )->QTD_REGISTROS ) + CHR(34)	+'}' )
			   	nX++

		 		U_ZENA010( "",;							// Campos Chave
	 					   "ZENMONIT",;						// Rotina executada 
	 					   Date(),;							// Data da execucao
	 					   Time(),;							// Hora da execucao
	 					   "Quantidade retornada.",;	// Mensagem resumida
	 					   ::ENTIDADE + " : " + cValTochar( ( cAliasT )->QTD_REGISTROS ),; // Mensagem detalhada
	 					   "GET",;							// Tipo de operacao
	 					   "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	   cValTochar( ( cAliasT )->QTD_REGISTROS ) )	// Estrutura Json enviada na requisicao
					 	   
			  		( cAliasT )->( dbSkip() )
			  			  			
		  	EndDo
	  	
	  		//::SetResponse(']')
	  		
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

	ConOut( "[INFO][ZENVIA] [ZENMONIT REQUISICAO RETORNADA] [" + DtoC( Date() ) + "]" ) 
	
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

Static Function ValidacaoOk()
Local lOk := .T.

	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If	.F.  .and.  Empty( ::E1_FILIAL ) 
	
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

Return lOk


Static Function QueryPorEntidade( cEntidade, cDataHora, cQuery )

	// Ajustar  tamanho dos campos com relacao ao tamanho do campo do Protheus devido a  chave pelo seek

	If  cEntidade == "CR"

		xFilial := SE1->( FWxFilial() ) 

		cQuery  := " SELECT COUNT( E1_FILIAL ) QTD_REGISTROS "
		cQuery  += " FROM " + RetSQLName("SE1")
		cQuery  += " WHERE E1_FILIAL = '" + xFilial + "'"
				
	   	If !Empty( cDataHora )                  '
	   	
			cDataDe	 := DtoS( CtoD( SubStr( "01/01/1993", 1, 10 ) ) )
	   		cDataAte := DtoS( CtoD( SubStr( cDataHora, 1, 10 ) ) ) 
	   		cHoraDe	 := SubStr( "00:00:00", 11 ) 
	   		cHoraAte := SubStr( cDataHora, 11 )
	   		
	   		cDataDe	 := SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte := SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )	   		
	   		
	   		cQuery  += "  AND E1_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf 
	   	
		// Necessário
		cQuery += "   AND E1_TIPO <> 'RA'"
		cQuery += "   AND E1_TIPO <> 'IR-'"
		cQuery += "   AND E1_TIPO <> 'CF-'"
		cQuery += "   AND E1_TIPO <> 'PI-'"
		cQuery += "   AND E1_TIPO <> 'CS-'"		
	   	
	   	
	   	// Novo PINO
	   	cQuery += "   AND rTrim( E1_ZENPINO ) = 'FALSE'"	   		 	
	   	      
			/*
	
	  		// cQuery += "   AND D_E_L_E_T_<>'*'"				
	 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "FALSE"
		  			cQuery += "   AND D_E_L_E_T_<>'*'"
	  		EndIf			
	
	 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "TRUE"
	  			cQuery += "   AND D_E_L_E_T_ = '*'"
	  		EndIf  		
	  		*/
	  		
  		
	ElseIf cEntidade == "PDV"
	
		xFilial  := SC5->( FWxFilial() ) 

		cQuery  := " SELECT COUNT( C5_FILIAL ) QTD_REGISTROS "
		cQuery  += " FROM " + RetSQLName("SC5")
		cQuery  += " WHERE C5_FILIAL = '" + xFilial + "'"
				
	   	If !Empty( cDataHora )                  '
	   	
			cDataDe	 := DtoS( CtoD( SubStr( "01/01/1993", 1, 10 ) ) )
	   		cDataAte := DtoS( CtoD( SubStr( cDataHora, 1, 10 ) ) ) 
	   		cHoraDe	 := SubStr( "00:00:00", 11 ) 
	   		cHoraAte := SubStr( cDataHora, 11 )
	   		
	   		cDataDe	 := SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte := SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )	   		
	   		
	   		cQuery  += "  AND C5_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf
	   	
	   	// Novo PINO
	   	cQuery += "   AND rTrim( C5_ZENPINO ) = 'FALSE'"	   		
	   	
			/*
	
	  		// cQuery += "   AND D_E_L_E_T_<>'*'"				
	 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "FALSE"
		  			cQuery += "   AND D_E_L_E_T_<>'*'"
	  		EndIf			
	
	 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "TRUE"
	  			cQuery += "   AND D_E_L_E_T_ = '*'"
	  		EndIf  		
	  		*/

	ElseIf cEntidade == "NF"
	                   
	    // E ai, SF3  ou  SF3 - Lembrar das regra de negócio de  NF  transmitidas
		// Segui a mesma logica do GET do ZENCONTARECEBER
		
		xFilial  := SF2->( FWxFilial() ) 
		
		cQuery := " SELECT COUNT( SF3.F3_FILIAL ) QTD_REGISTROS "
		cQuery += " FROM " + RetSQLName("SF2") + " SF2,"
		cQuery +=            RetSQLName("SF3") + " SF3"
		cQuery += " WHERE 1=1 "
		// --
	   	cQuery += " AND SF3.F3_FILIAL  = SF2.F2_FILIAL"
	   	cQuery += " AND SF3.F3_NFISCAL = SF2.F2_DOC"
	   	cQuery += " AND SF3.F3_SERIE   = SF2.F2_SERIE"
	   	cQuery += " AND SF3.F3_CLIEFOR = SF2.F2_CLIENTE"
	   	cQuery += " AND SF3.F3_LOJA    = SF2.F2_LOJA"
		// --
	   	cQuery += " AND SF3.F3_NFELETR <> ''"
	   	cQuery += " AND SF3.F3_CODNFE  <> ' ' "
				
	   	If !Empty( cDataHora )                  '
	   	
			cDataDe	 := DtoS( CtoD( SubStr( "01/01/1993", 1, 10 ) ) )
	   		cDataAte := DtoS( CtoD( SubStr( cDataHora, 1, 10 ) ) ) 
	   		cHoraDe	 := SubStr( "00:00:00", 11 ) 
	   		cHoraAte := SubStr( cDataHora, 11 )
	   		
	   		cDataDe	 := SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte := SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )	   		
	   		
	   		cQuery  += "  AND SF3.F3_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf
	   	
	   	// Novo PINO
	   	cQuery += "   AND rTrim( SF3.F3_ZENPINO ) = 'FALSE'"	   		
        
			/*
	
	  		// cQuery += "   AND D_E_L_E_T_<>'*'"				
	 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "FALSE"
		  			cQuery += "   AND D_E_L_E_T_<>'*'"
	  		EndIf			
	
	 		If !Empty( ::E1_DELETED ) .And. Upper( ::E1_DELETED ) == "TRUE"
	  			cQuery += "   AND D_E_L_E_T_ = '*'"
	  		EndIf  		
	  		*/
		                                                 
	EndIf

	If lConsoleLOG		
		ConOut( "[INFO][ZENVIA] [ZENBAIXASINC RETORNACHAVEENTIDADE ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "]" )		
   	EndIf


Return NIL


													
