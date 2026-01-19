#INCLUDE "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF110  บ Autor ณ Fabio Briddi       บ Data ณ  28/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Manutencao do Cadastro de Blocos de Certificados           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - ndustria Petroquimica do Sul                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF110()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Declaracao de Variaveis                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	Local aCores		:= {{ "ZF7_STATUS = 'A'","ENABLE"  },;   //Aberto
							{ "ZF7_STATUS = 'C'","BR_PRETO"},;   //Cancelado
							{ "ZF7_STATUS = 'E'","DISABLE" }}    //Encerrado
	
	Private cCadastro := "Cadastro de Blocos de Certificados"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta um aRotina proprio                                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	Private aRotina := {{"Pesquisar" ,"AxPesqui"   ,0,1},;
						{"Visualizar","AxVisual"   ,0,2},;
						{"Inc Bloco" ,"U_IPSF110B" ,0,3},;
						{"Exc Bloco" ,"U_IPSF110E" ,0,8},;
						{"Final. Blc","U_IPSF110F" ,0,8},;
						{"Imp Bloco" ,"U_IPSF110I" ,0,8},;
						{"Inc Certif","AxInclui"   ,0,3},;
						{"Alt Certif","AxAltera"   ,0,4},;
						{"Exc Certif","AxDeleta"   ,0,5},;
						{"Legenda"   ,"U_LegPSF110",0,7} }
	
	Private cDelFunc := ".T." // Validacao para a exclusao.
	
	Private cString := "ZF7"
	
	DbSelectArea("ZF7")
	DbSetOrder(1)
	
	DbSelectArea(cString)
	mBrowse( 6,1,22,75,cString,,,,,, aCores)
	
Return

/*
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
*/

User Function LegPSF110(cP_ALIAS,nP_REG,nP_OPC)

	BrwLegenda(cCadastro, 'Status', {	{"ENABLE"    ,'Aberto'   },;
										{"BR_PRETO"  ,'Cancelado'},;
										{"DISABLE"   ,'Encerrado'} } )
	
Return nil

                                              

//Impressao Rec Bloco
User Function IPSF110I()
                
	Local lCont := .t.
	
	lCont := MsgYesNo(" Confirma a Impressao do Bloco: "  + ZF7->ZF7_BLOCO + "  ? "  )
    If lCont 	                 
		
		U_IPSF220( ZF7->ZF7_BLOCO , ZF7->ZF7_BLOCO , Space(6) , "ZZZZZZ" , 2 , 2 , 2 , 1)
		
	EndIf	
Return nil








/*-----------------------------------------------------------------------------------------
Rotina de inclusao de um Bloco de registros
Fernando Mazzarolo - 03/09/08
------------------------------------------------------------------------------------------ */
User Function IPSF110B()
    
	Local lOk := .f.   
	
	DbSelectArea("ZF7")
	
	Private cBloco    := Space( Len( ZF7->ZF7_BLOCO  ) )
	Private cCert_Ini := Space( Len( ZF7->ZF7_NUMCER ) )
	Private cCert_Fim := Space( Len( ZF7->ZF7_NUMCER ) )	
	Private cMotora   := Space( Len( ZF7->ZF7_CODMOT ) )
	Private cLoja     := Space( Len( ZF7->ZF7_LOJMOT ) )	
	Private nBlocos   := 0
	
	DEFINE MSDIALOG oDlg1 FROM 000,000 TO 200,500 TITLE "Inclusao de Bloco de Certificados" PIXEL OF oMainWnd 
	@ 010,010 Say "Nr Bloco"        OF oDlg1 PIXEL                                           
	@ 010,050 MsGet cBloco Size 50,10 Picture "@R 999999"  Valid U_IPSF110Val(2)  Of oDlg1 Pixel
	@ 030,010 Say "Nr Ini Certif"	OF oDlg1 PIXEL
	@ 030,050 MsGet cCert_Ini Size 50,10 Picture "@R 999999"  Valid U_IPSF110Val(1) Of oDlg1 Pixel
	@ 030,120 Say "Nr Fim Certif"	OF oDlg1 PIXEL
	@ 030,170 MsGet cCert_Fim Size 50,10 Picture "@R 999999"  When .f. Of oDlg1 Pixel
	@ 050,010 Say "Motorista"        OF oDlg1 PIXEL                                           
	@ 050,050 MsGet cMotora   Size 35,10 F3 "FOR"  Valid ExistCpo("SA2",cMotora)       Of oDlg1 Pixel
	@ 050,090 MsGet cLoja     Size 15,10           Valid U_110Bloco(cMotora,cLoja)   Of oDlg1 Pixel    
	@ 050,120 Say "Blocos em Aberto"               OF oDlg1 PIXEL                                           
	@ 050,170 MsGet nBlocos   Size 35,10 When .f.  Of oDlg1 Pixel
	
	DEFINE SBUTTON FROM 070,100 TYPE 01	ENABLE OF oDlg1 ACTION (lOk := .t. ,oDlg1:End() ) 
	DEFINE SBUTTON FROM 070,150 TYPE 02	ENABLE OF oDlg1 ACTION (lOk := .f. ,oDlg1:End() )
   	ACTIVATE DIALOG oDlg1 CENTERED

    If lOk
    	//Confirmou
    	                       
    	cNomeMot := Posicione("SA2",1, xfilial("SA2") + cMotora + cLoja ,"A2_NREDUZ")
 		cCont := cCert_Ini 
 		   	
    	While cCont <= cCert_Fim
    	    
    	    DbSelectArea("ZF7")
    	    RecLock("ZF7",.t.)      
    	    ZF7->ZF7_FILIAL := xFilial("ZF7")
    	    ZF7->ZF7_NUMCER := cCont
			ZF7->ZF7_BLOCO  := cBloco
			ZF7->ZF7_CODMOT := cMotora
			ZF7->ZF7_LOJMOT := cLoja
 			ZF7->ZF7_NOMMOT := cNomeMot
			ZF7->ZF7_DTSAID := dDataBase
			ZF7->ZF7_STATUS := "A" //A=Aberto
    		MsUnLock()
    		
    		cCont := Soma1(cCont)
    		
		EndDo    	
    	

		
	EndIf

