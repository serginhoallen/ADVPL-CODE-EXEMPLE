#Include 'Protheus.ch'
#Include 'Totvs.ch'

User Function TK271END()
	Local aBonus := {}
	Local nI := 0
	Local cProdBonus := ""
	Local cCodigo := ""
	Local cNum := SUA->UA_NUM
	Local aArea := GetArea()
	Local nQuantLib := 0
	
	dbSelectArea( "SUB" )
	SUB->( dbSetOrder( 1 ) )
	
	dbSelectArea( "ACQ" )
	ACQ->( dbSetOrder( 1 ) )

	dbSelectArea( "ACR" )
	ACR->( dbSetOrder( 1 ) )
	
	nPosQtd := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_QUANT" } )
	nPosProd := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_PRODUTO" } )
	nPosTES := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_TES" } )
	
	If nPosQtd > 0 .AND. nPosProd > 0 .AND. nPosTES > 0
	
		aBonus:= FtRgrBonus( aCols, { nPosProd, nPosQtd, nPosTES }, SUA->UA_CLIENTE, SUA->UA_LOJA, SUA->UA_TABELA, SUA->UA_CONDPG, NIL, NIL )
		
		//U_ShowArray( aBonus )
		If Len( aBonus ) > 0
			For nI := 1 To Len( aBonus )
		
				cProdBonus := aBonus[nI][1]
				cCodigo := aBonus[nI][4]
			
				If ACR->( MsSeek( xFilial( "ACR" ) + cCodigo ) )
			
					While !ACR->( EOF() ) .AND. ACR->( ACR_FILIAL + ACR_CODREG ) == xFilial( "ACR" ) + cCodigo
				
						If SUB->( MsSeek( xFilial( "SUB" ) + cNum ) )
					
							While !SUB->( EOF() ) .AND. SUB->( UB_FILIAL + UB_NUM ) == xFilial( "SUB" ) + cNum
							
								If SUB->UB_PRODUTO == ACR->ACR_CODPRO
								
								//nQuantLib := SUB->UB_MQTDLIB
									nQuantLib := SUB->UB_QUANT
								
									Exit
								
								Endif
						
								SUB->( dbSkip() )
						
							End
					
						Endif
	
						If SUB->( MsSeek( xFilial( "SUB" ) + cNum ) )
					
							While !SUB->( EOF() ) .AND. SUB->( UB_FILIAL + UB_NUM ) == xFilial( "SUB" ) + cNum
							
								If SUB->UB_PRODUTO == cProdBonus
								
									RecLock( "SUB", .F. )
								
									//SUB->UB_MQTDLIB := nQuantLib
									SUB->UB_QUANT := nQuantLib
									
									SUB->( MsUnlock() )
								
									Exit
								
								Endif
						
								SUB->( dbSkip() )
						
							End
					
						Endif
				
						ACR->( dbSkip() )
				
					End
			
				Endif
				
			Next nI
		
		Endif
		
	Endif	

	RestArea( aArea )
	
Return

