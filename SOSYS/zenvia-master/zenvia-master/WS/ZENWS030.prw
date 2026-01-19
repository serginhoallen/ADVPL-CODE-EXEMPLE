#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#Include "Protheus.ch"
#Include "TopConn.ch"

#DEFINE CRLF Chr(13)+Chr(10)
#DEFINE INCLUSAO  .T.
#DEFINE ALTERACAO .F.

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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENPDV                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Leandro M  ³ Jun/16 ³ Adicao da funcao de geracao de Nota Fiscal      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENPEDVENDA DESCRIPTION "API para Integração do Pedido de Venda do Protheus." // ZENPDV

	WSDATA C5_FILIAL  AS STRING
	WSDATA C5_NUM	  AS STRING	
	WSDATA C5_TIPO	  AS STRING
	WSDATA C5_CLIENTE AS STRING
	WSDATA C5_LOJACLI AS STRING
	WSDATA C5_TIPOCLI AS STRING
	WSDATA C5_CONDPAG AS STRING
	WSDATA C5_EMISSAO AS STRING
	WSDATA C5_MOEDA	  AS STRING
	WSDATA C5_NATUREZ AS STRING
	WSDATA C5_MOEDTIT AS STRING
	WSDATA C5_ZENIMP  AS STRING
	WSDATA C5_ZENINTE AS STRING
	WSDATA C5_ZENCTRO AS STRING
	WSDATA C5_ZENCHVU AS STRING
	WSDATA C5_BANCO	  AS STRING
	WSDATA C5_DELETED AS STRING
	WSDATA C5_ZENDTCM AS STRING
	WSDATA C5_DTHRDE  AS STRING
	WSDATA C5_DTHRATE AS STRING
	
	WSMETHOD GET  	DESCRIPTION "Lista entidades no Pedido de Venda do Protheus."	WSSYNTAX "/ZENPDV?c5_filial=0101&c5_num=432198"
	WSMETHOD POST 	DESCRIPTION "Insere entidades no Pedido de Venda do Protheus."	WSSYNTAX "/"	
	WSMETHOD PUT  	DESCRIPTION "Altera entidades no Pedido de Venda do Protheus."	WSSYNTAX "/"	
	WSMETHOD DELETE	DESCRIPTION "Exclui entidades no Pedido de Veda do Protheus." 	WSSYNTAX "/ZENPDV?c5_filial=0101&c5_num=432198"	
 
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD GET WSRECEIVE C5_FILIAL,C5_NUM,C5_TIPO,C5_CLIENTE,C5_LOJACLI,C5_TIPOCLI,C5_CONDPAG,C5_EMISSAO,;
					   C5_MOEDA,C5_NATUREZ,C5_MOEDTIT,C5_ZENIMP,C5_ZENINTE,C5_ZENCTRO,C5_ZENCHVU,C5_BANCO,C5_DELETED,;
					   C5_DTALDE,C5_DTALATE,C5_HRALDE,C5_HRALATE,C5_ZENDTCM,C5_DTHRDE,C5_DTHRATE ;
					   WSSERVICE ZENPEDVENDA

	::SetResponse('{"errorCode": "7",')
	::SetResponse('"errorMessage": "Nenhuma fatura sera retornado ao CRM"}')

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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENPEDVENDA

	Local lOK		  := .T.			 	// Valida campos
	Local lErroSVA    := .F.			 	// Caso de erro na criação da SVA
	Local lErroRSP    := .F.			 	// Caso de erro na criação da RSP
	Local lValMenor   := .F.				// Pedidos cam valor baixo não serão gerados
	Local cBody		  := ::GetContent()	    // Json recebido 
	Local cMsg		  := "" 			 	// Mensagem para Log
	Local cErrorLog	  := "" 			 	// Mensagem para Log
	Local cSMTP_PP    := "" 			 	// Contrato SMTP ou SMPP - 'S' ou 'N'
	Local cExteri     := "" 			 	// Cliente Estrangeiro
	Local cAmarra     := "" 			 	// Código de amarração dos pedidos com RSP e SVA
	Local cProdSVA    := ""            	    // Produto SVA
	Local cProdRSP    := ""            	    // Produto RSP
	Local cProdExt    := ""					// Produto RSP exterior
	Local cDesc       := ""					// Descriçao do Pedido de Venda
	Local cFatMsg     := ""					// Valida se o contrato possui mensalidade
	Local cPrdCrm     := GETMV("MV_PRDCRM") // Recebe os produtos 100% SVA do CRM
	Local cListEXSVA  := GETMV("MV_EXSVA")  // Recebe os clientes que vao faturar apenas SVA do exterior
	Local aCabec	  := {} 			  	// Recebe o cabeçalho do Pedido de Venda 
	Local aItens	  := {} 			  	// Recebe todos os itens do Pedido de Venda 
	Local aLinha	  := {} 			  	// Recebe cada ítem do Pedido de Venda
	Local nX,nJ,nI,nY := 0  			  	// Contadores
	Local nSVA        := 0  			  	// Valor do SVA de um contrato não SMTP_PP
	Local nValLic     := 0  			  	// Preço da Licença do contrato
	Local nTotSva      := 0              // Preço da Licença do contrato
	Local nTotPed     := 0					// Recebe o valor do Ped de Venda
	Local nTotFatu    := 0					// Recebe o valor total da fatura
	Local nDesconto   := 0					// Desconto do pedido
	Local oJson           			  	    // Recebe o json do post em objeto
	
	Private lMsErroAuto := .F. 		  	    // Identifica se o pedido retornou erro ou não

    ConOut("==  ZENPEDVENDA - INICIO  ==")                                                                                     
	// Protecao / Mitigar   o problema do  XX4 - [ http://tdn.totvs.com/pages/releaseview.action?pageId=268816127 ] - Luciano Souza - 03/01/2017
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )
		FErase( "XX4010.DTC", NIL, .T. )
		FErase( "XX4010.CDX", NIL, .T. )
		FErase( "xx4010.dtc", NIL, .T. )
		FErase( "xx4010.cdx", NIL, .T. )
		QOut( "[INFO][ZENVIA] [ZENPDV FERASE XX4]" )
	Endif
	
    cHoraInicio := TIME() // Armazena hora de inicio do processamento
   	
   	ConOut( "[INFO][ZENVIA] [ZENPDV POST RECEBIDO] [" + DtoC( Date() ) + "] [" + ZENMS() + "]" + " - EXECUTANDO POST PEDIDO VENDA" )

	::SetContentType("application/json") // Define o tipo de retorno do método// Define o tipo de retorno do método

	If FWJsonDeserialize( cBody, @oJson ) // Converte a estrutura Json em Objeto	
	
		If	Empty( oJson:C5_FILIAL )	.And. Empty( oJson:C5_TIPO )	.And. Empty( oJson:C5_CLIENTE )	.And. ;
			Empty( oJson:C5_LOJACLI )	.And. Empty( oJson:C5_CONDPAG )	.And. Empty( oJson:C5_ZENCTRO ) .And. ;
			Empty( oJson:C5_EMISSAO )	.And. Empty( oJson:C5_MOEDA )	.And. Empty( oJson:C5_ZENCHVU )	.And. ;
			Empty( oJson:C5_MOEDTIT )	.And. Empty( oJson:C5_ZENIMP )	.And. Empty( oJson:C5_ZENINCL )	.And. ;
			Empty( oJson:C5_ZENINTE )	
					
			lOK	:= .F.
			SetRestFault( 9, "Campos obrigatorios nao preenchidos." )								 	
		EndIf

	    ConOut( "[INFO][ZENVIA] [ZENPDV POST RECEBIDO MATA410] [" + DtoC( Date() ) + "] [" + ZENMS() + "]" + " [" + oJson:C5_CLIENTE + "_" + oJson:C5_ZENCTRO + "_" + cValToChar(oJson:C5_ZENCHVU) + "]" )
			
		dbSelectArea("SA1") // Verifica se o cliente esta cadastrado |
		dbSetOrder(1) // A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:C5_CLIENTE + oJson:C5_LOJACLI )
			lOK := .F.
			cMsg := "Codigo do cliente nao encontrado no sistema (" + oJson:C5_CLIENTE + " - " + oJson:C5_LOJACLI + "). O POST foi cancelado."
			
			// Grava o processamento em uma tabela de LOG
	 		U_ZENA010(oJson:C5_CLIENTE + " - " + oJson:C5_LOJACLI,;	// Campos Chave
	 			"PEDVENCRM",;										// Rotina executada
	 			Date(),;											// Data da execucao
	 			Time(),;											// Hora da execucao
	 			"Cliente nao encontrado no sistema",;				// Mensagem resumida
	 			cMsg,;												// Mensagem detalhada
	 			"POST",;											// Tipo de operacao
				"2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 											// Estrutura Json enviada na requisicao	 				 
			SetRestFault( 2, "Cliente nao esta cadastrado no sistema." )			 		
	 	Else 
			cExteri := AllTrim(SA1->A1_EST) // Recebe se o cliente é Estrangeiro
		EndIf

		dbSelectArea("SE4") // Verifica se a Condicao de pagamento e valida
		dbSetOrder(1) // E4_FILIAL+E4_CODIGO
		If !dbSeek( xFilial("SE4") + oJson:C5_CONDPAG )
			lOK := .F.
			cMsg := "Cond. Pagamento invalida (" + oJson:C5_CONDPAG + "). O POST foi cancelado."

			// Grava o processamento em uma tabela de LOG
	 		U_ZENA010(oJson:C5_CONDPAG,;			// Campos Chave
	 			"PEDVENCRM",;						// Rotina executada
	 			Date(),;							// Data da execucao
	 			Time(),;							// Hora da execucao
	 			"Cond. Pagamento nao cadastrada",;	// Mensagem resumida
	 			cMsg,;								// Mensagem detalhada
	 			"POST",;							// Tipo de operacao
				"2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody) 								// Estrutura Json enviada na requisicao	 				 
			SetRestFault( 3, "Condicao de pagamento nao cadastrado no sistema." )	 		
		EndIf

		If !AllTrim( oJson:C5_TIPO ) $ "NCIPDB" // Valida o Tipo do Pedido
			lOK := .F.
			SetRestFault( 4, "Tipo do Pedido informado e invalido." )	 					
		EndIf

		cAmarra := GetSxeNum("AMR","AMR010") // Gera sequência para amarração 

		dbselectarea("SZ1") // Busca os dados do contrato
		dbsetorder(1) // FILIAL+CONTRATO
		If dbseek(xFilial("SZ1")+PADR( Alltrim(oJson:C5_ZENCTRO), TAMSX3("Z1_CODIGO")[1] ))
			cSMTP_PP := AllTrim(SZ1->Z1_SMTP_PP)
			cFatMsg  := AllTrim(SZ1->Z1_PRDMEN)
			If (cSMTP_PP == 'N' .OR. Empty(cSMTP_PP)) .AND. cExteri <> 'EX' // Gera SVA e RSP
				nI       := 2 // Quantidade de Pedidos de Venda 
				cProdSVA := '001748' // Faturamento SVA
				cProdRSP := '001750' // Licensa Plataforma
				cProdExt := '001751' // Licensa plataforma Exterior
			Else
				cProdSVA := '001748' // Faturamento SVA
				cProdRSP := '001750' // Licensa Plataforma
				cProdExt := '001751' // Licensa plataforma Exterior
				nI := 1 // Quantidade de Pedidos de Venda 
			EndIf 
		Else
			lOK := .F.
			SetRestFault( 4, "Contrato não cadastrado na SZ1." )
		EndIf
		
		If lOK // Se as validacoes acima estiverem todas OK	
			For nJ := 1 to nI
				aCabec    := {}
				aLinha    := {}
				aItens    := {}
				nTotPed   := 0
				nDesconto := 0
				nTotFatu  := 0
				lValMenor := .F.

				If at('PEDIDO: ',oJson:C5_OBSNFSE) <> 0 // Valida se existe a descrição 
					cDesc := SubStr(oJson:C5_OBSNFSE, at('PEDIDO: ',oJson:C5_OBSNFSE), (at('REF.: ',oJson:C5_OBSNFSE)-at('PEDIDO: ',oJson:C5_OBSNFSE) + 25) ) + CRLF
				ElseIf at('REF.: ',oJson:C5_OBSNFSE) <> 0 // Valida se existe a descrição
					cDesc := SubStr(oJson:C5_OBSNFSE, at('REF.: ',oJson:C5_OBSNFSE), 25) + CRLF
				EndIf 

				aAdd( aCabec,{"C5_TIPO" 	, oJson:C5_TIPO			    , Nil} )
				aAdd( aCabec,{"C5_CLIENTE"	, oJson:C5_CLIENTE		    , Nil} )
				aAdd( aCabec,{"C5_LOJACLI"	, oJson:C5_LOJACLI		    , Nil} )
				aAdd( aCabec,{"C5_CONDPAG"	, oJson:C5_CONDPAG		    , Nil} )			
				aAdd( aCabec,{"C5_ZENIMP"	, oJson:C5_ZENIMP		    , Nil} )
				aAdd( aCabec,{"C5_ZENINTE"	, oJson:C5_ZENINTE		    , Nil} )
				aAdd( aCabec,{"C5_OBSNFSE"	, cDesc					    , Nil} )
				aAdd( aCabec,{"C5_ZENCTRO"	, oJson:C5_ZENCTRO		    , Nil} )
				aAdd( aCabec,{"C5_ZENCHVU"	, oJson:C5_ZENCHVU		    , Nil} )
				aAdd( aCabec,{"C5_MOEDTIT"	, Val( oJson:C5_MOEDTIT )   , Nil} )
				aAdd( aCabec,{"C5_MOEDA"	, Val( oJson:C5_MOEDA )	    , Nil} )
				aAdd( aCabec,{"C5_EMISSAO"	, CtoD( oJson:C5_EMISSAO )  , Nil} )
				aAdd( aCabec,{"C5_ZENINCL"	, oJson:C5_ZENINCL 		    , Nil} )
				aAdd( aCabec,{"C5_BANCO"	, oJson:C5_BANCO 		    , Nil} )
				aAdd( aCabec,{"C5_ZENDTCM"	, oJson:C5_ZENDTCM		    , Nil} )
				aAdd( aCabec,{"C5_ZENFPGT"	, oJson:C5_ZENFPGT		    , Nil} )	
				aAdd( aCabec,{"C5_ZENOBS"	, oJson:C5_OBSNFSE          , Nil} )

				For nX := 1 To Len( oJson:itens )
					aLinha := {}
					nSVA := SZ1->Z1_SVA // Valor do SVA

					If nSVA >= oJson:itens[nX]:C6_PRCVEN // Valida os valores de SVA e Preço de Licença 
						nValLic := round((0.01 * nSVA),5)
						nSVA    := round((oJson:itens[nX]:C6_PRCVEN - nValLic),5)
					Else
						nValLic := oJson:itens[nX]:C6_PRCVEN - nSVA 
					EndIf

					nTotSva :=  oJson:itens[nX]:C6_VALOR - round(nValLic*oJson:itens[nX]:C6_QTDVEN,2)
		            nSVA := round((nTotSva /oJson:itens[nX]:C6_QTDVEN ) ,5 )

					If nJ == 1 .AND. cExteri == 'EX' // Em clientes estrangeiros só gera RSP e nao tiverem na lista especial
						aAdd( aLinha,{"C6_ITEM"	    , oJson:itens[nX]:C6_ITEM			, Nil} )
						If oJson:C5_CLIENTE $ cListEXSVA
							aAdd( aLinha,{"C6_PRODUTO"	, cProdSVA							, Nil} )
						Else 
							aAdd( aLinha,{"C6_PRODUTO"	, cProdExt							, Nil} )
						Endif						
						aAdd( aLinha,{"C6_QTDVEN"	, oJson:itens[nX]:C6_QTDVEN 		, Nil} )
						aAdd( aLinha,{"C6_PRCVEN"	, oJson:itens[nX]:C6_PRCVEN			, Nil} )
						aAdd( aLinha,{"C6_QTDLIB"	, 0									, Nil} ) // Clientes internacionais não faturam automaticamente 
						aAdd( aLinha,{"C6_VALOR"	, oJson:itens[nX]:C6_VALOR			, Nil} )
					ElseIf nJ == 1 .AND. (At(AllTrim(oJson:itens[nX]:C6_PRODUTO),cPrdCrm) <> 0 .OR. cSMTP_PP <> 'N') .AND. cFatMsg <> 'S' // Produto especial seja 100% SVA ou com Protocolo deve somar ao pedido SVA
						aAdd( aLinha,{"C6_ITEM"	  , oJson:itens[nX]:C6_ITEM				, Nil} )
						aAdd( aLinha,{"C6_PRODUTO", cProdSVA							, Nil} )
						aAdd( aLinha,{"C6_QTDVEN" , oJson:itens[nX]:C6_QTDVEN 			, Nil} )
						aAdd( aLinha,{"C6_PRCVEN" , oJson:itens[nX]:C6_PRCVEN			, Nil} )
						
						If SZ1->Z1_MODALID == "2" // 1 - Pós / 2 - Pré
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDVEN       , Nil} )
						Else 
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDLIB       , Nil} )
						EndIf 

						aAdd( aLinha,{"C6_VALOR"  , oJson:itens[nX]:C6_VALOR 			, Nil} )
					ElseIf nJ == 1 .AND. At(AllTrim(oJson:itens[nX]:C6_PRODUTO),cPrdCrm) == 0 // O primeiro pedido sempre gera SVA
						aAdd( aLinha,{"C6_ITEM"	    , oJson:itens[nX]:C6_ITEM			, Nil} )
						aAdd( aLinha,{"C6_PRODUTO"	, cProdSVA							, Nil} )
						aAdd( aLinha,{"C6_QTDVEN"	, oJson:itens[nX]:C6_QTDVEN 		, Nil} )
						aAdd( aLinha,{"C6_PRCVEN"	, nSVA								, Nil} )
						
						If SZ1->Z1_MODALID == "2" // 1 - Pós / 2 - Pré
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDVEN       , Nil} )
						Else 
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDLIB       , Nil} )
						EndIf 

						aAdd( aLinha,{"C6_VALOR"	, round(nTotSva,2)					, Nil} )
					ElseIf nJ == 2 .AND. At(AllTrim(oJson:itens[nX]:C6_PRODUTO),cPrdCrm) == 0 // RSP sempre é a segunda a ser gerada e o produto não pode ser 100% SVA
						aAdd( aLinha,{"C6_ITEM"	    , oJson:itens[nX]:C6_ITEM			, Nil} )
						aAdd( aLinha,{"C6_PRODUTO"	, cProdRSP				    		, Nil} )
						aAdd( aLinha,{"C6_QTDVEN"	, oJson:itens[nX]:C6_QTDVEN 		, Nil} )
						aAdd( aLinha,{"C6_PRCVEN"	, round(nValLic	,5)					, Nil} )
						
						If SZ1->Z1_MODALID == "2" // 1 - Pós / 2 - Pré
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDVEN       , Nil} )
						Else 
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDLIB       , Nil} )
						EndIf 

						aAdd( aLinha,{"C6_VALOR"	, round(nValLic*oJson:itens[nX]:C6_QTDVEN,2)	, Nil} )
					ElseIf nJ == 2 .AND. At(AllTrim(oJson:itens[nX]:C6_PRODUTO),cPrdCrm) <> 0 .AND. cFatMsg == 'S'// Produto mensalidade 100% RSP
						aAdd( aLinha,{"C6_ITEM"	    , oJson:itens[nX]:C6_ITEM			, Nil} )
						aAdd( aLinha,{"C6_PRODUTO"	, cProdRSP				    		, Nil} )
						aAdd( aLinha,{"C6_QTDVEN"	, oJson:itens[nX]:C6_QTDVEN 		, Nil} )
						aAdd( aLinha,{"C6_PRCVEN"	, nValLic							, Nil} )
						
						If SZ1->Z1_MODALID == "2" // 1 - Pós / 2 - Pré
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDVEN       , Nil} )
						Else 
							aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDLIB       , Nil} )
						EndIf 
						
						aAdd( aLinha,{"C6_VALOR"	, oJson:itens[nX]:C6_QTDVEN*nValLic	, Nil} )
					EndIf

					If Len(aLinha) <> 0		
						nTotPed := nTotPed + aLinha[6][2]			
						nDesconto := nDesconto + oJson:itens[nX]:C6_VALDESC
						aAdd( aItens,aLinha )
					EndIf 
				Next nX

				If nTotPed <= 2.00 // Pedidos com valor menor de R$2.00 serão cancelados após gerados
					If SZ1->Z1_MODALID <> "2" // 2 = Pré, Não apaga pedidos valores menores de 2 reais
						lValMenor := .T.
					EndIf
				EndIf 

				If nDesconto > 0
					For nY := 1 to Len( oJson:itens )
						nTotFatu := nTotFatu + oJson:itens[nY]:C6_VALOR
					Next nY 

					nDesconto := (nDesconto / nTotFatu ) * nTotPed
				EndIf 

				If nDesconto = nTotPed
					lValMenor := .T.
				ENDIF
				
				aAdd( aCabec,{"C5_DESCONT"	, nDesconto , Nil} )

	 			lMsErroAuto    := .F.    
				lAutoErrNoFile := .T.   
				
				If Len(aItens) <> 0
	 				ZENMATA410( aCabec,aItens,3, cAmarra,cSMTP_PP, cPrdCrm, nJ, lValMenor  ) // Gera o pedido customizado para o CRM
				EndIf
				
				If lMsErroAuto	
					ConOut( "[ERRO ][ZENVIA] [FINALIZANDO COM ERRO MATA410] [" + DtoC( Date() ) + "] [" + Time() + "]" + " - EXECUTANDO POST PEDIDO VENDA" + " [" + oJson:C5_CLIENTE + "_" + oJson:C5_ZENCTRO + "_" + cValToChar(oJson:C5_ZENCHVU) + "]" )
					aMsg := GetAutoGRLog()
					aEval(aMsg,{|x| cErrorLog += x + CRLF })		 		
					ConOut(cErrorLog)	

		 			If nJ == 1
						cMsg := "Erro ao incluir Pedido SVA."
						lErroSVA := .T.
					Else 
						cMsg := "Erro ao incluir Pedido RSP."
						lErroRSP := .T.
					EndIf 

					// Grava o processamento em uma tabela de LOG
		 			U_ZENA010(cValToChar(oJson:C5_ZENCHVU),; // Campos Chave
	 					"PEDVENCRM",;						 // Rotina executada
	 					Date(),;							 // Data da execucao
	 					Time(),;							 // Hora da execucao
	 					cMsg,;								 // Mensagem resumida
	 					cErrorLog,;							 // Mensagem detalhada
	 					"POST",;							 // Tipo de operacao
					 	"2",;								 // Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	cBody)								 // Estrutura Json enviada na requisicao	 					 		
				Else	 	
		 			If nJ == 1
						cMsg := "Pedido SVA criado com sucesso."
					Else 
						cMsg := "Pedido RSP criado com sucesso."
					EndIf 

					// Grava o processamento em uma tabela de LOG 
		 			U_ZENA010(cValToChar(oJson:C5_ZENCHVU),; // Campos Chave
	 					"PEDVENCRM",;						 // Rotina executada
	 					Date(),;							 // Data da execucao
	 					Time(),;							 // Hora da execucao
	 					cMsg,;								 // Mensagem resumida
	 					cErrorLog,;							 // Mensagem detalhada
	 					"POST",;							 // Tipo de operacao
					 	"1",;								 // Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	cBody)								 // Estrutura Json enviada na requisicao	 					 				 		
				EndIf 
			Next nJ	
		EndIf
		
		If lErroSVA == .T.
			SetRestFault( 6, "Erro ao incluir o Pedido de Venda SVA. Verifique o Log de Integracao do Protheus." )
		ElseIf lErroRSP == .T.
			SetRestFault( 6, "Erro ao incluir o Pedido de Venda RSP. Verifique o Log de Integracao do Protheus." )
		Else 
			HTTPSetStatus(200, "OK" )
		EndIf 
		ConOut( "[INFO][ZENVIA] [ZENPDV POST RETORNADO] [" + DtoC( Date() ) + "] [" + ZENMS() + "]" + " [" + oJson:C5_CLIENTE + "_" + oJson:C5_ZENCTRO + "_" + cValToChar(oJson:C5_ZENCHVU) + "]" + " - Tempo: " + ElapTime( cHoraInicio, TIME() ) + " [" + SC5->C5_NUM + "]"  )
	Else
		lOK := .F. // Porque pode dar erro de estrutura de JSON
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody	
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010("",;             							 // Campos Chave
	  		"PEDVENCRM",;									 // Rotina executada
			Date(),;										 // Data da execucao
			Time(),;										 // Hora da execucao
			"Nao foi possivel converter a estrutura Json.",; // Mensagem resumida
			cMsg,; 											 // Mensagem detalhada
			"POST",;										 // Tipo de operacao
			"2",;											 // Tipo de ocorrencia (1 = OK, 2 = Erro)
			cBody)	 										 // Estrutura Json enviada na requisicao				 
		SetRestFault( 8, "Nao foi possivel processar a estrutura Json." )			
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENPEDVENDA //ZENPDV // Não é utilizado

	Local lOK		:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog := ""
	Local aCabec	:= {}
	Local aItens	:= {}
	Local aLinha	:= {}
	Local nX		:= 0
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
			
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Pedido de Venda informado, nao encontrado no sistema (" + oJson:C5_NUM + "). O POST foi cancelado."
	 		U_ZENA010(oJson:C5_NUM,;		// Campos Chave
	 			"PEDVENCRM",;				// Rotina executada
	 			Date(),;					// Data da execucao
	 			Time(),;					// Hora da execucao
	 			"Pedido nao encontrado",;	// Mensagem resumida
	 			cMsg,;						// Mensagem detalhada
	 			"PUT",;						// Tipo de operacao
				"2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 					// Estrutura Json enviada na requisicao	 				 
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
 				"PEDVENCRM",;										// Rotina executada
 				Date(),;											// Data da execucao
 				Time(),;											// Hora da execucao
 				"Cliente nao encontrado no sistema",;				// Mensagem resumida
 				cMsg,;												// Mensagem detalhada
 				"PUT",;												// Tipo de operacao
				"2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 											// Estrutura Json enviada na requisicao 					  		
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
	 		U_ZENA010(oJson:C5_CONDPAG,;			// Campos Chave
 				"PEDVENCRM",;						// Rotina executada
 				Date(),;							// Data da execucao
 				Time(),;							// Hora da execucao
 				"Cond. Pagamento nao cadastrada",;	// Mensagem resumida
 				cMsg,;								// Mensagem detalhada
 				"PUT",;								// Tipo de operacao
				"2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 							// Estrutura Json enviada na requisicao 					 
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
	 		U_ZENA010(oJson:C5_TIPO,;		// Campos Chave
 				"PEDVENCRM",;				// Rotina executada
 				Date(),;					// Data da execucao
 				Time(),;					// Hora da execucao
 				"Tipo de Pedido invalido",;	// Mensagem resumida
 				cMsg,;						// Mensagem detalhada
 				"PUT",;						// Tipo de operacao
				"2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 					// Estrutura Json enviada na requisicao 					 
			SetRestFault( 4, "Tipo do Pedido informado e invalido." )
		EndIf
					
		If lOK // Se as validacoes acima estiverem OK
											
			aAdd( aCabec,{"C5_NUM"	   , oJson:C5_NUM			 , Nil} )
			aAdd( aCabec,{"C5_TIPO"    , oJson:C5_TIPO			 , Nil} )
			aAdd( aCabec,{"C5_CLIENTE" , oJson:C5_CLIENTE		 , Nil} )
			aAdd( aCabec,{"C5_LOJACLI" , oJson:C5_LOJACLI		 , Nil} )
			aAdd( aCabec,{"C5_CONDPAG" , oJson:C5_CONDPAG		 , Nil} )			
			aAdd( aCabec,{"C5_ZENIMP"  , oJson:C5_ZENIMP		 , Nil} )
			aAdd( aCabec,{"C5_ZENINTE" , oJson:C5_ZENINTE		 , Nil} )
			aAdd( aCabec,{"C5_OBSNFSE" , oJson:C5_OBSNFSE 		 , Nil} )
			aAdd( aCabec,{"C5_ZENCTRO" , oJson:C5_ZENCTRO		 , Nil} )
			aAdd( aCabec,{"C5_ZENCHVU" , oJson:C5_ZENCHVU		 , Nil} )
			aAdd( aCabec,{"C5_MOEDA"   , Val( oJson:C5_MOEDA )	 , Nil} )
			aAdd( aCabec,{"C5_MOEDTIT" , Val( oJson:C5_MOEDTIT ) , Nil} )
			aAdd( aCabec,{"C5_EMISSAO" , CtoD( oJson:C5_EMISSAO ), Nil} )
			aAdd( aCabec,{"C5_ZENINCL" , oJson:C5_ZENINCL 		 , Nil} )
			aAdd( aCabec,{"C5_BANCO"   , oJson:C5_BANCO 		 , Nil} )
			aAdd( aCabec,{"C5_ZENDTCM" , oJson:C5_ZENDTCM		 , Nil} )
			aAdd( aCabec,{"C5_ZENFPGT" , oJson:C5_ZENFPGT		 , Nil} )			
				
			For nX := 1 To Len( oJson:itens )
				
				aLinha := {}
				aAdd( aLinha,{"C6_ITEM"	  , oJson:itens[nX]:C6_ITEM	  , Nil} )
				aAdd( aLinha,{"C6_PRODUTO", oJson:itens[nX]:C6_PRODUTO, Nil} )			
				aAdd( aLinha,{"C6_QTDVEN" , oJson:itens[nX]:C6_QTDVEN , Nil} )			
				aAdd( aLinha,{"C6_PRCVEN" , oJson:itens[nX]:C6_PRCVEN , Nil} )	
				aAdd( aLinha,{"C6_VALOR"  , oJson:itens[nX]:C6_VALOR  , Nil} )	
				aAdd( aLinha,{"C6_QTDLIB" , oJson:itens[nX]:C6_QTDLIB , Nil} )		
				aAdd( aLinha,{"C6_VALDESC", oJson:itens[nX]:C6_VALDESC, Nil} )		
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
		 		U_ZENA010(oJson:C5_NUM,;			// Campos Chave
	 				"PEDVENCRM",;					// Rotina executada
	 				Date(),;						// Data da execucao
	 				Time(),;						// Hora da execucao
	 				"Erro ao alterar o Pedido ",;	// Mensagem resumida
	 				cErrorLog,;						// Mensagem detalhada
	 				"PUT",;							// Tipo de operacao
	 				"2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	cBody)	 						// Estrutura Json enviada na requisicao		
				SetRestFault( 6, "Tipo do Pedido informado e invalido." )									 
			 	lOK := .F.														 		
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Pedido de Venda "+ oJson:C5_NUM + " alterado com sucesso."
		 		U_ZENA010(oJson:C5_NUM,;			// Campos Chave
	 				"PEDVENCRM",;					// Rotina executada
	 				Date(),;						// Data da execucao
	 				Time(),;						// Hora da execucao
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
			"PEDVENCRM",;									// Rotina executada
			Date(),;										// Data da execucao
			Time(),;										// Hora da execucao
			"Nao foi possivel processar a estrutura Json",;	// Mensagem resumida
			cMsg,; 											// Mensagem detalhada
			"PUT",;											// Tipo de operacao
			"2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
			cBody)	 										// Estrutura Json enviada na requisicao				 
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD DELETE WSRECEIVE C5_FILIAL,C5_NUM WSSERVICE ZENPEDVENDA//ZENPDV // Não é utilizado

	Local lOK		:= .T.
	Local cMsg		:= ""
	Local cErrorLog := ""
	Local cC5Fil	:= ""
	Local aCabec	:= {}
	Local aItens	:= {}
	Local aLinha	:= {}
	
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
			"PEDVENCRM",;	// Rotina executada
			Date(),;		// Data da execucao
			Time(),;		// Hora da execucao
			cMsg,;			// Mensagem resumida
			cMsg,;			// Mensagem detalhada
			"DELETE",;		// Tipo de operacao
			"2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
			"")	 			// Estrutura Json enviada na requisicao				 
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
			 					
		 	U_ZENA010(::C5_NUM,;			// Campos Chave
		 		"PEDVENCRM",;				// Rotina executada
		 		Date(),;					// Data da execucao
		 		Time(),;					// Hora da execucao
		 		"Pedido nao encontrado",;	// Mensagem resumida
		 		cMsg,;						// Mensagem detalhada
		 		"DELETE",;					// Tipo de operacao
				"2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				"")		 					// Estrutura Json enviada na requisicao		 			 		
		EndIf		
	EndIf
	
	If lOK // Se todas as validacoes acima estiverem OK
	
		dbSelectArea("SC5")
		dbSetOrder(1)//C5_FILIAL+C5_NUM
		dbSeek( cC5Fil + ::C5_NUM )

		aAdd( aCabec,{"C5_FILIAL"	, ::C5_FILIAL		, Nil} )
		aAdd( aCabec,{"C5_NUM"		, ::C5_NUM			, Nil} )
		aAdd( aCabec,{"C5_TIPO" 	, SC5->C5_TIPO		, Nil} )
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
	 			"PEDVENCRM",;		// Rotina executada
	 			Date(),;			// Data da execucao
	 			Time(),;			// Hora da execucao
	 			cMsg,;				// Mensagem resumida
	 			cErrorLog,;			// Mensagem detalhada
	 			"DELETE",;			// Tipo de operacao
	 			"2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
				"")		 			// Estrutura Json enviada na requisicao
			SetRestFault( 2, "Erro ao excluir." )					 
			lOK := .F.	
		Else
	
			//+--------------------------------------------+
			//| Grava o processamento em uma tabela de LOG |
			//+--------------------------------------------+
		 	cMsg := "Pedido de Venda " + ::C5_NUM + " excluido com sucesso."
		 	U_ZENA010(::C5_NUM,;							// Campos Chave
		 		"PEDVENCRM",;								// Rotina executada
		 		Date(),;									// Data da execucao
		 		Time(),;									// Hora da execucao
		 		"Pedido de Venda excluido com sucesso",;	// Mensagem resumida
		 		cMsg,;										// Mensagem detalhada
		 		"DELETE",;									// Tipo de operacao
				"1",;										// Tipo de ocorrencia (1 = OK, 2 = Erro)
				"")		 									// Estrutura Json enviada na requisicao		 			 
		 				 
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Pedido de Venda excluido com sucesso."')
			::SetResponse('}')		 				 					
		EndIf			 												
	EndIf	
Return( lOK )

Static Function ZENMATA410( aCabec, aItens, lMsErroAuto, cAmarra, cSMTP_PP, cPrdCrm, nJ, lValMenor)

	Local aArea     := GetArea()
	Local nX        := 1
	Local cPedido   := ""
	Local aPed      := {}
	Local aLinha    := {}
	Local aProd     := {}
	Local cContrato := ''
	Local cNatureza := ''
	Local nSeqSC9   := 0
	Local nItemSC6  := 0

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
		SC5->C5_ZENINTE := aCabec[6][2]
		SC5->C5_OBSNFSE := aCabec[7][2]
		SC5->C5_ZENCTRO := aCabec[8][2]   
		//Campos Numericos
		SC5->C5_ZENCHVU := aCabec[9][2]
		SC5->C5_MOEDTIT := aCabec[10][2]
		SC5->C5_MOEDA   := aCabec[11][2]  
		// Tipo Data
		SC5->C5_EMISSAO := aCabec[12][2] 
		// 
		SC5->C5_ZENDTCM := aCabec[15][2]
		SC5->C5_ZENFPGT := aCabec[16][2]

		SC5->C5_ZENOBS  := aCabec[17][2]
		SC5->C5_DESCONT := aCabec[18][2]

		SC5->C5_AMARRA  := cAmarra

		SA1->( DbSelectArea("SA1") )
		SA1->( DbSetOrder(1) )
		If SA1->( DbSeek( FWxFilial("SA1") + aCabec[2][2] ) )		
			SC5->C5_TIPOCLI := SA1->A1_TIPO
			cNatureza := AllTrim(SA1->A1_NATUREZ)
		Endif

		SC5->C5_TIPLIB  := "1"                  
		SC5->C5_INCISS  := "S"
		SC5->C5_TXMOEDA := RecMoeda( aCabec[12][2], aCabec[11][2] )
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
		cContrato := Stuff( aCabec[8][2], Len( AllTrim( aCabec[8][2] ) ) + 1, 0, space( 17 - Len( AllTrim( aCabec[8][2] ) ) ) )
	//	If SZ1->( DbSeek( FWxFilial("SZ1") + cContrato + aCabec[2][2] ) ) 
		If SZ1->( dbseek(xFilial("SZ1")+PADR( Alltrim(cContrato), TAMSX3("Z1_CODIGO")[1] ) ))
			SC5->C5_ZENPCOM := SZ1->Z1_PEDCOMR
			SC5->C5_ZENAUTO := SZ1->Z1_AUTORIZ
			SC5->C5_ZENMODL := SZ1->Z1_MODALID
			SC5->C5_ZENTPPG := SZ1->Z1_FORMPAG 
		Endif

		SC5->C5_ZENINCL := "P"

		SC6->( DbSelectArea("SC6") )
		SC6->( DbGotop() )
		For nX := 1 To Len( aItens )
			If SC6->( RecLock("SC6", INCLUSAO ) )
			
				SC6->C6_FILIAL  := FWxFilial( "SC6" )
				SC6->C6_NUM     := cPedido
				SC6->C6_ITEM    := strzero( ++nItemSC6, 2 )  // aItens[ nX ][1][2]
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

				Do case // MODALID = 2 - Pré // MODALID = 1 - Pós
					Case SZ1->Z1_MODALID == "2" .AND. AllTrim(aItens[ nX ][2][2]) == '001748'
						SC6->C6_TES := "517"
						SC5->C5_NATUREZ := '1017'
					Case SZ1->Z1_MODALID == "2" .AND. AllTrim(aItens[ nX ][2][2]) == '001750'
						SC6->C6_TES := "516"
						If cNatureza == '1001'
							SC5->C5_NATUREZ := '1001'
						Else 
							SC5->C5_NATUREZ := '1000'
						EndIf 	
					Case AllTrim(aItens[ nX ][2][2]) == '001748' .AND. SZ1->Z1_MODALID == "1"
						SC5->C5_NATUREZ := '1017'	
						SC6->C6_TES := "504"
					Case AllTrim(aItens[ nX ][2][2]) == '001750' .AND. SZ1->Z1_MODALID == "1"
						If cNatureza == '1001'
							SC5->C5_NATUREZ := '1001'
						Else 
							SC5->C5_NATUREZ := '1000'
						EndIf 
						SC6->C6_TES := "501"
					Case AllTrim(aItens[ nX ][2][2]) == '001751' .AND. SZ1->Z1_MODALID == "1"
						SC5->C5_NATUREZ := '1005'
						SC6->C6_TES := "503"
				EndCase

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
				SC6->C6_ENTREG  := aCabec[12][2]
				SC6->C6_CLI     := aCabec[2][2]
				SC6->C6_LOJA    := aCabec[3][2]
				SC6->C6_TPOP    := "F"
				// SC6->C6_QTDEMP  := 0   // Somente quando liberado o pedido
				SC6->C6_SUGENTR := aCabec[12][2]
				SC6->C6_DTFIMNT := aCabec[12][2]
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
						SC9->C9_ITEM    := strzero( nItemSC6, 2 )          				//  aItens[ nX ][1][2]
						SC9->C9_CLIENTE := aCabec[2][2]
						SC9->C9_LOJA    := aCabec[3][2]
						SC9->C9_PRODUTO := aItens[ nX ][2][2]   			
						SC9->C9_QTDLIB  := aItens[ nX ][5][2]
						SC9->C9_DATALIB := dDataBase
						SC9->C9_SEQUEN  := strzero( ++nSeqSC9, 2 )
						SC9->C9_GRUPO   := SB1->B1_GRUPO
						SC9->C9_PRCVEN  := aItens[ nX ][4][2]
						/*
						SC9->C9_IDENTB6 := 
						SC9->C9_BLEST   := 
						SC9->C9_BLCRED  := 
						SC9->C9_LOTECTL := 
						SC9->C9_NUMLOTE := 
						*/
						SC9->C9_LOCAL   := SB1->B1_LOCPAD
						//SC9->C9_BLWMS   := 
						SC9->C9_TPCARGA := "2"
						SC9->C9_TPOP    := "1"
						SC9->C9_DATENT  := dDataBase
						SC9->C9_CODISS  := SB1->B1_CODISS
						SC9->C9_ZENCTRO := aCabec[8][2]   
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
			ConOut("Erro ao deletar pedido com valor inferior a 2.00 ou valor total igual o desconto")
		Else 
			ConOut("Sucesso ao deletar pedido com valor inferior a 2.00 ou valor total igual o desconto")
		EndIf 
	EndIf 
	
RestArea( aArea )
Return 
												
Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3)