Return



/*-----------------------------------------------------------------------------------------
Rotina verifica quantos certificados tem aberto.
Fernando Mazzarolo - 03/09/16
------------------------------------------------------------------------------------------ */
User Function 110Bloco( _CodMot , _cLojMot )
    
    Local lRet := .f.
    
    DbSelectArea("SA2")
    DbSetOrder(1)
    If DbSeek( xFilial("SA2") + _CodMot + _cLojMot )
      
    	lRet := .t.
    	                                                      
		cQuery := "SELECT COUNT( DISTINCT ZF7_BLOCO ) NCOUNT " 
	    cQuery += "  FROM " + RetSQLName("ZF7") + " ZF7 " 
		cQuery += "     WHERE ZF7_FILIAL = '" + xFilial("ZF7") + "'"
		cQuery += "       AND ZF7_CODMOT = '" + _CodMot        + "'"
		cQuery += "       AND ZF7_LOJMOT = '" + _cLojMot       + "'"
		cQuery += "       AND ZF7_STATUS = 'A' "
		cQuery += "       AND D_E_L_E_T_ <> '*' "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)
	    IF !Eof()
	    	nBlocos := TW1->NCOUNT
	    EndIf
	    TW1->( DbCloseArea() )     
		
		oDlg1:Refresh() 
	
	EndIf
			
Return(lRet)

