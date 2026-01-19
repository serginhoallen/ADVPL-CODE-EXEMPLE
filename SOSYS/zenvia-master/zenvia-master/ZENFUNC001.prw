#INCLUDE "TOTVS.CH"

User Function ZENF001()
Local aTamSX3 := TamSX3( "C5_NATUREZ" )

	If SB1->B1_UNEGOC == "2"
		M->C5_NATUREZ := space( aTamSX3[ 1 ] )

		// Alert( cValtoChar( aTamSX3[ 1 ] ) )

		oGetPV:Refresh()
				
	Endif

Return 

// Utilizado no Inicializador padrão  - X3_RELACAO do campo  Abatimento
// 12/09/2016
User Function ZENF003()
Local nValliq := 0.00

	nValliq := E1_SALDO - SomaAbat( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, "R", SE1->E1_MOEDA, SE1->E1_EMISSAO, SE1->E1_CLIENTE, SE1->E1_LOJA )
	
   	If nValliq < 0.00
   	  nValliq := 0.00
  	Endif
  	
Return nValliq     
                     

// Utilizado no Inicializador padrão  - X3_RELACAO do campo  Acrescrimo
// 12/09/2016
User Function ZENF004()
Local nValliq := 0.00

	nValliq := E1_ACRESC + ( E1_SALDO - SomaAbat( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, "R", SE1->E1_MOEDA, SE1->E1_EMISSAO, SE1->E1_CLIENTE, SE1->E1_LOJA ) )
	
   	If nValliq < 0.00
   	  nValliq := 0.00
  	Endif
  	
Return nValliq     

User Function ZENF005()
Local cRetorno := "2"

/*
IF(POSICIONE("SZ1",1,xFilial("SZ1")+M->(C5_ZENCTRO+C5_CLIENTE),"Z1_MODALID")=="2","512",M->C6_TES)
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx


IF( SUBS( M->C5_ZENCTRO, 1, 3 ) == "VAS", " ", M->C5_NATUREZ )                                          


POSICIONE( "SZ1", 1, xFilial("SZ1") + M->( C5_ZENCTRO + C5_CLIENTE ), "SZ1->Z1_PEDCOMR" ) 

POSICIONE( "SZ1", 1, xFilial("SZ1") + M->( C5_ZENCTRO + C5_CLIENTE ), "SZ1->Z1_AUTORIZ" ) 
*/

	cRetorno := POSICIONE( "SZ1", 1, xFilial("SZ1") + M->( C5_ZENCTRO + C5_CLIENTE ), "SZ1->Z1_PEDCOMR" )            

Return cRetorno

User Function ZENF006()  
Local Retorno       := ""
Local aArea         := GetArea()
Local cZenInte      := STR( SE1->E1_ZENINTE, 10, 0 )														   // cValToChar( SE1->E1_ZENINTE )
Local cZenChvu      := STR( SE1->E1_ZENCHVU, 10, 0 )														   // cValToChar( SE1->E1_ZENINTE )
Local cNotaFiscal   := Posicione( "SC5", 7, xFilial("SC5") + cZenChvu, "C5_NOTA" )
Local cNFEletronica := Posicione( "SF2", 1, xFilial("SF2") + cNotaFiscal, "F2_NFELETR" )
Local aSC5          := GetAdvFVal( "SC5", { "C5_NOTA", "C5_SERIE", "C5_CLIENTE" }, xFilial("SC5") + cZenChvu, 7, { "", "", "" } )	
Local cChaveSF2     := aSC5[1] + aSC5[2] + aSC5[3]
Local aSF2          := GetAdvFVal( "SF2", { "F2_NFELETR", "F2_DOC", "F2_SERIE" }, xFilial("SF2") + cChaveSF2, 1, { "", "", "" } )	

	Retorno := aSF2[1]
	
	QOut( "-------->>> " + ( cZenInte + " " + cZenChvu + " " + cNotaFiscal + " " + cNFEletronica + " " + cChaveSF2 + " " + aSF2[1] ) )
	If SE1->E1_TIPO == "BOL"  .and.  Empty( SE1->E1_NFEELETR )

		QOut( "-------->>> " + " BINGO" )		
		SE1->E1_NFEELETR := aSF2[1]
	Endif

	//Alert( cZenInte + " " + cZenChvu + " " + cNotaFiscal + " " + cNFEletronica + " " + cChaveSF2 + " " + aSF2[1] ) 


/*		
	SC5->( DbSelectArea( "SC5" ) )
	SC5->( DbSetOrder( 7 ) )
	If SC5->( DbSeek( xFilial("SC5") + SE1->E1_ZENINTE ) )
	
		SF2->( DbSelectArea( "SF2" ) )
		If SF2->( DbSeek( xFilial("SF2") + SC5->( C5_SERIE + C5_NOTA ) ) )
		
			Retorno := SF2->F2_NFELETR 
		Endif	
    Endif
*/    
    
    
RestArea( aArea )

Return Retorno  


User Function ZENF007()
Local aArea     := GetArea()
Local nPosTES   := aScan( aHeader, { |aAux| AllTrim( aAux[2] ) == "C6_TES"} )
Local cTES      := aCols[ n, nPosTES ]
Local cChave    := M->C5_ZENCTRO + M->C5_CLIENTE  
Local cAliasSZ1 := GetNextAlias()

	QOut( "---->>>> " + " Entrei no ZENF007 " )	
                                
	cQuery := " SELECT Z1_MODALID "
	cQuery += "   FROM " + RetSQLName("SZ1") + " SZ1 "
	cQuery += "  WHERE Rtrim( Z1_CODIGO  ) = '" + Rtrim( M->C5_ZENCTRO ) + "'"
	cQuery += "    AND Rtrim( Z1_CLIENTE ) = '" + Rtrim( M->C5_CLIENTE ) + "'"
	cQuery += "    AND SZ1.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery( cQuery )
	MemoWrite( "\Temp\ZENF007.SQL", cQuery )

	QOut( "---->>>> " + cQuery )	
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSZ1, .F., .T. )

	If (cAliasSZ1)->( !Eof() )	

			QOut( "---->>>> " + " Achei SZ1 " )	        
			If (cAliasSZ1)->Z1_MODALID == "2"			   
	
				QOut( "---->>>> " + " Achei o Z1_MODALID == 2" )	
			    cTES := "513"
		    	If SA1->A1_EST == "EX"
		    	
					cTES := "514"
				Endif
	                       
			    //M->C6_TES := cTES
				aCols[ n, nPosTES ] := cTES	    
			Endif		


		/*
		SZ1->( DbSelectArea("SZ1") )
		SZ1->( DbSetOrder(1) )
		If SZ1->( DbSeek( xFilial("SZ1") + C5_ZENCTRO + M->C5_CLIENTE ) )
	
			QOut( "---->>>> " + " Fiz o DBSEEK " )	
			// If Posicione( "SZ1", 1 ,xFilial("SZ1") + M->( C5_ZENCTRO + C5_CLIENTE ), "Z1_MODALID" ) == "2" 
	
			If SZ1->Z1_MODALID == "2"			   
	
				QOut( "---->>>> " + " Achei o Z1_MODALID " )	
			    cTES := "513"
		    	If SA1->A1_EST == "EX"
		    	
					cTES := "514"
				Endif
	                       
				// Já está posiciona e já atualizaou e com o RecLock ligado!!!!
			    // SC6->C6_TES := cTES
				aCols[ n, nPosTES ] := cTES	    
			Endif
		Endif	
        */
        
        
	Endif
 
	(cAliasSZ1)->(DbCloseArea() )	
	
RestArea( aArea )

Return .T.


 