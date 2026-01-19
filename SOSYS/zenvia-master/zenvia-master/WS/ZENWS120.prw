#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
//#INCLUDE "ISAMQry.CH"

#DEFINE ALTERACAO  .T.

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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENBAIXASINC                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENBAIXASINC DESCRIPTION "API para Integração de Sincronisco para o Protheus."

	WSDATA ENTIDADE AS STRING
	
	WSDATA FILIAL	AS STRING
	WSDATA PREFIXO	AS STRING
	WSDATA NUMERO	AS STRING
	WSDATA CLIENTE	AS STRING
	WSDATA LOJA	    AS STRING

	WSDATA PARCELA	AS STRING
	WSDATA TIPO	    AS STRING	
	
	WSDATA ZENDTHR  AS STRING		
	
	WSDATA ORIGEM   AS STRING
	
	WSMETHOD PUT  	DESCRIPTION "Sincronisco do PINO no Protheus." 	WSSYNTAX "/"
 
END WSRESTFUL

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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENBAIXASINC

	Local lOK		    := .T.
	Local cBody		    := ::GetContent()
	Local cMsg		    := ""
	Local oJson   
	// Local nLen          := Len( ::aURLParms )

	Local cError
	
	Private lConsoleLOG := GetNewPar( "MV_ZENCLOG", .T. )
	
	If lConsoleLOG
		ConOut( "[INFO][ZENVIA] [ZENBAIXASINC JSON RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "]" )		
		ConOut( cBody ) 
		// ConOut( VarInfo( "ObjetoURLPARAM", ::aURLParms ) )
	Endif
	
	// Libera registros deletados pro  GravaPorEntidade  ( seek )
	set deleted off

	::SetContentType("application/json")	// define o tipo de retorno do método

	If FWJsonDeserialize( cBody, @oJson )   //Converte a estrutura Json para objeto
	
		If lConsoleLOG		
			ConOut( "[INFO][ZENVIA] [ZENBAIXASINC JSON DESERIALIZADO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "]" )		
			ConOut( VarInfo( "ObjetoJSON", oJson ) )
    	EndIf
    	
		// Se estrutura JSON estiver  Ok  e dados enviados  validos!
		If  ValidacoesOk()
            
			// Vou fazer  por  RECLOCK
			If  .not.  GravaPorEntidade( oJson:ENTIDADE, oJson, @cError )	 
			
		 		//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		U_ZENA010(oJson:ENTIDADE,;						// Campos Chave
	 					 "RECEBER",;					// Rotina executada
	 					 Date(),;						// Data da execucao
	 					 Time(),;						// Hora da execucao
	 					 "Erro ao alterar o Titulo",;	// Mensagem resumida
	 					 "Erro ao alterar o Titulo",;	// Mensagem detalhada
	 					 "PUT",;						// Tipo de operacao
				 	 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 					// Estrutura Json enviada na requisicao		 				 
		 		
				/*::SetResponse('{')
				::SetResponse('"errorCode": "8",')
				::SetResponse('"errorMessage": "Erro ao alterar o titulo. Verifique o Log de Integracao do Protheus."')
				::SetResponse('}')*/
				lOK := .F.
				SetRestFault( 8, cError )				
			 											 		
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Registro " + oJson:ENTIDADE + " alterado com sucesso."

		 		U_ZENA010(oJson:ENTIDADE,;							// Campos Chave
	 					 "RECEBER",;						// Rotina executada
	 					 Date(),;							// Data da execucao
	 					 Time(),;							// Hora da execucao
	 					 "Titulo alterado com sucesso",;	// Mensagem resumida
	 					 "Titulo alterado com sucesso",;	// Mensagem detalhada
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
		cMsg += cBody
		U_ZENA010("",;										// Campos Chave
				 "RECEBER",;									// Rotina executada
				 Date(),;										// Data da execucao
				 Time(),;										// Hora da execucao
				 "Nao foi possivel processar a estrutura Json.",;	// Mensagem resumida
				 "Nao foi possivel processar a estrutura Json.",; 	// Mensagem detalhada
				 "PUT",;										// Tipo de operacao
				 "2",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 									// Estrutura Json enviada na requisicao				 

		lOK := .F.					

		::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel converter os dados."')
		::SetResponse('}')		
		
	EndIf
/*
#IFDEF TOP	
	TRY
		ConOut( "  TRY TRY " )
	CATCH TO oErr
		SmRestError(self,, @oErr)
	ENDTRY
#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF
*/

/*                     
	QOut( VarInfo( "HTTPGetStatus", HTTPGetStatus() ) )
	
	QOut( VarInfo( "HttpCountSession", HttpCountSession() ) )
	
	HTTPSetStatus(404)	
*/

/*                                           
	ConOut( VarInfo( "GetHeader1", ::GetHeader( "Authorization" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader2", ::GetHeader( "_URL_" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader3", ::GetHeader( "User-Agent" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader4", ::GetHeader( "Host" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader5", ::GetHeader( "Connection" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader6", ::GetHeader( "_BODY_" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader7", ::GetHeader( "_TYPE_" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader8", ::GetHeader( "_METHOD_" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader9", ::GetHeader( "__IPCONN__" ), 0, .F., .T. ) )
	ConOut( VarInfo( "GetHeader0", ::GetHeader( "breadcrumbId" ), 0, .F., .T. ) )								
	
	//QOut( VarInfo( "WEBINFO", WebInfo() ) )
*/

	// ConOut( VarInfo( "GetHeader0", ::GetHeader(), 0, .F., .T. ) )									

Return( lOK )

Static Function GravaPorEntidade( cEntidade, oJson, cError )
Local lRetorno  := .F.
Local cEntidade := AllTrim( cEntidade )
Local cChave    := RetornaChaveEntidade( oJson, cEntidade )

// pro PARSE devido ao GET no JSON pro CRM e devolutiva no PUT pelo JSON recebido pelo CRM
// cZenDtHr := SubStr( SE1->E1_ZENDTHR, 1, 10 ) + SubStr( SE1->E1_ZENDTHR, 12, 08 )  
// 2017-09-11 11:59:01  <=  11/09/201711:59:01                        
// (Alias)->??_ZENDTHR  <=  oJson.ZENDTHR
Local cZenDtHr  := SubStr( oJson:ZENDTHR, 7, 4 ) + "-" + SubStr( oJson:ZENDTHR, 4, 2 ) + "-" + SubStr( oJson:ZENDTHR, 1, 2 ) + " " + SubStr( oJson:ZENDTHR, 11, 08 )
                               
Local lIndiceCorreto := SE1->( DBOrderNickname( "ZEN_PINO" ) )
Local lMVIndPino     := GetMv( "MV_ZENINDP", .F., .F. )

DEFAULT cError  := "Nenhum Erro"
                                  
// Validar o tamanho que vem nos campos pra ver se vira com o tamahh0 padrao para o  SEEK  -  User  TamSX3

	do case
	case cEntidade == "CR"

		If lConsoleLOG		
			ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [ CR 1  ] [" + cChave + "]" )
		EndIf
		
		SE1->( dbSelectArea("SE1") )
		
		// Luciano S. de Souza - 08/10/2017 - 09:00 - Novo indice para procurar os registros pelo  DbOrderNickName
		If lMVIndPino  .and.  lIndiceCorreto
			SE1->( DBOrderNickname( "ZEN_PINO" ) ) // E1_FILIAL+E1_ZENPINO+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		Else
			SE1->( dbSetOrder(1) ) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		EndIf
		//
		
		VarInfo( "lMVIndPino ", lMVIndPino )
		VarInfo( "lIndiceCorreto ", lIndiceCorreto )		
		VarInfo( "DBOrderNickname : " + If( lMVIndPino  .and.  lIndiceCorreto, SE1->( DBNickIndexKey( "ZEN_PINO" ) ), SE1->( IndexKey( 1 ) ) ) )
		
		If SE1->( dbSeek( cChave ) )  
		
			// se a data que o CRM  ta enviando pro PTH  gravar  TRUE  é  maior  que,  o que está persistido no banco, 
			//    ou seja,  ta enviando uma data  atrasada,  teve uma alteração  no  PTH  depois que  verio o PUT do  CRM
                       
			If  SE1->E1_ZENDTHR  <=  cZenDtHr  

				If lConsoleLOG		
			    	ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [ CR 2  ] [" + cChave + "]" )
				EndIf
	
				SE1->( RecLock("SE1"), ALTERACAO )
				SE1->E1_ZENPINO := "TRUE"
				SE1->( MsUnlock() )
				
				lRetorno := .T.
				
			Else 
				cError := "Conta Receber DataHora do PINO " + SE1->E1_ZENDTHR + "  MAIOR  que  DataHora recebida na requisicao " + cZenDtHr + " [ " + oJson:ZENDTHR + " ] do registo: " + cChave + " - [ Validacao  SE1->E1_ZENDTHR  <=  cZenDtHr  retornou  FALSE  ou seja  HTTP 500 ]"
				lRetorno := .T.				
			Endif
		Else
			cError := "Conta Receber: " + cChave + " nao encontrado na base de dados " + "Indice utilizado: " + If( lMVIndPino  .and.  lIndiceCorreto, SE1->( DBNickIndexKey( "ZEN_PINO" ) ), SE1->( IndexKey( 1 ) ) )
		EndIf
		
		If lConsoleLOG		
			QOut( "Conteudo do campo  PINO Antigo  E1_ZENDTHR : " + SE1->E1_ZENDTHR +  CHR(10)  + "Conteudo da DataHora recebida no JSON ( ja realizado o PARSE ) : " + cZendtHr + " [ " + oJson:ZENDTHR + " ]" + CHR(10)  + VarInfo( "MostraDecisao: SE1->E1_ZENDTHR  <=  cZenDtHr", SE1->E1_ZENDTHR  <=  cZenDtHr ) +  CHR(10)+CHR(10) )
			//ConOut( "Conteudo do campo  PINO Antigo  E1_ZENDTHR : " + SE1->E1_ZENDTHR )
			//ConOut( "Conteudo da DataHora recebida no JSON ( ja realizado o PARSE ) : " + cZendtHr + " [ " + oJson:ZENDTHR + " ]" )
			//VarInfo( "MostraDecisao", SE1->E1_ZENDTHR  <=  cZenDtHr )
		EndIf
						
	case cEntidade == "PDV"
	                            
		If lConsoleLOG		
			ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [ PDV 1  ] [" + cChave + "]" )
		EndIf
		
		SC5->( dbSelectArea("SC5") ) 
		SC5->( dbSetOrder(1) ) // C5_FILIAL+C5_NUM
		If SC5->( dbSeek( cChave ) )

				// JSON  tá vindo em formato  diferente do  que esta no  campo
			// 2017-08-0523:59:01  <=  2017-08-05 23:59:01
			// Tem um espaço ali.....

			// pro PARSE devido ao GET no JSON pro CRM e devolutiva no PUT pelo JSON recebido pelo CRM
			// cZenDtHr := SubStr( SC5->C5_ZENDTHR, 1, 10 ) + SubStr( SC5->C5_ZENDTHR, 12, 08 )

			If  SC5->C5_ZENDTHR  <=  cZenDtHr  // 2017-09-11 11:59:01  <=  2017-09-11:59:01 

				If lConsoleLOG		
			    	ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [ PDV 2  ] [" + cChave + "]" )
				EndIf
	
				SC5->( RecLock("SC5"), ALTERACAO )
				SC5->C5_ZENPINO := "TRUE"
				SC5->( MsUnlock() )
				
				lRetorno := .T.
			Else 
				cError := "Pedido de Venda DataHora do PINO "  + SC5->C5_ZENDTHR + "  maior  que  DataHora recebida na requisicao " + cZenDtHr + " [ " + oJson:ZENDTHR + " ] do registo: " + cChave + " - [ Validacao  SC5->C5_ZENDTHR  <=  cZenDtHr  retornou  FALSE  ou seja  HTTP 500 ]"
				lRetorno := .T.				
			Endif
		Else
			cError := "Pedido de Venda: " + cChave + " nao encontrado na base de dados"
		EndIf

		If lConsoleLOG		
			QOut( "Conteudo do campo  PINO Antigo  C5_ZENDTHR : " + SC5->C5_ZENDTHR +  CHR(10)  + "Conteudo da DataHora recebida no JSON ( ja realizado o PARSE ) : " + cZendtHr + " [ " + oJson:ZENDTHR + " ]" + CHR(10)  + VarInfo( "MostraDecisao: SC5->C5_ZENDTHR  <=  cZenDtHr", SC5->C5_ZENDTHR  <=  cZenDtHr )  +  CHR(10)+CHR(10) ) 
			//ConOut( "Conteudo do campo  PINO Antigo  C5_ZENDTHR : " + SC5->C5_ZENDTHR )
			//ConOut( "Conteudo da DataHora recebida no JSON ( ja realizado o PARSE ) : " + cZendtHr + " [ " + oJson:ZENDTHR + " ]" )
			//VarInfo( "MostraDecisao", SC5->C5_ZENDTHR  <=  cZenDtHr )
		EndIf
			
	case cEntidade == "NF"              
	
		// Tenho que ver se a NF está autorizada  e  gravar  em ambas  tabelas

		If lConsoleLOG		
			ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [ 1  ] [" + cChave + "]" )
		EndIf
		
		SF3->( dbSelectArea("SF3") )
		SF3->( dbSetOrder(5) ) // F3_FILIAL+F3_SERIE+F3_NFISCAL+F3_CLIEFOR+F3_LOJA+F3_IDENTFT
		If SF3->( dbSeek( cChave ) )  // .and. !Empty( F3_NFELETR )  .and.  !Empty( F3_CODNFE )  // 09/08/2017 - 12:00

			// pro PARSE devido ao GET no JSON pro CRM e devolutiva no PUT pelo JSON recebido pelo CRM
			// cZenDtHr := SubStr( SF3->F3_ZENDTHR, 1, 10 ) + SubStr( SF3->F3_ZENDTHR, 12, 08 )

			If  SF3->F3_ZENDTHR  <=  cZenDtHr  // 2017-09-11 11:59:01  <=  2017-09-11:59:01 

				If lConsoleLOG		
			    	ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [ 2  ] [" + cChave + "]" )
				EndIf
	
				SF3->( RecLock("SF3"), ALTERACAO )
				SF3->F3_ZENPINO := "TRUE"
				SF3->( MsUnlock() )
				
				lRetorno := .T.
			Else 
				cError := "Nota Fiscal DataHora do PINO "  + SF3->F3_ZENDTHR + "  maior  que  DataHora recebida na requisicao "  + cZenDtHr + " [ " + oJson:ZENDTHR + " ] do registo: " + cChave + " - [ Validacao  SF3->F3_ZENDTHR  <=  cZenDtHr  retornou  FALSE  ou seja  HTTP 500 ]"
				lRetorno := .T.				
			Endif
		Else
			cError := "Nota Fiscal NFS-e: " + cChave + " nao encontrado na base de dados"
		EndIf

		If lConsoleLOG		
			QOut( "Conteudo do campo  PINO Antigo  E1_ZENDTHR : " + SF3->F3_ZENDTHR +  CHR(10)  + "Conteudo da DataHora recebida no JSON ( ja realizado o PARSE ) : " + cZendtHr + " [ " + oJson:ZENDTHR + " ]" + CHR(10)  + VarInfo( "MostraDecisao: SF3->F3_ZENDTHR  <=  cZenDtHr", SF3->F3_ZENDTHR  <=  cZenDtHr )  +  CHR(10)+CHR(10) ) 
			//ConOut( "Conteudo do campo  PINO Antigo  E1_ZENDTHR : " + SF3->F3_ZENDTHR )
			//ConOut( "Conteudo da DataHora recebida no JSON ( ja realizado o PARSE ) : " + cZendtHr + " [ " + oJson:ZENDTHR + " ]" )
			//VarInfo( "MostraDecisao", SF3->F3_ZENDTHR  <=  cZenDtHr )		
		EndIf			
		
	Otherwise 
		cError := "Entidade " + cEntidade + " invalida. Chave: " + cChave 
	
	Endcase

	If lConsoleLOG		
		ConOut( "[INFO][ZENVIA] [ZENBAIXASINC GRAVAPORENTIDADE     ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + cChave + "] [" + cEntidade + "] [" + cError + "]" )		
		ConOut( VarInfo( "GravaPorEntidade", lRetorno ) )
   	EndIf

Return lRetorno 

Static Function RetornaChaveEntidade( oJson, cEntidade )
Local cChave

Local lIndiceCorreto := SE1->( DBOrderNickname( "ZEN_PINO" ) )
Local lMVIndPino     := GetMv( "MV_ZENINDP", .F., .F. )

	// Ajustar  tamanho dos campos com relacao ao tamanho do campo do Protheus devido a  chave pelo seek

	If  cEntidade == "CR"

		xFilial  := SE1->( FWxFilial() ) 
		cPrefixo := oJson:PREFIXO
		cNumero  := oJson:NUMERO
		cParcela := oJson:PARCELA
		cTipo    := oJson:TIPO
		cCliente := oJson:CLIENTE
		cLoja    := oJson:LOJA
		
		// 09/08/2017 - 12:00 - LSS
		If  AllTrim( cPrefixo ) == "FAT"  .and.  AllTrim( oJson:ORIGEM ) == "FINA460"  // Liquidacao
		
			cPrefixo := "FAT"
		Endif

		If lMVIndPino  .and.  lIndiceCorreto		                                                                          
			cChave   := xFilial + "FALSE" + cPrefixo + cNumero + cParcela + cTipo + cCliente + cLoja
		Else
			// E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			cChave   := xFilial + cPrefixo + cNumero + cParcela + cTipo + cCliente + cLoja
		EndIf
		
		VarInfo( "lMVIndPino ", lMVIndPino )
		VarInfo( "lIndiceCorreto ", lIndiceCorreto )		
		VarInfo( "Chave " + cChave )

	ElseIf cEntidade == "PDV"
	
		xFilial  := SC5->( FWxFilial() ) 
		cNumero  := oJson:NUMERO
		cCliente := oJson:CLIENTE
		cLoja    := oJson:LOJA
		
		cChave   := xFilial + cNumero + cCliente + cLoja

	ElseIf cEntidade == "NF"
	                   	
		xFilial  := SF3->( FWxFilial() ) 
		cSerie   := oJson:PREFIXO
		cDoc     := oJson:NUMERO
		cCliente := oJson:CLIENTE
		cLoja    := oJson:LOJA
		
		cChave   := xFilial + cSerie + cDoc + cCliente + cLoja

	EndIf

	If lConsoleLOG		
		ConOut( "[INFO][ZENVIA] [ZENBAIXASINC RETORNACHAVEENTIDADE ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cChave + "] [" + cEntidade + "]" )		
   	EndIf


Return cChave
													

Static Function ValidacoesOk( oJson )
Local lRetorno := .T.

		
        Return .T.
        
        // Validar se a ENTIDADE é valida

		// A  Filial  vou  pegar  pelo  SX2 - Se for compartilhado ou não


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

Return lRetorno

Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 



