#INCLUDE "TOTVS.CH"
#DEFINE  ALTERACAO  .F.
                                               
User Function FA330BX()
Local aArea       := GetArea()
Local nQtdTitulos := Len( aTitulos )
Local nIndFor     := 1
Local Prefixo, Tipo, Numero, Parcela, Cliente, Loja

	For nIndFor = 1 to nQtdTitulos
		
		If aTitulos[ nIndFor, 8 ] == .T.
	                              
			Prefixo := aTitulos[ nIndFor, 1 ]
			Numero  := aTitulos[ nIndFor, 2 ]
			Parcela := aTitulos[ nIndFor, 3 ]
			Tipo    := aTitulos[ nIndFor, 4 ]
			Cliente := cCliente
			Loja    := aTitulos[ nIndFor, 5 ]
			
        	SE1->( dbSelectArea( "SE1" ) )
        	If SE1->( dbSeek( xFilial("SE1") + Prefixo + Numero + Parcela + Tipo + Cliente + Loja ) )
				SE1->( RecLock( "SE1", ALTERACAO ) )
				SE1->E1_ZENMTBX := "CMP"
				SE1->( MsUnlock() )				        	
        	Endif
		Endif	
	Next
	               
	// Alert( "FA330BX2" )

RestArea( aArea )

Return 