/*-----------------------------------------------------------------------------------------
Validacao na Rotina de inclusao de um Bloco de registros
Fernando Mazzarolo - 03/09/08
------------------------------------------------------------------------------------------ */
User Function IPSF110Val(nTipo)
	        
	Local lRet := .t.
		
	DbSelectArea("ZF7")       
	IF nTIPO == 1
		DbSetOrder(1)
	ELSE
		DbSetOrder(2)
	ENDIF			                     
	
	Private nTamBloco :=  Len( ZF7->ZF7_BLOCO  ) 
	Private nTamCert  :=  Len( ZF7->ZF7_NUMCER ) 
	Private nQtdCert  := GetMv("IP_QTCERTI")
	
	If nTipo == 2 //Bloco
	
		cBloco :=  StrZero( Val( cBloco ) , nTamBloco )       
		If DbSeek( xFilial("ZF7") + cBloco  )
			lRet := .f.
			MsgAlert( "Bloco ja Cadastrado!")		
		EndIf        
		
    ElseIf nTipo == 1//Certificado               
        
    	nCert     := Val( cCert_Ini )
		cCert_Ini := StrZero( nCert , nTamCert )      
		If DbSeek( xFilial("ZF7") + cCert_Ini  )
			lRet := .f.
			MsgAlert( "Certificado ja Cadastrado!")		
		Else

        	cCert_Fim := StrZero( ( nCert + nQtdCert ) , nTamCert )      

		EndIf
    
	ElseIf nTipo == 3 //Valida se ja existe

		cBloco :=  StrZero( Val( cBloco ) , nTamBloco )       
		If !DbSeek( xFilial("ZF7") + cBloco  )
			lRet := .f.
			MsgAlert( "Bloco nao Cadastrado!")		
		Else
			//Bloco Existe ้ valido - 	Verifico se os certificados desse bloco, estao todos lancados
			
			cCertNaoLanc := ''
			
			cQuery := "SELECT ZF7_NUMCER " 
		    cQuery += "  FROM " + RetSQLName("ZF7") + " ZF7 " 
			cQuery += "     WHERE ZF7_FILIAL = '" + xFilial("ZF7") + "'"
			cQuery += "       AND ZF7_BLOCO  = '" + cBloco         + "'"
			cQuery += "       AND ZF7_STATUS = 'A' "
			cQuery += "       AND D_E_L_E_T_ <> '*' "
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)
		    While !Eof()
		    
		        
		    	//Agora verifico se o certificado esta lancado no registro de coleta
		    	cQuery := "SELECT ZF6_CERTIF " 
			    cQuery += "  FROM " + RetSQLName("ZF6") + " ZF6 " 
				cQuery += "     WHERE ZF6_FILIAL = '" + xFilial("ZF6")   + "'"
				cQuery += "       AND ZF6_CERTIF = '" + TW1->ZF7_NUMCER  + "'"
				cQuery += "       AND D_E_L_E_T_ <> '*' "
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)
			 	If !Eof()
			 		If Empty(TW2->ZF6_CERTIF)
						cCertNaoLanc += TW1->ZF7_NUMCER + ","
					EndIf
		        Else
					cCertNaoLanc += TW1->ZF7_NUMCER + ","
                EndIf
			    TW2->( DbCloseArea() )     
		    	
		    	
		    	DbSelectArea("TW1")
		    	DbSkip()
		    EndDo
		    TW1->( DbCloseArea() )     
			
			If !Empty( 	cCertNaoLanc )
				MsgAlert( " Certificados nใo lan็ados: " + 	SubStr( cCertNaoLanc, 1 , Len(cCertNaoLanc)-1 )	)		 
		    EndIf
		EndIf     
		
	 
		
			
		
		
	EndIf


