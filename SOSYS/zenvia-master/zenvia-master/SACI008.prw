#INCLUDE "TOTVS.CH"
#DEFINE  ALTERACAO  .F.

User function SACI008()
Local cMotBaixa

	SE1->( RecLock( "SE1", ALTERACAO ) )
	SE1->E1_ZENMTBX := SE5->E5_MOTBX
	SE1->( MsUnLock() )
	
Return 
