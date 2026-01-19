#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: WS_CREDITCARD.PRW                                                         ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 30/11/2021                                                           ##
// Objetivo..: Recebe o retorno de tentativas de cobrança do Cartão de Crédito.     ##
// -------------------------------------------------------------------------------- ##
// ###################################################################################

	WSRESTFUL CREDITCARDRETURN DESCRIPTION "API para retorno de cobrança de Cartão de Crédito."
        WSDATA invoiceNumber   AS STRING // Número do título
		WSDATA protheusId      AS STRING // Contrato
		WSDATA customerCnpjCpf AS STRING // CGC
		WSDATA status          AS STRING // Success / error
		WSDATA transactionId   AS STRING // "abcd-efgh-ijkl-mnop-qrstu"
		WSDATA gateway         AS STRING // Stripe / Paypall

	WSMETHOD POST DESCRIPTION "Recebimento de json com status de cobrança de Cartão de Crédito"  WSSYNTAX "/"

	END WSRESTFUL

	WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE CREDITCARDRETURN 

    Local cQuery := ''              // Busca a fatura recebida
    Local cCgc   := ''              // Recebe o CPF/CNPJ do cliente
    Local cBody  := ::GetContent()  // Recebe o conteúdo do json
	Local lOK    := .T.             // Validações de informações 
    
	Private oJson                   // Objeto que recebe o payload do post
    Private lMsErroAuto    := .F.   // Indica de se houve erro não fatal durante a execução.
	Private lAutoErrNoFile := .T.   // Desabilita a geração do arquivo de log padrão do sistema.
	
	ConOut("EXECUTANDO POST CARTAO DE CREDITO")
	ConOut( cBody )

	::SetContentType("application/json") // Define o tipo de retorno do método
    
    If FWJsonDeserialize(cBody,@oJson) // Converte json em objeto
        // Validacao do recebimento dos campos
	    If Type("oJson:invoiceNumber") == "U" .OR. Type("oJson:protheusId") == "U";
        .OR. Type("oJson:customerCnpjCpf") == "U" .OR. Type("oJson:status") == "U"
            
            // Salva na tabela SZ1 o log da requisição
            U_ZENA010( '',;	                            // Campos Chave
				"WSCREDCARD",;							// Rotina executada
				Date(),;								// Data da execucao
				Time(),;								// Hora da execucao
				"Campos obrigatorios nao preenchidos",;	// Mensagem resumida
				'',;									// Mensagem detalhada
				"POST",;								// Tipo de operacao
				"2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 								// Estrutura Json enviada na requisicao	
            lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 1, "Campos obrigatorios nao preenchidos.", .T., 400 )
			::SetResponse('{"errorCode": "1","errorMessage": "Campos obrigatorios nao preenchidos."}')
        Else 
            // Ajusta o CGC do cliente 
            cCgc := StrTran(StrTran(StrTran(oJson:customerCnpjCpf,'.',''),'/',''),'-','')

			If AllTrim(Upper(oJson:status)) == 'SUCCESS'
				If oJson:gateway $ "STRIPE|PAYPAL"

					IIF( Select('T_SE1') !=0, T_SE1->(DbCLoseArea()  ), )
					cQuery := "SELECT E1_NUM, E1_PREFIXO, E1_FILIAL, E1_TIPO, E1_NATUREZ, E1_PARCELA, R_E_C_N_O_, "
					cQuery += "E1_LOJA, E1_CLIENTE, E1_NOMCLI, E1_HIST, E1_ACRESC, E1_MULTA, E1_JUROS "
					cQuery += "FROM " + RetSQLName("SE1") + " WHERE D_E_L_E_T_ = '' AND "
					cQuery += "E1_PEDIDO = '" + oJson:invoiceNumber + "' AND "
					cQuery += "E1_ZENCTRO = '" + oJson:protheusId + "' AND "
					cQuery += "E1_ZENCNPJ = '" + cCgc + "' AND "
					cQuery += "E1_BAIXA = ''"
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SE1", .T., .T. )
					ConOut(cQuery)

					If !T_SE1->( EOF() )
						aFinA070 :={{"E1_NUM"	   , T_SE1->E1_NUM    , Nil},;
									{"E1_PREFIXO"  , T_SE1->E1_PREFIXO, Nil},;
									{"E1_FILIAL"   , T_SE1->E1_FILIAL , Nil},;
									{"E1_TIPO" 	   , T_SE1->E1_TIPO   , Nil},;
									{"E1_NATUREZ"  , T_SE1->E1_NATUREZ, Nil},;
									{"E1_PARCELA"  , T_SE1->E1_PARCELA, Nil},;
									{"E1_LOJA"	   , T_SE1->E1_LOJA   , Nil},;
									{"E1_CLIENTE"  , T_SE1->E1_CLIENTE, Nil},;
									{"E1_NOMCLI"   , T_SE1->E1_NOMCLI , Nil},;
									{"AUTDESCONT"  , oJson:tax        , Nil},;
									{"E1_SITUACA"  , '0'              , Nil},;
									{"AUTMOTBX"	   , "NOR"            , Nil},;
									{"AUTDTBAIXA"  , date()           , Nil},;
									{"E1_DTDIGIT"  , date()           , Nil},;
									{"AUTDTCREDITO", date()           , Nil},;
									{"E1_MOVIMEN"  , date()           , Nil},;
									{"AUTHIST"     , T_SE1->E1_HIST   , Nil},;
									{"AUTACRESC"   , T_SE1->E1_ACRESC , Nil},;
									{"AUTMULTA"    , T_SE1->E1_MULTA  , Nil},;
									{"AUTJUROS"	   , T_SE1->E1_JUROS  , Nil},;
									{"E1_ORIGEM"   , 'FINA080'        , Nil},;
									{"E1_FLUXO"	   , "S"          	  , Nil}}

						If oJson:gateway $ "PAYPAL"
							aadd(aFinA070,{"AUTBANCO"	 , "P01"       , Nil})
							aadd(aFinA070,{"AUTAGENCIA"  , "P0001" 	   , Nil})
							aadd(aFinA070,{"AUTCONTA"    , "P000000001", Nil})
						Elseif oJson:gateway $ "STRIPE"
							aadd(aFinA070,{"AUTBANCO"	 , "P03"       , Nil})
							aadd(aFinA070,{"AUTAGENCIA"  , "P003 " 	   , Nil})
							aadd(aFinA070,{"AUTCONTA"    , "P000000003", Nil})
						Endif

						dDataBase := date()
						lMsErroAuto := .F.
						MSExecAuto({|x,y| Fina070(x,y)},aFinA070,3) //Inclusao da baixa

						If lMsErroAuto
							conout(Mostraerro())

							// Salva na tabela SZ1 o log da requisição
							U_ZENA010(SE1->E1_NUM,; // Campos Chave
								"WSCREDCARD",;     // Rotina executada
								Date(),;           // Data da execucao
								Time(),;           // Hora da execucao
								"FALHA NA BAIXA",;	// Mensagem resumida
								Mostraerro(),;     // Mensagem detalhada
								"BAIXAC",;         // Tipo de operacao
								"2",;              // Tipo de ocorrencia (1 = OK, 2 = Erro)
								cBody)             // Estrutura Json enviada na requisicao
							HTTPSetStatus(400, "ERRO" )
							SetRestFault( 1, "Erro ao executar a baixa do titulo.", .T., 400 )
							::SetResponse('{"errorCode": "1","errorMessage": "Erro ao executar a baixa do titulo."}')
						Else
							// Salva na tabela SZ1 o log da requisição
							U_ZENA010(SE1->E1_NUM,;  // Campos Chave
								"WSCREDCARD",;      // Rotina executada
								Date(),;            // Data da execucao
								Time(),;            // Hora da execucao
								"BAIXA REALIZADA",; // Mensagem resumida
								"",;                // Mensagem detalhada
								"BAIXAC",;          // Tipo de operacao
								"1",;               // Tipo de ocorrencia (1 = OK, 2 = Erro)
								cBody)              // Estrutura Json enviada na requisicao
							HTTPSetStatus(200, "OK" )			
							DbSelectArea("SE1")
							dbgoto(T_SE1->R_E_C_N_O_)
							REClock("SE1",.F.)
								SE1->E1_TRANID := oJson:transactionId
								SE1->E1_GATEWAY := oJson:gateway
							MsUnLock()
						EndIf		
					Else 
						ConOut('Nenhum titulo encontrado para baixar ou ja baixado.')
						HTTPSetStatus(400, "ERRO" )
						::SetResponse('{"errorCode": "1","errorMessage": "Nenhum titulo encontrado para baixar ou ja baixado."}')
					EndIf  	
				Else 
					// Salva na tabela SZ1 o log da requisição
				U_ZENA010( oJson:invoiceNumber,;      // Campos Chave
						"WSCREDCARD",;				      // Rotina executada
						Date(),;					      // Data da execucao
						Time(),;					      // Hora da execucao
						"Gateway invalido",; // Mensagem resumida
						'',;						      // Mensagem detalhada
						"POST",;					      // Tipo de operacao
						"2",;						      // Tipo de ocorrencia (1 = OK, 2 = Erro)
						cBody)	 					      // Estrutura Json enviada na requisicao	
				HTTPSetStatus(200, "OK" )
				::SetResponse('{"errorCode": "1","errorMessage": "Gateway invalido"}')
				Endif
			Else // Em caso de retorno com erro salva o log 
				// Salva na tabela SZ1 o log da requisição
				U_ZENA010( oJson:invoiceNumber,;      // Campos Chave
					"WSCREDCARD",;				      // Rotina executada
					Date(),;					      // Data da execucao
					Time(),;					      // Hora da execucao
					"Retorno de Cobranca Rejeitada",; // Mensagem resumida
					'',;						      // Mensagem detalhada
					"POST",;					      // Tipo de operacao
					"2",;						      // Tipo de ocorrencia (1 = OK, 2 = Erro)
					cBody)	 					      // Estrutura Json enviada na requisicao				
				HTTPSetStatus(200, "OK" )
				::SetResponse('{"errorCode": "1","errorMessage": "Retorno de Cobranca Rejeitada."}')
			EndIf  
        EndIf 
    else
        // Salva na tabela SZ1 o log da requisição
        U_ZENA010( '',;	               // Campos Chave
			"WSCREDCARD",;			   // Rotina executada
			Date(),;				   // Data da execucao
			Time(),;				   // Hora da execucao
			"Erro ao processar Json",; // Mensagem resumida
			'Valide o Json enviado',;  // Mensagem detalhada
			"POST",;				   // Tipo de operacao
			"2",;					   // Tipo de ocorrencia (1 = OK, 2 = Erro)
			cBody)	 				   // Estrutura Json enviada na requisicao
        lOK := .F.
        HTTPSetStatus(400, "ERRO" )
		SetRestFault( 1, "Erro ao processar Json.", .T., 400 )
		::SetResponse('{"errorCode": "1","errorMessage": "Erro ao processar Json."}')
    EndIf 

Return lOK    

