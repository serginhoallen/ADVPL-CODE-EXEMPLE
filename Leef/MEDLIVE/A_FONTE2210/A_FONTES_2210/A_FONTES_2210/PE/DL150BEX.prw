#Include 'Protheus.ch'
#Include 'TopConn.ch'

/*/{Protheus.doc} DL150BEX
Localizado antes da execução ou estorno de uma ou mais ordens de serviço do WMS, apenas quando estas ordens de serviço são executadas manualmente pela rotina de Execução de Serviços. 
Caso o retorno deste ponto de entrada seja falso, o processo é interrompido e não será executado.
@author Everson da Costa Almeida
@since 22/02/2017
@version 1.0
@return lRet, Valida a marcação do item
@obs
/*/

User Function DL150BEX()
	Local aArea := GetArea()
	Local nOpcao := PARAMIXB[1]
	Local cQuery := ""

	If nOpcao == 1 //execução
		
		If Select( "_DCF" ) <> 0
		
			dbSelectArea( "_DCF" )
			_DCF->( dbCloseArea() )
		
		Endif

		cQuery += " SELECT " + CRLF
		cQuery += " 	DCF.DCF_DOCTO " + CRLF
		cQuery += " FROM  " + CRLF
		cQuery += " 	DCF010 DCF " + CRLF
		cQuery += " WHERE " + CRLF
		cQuery += " 	DCF.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND DCF.DCF_FILIAL = '" + xFilial( "DCF" ) + "' " + CRLF
		cQuery += " 	AND DCF.DCF_OK = '" + oBrowse:cMark + "' " + CRLF

		TcQuery cQuery New Alias "_DCF"
		
		
		DCF->( dbOrderNickName( "IDDCF" ) )
		SC9->( dbSetOrder( 1 ) )
		SC5->( dbSetOrder( 1 ) )
		
		_DCF->( dbGoTop() )
		While !_DCF->( EOF() )
	
			If SC9->( MsSeek( xFilial( "SC9" ) + AllTrim( _DCF->DCF_DOCTO ) ) )
		
				While SC9->( !EOF() ) .AND. SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial( "SC9" ) + AllTrim( _DCF->DCF_DOCTO )
					
					//verifico se o pedido é oriundo de contrato, assim não deverá fazer a validação para esse pedido
					If SC5->( MsSeek( xFilial( "SC5" ) +  AllTrim( _DCF->DCF_DOCTO ) ) )
					
						If !Empty( SC5->C5_MDCONTR )
						
							Exit //sai do laço da SC9, porem continua no laço do retorno da consulta SQL
						
						Endif
					
					Endif
			
					If !DCF->( MsSeek( xFilial( "DCF" ) + SC9->C9_IDDCF ) )
			
						MsgStop( "Atenção! Existem itens pendentes desse pedido e não constam no WMS. Pedido nº:" + _DCF->DCF_DOCTO + "", "Atenção!" )
			
						Return .F.
					
					ElseIf DCF->( MsSeek( xFilial( "DCF" ) + SC9->C9_IDDCF ) )
					
						//If SC9->C9_QTDLIB <> DCF->DCF_QUANT
						
							//MsgStop( "Atenção! Existem itens desse pedido que estão com quantidades divergentes ao item que foi liberado. Pedido nº:" + _DCF->DCF_DOCTO + "", "Atenção!" )
				
							//Return .F.							
						
						//Endif
				
					Endif
		
					SC9->( dbSkip() )
			 
				End
		
			Endif
			
			_DCF->( dbSkip() )
		
		End
		
		_DCF->( dbCloseArea() )
	
	Endif
	
	RestArea( aArea )

Return .T.

