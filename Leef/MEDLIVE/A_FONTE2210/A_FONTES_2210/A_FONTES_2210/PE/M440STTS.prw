#Include 'Protheus.ch'

/*/{Protheus.doc} M440STTS
Este ponto de entrada é executado após o fechamento da transação de liberação do pedido de venda
(manual).
@author Everson da Costa Almeida
@since 17/10/2016
@version 1.0
@return nil, nulo
/*/
User Function M440STTS()
	Local aArea := GetArea() 
	Local cPedido := SC5->C5_NUM
	Local cItem := ""
	Local lEstorna := .F.
	Local cItens := ""
	Local nTotal := 0
	Local cMsg := ""
	Local aDados := {}
	SC9->( dbSetOrder( 1 ) )
	
	SC6->( dbSetOrder( 1 ) )
	SC6->( MsSeek( xFilial( "SC6" ) + cPedido ) )
	
	While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + cPedido
		if GetMV("FB_ATTRACK") == "S"
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Liberacao de Pedido", CUSERNAME, dDatabase, time() })
		endif
		cItem := SC6->C6_ITEM
		
		//caso não encontre o item com liberação
		If !SC9->( MsSeek( xFilial( "SC9" ) + cPedido + cItem ) )
		
			If Empty( cItens )
			
				cItens := SC6->C6_ITEM
			
			Else
			
				cItens += " | " + SC6->C6_ITEM
			
			Endif
		
		//se encontrar o item liberado, verifico se o item foi liberado totalmente somando os itens na SC9
		Else
			
			nTotal := 0
			
			SC9->( MsSeek( xFilial( "SC9" ) + cPedido ) )
			While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + cPedido
				
				If SC9->( C9_PEDIDO + C9_ITEM ) ==  cPedido + cItem
				
					nTotal += SC9->C9_QTDLIB
				
				Endif
			
				SC9->( dbSkip() )
			
			End
			
			If nTotal <> SC6->C6_QTDVEN

				If Empty( cItens )
				
					cItens := SC6->C6_ITEM
				
				Else
				
					cItens += " | " + SC6->C6_ITEM
				
				Endif
			
			Endif
		
		Endif
	
		SC6->( dbSkip() )
	
	End
	if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
		u_FB212FAT(aDados)
	endif
		
	If !Empty( cItens )
		cMsg += "O Pedido de venda não liberou todos os itens com sucesso: " + cItens + CRLF
		cMsg += "***Contate Suporte para mais informações!***" + CRLF
		cMsg += "Deseja Estornar o Pedido?"
		
		If IsBlind() //se for rotina sem interface Protheus
		
			SC9->( MsSeek( xFilial( "SC9" ) + cPedido ) )
			While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + cPedido
				
				SC9->( A460Estorna() )
				
				SC9->( dbSkip() )
			
			End
			
			// se vier de algum desses pontos de entrada, e for rotina automática deverá retornar .F. para não permitir liberar o pedido 
			// já que não validou todos os itens contra SC9
			If FWIsInCallStack( "U_CN120PDM" ) .OR. FWIsInCallStack( "U_TMKVFIM" )
			 	
				Return .F.
		
			Endif
		
		Endif
		
		If .T. //MsgYesNo( cMsg, "Atenção!!!" )
		
			SC9->( MsSeek( xFilial( "SC9" ) + cPedido ) )
			While !SC9->( EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + cPedido
				
				SC9->( A460Estorna() )
				
				SC9->( dbSkip() )
			
			End

			// se vier de algum desses pontos de entrada, deverá retornar .F. para não permitir liberar o pedido 
			// já que não validou todos os itens contra SC9
			If FWIsInCallStack( "U_CN120PDM" ) .OR. FWIsInCallStack( "U_TMKVFIM" )
			 	
				Return .F.
		
			Endif
		
		Else
		
			Return .T.
					
		Endif
	
	Else
	
		If FWIsInCallStack( "U_CN120PDM" ) .OR. FWIsInCallStack( "U_TMKVFIM" )
		 	
			Return .T.
	
		Endif
	
	Endif

	RestArea( aArea )
Return
