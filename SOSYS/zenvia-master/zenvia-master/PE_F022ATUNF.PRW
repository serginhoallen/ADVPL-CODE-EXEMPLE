#INCLUDE "TOTVS.CH"
#DEFINE ALTERACAO  .F.
#DEFINE PRE_PAGO  "2"

User Function F022ATUNF()

Local cProtocolo := PARAMIXB[3]

Local aArea        := GetArea()
Local aAreaSE1     := SE1->( GetArea() )
Local cModalidade  := POSICIONE( "SZ1", 1, xFilial("SZ1") + SF2->( F2_ZENCTRO + F2_CLIENTE ), "SZ1->Z1_MODALID" )
Local cChaveSC5    := SF3->( F3_NFISCAL + F3_SERIE )   // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
Local nOrdemIndice := 9
Local cAliasSZ1    := GetNextAlias()
Local cAliasSF3    := GetNextAlias()
Local cQuery       := ""
Local cContrato    := space( GetSx3Cache( "Z1_CODIGO"  , "X3_TAMANHO" ) )
Local cCliente     := space( GetSx3Cache( "Z1_CLIENTE" , "X3_TAMANHO" ) )
Local cNroNFEAut   := space( GetSx3Cache( "F3_NFELETR" , "X3_TAMANHO" ) )  // TamSX3( "F3_NFELETR" )[01] // http://tdn.totvs.com/pages/releaseview.action?pageId=6815033
Local cChvUniSF2   := replicate( "X", 10 )
Local cNroPedido   := "XXXXXX" 
Local cDELETADO    := IF( AllTrim( SF3->F3_CODRET ) == "111", " ", "*" )

//MsgAlert("Chamou! F022ATUNF")
ConOut("===================  F022ATUNF  ==================")
// Atualiza SF2
if Empty(SF3->F3_DTCANC)
	RECLOCK( "SF2", .F. )
	  SF2->F2_EMINFE := date()
	  SF2->F2_HORNFE := time()
	MSUNLOCK() // Destrava o registro
EndIf

RECLOCK( "SF3", .F. )
	SF3->F3_EMINFE := date()
	SF3->F3_HORNFE := time()
MSUNLOCK() // Destrava o registro

RECLOCK( "SFT", .F. )
	SFT->FT_EMINFE := date()
	SFT->FT_HORNFE := time()
