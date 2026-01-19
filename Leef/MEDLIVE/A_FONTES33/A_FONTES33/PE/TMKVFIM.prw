#Include 'Protheus.ch'
#Include 'TMKDEF.ch'
/*/{Protheus.doc} TMKVFIM
Ponto de Entrada - Atualiza campos customizados CallCenter-PedidoVenda
Faz a liberação dos itens
Executa o Tracker de Pedido
@author Everson da Costa Almeida
@since 20/02/2017
@version 1.0
@param cTabela, character, Nome da tabela envolvida na execução do gatilho
@return nQtd, Quantidade válida
@obs 

/*/
User Function TMKVFIM()	
	Local nLucro := 0
	Local nSocial := 0
	Local aArea := GetArea()
	Local nQtdLib := 0
	Local aAreaC6 := {}
	Local lLiberou := .F.
	Local nQtdSC9 := 0
	Local cNumPCom := ""
	Local nValCred := 0
	Local lLiberOk := .F.
	Local lBlockCred := .F.
	Local lBlockEst := .F.
	Local cItem := ""
	If Val( SUA->UA_OPER ) == 1//FATURAMENTO - comentado pois o mesmo estava vindo como nulo
		
		//prennche campo do pedido de venda
		SA3->( dbSetOrder( 1 ) )
		SA1->( dbSetOrder( 1 ) )
		
		SA3->(DbSeek(xFilial('SA3') + SUA->UA_VEND))
		SA1->(DbSeek(xFilial('SA1') + SUA->(UA_CLIENTE + UA_LOJA)))
				
		If SC5->( DbSeek( xFilial( "SC5" ) + SUA->UA_NUMSC5 ) )

			RECLOCK("SC5",.F.)
			
			SC5->C5_MENNOTA := u_LimpaCE(SUA->UA_MENNOTA)   // Assis  10/11/22 16:30  - Chamado ->  63113
			SC5->C5_MENNOT1 := u_LimpaCE(SUA->UA_MENNOT1)   // Assis  10/11/22 16:30  - Chamado ->  63113
			SC5->C5_BANCO 	:= SUA->UA_NBANCO
			SC5->C5_NATUREZ := SUA->UA_NATUREZ
			SC5->C5_GERAWMS := SUA->UA_GERAWMS
			SC5->C5_MAVISO 	:= u_LimpaCE(SUA->UA_MAVISO)   // Assis  10/11/22 16:30  - Chamado ->  63113
			SC5->C5_VEND2 	:= SUA->UA_VEND2
			SC5->C5_COMIS2 	:= SUA->UA_COMIS2
			SC5->C5_MAVISOF	:= u_LimpaCE(SUA->UA_MAVISOF)   // Assis  10/11/22 16:30  - Chamado ->  63113
				//adicionado por alisson r teles em 28 de julho de 2015
			SC5->C5_MNVEND	:= SUA->UA_MVEND
			SC5->C5_MNOME   := SA1->A1_NOME
				//Adicionado por Nicolas V.Chinellato 30/12/2015
			SC5->C5_MFIDELI	:= SUA->UA_MFIDELI // Flag Pedido Fidelize
			SC5->C5_MPEDFID	:= SUA->UA_MPEDFID // Numero Pedido Fidelize
			SC5->C5_MSIGLAF	:= SUA->UA_MSIGLAF // Sigla do Cliente Fidelize
				//Adicionado por Everson 23/03/2016
			SC5->C5_MJUSFRT := SUA->UA_MJUSFRT
			SC5->C5_MMELFRT := SUA->UA_MMELFRT
			SC5->C5_MMELTRA := SUA->UA_MMELTRA
			SC5->C5_MSFRETE := SUA->UA_MSFRETE
				//Adicionado alisson para integracao TUDO FARMA Jan 09, 2017
			SC5->C5_MTUDOF := SUA->UA_MTUDOF
			SC5->C5_MPEDTD := SUA->UA_MPEDTD
				//Everson da Costa Almeida 14/03 - Forçando parametros para liberar/faturar o pedido por completo
			SC5->C5_TIPLIB := "2"
			
			
			SC5->( MsUnLock() )
		
			//Executa o Tracker de pedidos
			fTracker()

			SB1->( dbSetOrder(1) )
			SB2->( dbSetOrder(1) )
			SC9->( dbSetOrder(1) )
			SC6->( dbSetOrder(1) )
			SUB->( dbSetOrder( 3 ) )
			
			SC6->(DbSeek(xFilial("SC6") + SC5->C5_NUM ))
			While !SC6->(EOF()) .and. SC6->C6_FILIAL + SC6->C6_NUM == xFilial("SC6") + SC5->C5_NUM
				
				SUB->( DbSeek( xFilial( "SUB" ) + SC6->C6_NUM + SC6->C6_ITEM ) )
				
				RecLock("SC6",.F.)
				
				//SC6->C6_SERVIC  := SUB->UB_SERVIC	// Tipo de Serviço
				SC6->C6_ENDPAD  := SUB->UB_ENDPAD	// Endereço Destino
				SC6->C6_MPLUCRO := SUB->UB_MPLUCRO  // adicionado por Everson da Costa Almeida 06/07/2015
				SC6->C6_UNSVEN  := SUB->UB_UNSVEN
				SC6->C6_SEGUM  	:= SUB->UB_SEGUM
				SC6->C6_NUMPCOM	:= SUA->UA_NUMPCOM
				SC6->C6_PROMO	:= SUB->UB_PROMO //adicionado por Everson da Costa Almeida 10/05/2015
				
				SC6->(MsUnLock())
				
				aAreaC6 := SC6->(GetArea())
				
				nLucro  := U_FB904TMK( "MTA440C9", "1", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), SC5->C5_CLIENTE, SC5->C5_LOJACLI )
				nSocial := U_FB904TMK( "MTA440C9", "2", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), SC5->C5_CLIENTE, SC5->C5_LOJACLI )
				
				//antes de chamar essa rotina é necessário posicionar no registro da SC6
				U_FB210FAT( nLucro, nSocial,SUB->UB_MPERCS2)
				
				RestArea(aAreaC6)
			
				SC6->( dbSkip() )
			
			End
			
			U_FB206FAT( SC5->C5_NUM )//bloqueio de regra
			
			SUB->( dbSetOrder( 3 ) )
			
			If SC5->C5_BLQ <> "1" //bloqueio de regra
			
				SC6->(DbSeek(xFilial("SC6") + SC5->C5_NUM ))
				While !SC6->(EOF()) .and. SC6->C6_FILIAL + SC6->C6_NUM == xFilial("SC6") + SC5->C5_NUM
					
					SUB->( DbSeek( xFilial( "SUB" ) + SC6->C6_NUM + SC6->C6_ITEM ) )
					
					Begin Transaction
						
						RecLock("SC6",.F.)
						
						SC6->C6_QTDLIB  := SUB->UB_QUANT
						
						SC6->(MsUnLock())
					
					End Transaction
				
					SC6->( dbSkip() )
					
				End

				//libera por pedido
				lLiberOk := .F.
				Begin Transaction
					
					SC6->( MaAvLibPed(;
					SC5->C5_NUM,; //Numero do Pedido
					.F.,; //Liberacao Parcial
					.F.,; //Transfere Locais
					@lLiberOk,; //lLiberOk - flag que indentifica se foi liberado
					Nil,; //Registros a serem processados ( Default Todos )
					Nil,; //Code Block a ser avaliado na gravacao do SC9
					.T.,; //Indica se ha estorno de liberacao
					.T.,; //Indica se ha avaliacao de credito
					.T.,; //Indica se ha avaliacao de estoque
					@nValCred; //valor de credito liberado
					) )

				End Transaction
				
				//Atualiza o Flag do Pedido de Venda
				//não é necessário chamar a função MALIBEROK, já que o mesmo faz uma série de validações já realizadas acima e flegada no lLiberOK
				If lLiberOk

					RecLock("SC5")
					SC5->C5_LIBEROK := "S"
					SC5->( MsUnlock() )
					
					cItem := ""
					
					//mesmo liberado, não significa que passou pelas avaliações
					SC9->( dbSetOrder( 1 ) )
					If SC9->( DbSeek( xFilial( "SC9" ) + SC5->C5_NUM ) )
					
						While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + SC5->C5_NUM

