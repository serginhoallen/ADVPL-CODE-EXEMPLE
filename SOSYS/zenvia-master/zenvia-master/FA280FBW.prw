#INCLUDE "TOTVS.CH"

User Function FA280FBW()
       
Local cRetorno  := ""
Local PAR01_BKP := MV_PAR01
Local PAR02_BKP := MV_PAR02

	Pergunte( "ZENFA460" ) 

	cRetorno := " .AND. E1_ZENCTRO = '"  + MV_PAR01  + "'" 

	// Filtra titulos marcado como bloqueado	                                  
	If MV_PAR02 == 1
		cRetorno += "  .AND. E1_ZENBLOQ <> '1' "
	Endif	
		                                                  
	Alert( cRetorno )
	
	// Restaura os MVPAR originais do Pergunte( "AFI460" )
    MV_PAR01 := PAR01_BKP
    MV_PAR02 := PAR02_BKP

Return cRetorno



