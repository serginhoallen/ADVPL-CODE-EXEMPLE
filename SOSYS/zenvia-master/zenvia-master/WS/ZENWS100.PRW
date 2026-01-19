#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS100    ³ Autor ³ Denis Rodrigues  ³ Data ³ 05/04/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico WebService para o download da Nota Fiscal de       ³±±
±±³          ³ Servico, RPS e XML                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENDOWNLOAD                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ZENDOWNLOAD DESCRIPTION "API para download da Nota Fiscal de Serviço, Boleto, RPS e XML da Nota."

	WSDATA E1_CODIGO	AS STRING
	WSDATA E1_AGENCIA	AS STRING
	WSDATA E1_CONTA	AS STRING
	WSDATA E1_SUBCTA	AS STRING
	WSDATA E1_PREFIXO	AS STRING
	WSDATA E1_NUM		AS STRING
	WSDATA E1_PARCELA	AS STRING
	WSDATA E1_EMISSAO	AS STRING
	WSDATA E1_CLIENTE AS STRING
	WSDATA E1_LOJA	AS STRING
	WSDATA E1_TIPDOC	AS STRING
	WSDATA F2_NOTA	AS STRING
	WSDATA F2_SERIE	AS STRING
	
	WSDATA E1_TIPO	AS STRING

	WSMETHOD GET DESCRIPTION "Download da NF de Serviço, Boleto, RPS e XML da Nota."  WSSYNTAX "/zendownload?f2_doc=201600094&z2_serie=rps"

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
WSMETHOD GET WSRECEIVE E1_CODIGO,E1_AGENCIA,E1_CONTA,E1_SUBCTA,E1_PREFIXO,E1_NUM,E1_PARCELA,;
					   E1_EMISSAO,E1_CLIENTE,E1_LOJA,E1_TIPDOC,F2_NOTA,F2_SERIE, E1_TIPO ;
					   WSSERVICE ZENDOWNLOAD

	Local cMsg		:= ""
	Local cArqRps		:= ""
	Local cNotaFiscal	:= ""
	Local cArqXml	  	:= ""
	Local cPastaFiles	:= "\workflow\notas\"
	Local cFilePDF	:= ""
	Local cFileRPS	:= ""
	Local cNrNFE		:= ""
	Local cFileXML	:= ""
	Local cParcDe		:= ""
	Local cParcAte	:= ""
	Local cEmissao	:= ""
	Local cTipo := ""
	
	Local aNota		:= {}
	Local aTitBol		:= Array(18)
	Local aBcoBol		:= {}
	
	//Local lTemBoleto	:= FindFunction("U_TRSF001D") // Define se existe o programa do Boleto da Totvs-RS
	Local lOK			:= .T.
	Local lParam		:= ( ::E1_TIPDOC == NIL )
	
	Local cParam		:= If( !lParam, If( ::E1_TIPDOC = "BOLETO", ::E1_NUM, ::F2_NOTA ), "" )
	Local cAmbiente	:= GetEnvServer()
	Local cPrefixo	:= "XXX"
	Local cNum	:= ""	
	Local cTread 		:= 0
