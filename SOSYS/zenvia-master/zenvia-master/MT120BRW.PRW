#INCLUDE "TOTVS.CH"
#DEFINE  ALTERACAO  .F.

User function MT120BRW()

aAdd(aRotina, { OemToAnsi( "Ajusta Nível de Aprovação" ), "U_AJUSCR()", 0 , 2} )

Return


User Function AJUSCR()
Local aArea   := GetArea()
Local cTipo   := "PC"
Local cPedido := SC7->C7_NUM
Local lAchou1 := lAchou2 := .F.

Local lResid  := .F.
Local cAlias  := "SCR"
Local nReg    := SCR->( Recno() )
Local nOpcx   := 2

	SCR->( dbSelectArea( "SCR" ) )
	SCR->( dbSetOrder( 1 ) )
	
	lAchou1 := SCR->( dbSeek( SCR->(FwFilial()) + cTipo + cPedido ) )
	lAchou2 := SCR->( dbSeek( xFilial("SCR")    + cTipo + cPedido ) )
	 
	If lAchou1  .or.  lAchou2  // SCR->( dbSeek( SCR->(FwFilial()) + cTipo + cPedido ) )
	
		do While SCR->( !Eof() ) .and. 	SCR->(xFilial("SCR")) == SCR->( CR_FILIAL ) .and. cTipo == SCR->CR_TIPO .and. cPedido == Alltrim( SCR->CR_NUM )
			If SCR->CR_STATUS == "01"
				ConOut( SCR->( CR_TIPO + " " + CR_NUM + CR_NIVEL + " " + CR_STATUS ) ) 
				SCR->( RecLock( "SCR", ALTERACAO ) )
				SCR->CR_STATUS := "02"
				SCR->( MsUnLock( "SCR" ) )
				ConOut( SCR->( CR_TIPO + " " + CR_NUM + CR_NIVEL + " " + CR_STATUS ) ) 
		    Endif
			SCR->( dbSkip() )
		Enddo
	Endif
	
	Alert( " Nivel no pedido alterado com sucesso! " )
	
	// a120Posic( cAlias, nReg, nOpcx, Iif( SC7->C7_TIPO == 1, "PC", "AE" ), .F., lResid ) 

RestArea( aArea )

Return .T.