MSUNLOCK() // Destrava o registro

	//QOut( "---->>>> " + " Entrei no F022ATUNF " )	 
	
	// Poderia fazer uma  query  unica  com  SC5, SF2 e SF3  e ir direto pro SE1 pela ChaveUnica
                                
	// Luciano Silva de Souza - 07/02/2017 - https://redmine.zenvia360.com/issues/17522
	// PRE-PAGO  não  agrupo  pedidos de venda, onde o pedido vai no ITEM.
	cQuery := " SELECT F2_ZENCTRO, F2_CLIENTE, F2_ZENCHVU, D2_PEDIDO  "
	cQuery += "   FROM " + RetSQLName("SF2") + " SF2, " + RetSQLName("SD2") + " SD2"
	cQuery += "  WHERE SD2.D2_FILIAL  = SF2.F2_FILIAL AND SD2.D2_DOC = SF2.F2_DOC AND SF2.F2_SERIE = SD2.D2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE AND SD2.D2_LOJA = SF2.F2_LOJA "
	cQuery += "    AND SF2.F2_FILIAL  = '" + SF3->F3_FILIAL  + "'"
	cQuery += "    AND SF2.F2_DOC     = '" + SF3->F3_NFISCAL + "'"
	cQuery += "    AND SF2.F2_SERIE   = '" + SF3->F3_SERIE   + "'"
	cQuery += "    AND SF2.F2_CLIENTE = '" + SF3->F3_CLIEFOR + "'"
	cQuery += "    AND SF2.F2_LOJA    = '" + SF3->F3_LOJA    + "'"	
	cQuery += "    AND SF2.D_E_L_E_T_ = '" + cDELETADO + "'"

	cQuery := ChangeQuery( cQuery )
	MemoWrite( "\Temp\F022ATUNF_SF3.SQL", cQuery )
	// QOut( "---->>>> " + cQuery )	
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSF3, .F., .T. )
	If (cAliasSF3)->( !Eof() )
		cContrato  := (cAliasSF3)->( F2_ZENCTRO )
		cCliente   := (cAliasSF3)->( F2_CLIENTE )
		cChvUniSF2 := (cAliasSF3)->( F2_ZENCHVU )
		cNroPedido := (cAliasSF3)->( D2_PEDIDO  )
	Endif
	(cAliasSF3)->(DbCloseArea() )
	// Luciano Silva de Souza - 07/02/2017 - https://redmine.zenvia360.com/issues/17522

	cQuery := " SELECT Z1_MODALID "
	cQuery += "   FROM " + RetSQLName("SZ1") + " SZ1 "
	cQuery += "  WHERE Rtrim( Z1_CODIGO  ) = '" + Rtrim( cContrato ) + "'"
	cQuery += "    AND Rtrim( Z1_CLIENTE ) = '" + Rtrim( cCliente ) + "'"
	cQuery += "    AND SZ1.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery( cQuery )
	MemoWrite( "\Temp\F022ATUNF_SZ1.SQL", cQuery )
	// QOut( "---->>>> " + cQuery )	
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSZ1, .F., .T. )
	If (cAliasSZ1)->( !Eof() )
		cModalidade := (cAliasSZ1)->( Z1_MODALID )
	Endif
	(cAliasSZ1)->(DbCloseArea() )

    // QOut( "------>>> F022ATUNF - " + SF2->( F2_DOC + F2_ZENCTRO + F2_CLIENTE ) + SF3->F3_CODRET + " : " + POSICIONE( "SZ1", 1, xFilial("SZ1") + SF2->( F2_ZENCTRO + F2_CLIENTE ), "SZ1->Z1_MODALID" ) + " - " + cModalidade )


	// PRE-PAGO  não  agrupo  pedidos de venda, onde o pedido vai no ITEM.
	If cModalidade == PRE_PAGO  
	                                                                                        
		// Luciano Silva de Souza - 07/02/2017 - https://redmine.zenvia360.com/issues/17522
		do case
		case AllTrim( SF3->F3_CODRET ) == "111"
			nOrdemIndice := 9
			cChaveSC5    := cChaveSC5
			cNroNFEAut   := SF3->F3_NFELETR
		case AllTrim( SF3->F3_CODRET ) == "333"
			nOrdemIndice := 7
			cChaveSC5    := str( cChvUniSF2, 10, 0 )
			cNroNFEAut   := cNroNFEAut
		endcase
	
		//QOut( "------>>> " + SF3->F3_NFELETR + " " + SF3->F3_NFISCAL + " " + cChave )

		SC5->( dbSelectArea( "SC5") )
		SC5->( dbSetOrder(1) )
		If SC5->( dbSeek( xFilial("SC5") + cNroPedido ) )  // C6_FILIAL+C6_NOTA+C6_SERIE

        	cChaveU := str( SC5->C5_ZENCHVU, 10, 0 )
			//QOut( "------>>> " + cChaveU )
			
			SE1->( dbSelectArea( "SE1") )
			SE1->( dbSetOrder(32) )
			If SE1->( dbSeek( xFilial("SE1") + cChaveU ) )
				SE1->( RecLock( "SE1", ALTERACAO ) )
				SE1->E1_NFELETR := cNroNFEAut
				SE1->( MsUnlock() )
				
				//QOut( "------>>> " + SF3->F3_NFELETR + " " + SF3->F3_NFISCAL )
			Endif
		
		Endif	   
	Endif
	    
RestArea( aAreaSE1)
RestArea( aArea )
Return Nil
