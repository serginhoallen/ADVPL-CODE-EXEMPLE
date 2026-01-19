#INCLUDE "TOTVS.CH"
#DEFINE ALTERACAO  .F.

User Function F280ORI()
Local aArea := GetArea()

//	If !( SE1->( E1_FATPREF + E1_FATURA + E1_TIPOFAT ) == SE1->( E1_PREFIXO + E1_NUM + E1_TIPO ) )
        // Alert( "F280ORI - " + SE1->( E1_PREFIXO + E1_NUM + E1_TIPO ) )
	SE1->( RecLock( "SE1" ), ALTERACAO )
	SE1->E1_ZENMTBX := IF( !( SE1->( E1_FATPREF + E1_FATURA + E1_TIPOFAT ) == SE1->( E1_PREFIXO + E1_NUM + E1_TIPO ) ), "FAT", "   " )
	SE1->E1_ZENFMRC := POSICIONE( "SZ1", 1, xFilial("SZ1") + SE1->( E1_ZENCTRO + E1_CLIENTE ), "SZ1->Z1_FORMPAG" )           
	SE1->( MsUnLock() )	
//	Endif

	RestArea( aArea )
Return