Return( lRet )
/*
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------

/*-----------------------------------------------------------------------------------------
Rotina de Encerramento do Bloco
Fernando Mazzarolo - 03/09/08
------------------------------------------------------------------------------------------ */
User Function IPSF110F()
    
	Local lOk  := .f.  
	Local lOk2 := .f.   
	Local nI
	DbSelectArea("ZF7")
	
	Private cBloco    := Space( Len( ZF7->ZF7_BLOCO  ) )
	Private dDtEntr   := ddatabase //CtoD("")

	DEFINE MSDIALOG oDlg1 FROM 000,000 TO 200,500 TITLE "Encerramento do Bloco de Certificados" PIXEL OF oMainWnd 
	@ 010,010 Say "Nr Bloco"        OF oDlg1 PIXEL                                           
	@ 010,050 MsGet cBloco       Size 50,10 Picture "@R 999999"  Valid U_IPSF110Val(3)  Of oDlg1 Pixel

	@ 030,010 Say "Data Entrega"    OF oDlg1 PIXEL                                           
	@ 030,050 MsGet dDtEntr      Size 50,10 Of oDlg1 Pixel

	DEFINE SBUTTON FROM 070,100 TYPE 01	ENABLE OF oDlg1 ACTION (lOk := .t. ,oDlg1:End() ) 
	DEFINE SBUTTON FROM 070,150 TYPE 02	ENABLE OF oDlg1 ACTION (lOk := .f. ,oDlg1:End() )
   	ACTIVATE DIALOG oDlg1 CENTERED

    If lOk //Confirmou
    
    	Private aCols   := {}
	    Private aHeader := {}                                                             
	    Private oDlg2           
		
        
		cQuery := " SELECT * "
		cQuery += "  FROM " + RetSQLName("ZF7") + " ZF7 " 
		cQuery += "     WHERE ZF7_FILIAL  = '" + xFilial("ZF7")      + "'"
		cQuery += "       AND ZF7_BLOCO   = '" + cBloco              + "'"
		cQuery += "       AND ZF7_STATUS  = 'A' "
		cQuery += "       AND D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY ZF7_FILIAL,ZF7_NUMCER "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)                       
		TcSetField("TW1","ZF7_DTCANC","D",8,0)
		TcSetField("TW1","ZF7_DTSAID" ,"D",8,0)

		DbGoTop()
		While !Eof()         
		            
			aAdd( aCols, { "E"	, TW1->ZF7_NUMCER , TW1->ZF7_NOMMOT, TW1->ZF7_DTSAID, dDtEntr , TW1->ZF7_MOTCAN , TW1->ZF7_DTCANC, .F. })	   	
			 //             1              2             3                   4            5                6           7          8                    9        10
			DbSkip()                
	    EndDo
        TW1->( DbCloseArea() )
    
        nQtdReg := Len( aCols )
		If nQtdReg <= 0 
			MsgAlert( "Nao existe certificados em aberto deste bloco!")		
			Return		
		EndIf


 	
		DbSelectArea("SCA")                                             
	    aAdd(aHeader,{ "Status"        , "ZF7_STATUS"  ,"",       1,  0,  ".T."        ,      " ",  "C",  "   "    } )  //1	                                                      
	    aAdd(aHeader,{ "Certificado"   , "ZF7_NUMCER"  ,"",       6,  0,  ".F."        ,      " ",  "C",  "   "    } )  //2
	    aAdd(aHeader,{ "Nome Motorista", "ZF7_NOMMOT"  ,"",      40,  0,  ".F."        ,      " ",  "C",  "   "    } )  //3
		aAdd(aHeader,{ "Data Saida"    , "ZF7_DTSAID"  ,"",       8,  0,  ".F."        ,      " ",  "D",  "   "    } )  //4
		aAdd(aHeader,{ "Data Entrega"  , "ZF7_DTENTR"  ,"",       8,  0,  ".T."        ,      " ",  "D",  "   "    } )  //5
		aAdd(aHeader,{ "Motivo Cancel" , "ZF7_MOTCAN"  ,"",      40,  0,  ".T."        ,      " ",  "C",  "   "    } )  //6
		aAdd(aHeader,{ "Data Cancel "  , "ZF7_DTCANC"  ,"",       8,  0,  ".T."        ,      " ",  "D",  "   "    } )  //7
	
    
	 	//Monta a Tela para a interacao do Coordenador
		DbSelectArea("ZF7") 
		Define MsDialog oDlg2 Title "Encerramento do Bloco de Certificados" From 000,000 To 580,800 Pixel Of oMainWnd  
		
		@ 010,010 Say "Nr Bloco"        OF oDlg1 PIXEL                                           
		@ 010,050 MsGet cBloco Size 50,10 Picture "@R 999999"  When .f. Of oDlg1 Pixel
	 
		oMulti := IW_MultiLine( 020,015,270,390,.T.,.T., {|| LinGetDad() } )
		oMulti :nMax:= nQtdReg
		                                                                                                    
		oBtn   := tButton():New(275,010,'Muda Status'   ,oDlg2,{|| Selec()                   },35,12,,,,.T.)	 	
		oBtn   := tButton():New(275,260,'Confirmar'     ,oDlg2,{|| lOk2 := .t.,oDlg2:End()  },35,12,,,,.T.)	 
		oBtn   := tButton():New(275,320,'Cancelar'      ,oDlg2,{|| oDlg2:End()              },35,12,,,,.T.)	 	
		Activate MsDialog oDlg2 Centered
		

	    If lOk2    	//Confirmou
    	
    		For nI := 1 To Len( aCols )

				DbSelectArea("ZF7")
				DbSetOrder(1)
				DbSeek( xFilial("ZF7") + aCols[ nI , 2 ] )
	    	        	                       
	    	    RecLock("ZF7",.f.)      
				ZF7->ZF7_STATUS := aCols[ nI , 1 ]  //"A" //A=Aberto
				ZF7->ZF7_DTENTR := aCols[ nI , 5 ]
	 			ZF7->ZF7_MOTCAN := aCols[ nI , 6 ]
				ZF7->ZF7_DTCANC := aCols[ nI , 7 ]
	    		MsUnLock()
	    		
	    	Next	
	    	
		EndIf // lOk2
		
	EndIf// lOk

Return


