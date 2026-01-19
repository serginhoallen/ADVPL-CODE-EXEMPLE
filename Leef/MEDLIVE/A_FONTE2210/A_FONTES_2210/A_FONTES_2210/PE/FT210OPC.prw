#Include 'Protheus.ch'

/*/{Protheus.doc} FT210OPC
Este ponto de entrada é executado apos a confirmação da liberação do pedido de venda por regra e antes do inicio da transação.
Seu objetivo é permitir a interrupção do processo, mesmo com a confirmação do usuário.

Usaremos esse PE para informar ao usuário que o pedido contem itens com quantidade superior ao saldo.
@author everson.totvs
@since 23/02/2017
@version 1.0
@return nOpc, Retorno 1 para confirmar a continuidade do processo ou valor diferente de 1 para interromper.
@obs
	[Everson 13/03/2017] Adicionado condição de que somente para Pedidos gerados por CallCenter é que sofrerão a validação. **Empty( SC5->C5_MDCONTR )
/*/
User Function FT210OPC()
	Local nOpc := PARAMIXB[1]
	Local aArea := GetArea()
	Local nSaldo := 0
	
	//Conforme solicitação da Luana e confirmação do Fábio, devo remover essa validação
	//esto somente colocando o comando abaixo para manter a rotina útil caso necessário
	Return nOpc
	
	If nOpc <> 1
	
		RestArea( aArea )
	
		Return nOpc
	
	Endif
	
	SB2->( dbSetOrder( 1 ) )
	SB1->( dbSetOrder( 1 ) )
	SC6->( dbSetOrder( 1 ) )
	SF4->( dbSetOrder( 1 ) )
	
	If Empty( SC5->C5_MDCONTR ) //não oriundo de contratos
	
		If SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
			
			While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM
			
				If SF4->( MsSeek( xFilial( "SF4" ) + SC6->C6_TES ) )
				
					If AllTrim( SF4->F4_ESTOQUE ) == "S"
						SB2->( MsSeek( xFilial( "SB2" ) + SC6->( C6_PRODUTO + C6_LOCAL ) ) )
				
						nSaldo := SaldoSB2()
				
						If nSaldo < SC6->C6_QTDVEN .and. empty(SC6->C6_RESERVA)
					
							nOpc := 0
					
							MsgInfo( "Atenção! O item: " + SC6->C6_ITEM + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." , "Atenção!")
					
							Exit
				
						Endif
				
					Endif
				
				Endif
				
				SC6->( dbSkip() )
				
			End
	
		Endif
	
	Endif

	RestArea( aArea )

Return nOpc

