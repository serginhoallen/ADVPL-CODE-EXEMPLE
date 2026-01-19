#INCLUDE "TOTVS.CH" 
#INCLUDE "PROTHEUS.CH"
#include "tbiconn.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"

// #######################################################################################
// ------------------------------------------------------------------------------------ ##
// Fonte: EnvArquis.PRW                                                                 ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada     	                    ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Guilherme Barrios & Harald Hans Löschenkohl - Sosys Business Insight		##
// Data......: 11/01/2021                                                               ##
// Objetivo..: Gera os arquivos das faturas para enviar ao protheus.connector			##
//			   do CRM ou Chargify após a transmissão da nota.							##
//                                                                                      ##
// #######################################################################################

User Function ENVARQUIS()
	
	Local cNota		     := ''  // Recebe o nome do arquivo NFSe
	Local cBoleto	     := ''  // Recebe o nome do arquivo Boleto RSP
	Local cFatura        := ''  // Recebe o nome do arquivo Fatura + Boleto SVA
	Local cXml		     := ''  // Recebe o nome do arquivo XML
	Local cPedido	     := ''  // Pedido de venda
	Local cNfse		     := ''  // Recebe E1_NFELETR
	Local cInvoice	     := ''  // Recebe a Invoice do Chargify
	Local cContrato      := ''  // Contrato do Cliente
	Local cAmarra        := ''  // Amarração entre Pedidos de Venda SVA e RSP
	Local cFormPag       := ''  // Forma de pagamento do contrato
	Local cMoeda         := 0   // Moeda do Contrato
	Local cParReneg      := ''  // Recebe o prefixo par da renegociação
	Local cSvaNumber     := ''  // Recebe número se a renegociação for SVA
	Local aPedBol        := {}  // Recebe os pedidos dos Prés
	Local aLinkFat		 := {}	// Recebe os links de faturas Renegociadas
	Local aBol_NFSe      := {}  // Recebe os links de NFSe Renegociadas
	Local nValSVA 		 := 0   // Valor da SVA para somar à RSP
	Local nValReneg      := 0   // Valor da renegociação
	Local nI,nJ          := 0   // Contadores
	Local nCRM           := 0   // Fatura do CRM
	Local nValRSP        := 0   // Valor da RSP
	Local lOK            := .F. // Valida se foi enviado a detecção de pagamento Pré
	Local oArquivos             // Objeto para envio dos arquivos
	
	For nI := 1 to 2 // Envia as notas da 'Filial' Zenvia e TotalVoice
		Do Case 
			Case nI == 1
				RPCSetType(3)
				RpcSetEnv('01', '0101  ', 'Admin')
			Case nI == 2 
				RPCSetType(3)
				RpcSetEnv('01', '0601  ', 'Admin')
		EndCase

		ConOut("=== EnvArquis - INICIO ===")
		IIF( Select('TMPSZX')  !=0, TMPSZX->(DbCLoseArea()  ), ) 
        cQuery := "SELECT * " // Ordena a geração de arquivos pelos prefixos
        cQuery += "   FROM " + RetSqlName("SZX")
        cQuery += "   WHERE D_E_L_E_T_ <> '*'" 
        cQuery += "   AND ZX_FILIAL   = '" + xFilial("SE1") + "'"
		cQuery += "   AND ZX_ENVIADO  = '0'"
		//cQuery += "   AND ((ZX_NUM = '000087864' AND ZX_PREFIXO = 'RSP') OR (ZX_NUM = '000079437' AND ZX_PREFIXO = 'SVA')) "
		cQuery += "   ORDER BY CASE ZX_PREFIXO"
		cQuery += "	  WHEN 'SVA' THEN 0"
		cQuery += "	  WHEN 'RSP' THEN 1"
		cQuery += "	  WHEN 'FAT' THEN 2"
		cQuery += "	  WHEN 'SU1' THEN 3"
		cQuery += "	  ELSE 999 END"
		ConOut(cQuery)	   
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSZX", .T., .T. )

		While TMPSZX->(!EOF())
			cXml       := ''
			cNota      := ''
			cBoleto    := ''
			cPedido    := ''
			cNfse      := ''
			cInvoice   := ''
			cContrato  := ''
			cAmarra    := ''
			cFatura    := ''
			cFormPag   := ''
			cParReneg  := ''
			cSvaNumber := ''
			aBol_NFSe  := {}
			aLinkFat   := {}
			nValReneg  := 0
			nValSVA    := 0
			nValSVA    := 0
			nValRSP    := 0
			nCRM       := 0
			lOK        := .F.

			Do Case 
				Case AllTrim(TMPSZX->ZX_FORMPAG) == '1'
					cFormPag := 'BOLETO'
				Case AllTrim(TMPSZX->ZX_FORMPAG) == '2'
					cFormPag := 'CREDIT_CARD'
				Case AllTrim(TMPSZX->ZX_FORMPAG) == '5'
					cFormPag := 'DEPOSIT'
			EndCase
			ConOut(Replicate('=',40))
			ConOut('Forma de Pagamento: ' + cFormPag)

            // Pesquisa a moeda a ser enviada para a classe
			dbselectarea("SZ1") // Gerando Boleto com senha para a NFSe 
     		dbSetOrder(1) // Filial + Codigo + Cliente + Loja
			If dbSeek(xFilial("SZ1") + TMPSZX->ZX_ZENCTRO ) 
			   	If SZ1->Z1_MOEDA <> 0
			   		cMoeda := SZ1->Z1_MOEDA
				Else 
					cMoeda := 1
				EndIf 
			Else
			   cMoeda := 1
			Endif   
			
			If TMPSZX->ZX_PREFIXO == 'RSP' // Gera Arquivos pdf para RSP após faturados e dispara o email
				ConOut(TMPSZX->ZX_NUM + ' - RSP')
				dbSelectArea("SF2")
				dbSetOrder(1) //F2_FILIAL + F2_DOC + F2_SERIE 
				If dbSeek( xFilial("SF2") + TMPSZX->ZX_NUM + TMPSZX->ZX_PREFIXO )
					If !Empty(SF2->F2_NFELETR) // Só gera os arquivos se já foi transmitido
						dbSelectArea("SE1") // Busca o pedido da nota
						dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
						If dbSeek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA + 'NF ')
							cPedido	:= SE1->E1_PEDIDO
							cNfse	:= SE1->E1_NFELETR

							dbSelectArea("SC5") // Busca Invoice e CRM id para determinar CRM/Chargify
							dbSetOrder(1) // C5_FILIAL + C5_NUM
							If dbSeek( xFilial("SC5") + cPedido )
								cInvoice  := SC5->C5_INVOICE
								cContrato := SC5->C5_ZENCTRO
								cAmarra   := SC5->C5_AMARRA
								nCRM      := SC5->C5_ZENCHVU
							EndIf

							cNota := U_NOTASERV( SF2->F2_DOC, SF2->F2_SERIE, .T. ) // Gerando pdf NFSe com senha
							cNota := 'https://protheus-connector.zenvia.com/wsfatura/notas/' + cNota + ".pdf" 
							ConOut('LINKNOT = ' + cNota)

							cXml := U_GERAXMLNFSE(TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, .T. ) // Gerando arquivo XML
							cXml := 'https://protheus-connector.zenvia.com/wsfatura/xml/' + cXml + ".xml" 
							ConOut('LINKXML = ' + cXml)

							dbselectarea("SZ1") // Gerando Boleto com senha para a NFSe 
							dbSetOrder(1) // Filial + Codigo + Cliente + Loja
							If dbSeek(xFilial("SZ1") + TMPSZX->ZX_ZENCTRO ) .AND. TMPSZX->ZX_FORMPAG == '1' // ZX_FORMPAG 1= Bol 2=Cartão de Crédito 5= Depósito
								If Alltrim(SZ1->Z1_BANCO) == '033' .OR. Alltrim(SZ1->Z1_BANCO) == '655'
									cBoleto	:= U_SANTANDER( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
								ElseIf Alltrim(SZ1->Z1_BANCO) == '341'
									cBoleto := U_ITAU( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
								ElseIf Alltrim(SZ1->Z1_BANCO) == '104'
									cBoleto := U_BolCaixa( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
								ElseIf Alltrim(SZ1->Z1_BANCO) == '001'
									cBoleto := U_BANCOBRASIL( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf"
								EndIf
							EndIf	
							ConOut('LINKBOL = ' + cBoleto)

							If Empty(cInvoice) // Se o campo C5_ZENINTE for diferentes de 0, envia o JSON para faturas do CRM
								IIF( Select('T_SVA')  !=0, T_SVA->(DbCLoseArea()  ), ) // Busca o valor e link da SVA
								cQuery := "SELECT E1_NUM,E1_LINKFAT,E1_VALOR FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
								cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO "
								cQuery += "WHERE C5.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' ' AND C5.C5_AMARRA = '"+cAmarra+"' AND C5.C5_PREFPED = 'SVA'"
								dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SVA", .T., .T. )
								ConOut('T_SVA = ' + cQuery)

								cFatura := AllTrim(T_SVA->E1_LINKFAT) 
								nValSVA := T_SVA->E1_VALOR
								cSvaNumber := AllTrim(T_SVA->E1_NUM)

	        					oArquivos := ArquivosCRM():new( cContrato	   		   ,; // Contrato
								                        		(SE1->E1_VALOR+nValSVA),; // Valor total
																nValSVA                ,; // Valor da SVA
																SE1->E1_VALOR		   ,; // Valor da RSP
																TMPSZX->ZX_DATE		   ,; // Emissao
																SE1->E1_VENCTO 		   ,; // Vencimento 
																cNfse			  	   ,; // Num NFSe
            					                        		cBoleto           	   ,; // Link Boleto
            					                        		cFatura           	   ,; // Link Fatura
            					                        		cNota             	   ,; // Link NFSe
            					                        		cXml              	   ,; // Link XML
																TMPSZX->ZX_PREFIXO	   ,; // Prefixo
																TMPSZX->ZX_NUM	  	   ,; // Numero Titulo Protheus
																TMPSZX->ZX_PARCELA	   ,; // Parcela
																cFormPag		       ,; // Forma de pagamento 
																cSvaNumber			   ,; // Sva Number
																nCRM)					  // Fatura CRM
								oArquivos:montarJson()
								freeobj(oArquivos) 
								SE1->(dbCloseArea())
								SC5->(dbCloseArea())
								SZ1->(dbCloseArea()) 
								SF2->(dbCloseArea()) 
								T_SVA->(dbCloseArea())
							Else 
 								IIF( Select('T_SVA')  !=0, T_SVA->(DbCLoseArea()  ), ) // Busca o valor e link da SVA Chargify
								cQuery := "SELECT E1_LINKFAT,E1_VALOR FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
								cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO "
								cQuery += "WHERE C5.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' ' AND C5.C5_INVOICE = '"+cInvoice+"' AND C5.C5_PREFPED = 'SVA'"
								dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SVA", .T., .T. )
								ConOut('T_SVA = ' + cQuery)

								cFatura := AllTrim(T_SVA->E1_LINKFAT) 
								nValSVA := T_SVA->E1_VALOR

								oArquivos := ArquivosChargify():new(cContrato         	      ,; // Contrato
														   			cNfse	          	      ,; // Num NFSe
                				                           			cBoleto           	      ,; // Link Boleto
                				                           			cNota             	      ,; // Link NFSe
                				                           			cXml              	      ,; // Link XML
														   			TMPSZX->ZX_NUM    	      ,; // Numero Titulo Protheus
																	TMPSZX->ZX_PREFIXO	      ,; // Prefixo
																	TMPSZX->ZX_PARCELA	      ,; // Parcela
																	cInvoice		  	      ,; // Invoice Chargify
																	cMoeda			  	      ,; // Moeda do Contrato 
																	cFatura           	      ,; // Link fatura SVA Chargify
																	Str(SE1->E1_VALOR)	      ,; // Valor da RSP
																	Str(nValSVA)      	      ,; // Valor da SVA
																	Str(nValSVA+SE1->E1_VALOR) ) // Valor total da Invoice
								oArquivos:montarJson()
								freeobj(oArquivos)	
							Endif	
						Else 
							DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
							DbSetOrder(2) // Filial + Prefixo + Num + Parcela
							If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
								while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
									RecLock("SZX",.F.)
										SZX->ZX_ENVIADO := "3"
										SZX->ZX_LINKFAT := 'TITULO NAO ENCONTRADO NA SE1'
										SZX->ZX_LINKBOL := 'TITULO NAO ENCONTRADO NA SE1'
										SZX->ZX_LINKNOT := 'TITULO NAO ENCONTRADO NA SE1'
										SZX->ZX_LINKXML := 'TITULO NAO ENCONTRADO NA SE1'
									MsUnLock()
									SZX->(dbskip())
								EndDo
								SZX->(dbCloseArea())
							EndIf 
						EndIf
					Else 
						DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
						DbSetOrder(2) // Filial + Prefixo + Num + Parcela
						If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
							while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
								RecLock("SZX",.F.)
									SZX->ZX_LINKFAT := "NF " + TMPSZX->ZX_NUM + " NAO TRANSMITIDA"
									SZX->ZX_LINKBOL := "NF " + TMPSZX->ZX_NUM + " NAO TRANSMITIDA"
									SZX->ZX_LINKNOT := "NF " + TMPSZX->ZX_NUM + " NAO TRANSMITIDA"
									SZX->ZX_LINKXML := "NF " + TMPSZX->ZX_NUM + " NAO TRANSMITIDA"
								MsUnLock()
								SZX->(dbskip())
							EndDo
							SZX->(dbCloseArea())
						EndIf 
						SF2->(dbCloseArea())
						ConOut("NF " + TMPSZX->ZX_NUM + " NAO TRANSMITIDA")
					EndIf
				Else 
					DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
					DbSetOrder(2) // Filial + Prefixo + Num + Parcela
					If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
						while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
							RecLock("SZX",.F.)
								SZX->ZX_ENVIADO := "3"
								SZX->ZX_LINKFAT := 'TITULO NAO ENCONTRADO NA SF2'
								SZX->ZX_LINKBOL := 'TITULO NAO ENCONTRADO NA SF2'
								SZX->ZX_LINKNOT := 'TITULO NAO ENCONTRADO NA SF2'
								SZX->ZX_LINKXML := 'TITULO NAO ENCONTRADO NA SF2'
							MsUnLock()
							SZX->(dbskip())
						EndDo
						SZX->(dbCloseArea())
					EndIf 
				EndIf 
			ElseIf TMPSZX->ZX_PREFIXO == 'SVA' // Gera o pdf da SVA e dispara emails 
				ConOut(TMPSZX->ZX_NUM + ' - SVA')
				cFatura := U_FATZENVIA(.T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO) // Gera o pdf com senha
				If !Empty(cFatura)
					cFatura := 'https://protheus-connector.zenvia.com/wsfatura/faturas/' + cFatura + ".pdf"
					ConOut('LINKFAT = ' + cFatura)

					dbSelectArea("SE1") // Busca o pedido
					dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
					If dbSeek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA + 'NF ' )
						cPedido	:= SE1->E1_PEDIDO
						nValSVA := SE1->E1_VALOR

						dbSelectArea("SC5") // Busca Invoice e CRM id para determinar CRM/Chargify
						dbSetOrder(1) // C5_FILIAL + C5_NUM
						If dbSeek( xFilial("SC5") + cPedido )
							cInvoice  := SC5->C5_INVOICE
							cContrato := SC5->C5_ZENCTRO
							cAmarra   := SC5->C5_AMARRA
							nCRM      := SC5->C5_ZENCHVU
						EndIf

						If Empty(cInvoice)
							IIF( Select('T_RSP')  !=0, T_RSP->(DbCLoseArea()  ), ) // Busca o par RSP
							cQuery := "SELECT * FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
							cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO WHERE C5.D_E_L_E_T_ = ' ' "
							cQuery += "AND E1.D_E_L_E_T_ = ' ' AND C5.C5_ZENCHVU = '"+AllTrim(Str(nCRM))+"' AND C5.C5_PREFPED = 'RSP' AND E1.E1_PREFIXO IN ('RSP','SU1')" 
							dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_RSP", .T., .T. )
							ConOut('T_RSP = ' + cQuery)

							If Empty(T_RSP->E1_NUM) // Se for somente SVA envia a fatura
								If Empty(SC5->C5_SUBS) // Dispara emissão de fatura simples
									oArquivos := ArquivosCRM():new( cContrato         ,; // Contrato
										                        	nValSVA		      ,; // Valor total
																	nValSVA           ,; // Valor SVA
																	0                 ,; // Valor RSP
																	TMPSZX->ZX_DATE	  ,; // Emissao
																	SE1->E1_VENCTO 	  ,; // Vencimento 
																	""		  		  ,; // Num NFSe
            							                        	""		          ,; // Link Boleto
            							                        	cFatura           ,; // Link Fatura
            							                        	""	              ,; // Link NFSe
            							                        	""                ,; // Link XML
																	TMPSZX->ZX_PREFIXO,; // Prefixo
																	TMPSZX->ZX_NUM	  ,; // Numero Titulo Protheus
																	TMPSZX->ZX_PARCELA,; // Parcela
																	cFormPag          ,; // Forma de Pagamento do Contrato
																	TMPSZX->ZX_NUM	  ,; // Sva Number
																	nCRM)			     // Fatura CRM
									oArquivos:montarJson()
									freeobj(oArquivos) 
								Else // Dispara Substituição de fatura simples 
									aLinkFat := {}
									aadd(aLinkFat,{cFatura})
									oArquivos := ArquivosSubstituicao():new(cContrato         ,; // Contrato
										                        		    nValSVA			  ,; // Valor total
																		    nValSVA           ,; // Valor SVA
																		    0				  ,; // Valor RSP
																		    TMPSZX->ZX_DATE	  ,; // Emissao
																		    SE1->E1_VENCTO 	  ,; // Vencimento 
																		    ""				  ,; // Num NFSe
            							                        		    {}		          ,; // Link Boleto
            							                        		    aLinkFat          ,; // Link Fatura
            							                        		    ""	              ,; // Link NFSe
            							                        		    ""                ,; // Link XML
																		    TMPSZX->ZX_PREFIXO,; // Prefixo
																		    TMPSZX->ZX_NUM	  ,; // Numero Titulo Protheus
																		    TMPSZX->ZX_PARCELA,; // Parcela
																		    cFormPag          ,; // Forma de Pagamento do Contrato
																			TMPSZX->ZX_NUM    ,; // Sva Number
																		    nCRM)			     // Fatura CRM)
									oArquivos:montarJson()
									freeobj(oArquivos)
								EndIf 
							Else // Dispara Substituição de fatura onde o par RSP não foi substituído junto
								cNota := AllTrim(T_RSP->E1_LINKNOT)
								cXml  := AllTrim(T_RSP->E1_LINKXML)
								DbSelectArea("SZX") 
								DbSetOrder(2) // Filial + Prefixo + Num + Parcela
								If dbseek(xFilial("SE1") + T_RSP->E1_PREFIXO + T_RSP->E1_NUM + T_RSP->E1_PARCELA)
									If SZX->ZX_ENVIADO <> '0' // Valida se par RSP foi Substituído junto
										If Empty(T_RSP->E1_TIPOLIQ) // Verifica se o par RSP foi renegociado
											nValRSP := nValRSP + T_RSP->E1_VALOR	 
											aBol_NFSe := {}
											If !Empty(T_RSP->E1_LINKBOL)
												aadd(aBol_NFSe,{AllTrim(T_RSP->E1_LINKBOL)})
											EndIf  
										ElseIf T_RSP->E1_TIPOLIQ == 'LIQ' // Busca os boletos da renegociação e o valor total
											DbSelectArea("FI7")
											DbSetOrder(1)//Filial+PRFORI+NUMORI+PARORI+TIPORI
											If dbseek( xFilial("FI7") + T_RSP->E1_PREFIXO + T_RSP->E1_NUM )
												While (! FI7->(eof())) .AND. T_RSP->E1_NUM == FI7->FI7_NUMORI
													nValRSP := FI7->FI7_VALOR + nValRSP
													dbSelectArea("SE1")
													dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
													If dbSeek( xFilial("SE1") + FI7->FI7_PRFDES + FI7->FI7_NUMDES + FI7->FI7_PARDES ) 
														aadd(aBol_NFSe,{AllTrim(SE1->E1_LINKBOL)})
													EndIf 
													FI7->(dbskip())
												EndDo
												SE1->(dbCloseArea())
											EndIf
											FI7->(dbCloseArea())
										EndIf

										Iif( T_RSP->E1_PREFIXO == 'RSP', cNfse := AllTrim(T_RSP->E1_NFELETR), cNfse := AllTrim(T_RSP->E1_NUM) )

										aLinkFat := {}
										aadd(aLinkFat,{cFatura})
										oArquivos := ArquivosSubstituicao():new(cContrato         ,; // Contrato
											                        		    (nValSVA+nValRSP) ,; // Valor total
																			    nValSVA           ,; // Valor SVA
																			    nValRSP			  ,; // Valor RSP
																			    TMPSZX->ZX_DATE	  ,; // Emissao
																			    SE1->E1_VENCTO 	  ,; // Vencimento 
																			    cNfse			  ,; // Num NFSe
            								                        		    aBol_NFSe         ,; // Link Boleto
            								                        		    aLinkFat          ,; // Link Fatura
            								                        		    cNota             ,; // Link NFSe
            								                        		    cXml              ,; // Link XML
																			    TMPSZX->ZX_PREFIXO,; // Prefixo
																			    TMPSZX->ZX_NUM	  ,; // Numero Titulo Protheus
																			    TMPSZX->ZX_PARCELA,; // Parcela
																			    cFormPag          ,; // Forma de Pagamento do Contrato
																				cSvaNumber        ,; // Sva Number
																			    nCRM)			     // Fatura CRM)
										oArquivos:montarJson()
										freeobj(oArquivos) 
									EndIf 
								EndIf 
							EndIf  
						Else // Notas Chargify 
							IIF( Select('T_RSP')  !=0, T_RSP->(DbCLoseArea()  ), ) // Busca o par RSP
							cQuery := "SELECT * FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
							cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO WHERE C5.D_E_L_E_T_ = ' ' "
							cQuery += "AND E1.D_E_L_E_T_ = ' ' AND C5.C5_INVOICE = '"+cInvoice+"' AND C5.C5_PREFPED = 'RSP' AND E1.E1_PREFIXO IN ('RSP','SU1')" 
							dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_RSP", .T., .T. )
							ConOut('T_RSP = ' + cQuery)

							If Empty(T_RSP->E1_NUM) // Se for somente SVA envia a fatura
								oArquivos := ArquivosChargify():new(cContrato         ,; // Contrato
														   			''		          ,; // Num NFSe
                				                           			''	              ,; // Link Boleto
                				                           			''	              ,; // Link NFSe
                				                           			'' 	              ,; // Link XML
														   			TMPSZX->ZX_NUM    ,; // Numero Titulo Protheus
																	TMPSZX->ZX_PREFIXO,; // Prefixo
																	TMPSZX->ZX_PARCELA,; // Parcela
																	cInvoice		  ,; // Invoice Chargify
																	cMoeda			  ,; // Moeda do Contrato 
																	cFatura           ,; // Link fatura SVA Chargify
																	'0'        		  ,; // Valor da RSP
																	Str(nValSVA)      ,; // Valor da SVA
																	Str(nValSVA)       ) // Valor total da Invoice
								oArquivos:montarJson()
								freeobj(oArquivos)	
							EndIf 
						EndIf 

						DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
						DbSetOrder(2) // Filial + Prefixo + Num + Parcela
						If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
							while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
								RecLock("SZX",.F.)
									SZX->ZX_ENVIADO := "1"
									SZX->ZX_LINKFAT := cFatura
								MsUnLock()
								SZX->(dbskip())
							EndDo

							dbSelectArea("SE1") // Atualiza SE1 com o link gerado
							dbSetOrder(1) // Filial + Prefixo + Num + Parcela
							If dbSeek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA + 'NF ')
								RecLock("SE1",.F.)
									SE1->E1_LINKFAT	:= cFatura
								MsUnLock()	
							EndIf
						EndIf
						SE1->(dbCloseArea())
						SC5->(dbCloseArea())
						SZX->(dbCloseArea())
						T_RSP->(dbCloseArea())
					Else 
						DbSelectArea("SZX") // Atualiza SZX como erro para não dar errorlog
						DbSetOrder(2) // Filial + Prefixo + Num + Parcela
						If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
							while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
								RecLock("SZX",.F.)
									SZX->ZX_ENVIADO := "3"
									SZX->ZX_LINKFAT := 'TITULO NAO ENCONTRADO NA SE1'
								MsUnLock()
								SZX->(dbskip())
							EndDo
							SZX->(dbCloseArea())
						EndIf 
					EndIf  
				Else
					DbSelectArea("SZX") // Atualiza SZX como erro para não dar errorlog
					DbSetOrder(2) // Filial + Prefixo + Num + Parcela
					If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
						while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
							RecLock("SZX",.F.)
								SZX->ZX_ENVIADO := "3"
								SZX->ZX_LINKFAT := 'TITULO GEROU UMA FATURA VAZIA'
							MsUnLock()
							SZX->(dbskip())
						EndDo
						SZX->(dbCloseArea())
					EndIf
				EndIf
			ElseIf TMPSZX->ZX_PREFIXO == 'FAT' // Gera os pdfs possíveis e dispara email de renegociação
				ConOut(TMPSZX->ZX_NUM + ' - FAT')
				DbSelectArea("FI7") // Busca informações do título original
				DbSetOrder(2)//Filial+PRFDES+NUMDES+PARDES
				If dbseek( xFilial("FI7") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM )
					dbSelectArea("SE1") // Busca o pedido
					dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
					If dbSeek( xFilial("SE1") + FI7->FI7_PRFORI + FI7->FI7_NUMORI + FI7->FI7_PARORI + 'NF ')
						cPedido	:= SE1->E1_PEDIDO
						cVencto := DtoS(SE1->E1_VENCTO)
						cEmissao := DtoS(SE1->E1_EMISSAO)

						dbSelectArea("SC5") // Recebe Invoice e campo de amrração para determinar CRM/Chargify
						dbSetOrder(1) // C5_FILIAL + C5_NUM
						If dbSeek( xFilial("SC5") + cPedido )
							cInvoice  := SC5->C5_INVOICE
							cContrato := SC5->C5_ZENCTRO
							cAmarra   := SC5->C5_AMARRA
							nCRM      := SC5->C5_ZENCHVU
						EndIf
						
						If AllTrim(FI7->FI7_PRFORI) == 'SVA'
							nValSVA := SE1->E1_VALOR
							cSvaNumber := AllTrim(SE1->E1_NUM)
						Else 
							nValRSP := SE1->E1_VALOR
							If AllTrim(FI7->FI7_PRFORI) == 'SU1'
								cNfse := AllTrim(SE1->E1_NUM)
							Else 
								cNfse := AllTrim(SE1->E1_NFELETR)
							EndIf 
						EndIf
					EndIf
					
					If Empty(cInvoice) // Chargify não pode gerar boleto automático 
						While (! FI7->(eof())) .AND. TMPSZX->ZX_NUM == FI7->FI7_NUMDES
							cBoleto := ''
							dbselectarea("SZ1")
							dbSetOrder(1) // Filial + Codigo + Cliente + Loja
							If dbSeek(xFilial("SZ1") + TMPSZX->ZX_ZENCTRO ) .AND. TMPSZX->ZX_FORMPAG == '1' // ZX_FORMPAG 1= Bol 2=Cartão de Crédito 5= Depósito
								If Alltrim(SZ1->Z1_BANCO) == '033' .OR. Alltrim(SZ1->Z1_BANCO) == '655'
									cBoleto	:= U_SANTANDER(.T., FI7->FI7_NUMDES, FI7->FI7_PRFDES, FI7->FI7_PARDES)
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
									ConOut('LINKBOL = ' + cBoleto)
								ElseIf Alltrim(SZ1->Z1_BANCO) == '341'
									cBoleto	:= U_ITAU(.T., FI7->FI7_NUMDES, FI7->FI7_PRFDES, FI7->FI7_PARDES)
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
									ConOut('LINKBOL = ' + cBoleto)
								ElseIf Alltrim(SZ1->Z1_BANCO) == '104'
									cBoleto	:= U_BolCaixa(.T., FI7->FI7_NUMDES, FI7->FI7_PRFDES, FI7->FI7_PARDES)
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
									ConOut('LINKBOL = ' + cBoleto)
								ElseIf Alltrim(SZ1->Z1_BANCO) == '001'
									cBoleto := U_BANCOBRASIL( .T., FI7->FI7_NUMDES, FI7->FI7_PRFDES, FI7->FI7_PARDES )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf"
									ConOut('LINKBOL = ' + cBoleto)
								EndIf 
							EndIf

							If AllTrim(FI7->FI7_PRFORI) == 'SVA'
								dbSelectArea("SE1") // Atualiza SE1 com o link gerado
								dbSetOrder(1) // Filial + Prefixo + Num + Parcela
								If dbSeek( xFilial("SE1") + FI7->FI7_PRFDES + FI7->FI7_NUMDES + FI7->FI7_PARDES + 'NF ')
									RecLock("SE1",.F.)
										SE1->E1_LINKBOL := cBoleto
									MsUnLock()	
								EndIf

								cParReneg := 'RSP'
								nValReneg := nValReneg + FI7->FI7_VALOR
								aadd(aLinkFat,{FI7->FI7_VALOR, DtoS(SE1->E1_VENCTO),cBoleto})
							Else 
								dbSelectArea("SE1") // Atualiza SE1 com o link gerado
								dbSetOrder(1) // Filial + Prefixo + Num + Parcela
								If dbSeek( xFilial("SE1") + FI7->FI7_PRFDES + FI7->FI7_NUMDES + FI7->FI7_PARDES + 'NF ')
									RecLock("SE1",.F.)
										SE1->E1_LINKBOL := cBoleto
									MsUnLock()	
								EndIf
								
								cParReneg := 'SVA'
								nValReneg := nValReneg + FI7->FI7_VALOR
								aadd(aBol_NFSe,{FI7->FI7_VALOR, DtoS(SE1->E1_VENCTO), cBoleto})
							EndIf 
							
							SE1->( dbCloseArea() )
							FI7->(dbskip())
						EndDo 
					EndIf 
					
					If Empty(cInvoice) // Se o campo C5_ZENINTE for diferentes de 0, envia o JSON para faturas do CRM
						IIF( Select('T_PAR')  !=0, T_PAR->(DbCLoseArea()  ), ) // Busca o valor e link da SVA
						cQuery := "SELECT E1_VALOR, E1_PREFIXO, E1_NUM, E1_NFELETR FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
						cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO "
						cQuery += "WHERE C5.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' ' AND C5.C5_AMARRA = '"+cAmarra+"' AND C5.C5_PREFPED = '" + cParReneg + "'"
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PAR", .T., .T. )
						ConOut('T_PAR = ' + cQuery)

						If cParReneg == 'SVA'
							nValSVA := T_PAR->E1_VALOR
						Else 
							nValRSP := T_PAR->E1_VALOR
							If AllTrim(T_PAR->E1_PREFIXO) == 'SU1'
								cNfse := AllTrim(T_PAR->E1_NUM)
							Else 
								cNfse := AllTrim(T_PAR->E1_NFELETR)
							EndIf 
						EndIf 

						oArquivos := arquivosRenegociacao():new( cContrato		  ,; // Contrato
						                        				(nValRSP+nValSVA) ,; // Valor total
																nValSVA			  ,; // Valor da SVA original 
																nValRSP		      ,; // Valor da RSP original
																nValReneg         ,; // Valor da renegociação
																cEmissao		  ,; // Emissao old 
																cVencto     	  ,; // Vencimento old
																TMPSZX->ZX_DATE   ,; // Emissão Renegociação
																cNfse			  ,; // Num NFSe
            			                        				aBol_NFSe         ,; // Link Boleto
            			                        				aLinkFat          ,; // Link Fatura
																TMPSZX->ZX_PREFIXO,; // Prefixo
																TMPSZX->ZX_NUM	  ,; // Numero Titulo Protheus
																TMPSZX->ZX_PARCELA,; // Parcela
																cFormPag		  ,; // Forma de pagamento 
																cSvaNumber        ,; // Núermo do SVA renegociado
																nCRM)			     // Fatura CRM
						oArquivos:montarJson()
						freeobj(oArquivos) 
					Else 
						DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
						DbSetOrder(2) // Filial + Prefixo + Num + Parcela
						If dbseek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
							while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
								RecLock("SZX",.F.)
									SZX->ZX_ENVIADO := "1"
									SZX->ZX_LINKBOL := 'FAT CHARGIFY RENEGOCIADA'
								MsUnLock()
								SZX->(dbskip())
							EndDo
							SZX->(dbCloseArea())
							ConOut("SU1 " + TMPSZX->ZX_NUM + " RENEGOCIADA*")
						EndIf
					EndIf 
				EndIf 
			ElseIf TMPSZX->ZX_PREFIXO == 'SU1' // Gera os novos arquivos para substituições de faturas com RSP
				ConOut(TMPSZX->ZX_NUM + ' - SU1')
				dbSelectArea("SE1") // Buscar os dados da renegociação e dispara o email	
				dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
				If dbSeek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA + 'NF ')
					cPedido	:= SE1->E1_PEDIDO
					cNfse	:= AllTrim(SE1->E1_NUM)
					
					dbSelectArea("SC5")
					dbSetOrder(1) // C5_FILIAL + C5_NUM
					If dbSeek( xFilial("SC5") + cPedido )
						cInvoice  := SC5->C5_INVOICE
						cContrato := SC5->C5_ZENCTRO
						cAmarra   := SC5->C5_AMARRA
						nCRM      := SC5->C5_ZENCHVU
					EndIf
				
					dbSelectArea("SF2")
					dbSetOrder(1)//F2_FILIAL
					If dbSeek( xFilial("SF2") + TMPSZX->ZX_NUM + TMPSZX->ZX_PREFIXO )
						cNota	:= U_NOTASERV( SF2->F2_DOC, SF2->F2_SERIE, .T. ) // Gerando NFSe
						cNota	:= 'https://protheus-connector.zenvia.com/wsfatura/notas/' + cNota + ".pdf"
						ConOut('LINKNOT = ' + cNota)

						If Empty(cInvoice) // Chargify não implementado não pode gerar boletos automáticos
							dbselectarea("SZ1") // Gerando Boleto para a NFSe
							dbSetOrder(1) // Filial + Codigo + Cliente + Loja
							If dbSeek(xFilial("SZ1") + TMPSZX->ZX_ZENCTRO ) .AND. TMPSZX->ZX_FORMPAG == '1' // ZX_FORMPAG 1= Bol 2=Cartão de Crédito 5= Depósito
								If Alltrim(SZ1->Z1_BANCO) == '033' .OR. Alltrim(SZ1->Z1_BANCO) == '655'
									cBoleto	:= U_SANTANDER( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
								ElseIf Alltrim(SZ1->Z1_BANCO) == '341'
									cBoleto := U_ITAU( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
								ElseIf Alltrim(SZ1->Z1_BANCO) == '104'
									cBoleto := U_BolCaixa( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
								ElseIf Alltrim(SZ1->Z1_BANCO) == '001'
									cBoleto := U_BANCOBRASIL( .T., TMPSZX->ZX_NUM, TMPSZX->ZX_PREFIXO, TMPSZX->ZX_PARCELA )
									cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf"
								EndIf
							EndIf	
							ConOut(cBoleto)
							aBol_NFSe := {}
							aadd(aBol_NFSe,{cBoleto})
						EndIf 
					
						IIF( Select('T_SVA')  !=0, T_SVA->(DbCLoseArea()  ), ) // Busca o valor e link da SVA
						cQuery := "SELECT E1_PREFIXO,E1_NUM,E1_LINKFAT,E1_VALOR,E1_TIPOLIQ FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
						cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO WHERE C5.D_E_L_E_T_ = ' ' "
						cQuery += "AND E1.D_E_L_E_T_ = ' ' AND C5.C5_AMARRA = '"+cAmarra+"' AND C5.C5_PREFPED = 'SVA' AND C5.C5_SUBS = '1'"
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SVA", .T., .T. )
						ConOut('T_SVA = ' + cQuery)
						
						aLinkFat := {}
						If T_SVA->(!EOF())
							nValSVA := 0
							If Empty(T_SVA->E1_TIPOLIQ) .AND. Empty(cInvoice)
								cSvaNumber := AllTrim(T_SVA->E1_NUM)
								nValSVA := T_SVA->E1_VALOR
								aadd(aLinkFat,{AllTrim(T_SVA->E1_LINKFAT)})
							ElseIf T_SVA->E1_TIPOLIQ == 'LIQ' .AND. Empty(cInvoice)
								DbSelectArea("FI7")
								DbSetOrder(1)//Filial+PRFORI+NUMORI+PARORI+TIPORI
								If dbseek( xFilial("FI7") + T_SVA->E1_PREFIXO + T_SVA->E1_NUM )
									While (! FI7->(eof())) .AND. T_SVA->E1_NUM == FI7->FI7_NUMORI
										nValSVA := FI7->FI7_VALOR + nValSVA
										dbSelectArea("SE1")
										dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
										If dbSeek( xFilial("SE1") + FI7->FI7_PRFDES + FI7->FI7_NUMDES + FI7->FI7_PARDES )
											cSvaNumber := AllTrim(SE1->E1_NUM)
											aadd(aLinkFat,{AllTrim(T_SVA->E1_LINKFAT)})
										EndIf 
										FI7->(dbskip())
									EndDo
									SE1->(dbCloseArea())
									dbSelectArea("SE1") // Posiciona de volta na Substituição SU1
									dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
									dbSeek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA + 'NF ')
								EndIf
								FI7->(dbCloseArea())
							EndIf 
						EndIf 

						If Empty(cInvoice) // Se o campo C5_ZENINTE for diferentes de 0, envia o JSON para faturas do CRM
	        				oArquivos := ArquivosSubstituicao():new( cContrato              ,; // Contrato
																	 (SE1->E1_VALOR+nValSVA),; // Valor total
																	 nValSVA                ,; // Valor SVA
																	 SE1->E1_VALOR          ,; // Valor RSP
																	 TMPSZX->ZX_DATE        ,; // Emissao
																	 SE1->E1_VENCTO         ,; // Vencimento 
																	 cNfse			        ,; // Num NFSe
																	 aBol_NFSe              ,; // Link Boleto
																	 aLinkFat               ,; // Link Fatura
																	 cNota                  ,; // Link NFSe
																	 ""                     ,; // Link XML
																	 TMPSZX->ZX_PREFIXO     ,; // Prefixo
																	 TMPSZX->ZX_NUM	        ,; // Numero Titulo Protheus
																	 TMPSZX->ZX_PARCELA     ,; // Parcela
																	 cFormPag				,; // Fatura CRM
																	 cSvaNumber             ,; // Sva Number
																	 nCRM)	       			   // NFSe anterior											
							oArquivos:montarJson()
							freeobj(oArquivos) 
						Else // Processo de Sub para Chargify não implementada, só atualiza a tabela
							 /*oArquivos := ArquivosChargify():new(cContrato         ,; // Contrato
													   			cNfse	          ,; // Num NFSe
                			                           			cBoleto           ,; // Link Boleto
                			                           			cNota             ,; // Link NFSe
                			                           			""	              ,; // Link XML
													   			TMPSZX->ZX_NUM    ,; // Numero Titulo Protheus
																TMPSZX->ZX_PREFIXO,; // Prefixo
																TMPSZX->ZX_PARCELA,; // Parcela
																cInvoice)			 // Invoice Chargify
							oArquivos:montarJson()
							freeobj(oArquivos)*/
							DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
							DbSetOrder(2) // Filial + Prefixo + Num + Parcela
							If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
								while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
									RecLock("SZX",.F.)
										SZX->ZX_ENVIADO := "1"
										SZX->ZX_LINKNOT := 'SU1 CHARGIFY SUBSTITUIDA*'
									MsUnLock()
									SZX->(dbskip())
								EndDo
								SZX->(dbCloseArea())
								ConOut("SU1 " + TMPSZX->ZX_NUM + " SUBSTITUIDA*")
							EndIf
						Endif
						SE1->(dbCloseArea())
						SC5->(dbCloseArea())
						SZ1->(dbCloseArea()) 
						SF2->(dbCloseArea())
						T_SVA->(dbCloseArea())
					Else 
						DbSelectArea("SZX") // Atualiza SZX com a Fatura gerada
						DbSetOrder(2) // Filial + Prefixo + Num + Parcela
						If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
							while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
								RecLock("SZX",.F.)
									SZX->ZX_ENVIADO := "3"
									SZX->ZX_LINKBOL := 'TITULO NAO ENCONTRADO NA SF2'
									SZX->ZX_LINKNOT := 'TITULO NAO ENCONTRADO NA SF2'
								MsUnLock()
								SZX->(dbskip())
							EndDo
							SZX->(dbCloseArea())
							SF2->(dbCloseArea())
						EndIf
					EndIf
				Else 
					DbSelectArea("SZX") // Atualiza SZX como erro para não dar errorlog
					DbSetOrder(2) // Filial + Prefixo + Num + Parcela
					If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
						while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
							RecLock("SZX",.F.)
								SZX->ZX_ENVIADO := "3"
								SZX->ZX_LINKNOT := 'TITULO NAO ENCONTRADO NA SE1'
								SZX->ZX_LINKFAT := 'TITULO NAO ENCONTRADO NA SE1'
							MsUnLock()
							SZX->(dbskip())
						EndDo
						SZX->(dbCloseArea())
						SE1->(dbCloseArea())
						SZ1->(dbCloseArea()) 
						SF2->(dbCloseArea())
					EndIf 	
				EndIf
			ElseIf TMPSZX->ZX_PREFIXO == 'BOL' // Envio de documentos para PRE
				lOK := .F.
				IIF( Select('T_BOL')  !=0, T_BOL->(DbCLoseArea()  ), ) // Busca o pedido enviado pelo CRM  após o pagamento do cliente
				cQuery := "SELECT C5_PREFPED, C5_NOTA, F2_NFELETR FROM " + RetSqlName("SC5") + " C5 INNER JOIN "
				cQuery += RetSqlName("SF2") + " F2  ON C5_NOTA = F2_DOC WHERE C5.C5_ZENCHVU = '"+AllTrim(TMPSZX->ZX_NUM)+"' "
				cQuery += "AND C5.D_E_L_E_T_ <> '*' AND F2.D_E_L_E_T_ <> '*' AND F2.F2_SERIE IN ('SVA','RSP') AND F2.F2_DUPL = ''"
				cQuery += "ORDER BY CASE C5_PREFPED WHEN 'RSP' THEN 0 ELSE 999 END"
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_BOL", .T., .T. )

				While T_BOL->(!EOF())	
					aadd(aPedBol,{T_BOL->C5_PREFPED,T_BOL->C5_NOTA,AllTrim(T_BOL->F2_NFELETR)})
					T_BOL->(dbskip())
				EndDo

				For nJ := 1 to Len(aPedBol)
					If Len(aPedBol) >= 2 
						If aPedBol[nJ][1] == 'RSP' // Gera os documentos para a parte RSP do PRE
							If !Empty(aPedBol[nJ][3]) // Envia boleto somente após a transmissão da RSP
								cNota	:= U_NOTASERV( aPedBol[nJ][2], aPedBol[nJ][1], .T. ) // Gerando NFSe
								cNota	:= 'https://protheus-connector.zenvia.com/wsfatura/notas/' + cNota + ".pdf"
								ConOut(cNota)

								cXml	:= U_GERAXMLNFSE(aPedBol[nJ][2], aPedBol[nJ][1], .T. ) // Gerando arquivo XML
								cXml	:= 'https://protheus-connector.zenvia.com/wsfatura/xml/' + cXml + ".xml" 
								ConOut(cXml) 
							EndIf 
						ElseIf aPedBol[nJ][1] == 'SVA'
							cFatura := U_FATZENVIA(.T., aPedBol[nJ][2], aPedBol[nJ][1], '01')
							cFatura := 'https://protheus-connector.zenvia.com/wsfatura/faturas/' + cFatura + ".pdf" 
							ConOut(cFatura)
							IIF(!Empty(cXml),lOK := .T., lOK := .F.)
						EndIf
					Else 
						cFatura := U_FATZENVIA(.T., aPedBol[nJ][2], aPedBol[nJ][1], '01')
						cFatura := 'https://protheus-connector.zenvia.com/wsfatura/faturas/' + cFatura + ".pdf" 
						ConOut(cFatura)
						lOK := .T.
					EndIf 
				Next nJ 

				dbSelectArea("SE1") // Atualiza os arquivos da SE1
				dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
				If dbSeek( xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA )
					RecLock("SE1",.F.)
						SE1->E1_LINKXML	:= cXml
						SE1->E1_LINKNOT	:= cNota
                		SE1->E1_LINKFAT := cFatura
			    	MsUnLock()

					If lOK 
						oArquivos := detectarPagamentoCRM():new(TMPSZX->ZX_NUM     ,;
																TMPSZX->ZX_PREFIXO ,;
																TMPSZX->ZX_ZENCTRO ,;
																SE1->E1_VENCTO     ,;
																Val(TMPSZX->ZX_NUM),;
																.F.	               ,;
																SE1->E1_VALOR      ,;
																""				   ,;
																cFatura            ,;
																cNota              ,;
																cXml)
						oArquivos:buscarFaturas()
						lOK := oArquivos:montarJson(oArquivos:aFaturas)
						freeobj(oArquivos)
							
						If lOK
							DbSelectArea("SZX")
							DbSetOrder(2) // Filial + Prefixo + Num + Parcela
							If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA )
								while (! SZX->(eof())) .and. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA
									RecLock("SZX",.F.)
										SZX->ZX_ENVIADO := "1"
										SZX->ZX_LINKBOL := SE1->E1_LINKBOL
										SZX->ZX_LINKNOT := cNota
										SZX->ZX_LINKXML := cXml
            				    	    SZX->ZX_LINKFAT := cFatura
									MsUnLock()
									SZX->(dbskip())	
								EndDo
								SZX->(dbCloseArea())
							EndIf 
						EndIf
					EndIf 
					SE1->(dbCloseArea())
				Else 
					DbSelectArea("SZX") // Atualiza SZX como erro para não dar errorlog
					DbSetOrder(2) // Filial + Prefixo + Num + Parcela
					If dbseek(xFilial("SE1") + TMPSZX->ZX_PREFIXO + TMPSZX->ZX_NUM + TMPSZX->ZX_PARCELA)
						while (! SZX->(eof())) .and. SZX->ZX_PREFIXO == TMPSZX->ZX_PREFIXO .AND. SZX->ZX_NUM == TMPSZX->ZX_NUM .AND. SZX->ZX_PARCELA == TMPSZX->ZX_PARCELA 
							RecLock("SZX",.F.)
								SZX->ZX_ENVIADO := "3"
								SZX->ZX_LINKFAT := 'TITULO NAO ENCONTRADO NA SE1'
								SZX->ZX_LINKXML := 'TITULO NAO ENCONTRADO NA SE1'
								SZX->ZX_LINKNOT := 'TITULO NAO ENCONTRADO NA SE1'
								SZX->ZX_LINKFAT := 'TITULO NAO ENCONTRADO NA SE1'
							MsUnLock()
							SZX->(dbskip())
						EndDo
						SZX->(dbCloseArea())
					EndIf 
				EndIf 
				T_BOL->(dbCloseArea())
			EndIf 
			ConOut(Replicate('=',40))
			TMPSZX->(dbskip())
		EndDo	
		TMPSZX->(dbCloseArea())
	Next nI
	RpcClearEnv()
Return		