//							"" - Liberado							
//							02 - Bloqueio de Estoque                        
//         					03 - Bloqueio Manual de Estoque
//							10 - Significa FATURADO
							
							If !( Empty( SC9->C9_BLEST ) .OR. AllTrim( SC9->C9_BLEST ) == "10" ) //!Empty( SC9->C9_BLEST )
							
								cItem += "|" + SC9->C9_ITEM
							
								lBlockEst := .T.
							
							Endif
							
							
//							"" – Liberado
//							01 – Bloqueio de Credito por Valor
//							02 – Por Estoque – MV_BLQCRED = T
//							04 – Vencto do Limite de Credito
//							05 – Bloqueio de Credito por Estorno
//							06 – Bloqueio de Credito por Risco
//							09 – Rejeicao de Credito
//							10 – Faturado							
							If !( Empty( SC9->C9_BLCRED ) .OR. AllTrim( SC9->C9_BLCRED ) == "10" ) //!Empty( SC9->C9_BLCRED )
																
								lBlockCred := .T.
							
							Endif
							
							SC9->( dbSkip() )
							
						End
					
					Endif
					
					If lBlockEst
					
						MsgInfo( "Atenção! O Pedido:" + SC5->C5_NUM + cItem + " contem bloqueio de @ ESTOQUE @. " + CRLF + " Toda LIBERAÇÃO será ESTORNADA" , "Atenção!")

						SC9->( dbSetOrder( 1 ) )
						If SC9->( DbSeek( xFilial( "SC9" ) + SC5->C5_NUM ) )
						
							While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + SC5->C5_NUM
							
								SC9->(a460Estorna())
								
								SC9->( dbSkip() )
								
							End
						
						Endif
						
						RecLock( "SC5", .F. )
		     	
							SC5->C5_LIBEROK := ""
		     	
						SC5->( MsUnlock() )
					
					ElseIf lBlockCred
					
						MsgInfo( "Atenção! O Pedido:" + SC5->C5_NUM + " contem bloqueio de $ CREDITO $. Solicite liberação para gerar documento de saída." , "Atenção!")
					
					Endif
				
				Else //qualquer alteração aqui, replicar para o IF acima.
					
					cItem := ""					
					
					SC9->( dbSetOrder( 1 ) )
					If SC9->( DbSeek( xFilial( "SC9" ) + SC5->C5_NUM ) )
					
						While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + SC5->C5_NUM
						
							If !Empty( SC9->C9_BLEST )
							
								cItem += "|" + SC9->C9_ITEM
								
								lBlockEst := .T.
							
							Endif
							
							If !Empty( SC9->C9_BLCRED )
							
								lBlockCred := .T.
							
							Endif
							
							SC9->( dbSkip() )
							
						End
					
					Endif
					
					If lBlockEst
					
						MsgInfo( "Atenção! O Pedido:" + SC5->C5_NUM + "(" + cItem + ") contem bloqueio de @ ESTOQUE @. Toda LIBERAÇÃO será ESTORNADA" , "Atenção!")

						SC9->( dbSetOrder( 1 ) )
						If SC9->( DbSeek( xFilial( "SC9" ) + SC5->C5_NUM ) )
						
							While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + SC5->C5_NUM
							
								SC9->(a460Estorna())
								
								SC9->( dbSkip() )
								
							End
						
						Endif
						
						RecLock( "SC5", .F. )
		     	
							SC5->C5_LIBEROK := ""
		     	
						SC5->( MsUnlock() )
					
					
					ElseIf lBlockCred
					
						MsgInfo( "Atenção! O Pedido:" + SC5->C5_NUM + " contem bloqueio de $ CREDITO $. Solicite liberação para gerar documento de saída." , "Atenção!")
					
					Endif
										
				Endif
			
			Endif
		
		EndIf

		If SC5->C5_MFIDELI == "S"
			
			U_FB102EDI( SC5->C5_FILIAL, SC5->C5_NUM)
			
		EndIf
		
		// -- gera arquivo de retorno para a tudo farma
		If SC5->C5_MTUDOF == "S"
		
			U_FB103EDI( SC5->C5_FILIAL, SC5->C5_NUM)
		
		Endif
	 
	EndIf
	
	MsUnLockAll()
	
	RestArea(aArea)

Return


/*/{Protheus.doc} TMKVFIM
Prepara a execução do Tracker do Pedido de Venda
@author Everson da Costa Almeida
@since 20/02/2017
@version 1.0
@return nQtd, Quantidade válida
@obs 

/*/
Static function fTracker()
	Local aDados := {}

	if GetMV("FB_ATTRACK") == "S"
		//Se for inclusao
		SC6->( dbSetOrder( 1 ) )
		SC6->( DbSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
		
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM
		
			
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Inclusao Pedido CallCenter", CUSERNAME, dDatabase, time() })
			SC6->(Dbskip())
		enddo
	

		if Len(aDados) > 0 .AND. ExistBlock("FB212FAT" )
			u_ (aDados)
		endif
	endif
Return
