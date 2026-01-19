#Include 'Protheus.ch'

/*/{Protheus.doc} MTA456P
Ponto de entrada disparado na rotina FATURAMENTO > ATUALIZAÇÕES > PEDIDOS > LIEBRAÇAO CRED/EST > MANUAL
No momento em que se clica em qualquer um dos botões que segue de um pedido que ainda não foi liberado:  Lib. Todos  / Rejeita / OK / Cancelar.
@type function
@author Everson da Costa Almeida
@since 08/03/2017
@version 1.0
@return lRet, lógico informando a validação
@obs
	[Everson 13/03/2017] Adicionado condição de que somente para Pedidos gerados por CallCenter é que sofrerão a validação. **Empty( SC5->C5_MDCONTR )
/*/
User Function MTA456P()
	Local nOpc := PARAMIXB[1]
	Local aArea := GetArea()
	Local nSaldo := 0

	
	
		//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
	if SuperGetMV("MV_SPARK",.F.)

		U_PE_mta440c9() // integração SPARK
	endif

	If nOpc <> 4 //Lib. Todos
		
		RestArea( aArea )
		
		fTracker()
	
		Return .T.
	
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
				
						nSaldo := SaldoSB2( , .T. , )
				
						If nSaldo < SC6->C6_QTDVEN .and. empty(SC6->C6_RESERVA)
					
							MsgInfo( "Atenção! O item: " + SC6->C6_ITEM + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." , "Atenção!")
					
							RestArea( aArea )
				
							Return .F.
						
						Endif
				
					Endif
				
				Endif
				
				SC6->( dbSkip() )
				
			End
	
		Endif
	
	Endif

	fTracker()

	RestArea( aArea )

Return .T.



Static function fTracker()
	Local aDados := {}

	if GetMV("FB_ATTRACK") == "S"
	
		dbselectarea("SC5")
		SC5->(dbSetOrder(1))
		SC5->( MsSeek(xFilial("SC5") + SC9->C9_PEDIDO) )
			
		dbselectarea("SC6")
		SC6->(dbSetOrder(1))
		SC6->( MsSeek(xFilial("SC6") + SC9->C9_PEDIDO ) )
		While !SC6->(EoF()) .AND. xFilial("SC6") +  SC9->C9_PEDIDO  == SC6->(C6_FILIAL+C6_NUM)
			aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Analise de Credito do Pedido", CUSERNAME, dDatabase, time() })
			SC6->(dbSkip())
		EndDo
		
		if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
			u_FB212FAT(aDados)
		endif
	endif

return
