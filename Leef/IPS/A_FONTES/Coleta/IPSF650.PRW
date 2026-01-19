#Include "RwMake.ch"     
#Include "PROTHEUS.CH"
#Define  CRLF    (chr(13)+chr(10))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ        
ฑฑบPrograma  ณ IPSF650  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Vincula NF Frete com as NF Saida                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF650( _cDocNFE ,_cSerNFE )

	Local aArea    := GetArea()
	Local aAreaSC6 := SC6->( GetArea() )
	
	Private cPerg	   := PADR("IPSF650",10)
    Private aLista     := {}
    Private aButtons   := {} 

	ValidPerg()

	If !Pergunte(cPerg,.T.)
		Return
	EndIf

    Private oEnchoice
	Private oOk      := Loadbitmap(GetResources(), 'LBOK')
    Private oNo      := Loadbitmap(GetResources(), 'LBNO')

	DbSelectArea("SF2") 
	DbSetOrder(1)
               
 	lCont := .t.
 
	While lCont

		cQuery := "SELECT F2_FILIAL,F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA,F2_EMISSAO,R_E_C_N_O_ RECSF2 "
		cQuery += "  FROM " + RetSQLName("SF2") 
		cQuery += " WHERE F2_FILIAL    = '" + xFilial("SF2")      + "'"
		cQuery += "   AND F2_DOC      >= '" + Mv_Par01            + "'"
		cQuery += "   AND F2_DOC      <= '" + Mv_Par02            + "'"
		cQuery += "   AND F2_EMISSAO  >= '" + DtoS( Mv_Par03 )    + "'"
		cQuery += "   AND F2_EMISSAO  <= '" + DtoS( Mv_Par04 )    + "'"
		cQuery += "   AND F2_HAWB      = '" + Space(15)           + "'" 
		cQuery += "   AND D_E_L_E_T_ <> '*' " 
		cQuery += " ORDER BY F2_FILIAL,F2_DOC,F2_SERIE "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)
		TcSetField('TW1','F2_EMISSAO','D')
		DbGoTop()                       
		While !Eof()         
		   
		    cCliente := Posicione( "SA1",1,xFilial("SA1") + TW1->F2_Cliente + TW1->F2_Loja , "A1_NREDUZ" )                  
		               
			//               1        2            3                 4          5              6           7                         8
			aAdd( aLista, { .f. , TW1->F2_DOC , TW1->F2_SERIE, TW1->F2_CLIENTE, TW1->F2_LOJA , cCliente, DtoC(TW1->F2_EMISSAO) ,TW1->RECSF2} )
			
			DbSelectArea("TW1") 
			DbSkip()				
		EndDo                                                                                      
		TW1->( DbCloseArea() )                       
		
		If Len( aLista ) <= 0
	
			If MsgYesNo( "Nใo Foi encontrado nenhuma NF Saida, verifique os parametros! Deseja verificar novamente ?"  )

				If !Pergunte(cPerg,.T.)
					lCont := .f.
				EndIf
			Else
				lCont := .f.				
				Return
			EndIf
				
		Else
			//Tem registro , cai fora
			lCont := .f.
		EndIf
	     
	EndDo
                                                                  
                                
	nOpcA := 0                                

    Define MsDialog oDlg Title 'Selecionar NF Saida'  From 000,00 To 580,800 Of oMainWnd Pixel

	@012,000  LISTBOX oList FIELDS HEADER '  ','Numero NF','Serie','Cliente','Loja','Nome Cliente', 'Dt Emissao' ;
	     SIZE 390,280  PIXEL OF oDlg ON dblClick(aLista := SDTroca(oList:nAt,aLista),oList:Refresh() )

	If Len( aLista ) > 0 // Existe Algum Municipios para ser apontados para alguma regiao

		oList:SetArray(aLista)
		oList:bLine:={|| {If(aLista[oList:nAt,01],oOk,oNo), ;
							 aLista[oList:nAt,02] ,;
						   	 aLista[oList:nAt,03] ,;
						   	 aLista[oList:nAt,04] ,;
						   	 aLista[oList:nAt,05] ,;
						   	 aLista[oList:nAt,06] ,;
						   	 aLista[oList:nAt,07] } }

		oList:Refresh()

	EndIf

	Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{||oDlg:End()},,aButtons)  Centered

	If nOpcA == 1 	//Se Clicar no botao OK
		
		For nI := 1 To Len( aLista )
	
			If aLista[ nI,1 ]
	            
				DbSelectArea("SF2")
				DbGoto( aLista[ nI,8 ]  )
				
				RecLock("SF2",.f.)
				SF2->F2_HAWB := _cSerNFE + _cDocNFE        
				MsUnLock()

				//--< Atualiza a Data de Conhecimento >--\\
				//--< Joao Mattos - 23/08/2011        >--\\
				//--< Fernando Mazzarolo - 15/09/11    >--\
				//--< Desativado essa funcao foi colocado no manual no IPSF810.prw.   >--\
				/*....
				cQuery := " SELECT R_E_C_N_O_  " + CRLF
				cQuery += " FROM " + RetSqlName("SC6")  + CRLF
				cQuery += " WHERE	C6_FILIAL  = '" + xFilial("SC6") + "' "  + CRLF
				cQuery += "     AND C6_NOTA    = '" + SF2->F2_DOC + "' "   + CRLF
				cQuery += "     AND C6_SERIE   = '" + SF2->F2_SERIE + "' " + CRLF
				cQuery += "     AND D_E_L_E_T_ = ' ' "  + CRLF
				MEMOWRITE( "\CPROVA\IPSF650.SQL" ,cQuery ) // Grava query na pasta cprova
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "ITENSPV", .F., .T.) // executa query
				dbGoTop()
				While !Eof()
				
					DbSelectArea("SC6")
					DbGoTo( ITENSPV->R_E_C_N_O_ )
					RecLock("SC6",.f.)
					SC6->C6_IPDTCON := dDataBase
					MsUnLock()
					
					DbSelectArea("ITENSPV")
					DbSkip()
				EndDo
				DbSelectArea("ITENSPV")
				DbCloseArea()

				*/
				
				//--< Fim - Atualiza a Data de Conhecimento >--\\
				
				
			EndIf
		Next 
	    
	EndIf //Se Clicar no botao OK


	RestArea( aAreaSC6 )
	RestArea( aArea )
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SDTroca บ Autor ณ Jorge Alberto Silva   บ Data ณ  27/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca / Desmarca os campos da tela                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function SDTroca( nIt, aVetor, nFim )

  aVetor[ nIt , 1 ] := !aVetor[ nIt , 1 ]
    
Return( aVetor )    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Da NF Saida ..........?", "mv_ch1", "C",  9 , 0 ,"MV_PAR01","G" ,"SF2", "       "  ,"          " ,"        " ,"       " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate a NF Saida .......?", "mv_ch2", "C",  9 , 0 ,"MV_PAR02","G" ,"SF2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Data ..............?", "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "04", "Ate a Data ...........?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )

		If !DbSeek(cPerg + aPerg[nn,1] )

			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
 		            X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()

		End

	Next
	
Return
