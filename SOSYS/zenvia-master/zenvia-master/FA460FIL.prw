#INCLUDE "TOTVS.CH"

User Function FA460FIL()
Local cRetorno  := ""
Local PAR01_BKP := MV_PAR01
Local PAR02_BKP := MV_PAR02
Local PAR03_BKP := MV_PAR03

Public  cSZ1Cli := cCliente
Public  cCliSZ1 := cCliente

	Pergunte( "ZENFA460", .T., " Customização ", .F. ) 

	cRetorno := " AND E1_ZENCTRO = '"  + MV_PAR01  + "'" 

	// Filtra titulos marcado como bloqueado	                                  
	//If MV_PAR02 == 1

		//cRetorno += " AND E1_ZENBLOQ <> '1' 
	//Endif	

	//Alert( cValToChar( MV_PAR02 ) + " " + cValToChar( MV_PAR03 ) )

	// Somente contratos GESSEP		                 
	//If subs( SE1->E1_ZENCTRO, 1, 2 ) == "CK"  
		If MV_PAR02 == 2
	
			cRetorno += " AND E1_PREFIXO = 'GES' "	
		Else
			
			cRetorno += " AND E1_PREFIXO <> 'GES' "	
		Endif
	//Endif
			                 
	cRetorno += " AND E1_ZENBLOQ <> '1' "  

	//Alert( cRetorno )
		
	MemoWrite( "\Temp\FA460FIL.SQL", cRetorno )
			                                                  
	// Alert( cRetorno )
	
	// Restaura os MVPAR originais do Pergunte( "AFI460" )
    MV_PAR01 := PAR01_BKP
    MV_PAR02 := PAR02_BKP
    MV_PAR03 := PAR03_BKP

Return cRetorno