//	Local cLinkWS		:= AllTrim( GetMV(""ZE_LINKWS"") )
	
	Local nTemSl 		:= 0
	
	Local oBoleto		:= NIL
	Local cBol		:= ""
	
	RPCSetType(3)	
	
	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If ValType( ::E1_TIPDOC ) == "U" .Or. Empty( ::E1_TIPDOC )
	
		cMsg := "E necessario informar o tipo de documento a ser gerado, por exemplo:" + CRLF
		cMsg += " E1_TIPDOC=boleto (Imprimir o boleto - Contas a Receber)." + CRLF
		cMsg += " E1_TIPDOC=pospago (Imprimir Nota, XML, RPS)." + CRLF
				
		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		U_ZENA010("",;												// Campos Chave
				 "ZENDOWNLOAD",;										// Rotina executada
				 Date(),;												// Data da execucao
				 Time(),;												// Hora da execucao
				 "Informar no parametro E1_TIPDOC se e boleto ou pospago",;	// Mensagem resumida
				 cMsg,;												// Mensagem detalhada
				 "GET",;												// Tipo de operacao
 	 	 		 "2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		 "") 												// Estrutura Json enviada na requisicao				 
				 
		lOK := .F.
		SetRestFault( 1, "Informar no parametro E1_TIPDOC se e boleto ou pospago." )	

	Else
			
		//ConOut( "[INFOWS][ZENDOWNLOAD INICIO] [" + ::E1_PREFIXO + "] [" + cPrefixo + "] " + ::E1_NUM + " " + ::E1_PARCELA )
		ConOut( "[INFOWS][ZENDOWNLOAD INICIO]")
		//+-------------------------+
		//| Processamento do Boleto |
		//+-------------------------+
		Do Case
			Case AllTrim( Upper( ::E1_TIPDOC ) ) == "BOLETO"
	
				//+-------------------------------------------------+
			 	//| Verifica se foi informado os parametros no link |
			 	//+-------------------------------------------------+
				If Empty( ::E1_CODIGO ) 	.And. Empty( ::E1_AGENCIA )	.And. Empty( ::E1_CONTA ) 	.And. Empty( ::E1_SUBCTA )	.And. ;
				   Empty( ::E1_PREFIXO )	.And. Empty( ::E1_NUM ) 	.And. Empty( ::E1_EMISSAO )	.And. Empty( ::E1_CLIENTE )	.And. ;
				   Empty( ::E1_LOJA )	
			
					cMsg	:= "Para imprimir o boleto e necessario informar campos:" + CRLF
					cMsg += "E1_CODIGO - Codigo " + CRLF
					cMsg += "E1_AGENCIA - Agencia " + CRLF
					cMsg += "E1_CONTA - Conta " + CRLF
					cMsg += "E1_SUBCTA - Sub Conta" + CRLF
					cMsg += "E1_PREFIXO - Prefixo" + CRLF
					cMsg += "E1_NUM - Numero do Titulo" + CRLF
					cMsg += "E1_EMISSAO - Emissao" + CRLF
					cMsg += "E1_CLIENTE - Cod. Cliente" + CRLF
					cMsg += "E1_LOJA - Loja Cliente" + CRLF
		
					//+-------------------------------------------+
			 		//| Grava o processamento em uma tabela de LOG|
			 		//+-------------------------------------------+
					U_ZENA010("",;								// Campos Chave
							 "ZENDOWNLOAD",;						// Rotina executada
							 Date(),;								// Data da execucao
							 Time(),;								// Hora da execucao
							 "Campos obrigatorios nao informados",;	// Mensagem resumida
							 cMsg,;								// Mensagem detalhada
							 "GET",;								// Tipo de operacao
			 	 	 		 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	 	 		 "") 								// Estrutura Json enviada na requisicao							 
					
					lOK := .F.
					SetRestFault( 2, "Campos necessarios para o boleto, nao informados." )
										
				Else
				
					cEmissao := DtoS( CtoD( ::E1_EMISSAO ) )					
					cPrefixo := AllTrim( ::E1_PREFIXO )
					cNum := AllTrim(::E1_NUM)

					If cPrefixo == "FAT"                    
						SE1->( dbSelectArea("SE1") )
						SE1->( dbSetOrder(1) ) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
						If !SE1->( dbSeek( xFilial("SE1") + PadR(cPrefixo, TamSX3("E1_PREFIXO")[01] ) + PadR(::E1_NUM, TamSX3("E1_NUM")[01] ) + PadR(::E1_PARCELA, TamSX3("E1_PARCELA")[01] ) ) ) // caso nao ache, verifica titulo LIQ
						    cPrefixo := "FAT"  // Luciano e Marcelo - 26/04/2017 - 23:10
							ConOut( "[INFOWS][ZENVIA] [ZENDOWNLOAD ::E1_PREFIXO SEEK LIQ] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + ::E1_PREFIXO + "] [" + cPrefixo + "] " + ::E1_NUM + " " + ::E1_PARCELA )				
						Else
							ConOut( "[INFOWS][ZENVIA] [ZENDOWNLOAD ::E1_PREFIXO SEEK FAT] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + ::E1_PREFIXO + "] [" + cPrefixo + "] " + ::E1_NUM + " " + ::E1_PARCELA )				
						EndIf
					EndIf
				                    								
					//Valida os dados antes de processa o boleto
					If WS100ValDados(	::E1_CODIGO,;
						            	::E1_AGENCIA,;
						            	::E1_CONTA,;
						            	::E1_SUBCTA,;
						            	cPrefixo,;
						            	::E1_NUM,;
						            	cEmissao,;
						            	::E1_CLIENTE,;
						            	::E1_LOJA)
						            							            	
						aAdd( aBcoBol,PadR( ::E1_CODIGO	, TamSX3("EE_CODIGO")[01] ) ) 	// EE_CODIGO (Codigo Banco)
						aAdd( aBcoBol,PadR( ::E1_AGENCIA, TamSX3("EE_AGENCIA")[01] ) )	// EE_AGENCIA (Agencia)
						aAdd( aBcoBol,PadR( ::E1_CONTA	, TamSX3("EE_CONTA")[01]) ) 	// EE_CONTA (Conta)
						aAdd( aBcoBol,PadR( ::E1_SUBCTA	, TamSX3("EE_SUBCTA")[01] ) ) 	// EE_SUBCTA (Sub Conta)
						
						//Verifica as parcelas
						If !Empty( ::E1_PARCELA ) .Or. ValType( ::E1_PARCELA ) <> "U"
						
							cParcDe	:= Upper( ::E1_PARCELA )
							cParcAte	:= Upper( ::E1_PARCELA )
						Else
						
							cParcDe	:= Space(1)
							cParcAte	:= "ZZ"
													
						EndIf
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Array com os Paramentros dos Titulos a Serem Impressos³
						//³                                                      ³
						//³Manter essa Ordem                                     ³
						//³                                                      ³
						//³01 - Prefixo Inicial                                  ³
						//³02 - Prefixo Final                                    ³
						//³03 - Titulo Inical                                    ³
						//³04 - Titulo Final                                     ³
						//³05 - Parcela Inicial                                  ³
						//³06 - Parcela Final                                    ³
						//³07 - Tipo Titulo Inicial                              ³
						//³08 - Tipo Titulo Final                                ³
						//³09 - Data Emissao Inicial                             ³
						//³10 - Data Emissao Final                               ³
						//³11 - Data Vencimento Real Inicial                     ³
						//³12 - Data Vencimento Real Final                       ³
						//³13 - Bordero Inicial                                  ³
						//³14 - Bordero Final                                    ³
						//³15 - Cliente Inicial                                  ³
						//³16 - Loja Inicial                                     ³
						//³17 - Cliente Inicial                                  ³
						//³18 - Loja Inicial                                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
						aTitBol[01] := PadR( cPrefixo, TamSX3("E1_PREFIXO")[01] ) // ::E1_PREFIXO
						aTitBol[02] := PadR( cPrefixo, TamSX3("E1_PREFIXO")[01] ) // ::E1_PREFIXO
						aTitBol[03] := PadR( ::E1_NUM, TamSX3("E1_NUM")[01] )
						aTitBol[04] := PadR( ::E1_NUM, TamSX3("E1_NUM")[01] )
						aTitBol[05] := PadR( cParcDe, TamSX3("E1_PARCELA")[01])
						aTitBol[06] := PadR( cParcAte, TamSX3("E1_PARCELA")[01])
						aTitBol[07] := ' '
						aTitBol[08] := 'ZZZ'
						aTitBol[09] := StoD( cEmissao ) 
						aTitBol[10] := StoD( cEmissao ) // + 3650
						aTitBol[11] := StoD( "20001231" )
						aTitBol[12] := StoD( "20501231" )
						aTitBol[13] := ""
						aTitBol[14] := "ZZZZZZ"
						aTitBol[15] := PadR( ::E1_CLIENTE, TamSX3("E1_CLIENTE")[01] )
						aTitBol[16] := PadR( ::E1_LOJA, TamSX3("E1_LOJA")[01] )
						aTitBol[17] := PadR( ::E1_CLIENTE, TamSX3("E1_CLIENTE")[01] )
						aTitBol[18] := PadR( ::E1_LOJA, TamSX3("E1_LOJA")[01] )

						ConOut( "[INFOWS][ZENWS100] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + ::E1_TIPDOC + " - " + ::E1_PARCELA + " - " +  ::E1_NUM + "] [" + cAmbiente + "] [" + aTitBol[01] + aTitBol[03] + aTitBol[05] + "]")
					
						/*
						+-------------------------------------------------------------------------------+
						| Bloco de codigo para tornar o sleep dinamico                                  |
						| Foi uilizado esse metodo pois as requisicoes simultaneas de outro sistema web |
						| por serem rapidas e multthread causavam erro na geracao do arquivo boleto     |
						| tornando dinamico o problema nao ocorreu pois cada thread levara tempos       |
						| diferentes para terminar a requisicao                                         |
						+-------------------------------------------------------------------------------+*/						
						cTread := ThreadID() 
						cTread := AllTrim(cValToChar(cTread))
						cTread := SubStr(cTread, Len(cTread) , Len(cTread))
						nTemSl := Val(cTread) * 1000
						If nTemSl == 0
							nTemSl := 1500 
						EndIf						
						ConOut("[ZENWS100][THREAD ID]" + cTread )
						ConOut("[ZENWS100][THREAD TIME]" + cValToChar( nTemSl ) )											
						
						//oBoleto := U_TRSF001D( aTitBol, aBcoBol, NIL )//Rotina para gerar o boleto
						
						If Alltrim(cPrefixo)=='BOL'
							cTipo:=PadR( 'BOL', TamSX3("E1_TIPO")[01] )
						Else
							cTipo:=PadR( 'NF', TamSX3("E1_TIPO")[01] )
						EndIf
						
						If cTipo == 'BOL'
							dbselectarea("SE1")
							dbSetOrder(1) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
							If dbSeek(xFilial("SE1") + PadR( cPrefixo, TamSX3("E1_PREFIXO")[01] ) + PadR( cNum, TamSX3("E1_NUM")[01] ) + PadR( cParcDe, TamSX3("E1_PARCELA")[01]) + cTipo)
								dbselectarea("SZ1")
								dbSetOrder(1) 
								If dbSeek(xFilial("SZ1") + SE1->E1_ZENCTRO)
									If Alltrim(SZ1->Z1_BANCO)=='033'
										cBol:=U_SANTANDER(.T., cNum, cPrefixo, cParcDe)
									ElseIf Alltrim(SZ1->Z1_BANCO)=='341'
										cBol:=U_ITAU(.T., cNum, cPrefixo, cParcDe)
									ElseIf Alltrim(SZ1->Z1_BANCO)=='104'
										cBol:=U_BolCaixa(.T.,cNum, cPrefixo, cParcDe)
									ElseIf Alltrim(SZ1->Z1_BANCO)=='001'
										cBol:=U_BANCOBRASIL(.T.,cNum, cPrefixo, cParcDe)
									EndIf 
								EndIf
							EndIf
							dbclosearea("SE1")
																		
							If cBol <> ""
								cBol:=cBol+".pdf"
								sleep( nTemSl )	
								/*
								oBoleto:Preview()						

								cPathPDF 	:= AllTrim( oBoleto:cPathPDF )
								cFileName	:= StrTran( Lower( AllTrim( oBoleto:cFileName ) ) , ".rel" , ".pdf" )
								cFileBol	:= cPathPDF + cFileName

								cRotina	:= "boleto_" + ::E1_PREFIXO + "_" + ::E1_NUM + "_" + ::E1_PARCELA + "_" + ::E1_TIPO + "_" + ::E1_CLIENTE + "_" + ::E1_LOJA + ".pdf"'
								*/															                 					                		
								ConOut("[INFOWS][ZENWS100] - FILENAME - " + cBol + " - " + aTitBol[01] + aTitBol[03] + aTitBol[05])
								/*
								If __CopyFile( cFileBol, cPastaFiles + cRotina )
									ConOut("[INFOWS][ZENWS100] - FILENAME COPY DESTINO OK - " + cRotina + " - " + aTitBol[01] + aTitBol[03] + aTitBol[05] )							
								Else
									ConOut("[INFOWS][ZENWS100] - FILENAME COPY DESTINO NAO OK - " + cRotina + " - " + aTitBol[01] + aTitBol[03] + aTitBol[05] )
								EndIf

								cFileBol	:= cPastaFiles + cRotina

								FreeObj(oBoleto)
								oBoleto := Nil
					 			*/													
								//::SetResponse('{')
								//// ::SetResponse('"ZEN_BOLETO": "http://protheus.zenvia360.com:12429/notas/' + AllTrim( cRotina ) + '"')
								//::SetResponse('"ZEN_BOLETO": "http://protheus.zenvia360.com:15420/notas/' + AllTrim( cRotina ) + '"')							
								//::SetResponse('"ZEN_BOLETO": "https://protheus-connector.zenvia.com/wsfatura/boletos/'+cBol+'"')														
								//::SetResponse('}') 
								::SetResponse('{"ZEN_BOLETO":'		+ CHR(34)	 + "https://protheus-connector.zenvia.com/wsfatura/boletos/" + cBol	+ CHR(34) + '}')

								dbselectarea("SE1")
								DbSetOrder(1)
							    If DbSeek(xfilial("SE1") + PadR( cPrefixo, TamSX3("E1_PREFIXO")[01] ) + PadR( ::E1_NUM, TamSX3("E1_NUM")[01] ) + PadR( cParcDe, TamSX3("E1_PARCELA")[01]))
							       RecLock("SE1",.F.)
							       		SE1->E1_LINKBOL   := "https://protheus-connector.zenvia.com/wsfatura/boletos/" + cBol
							       MsUnLock()              
							    Endif
							Else

								lOK := .F.
								SetRestFault( 4, "Nao foi possivel gerar o boleto." )
								ConOut("[INFOWS][ZENWS100] - NAO FOI POSSIVEL GERAR O BOLETO 2 - " + aTitBol[01] + aTitBol[03] + aTitBol[05] )						

							EndIf
						EndIf		
					Else

						lOK := .F.
						SetRestFault( 8, "Nenhum titulo encontrado com os parametros informados - WS100ValDados" )					
					
					EndIf		
				
				EndIf
	
			//+---------------------------------------------------+
			//| Processamento do PosPago - Nota Fiscal, XML e RPS |
			//+---------------------------------------------------+		
			Case AllTrim( Upper( ::E1_TIPDOC ) ) == "POSPAGO"
			
				ConOut("NAO GERA MAIS NOTA RPS E XML PARA POS - " + ::F2_NOTA + Upper( ::F2_SERIE ))	
			
			Otherwise 
			
				cMsg := "E necessario informar pelo o tipo de documento a ser gerado, como no exemplo abaixo." + CRLF
				cMsg += " E1_TIPDOC=boleto (Imprimir o boleto - Contas a Receber)." + CRLF
				cMsg += " E1_TIPDOC=pospago (Imprimir Nota, XML, RPS)." + CRLF
						
				//+-------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG|
		 		//+-------------------------------------------+
				U_ZENA010("",;												// Campos Chave
						 "ZENDOWNLOAD",;										// Rotina executada
						 Date(),;												// Data da execucao
						 Time(),;												// Hora da execucao
						 "Informar no parametro E1_TIPDOC se e boleto ou pospago",;	// Mensagem resumida
						 cMsg,;												// Mensagem detalhada
						 "GET",;												// Tipo de operacao
		 	 	 		 "2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	 	 		 "") 												// Estrutura Json enviada na requisicao						 
						 
				lOK := .F.
				SetRestFault( 7, "Informar no parametro E1_TIPDOC se e boleto ou pospago." )								
		
		EndCase
	
	EndIf

	ConOut( "[INFOWS][ZENVIA] [ZENDOWNLOAD GET RETORNADO] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + cAmbiente + "]" )	

Return( lOK )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WS100ValDados ³ Autor ³ Denis Rodrigues ³ Data ³ 11/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida os dados antes de chamar a funcao do boleto         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ WS100VALDADOS( ExpC01,ExpC02,ExpC03,ExpC04,ExpC05,ExpC06   ³±±
±±³          ³ ExpC07,ExpC08,ExpC09 )                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 - Codigo (EE_CODIGO)                                ³±±
±±³          ³ ExpC02 - Agencia (EE_AGENCIA)                              ³±±
±±³          ³ ExpC03 - Conta (EE_CONTA)                                  ³±±
±±³          ³ ExpC04 - Sub Conta (EE_SUBCTA)                             ³±±
±±³          ³ ExpC05 - Prefixo (E1_PREFIXO)                              ³±±
±±³          ³ ExpC06 - Num. Titulo (E1_NUM)                              ³±±
±±³          ³ ExpC07 - Emissao (E1_EMISSAO)                              ³±±
±±³          ³ ExpC08 - Cliente (E1_CLIENTE)                              ³±±
±±³          ³ ExpC09 - Loja (E1_LOJA)                                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WS100VALDADOS( cE1_CODIGO,cE1_AGENCIA,cE1_CONTA,cE1_SUBCTA,cE1_PREFIXO,cE1_NUM,cE1_EMISSAO,cE1_CLIENTE,cE1_LOJA )

	Local lOK     := .T.
	Local cQuery  := ""
	Local cAliasT := ""
	
	dbSelectArea("SEE")
	dbSetOrder(1)//EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA
	If !dbSeek( xFilial("SEE") + PadR( cE1_CODIGO, TamSX3("EE_CODIGO")[01] ) + PadR( cE1_AGENCIA, TamSX3("EE_AGENCIA")[01] ) + PadR( cE1_CONTA, TamSX3("EE_CONTA")[01] ) + PadR( cE1_SUBCTA, TamSX3("EE_SUBCTA")[01] ) )
	
		ConOut( "[INFOWS][ZENVIA] [ZENDOWNLOAD WS100VALDADOS SEE] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + cE1_CODIGO + " " + cE1_AGENCIA + " " + cE1_CONTA + " " + cE1_SUBCTA + "]" )
		lOK := .F.	
		
	Else
						
		cAliasT := GetNextAlias()
		cQuery := " SELECT COUNT(*) AS EXISTE"
		cQuery += " FROM " + RetSQLName("SE1")
		cQuery += " WHERE E1_FILIAL  = '" + xFilial("SE1") + "'"
		cQuery += "   AND E1_NUM     = '" + cE1_NUM        + "'"
		cQuery += "   AND E1_PREFIXO = '" + cE1_PREFIXO    + "'"
		cQuery += "   AND E1_EMISSAO = '" + cE1_EMISSAO    + "'"
		cQuery += "   AND E1_CLIENTE = '" + cE1_CLIENTE    + "'"
		cQuery += "   AND E1_LOJA    = '" + cE1_LOJA       + "'"
		cQuery += "   AND D_E_L_E_T_<>'*'"
		COnOut("QUERY WS100VALDADOS " + cQuery)		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
		
		If ( cAliasT )->EXISTE = 0
			ConOut( "[INFOWS][ZENVIA] [ZENDOWNLOAD WS100VALDADOS CALIAST] [" + DtoC( Date() ) + "] [" + ZENMS() + "] [" + cE1_NUM + " " + cE1_PREFIXO + " " + cE1_EMISSAO + " " + cE1_LOJA + "]" )
			lOK := .F.
		EndIf
		
		( cAliasT )->( dbCloseArea() )
		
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

