#Include 'Protheus.ch'

User Function FB902COM( cCampo )
	Local cRet := "" 
	
	If AllTrim( cCampo ) == "D1_MCODFAB"
		dbSelectArea( "SA5" )
		SA5->( dbSetOrder( 1 ) )
		
		If SA5->( MsSeek( XFILIAL( "SA5" ) + SF1->F1_FORNECE + SF1->F1_LOJA + GDFIELDGET( "D1_COD", LEN(ACOLS) ) ) )

			cRet := SA5->A5_CODPRF
		
		Endif		
			
	ElseIf AllTrim( cCampo ) == "D1_DESPROD"
	
		cRet := FBUSCACPO( "SB1", 1, XFILIAL( "SB1" ) + GDFIELDGET( "D1_COD", LEN(ACOLS) ), "B1_DESC")

	Endif
	
Return cRet

