#Include 'Protheus.ch'

/*/{Protheus.doc} FB909TMK
Rotina para validar quantidade da embalagem X saldo 
@author Everson da Costa Almeida
@since 20/02/2017
@version 1.0
@param cTabela, character, Nome da tabela envolvida na execução do gatilho
@return nQtd, Quantidade válida
/*/
User Function FB909TMK( cTabela )
	Local aArea := GetArea()
	Local nSaldo := 0
	Local nQtd := 0
	
	Default cTabela := ""
	
	If Empty( cTabela )
	
		Return 0
	
	Endif

	SB1->( dbSetOrder( 1 ) )
	SB2->( dbSetOrder( 1 ) )	
	
	If cTabela == "SUB"		
		
		If SB1->( MsSeek( xFilial( "SB1" ) + M->UB_PRODUTO ) )
			
			If SB2->( MsSeek( xFilial( "SB2" ) + SB1->B1_COD + SB1->B1_LOCPAD ) )
		
				nSaldo := SALDOSB2()
				
			Endif
		
		Endif
	
	ElseIf cTabela == "SC6"
		
		If SB1->( MsSeek( xFilial( "SB1" ) + M->C6_PRODUTO ) )

			If SB2->( MsSeek( xFilial( "SB2" ) + SB1->B1_COD + SB1->B1_LOCPAD ) )
		
				nSaldo := SALDOSB2()
				
			Endif
		
		Endif			
	
	Endif
	
	If !Empty( cTabela )
		
		If SB1->B1_QE > 0 //somente se o campo for maior que zero
		
			If nSaldo < SB1->B1_QE // se o saldo for menor que a quantidade mínima
	
				MsgStop( "Quantidade digitada possui saldo menor que a quantidade mínima de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" , "Atenção!!!" )
				
				nQtd := 0
			
			Else
			
				nQtd := SB1->B1_QE
			
			Endif
		
		Endif
		
	Endif
	
	RestArea( aArea )

Return nQtd