/*-----------------------------------------------------------------------------------------
Rotina de Exclusao do Bloco
Fernando Mazzarolo - 03/09/08
------------------------------------------------------------------------------------------ */
User Function IPSF110EF()
    
    Local lOk  := .f.  
	Local lOk2 := .f.   
	Local nI
	DbSelectArea("ZF7")
	
	Private cBloco    := Space( Len( ZF7->ZF7_BLOCO  ) )
	Private dDtEntr   := CtoD("")

	DEFINE MSDIALOG oDlg1 FROM 000,000 TO 200,500 TITLE "Exclusao do Bloco de Certificados" PIXEL OF oMainWnd 
	
	@ 010,010 Say "Nr Bloco"        OF oDlg1 PIXEL                                           
	@ 010,050 MsGet cBloco       Size 50,10 Picture "@R 999999"  Valid U_IPSF110Val(3)  Of oDlg1 Pixel

	DEFINE SBUTTON FROM 070,100 TYPE 01	ENABLE OF oDlg1 ACTION (lOk := .t. ,oDlg1:End() ) 
	DEFINE SBUTTON FROM 070,150 TYPE 02	ENABLE OF oDlg1 ACTION (lOk := .f. ,oDlg1:End() )
   	ACTIVATE DIALOG oDlg1 CENTERED

    If lOk //Confirmou
                                     
                           
    	DbSelectArea("ZF7")
    	DBSetOrder(2)
    	If DbSeek ( xFilial("ZF7") + cBloco )
    	    
    	   	lCont := .t.
       		cQuery := " SELECT ZF7_FILIAL,ZF7_NUMCER  "
			cQuery += "  FROM " + RetSQLName("ZF7") + " ZF7 "                                    
			cQuery += "     WHERE ZF7_FILIAL  = '" + xFilial("ZF7")      + "'"
			cQuery += "       AND ZF7_BLOCO   = '" + cBloco              + "'"
			cQuery += "       AND ZF7_STATUS <> 'A' "
			cQuery += "       AND D_E_L_E_T_ <> '*' "
			cQuery += " ORDER BY ZF7_FILIAL,ZF7_NUMCER "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)                       
			While !Eof()         
		       
		       lCont := .f.
		       MsgAlert( "Este bloco possui registros que nao estao em Aberto!" )
		       Exit
		    EndDo
	        TW1->( DbCloseArea() )
    
    		If lCont 
    		
    			lCont := MsgYesNo(" Confirma a Exlcusao do Bloco: "  + cBloco + "  ? "  )
    		    If lCont       
    		    
    		    	DbSelectArea("ZF7")
				   	DBSetOrder(2)
    				DbSeek( xFilial("ZF7") + cBloco )
	    		    While !Eof()  .And. ZF7_BLOCO == cBloco 
    		                    
    		    		RecLock("ZF7" ,.f.)
    		    		DbDelete()
    		    		MsUnLock()
    						    
    		    		DbSkip()
    		        EndDo
    			EndIf
    		EndIf
    	
        Else
        	MsgAlert( "Bloco nao Encontrado! Verifique os dados digitados!")		
		EndIf

	EndIf// lOk

Return
                                                                          


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Selec    บAutor  ณ Fernando Mazzarolo บ Data ณ  01/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona ABERTO , ENCERRADO, CANCELADO                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Selec(nTipo)
                                                     
	Local nI
                                                                   
    nPosStatus  := aScan(aHeader,{|X| AllTrim( X[2] ) == "ZF7_STATUS"})
   
	For nI := 1 To Len(aCols)        
    	If aCols[nI,nPosStatus] == "E"
			aCols[nI,nPosStatus]   := "C" //CANCELADO
	    ElseIf aCols[nI,nPosStatus] == "C"
			aCols[nI,nPosStatus] := "A"      
		ElseIf aCols[nI,nPosStatus] == "A"
			aCols[nI,nPosStatus] := "E" 
	    EndIf
    Next            
	                    
    DlgRefresh(oDlg2)
    
Return                                                                              




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LinGetDadบAutor  ณ Fernando Mazzarolo บ Data ณ  01/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valid Qtd Dig cpos Hr a Fat, Hr Fat Glos,Hr Com,Hr Com Glosบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function LinGetDad()
	
	Local lRet := .t.                
	                                     
	Local nP_dTcANC  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZF7_DTCANC" })
	Local nP_Motivo  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZF7_MOTCAN"})
	Local nPosStatus := aScan(aHeader,{|X| AllTrim(X[2]) == "ZF7_STATUS"})
	
	aCols[ N , Len(aHeader)+1 ] := .f.  // Nao pode deletar
	
   	If aCols[n,nPosStatus ] == "C" .And. (  Empty( aCols[n,nP_Motivo]) .OR. Empty( aCols[n,nP_dTcANC] ) ) 
   		MsgAlert( "Motivo ou a Data do Cancelamento nao foi preenchido!" )
    	lRet := .f.                                                            
	EndIf
        
    DlgRefresh(oDlg2)
    
Return(lRet)                                                                                         

