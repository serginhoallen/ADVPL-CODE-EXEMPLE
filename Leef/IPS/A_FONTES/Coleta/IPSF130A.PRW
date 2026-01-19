#INCLUDE "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF110  º Autor ³ Julio     º Data ³  28/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta SCC                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - Industria Petroquimica do Sul                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF130A()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Local   aPerg     := {}	
	Private aSays     := {}
	Private aButtons  := {}
	Private cCadastro := "Consulta de Certificados de Coletados - SCC"
	Private nOpca     := 0
	Private cPerg	  := PADR("FC130A",10)

	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3     Def01       Def02           Def03        Def04     Def05 			Validaçao
	aAdd( aPerg , { "01", "Do Certificado .......?", "mv_ch1", "N",  9 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " 	,"        " ,"       "," "			 , " " ,""   ,""   })
	aAdd( aPerg , { "02", "Até Certificado ......?", "mv_ch2", "N",  9 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " 	,"   		 " ,"   	   "," "			 , " " ,""   ,""   })
	aAdd( aPerg , { "03", "Data De ..............?", "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,""   , "       "  ,"          " 	,"   		 " ,"   	   "," "			 , " " ,""   ,""   })
	aAdd( aPerg , { "04", "Data Até .............?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,""   , "       "  ,"          " 	,"   		 " ,"   	   "," "			 , " " ,""   ,""   })
	aAdd( aPerg , { "05", "Do Motorista .........?", "mv_ch5", "C",  30, 0 ,"MV_PAR05","G" ,""   , "       "  ,"          " 	,"   		 " ,"   	   "," "			 , " " ,""   ,""   })
    aadd( aPerg , { "06", "Até Motorista ........?", "mv_ch6", "C",  30, 0 ,"MV_PAR06","G" ,""   , "       "  ,"          " 	,"   		 " ,"   	   "," "			 , " " ,""   ,""   })	
    aAdd( aPerg , { "07", "Da Transportadora ....?", "mv_ch7", "C",  30, 0 ,"MV_PAR07","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "			 , " " ,""   ,""   })	
    aAdd( aPerg , { "08", "Até Transportadora ...?", "mv_ch8", "C",  30, 0 ,"MV_PAR08","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "09", "Ordem por ............?", "mv_ch9", "N",  1 , 0 ,"MV_PAR09","C" ,""   , "Motorista", "Transportador", "Produto" ,"Estado" ,"Municipio", " " ,""   ,""   })	
    aAdd( aPerg , { "10", "Do Fornecedor Oleo ...?", "mv_cha", "C", 50 , 0 ,"MV_PAR10","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "11", "Até Fornecedor Oleo ..?", "mv_chb", "C", 50 , 0 ,"MV_PAR11","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "12", "Do Estado ............?", "mv_chc", "C",  2 , 0 ,"MV_PAR12","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "13", "Até Estado ...........?", "mv_chd", "C",  2 , 0 ,"MV_PAR13","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "14", "Do Municipio .........?", "mv_che", "C", 40 , 0 ,"MV_PAR14","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "15", "Até Municipio ........?", "mv_chf", "C", 40 , 0 ,"MV_PAR15","G" ,""   , "       "  ,"          " 	,"			 " ,"			"," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "16", "Analitico/Sintetico...?", "mv_chg", "N",  1 , 0 ,"MV_PAR16","C" ,""   , "Analitico","Sintetico" 	   ,""         ,""       ," "        , " " ,""   ,""   })	
    aAdd( aPerg , { "17", "Fornec. Contenha.Nome ?", "mv_chh", "C",  30, 0 ,"MV_PAR17","G" ,""   , "       "  ,"         " 	   ,""         ,""       ," "        , " " ,""   ,""   })	   
	aAdd( aPerg , { "18", "CGC Fornecedor        ?", "mv_chi", "C",  14, 0 ,"MV_PAR18","G" ,""   , "       "  ,"         " 	   ,""         ,""       ," "        , " " ,""   ,""   })	   
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		   , X1_ORDEM   With aPerg[nn,01],;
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
	
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
	
	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo gerar uma interface grafica, ') )
	aAdd(aSays,OemToAnsi(' mostrando os Certificados Coletados NO SCC.'                  ) )
	
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
		
	If nOpca == 1
		Processa  ({|| IPS130CA() }, 'Consultando...')
	Endif
	
Return
	
	/*
	---------------------------------------------------------------------------------------------------------------------
	---------------------------------------------------------------------------------------------------------------------
	*/
	
Static Function IPS130CA()
	
	Local 	oDlgAlt
	Local 	cTitulo  := "Consulta Certificados Coletados - Base Historia(SCC)"
	Private oLbx
	Private aProd    := {}

	cD1 := Day( Mv_Par03 )
	cD2 := Day( Mv_Par04 )
	cM1 := Month( Mv_Par03 )
	cM2 := Month( Mv_Par04 )
	cY1 := Year( Mv_Par03 )
	cY2 := Year( Mv_Par04 )

	cQUERY :="SELECT DISTINCT cab.num_mapa 				 as ZF5_COLETA,"
	cQUERY +="       cab.motorista      					 as ZF5_CODMOT,"
	cQUERY +="       MOT.NOME           					 as ZF5_NOMMOT," 
	cQUERY +="       cab.empresa        					 as ZF5_CODTRA,"
	cQUERY +="       EMP.NOME_FANTA       					 as ZF5_NOMTRA,"
	cQUERY +="       CONVERT( CHAR(10), CONVERT( DATETIME, cab.data, 103), 103)    as ZF5_DTSAID,"
	cQUERY +="       CONVERT( CHAR(10), item.data, 103) as ZF6_DATA  ,"
	cQUERY +="       item.oleo_aut      					 as ZF6_QTDE1 ,"
	cQUERY +="       item.oleo_ind       					 as ZF6_QTDE2 ,"
	cQUERY +="       item.oleo_outros   					 as ZF6_QTDE3 ,"
	cQUERY +="       item.valor         					 as ZF6_TOTAL ,"
	cQUERY +="       forn.nome          					 as ZF6_NOMFOR,"
	cQUERY +="       cid.municipio      					 as ZF6_NOMMUN,"
	cQUERY +="       cid.uf             					 as ZF6_UF    ,"
	cQUERY +="       cab.situacao       					 as ZF6_SELECA,"
	cQUERY +="       cab.tipo_oleo      					 as ZF6_CODPRO,"
	cQUERY +="       prod.descricao     					 as ZF6_DESPRO,"
	cQUERY +="       cab.situacao       					 as ZF6_STATUS,"
	cQUERY +="       item.num_mapa      					 as ZF6_COLETA," 
	cQUERY +="       item.cod_for       					 as ZF6_CODFOR,"
	cQUERY +="       item.num_certificado 					 as ZF6_CERTIF "

	cQUERY +="FROM DOCS_CERTIFICADO1 item,   "
	cQUERY +="     DOCS_CRO1 cab,            "        
	cQUERY +="     CIDADES1  cid,            "
	cQUERY +="     FORNECEDORES_TODOS1 forn, "
	cQUERY +="     SCC_PRODUTOS        prod, "
	CQUERY +="     DOCS_MOT            MOT,  "
	CQUERY +="     DOCS_EMP            EMP   "
	
	cQUERY +="WHERE  "

	cQUERY +="            item.cod_for         = forn.iD "
	cQUERY +="        AND forn.cidade          = cid.cod_municipio "
	cQUERY +="        AND item.num_mapa        = cab.num_mapa "
	cQUERY +="        AND cab.tipo_oleo        = prod.cod "
	cQUERY +="        AND cab.motorista        = MOT.ID "
	cQUERY +="        AND cab.empresa          = emp.ID "	          
/*	
	cQUERY +="        AND Year(  cab.data) 	 >= " + cValToChar( cY1 )
	cQUERY +="        AND Year(  cab.data) 	 <= " + cValToChar( cY2 )  
	cQUERY +="        AND Month( cab.data) 	 >= " + cValToChar( cM1 )
	cQUERY +="        AND Month( cab.data) 	 <= " + cValToChar( cM2 )  
	cQUERY +="        AND Day(   cab.data) 	 >= " + cValToChar( cD1 )
	cQUERY +="        AND Day(   cab.data) 	 <= " + cValToChar( cD2 )  
*/
                                    
   cDtIni := cValToChar(cM1)+"/"+ cValToChar(cD1)+"/"+cValToChar(cY1)
   cDtFim := cValToChar(cM2)+"/"+ cValToChar(cD2)+"/"+cValToChar(cY2)
   
	cQUERY +="        AND CONVERT( DATETIME, cab.data, 10) >= '" + cDtIni + "'"
	cQUERY +="        AND CONVERT( DATETIME, cab.data, 10) <= '" + cDtFim + "'"
	
	cQUERY +="        AND item.num_certificado >= " + cValToChar( Mv_Par01 )
	cQUERY +="        AND item.num_certificado <= " + cValToChar( Mv_Par02 )
/*	
	cQUERY +="        AND cab.motorista        >= " + cValToChar( Mv_Par05 )
	cQUERY +="        AND cab.motorista        <= " + cValToChar( Mv_Par06 )
	cQUERY +="        AND cab.empresa          >= " + cValToChar( Mv_Par07 )
	cQUERY +="        AND cab.empresa          <= " + cValToChar( Mv_Par08 )              
*/

	cQUERY +="        AND MOT.NOME             >= '" + Mv_Par05              + "'"
	cQUERY +="        AND MOT.NOME             <= '" + Mv_Par06              + "'"
	cQUERY +="        AND EMP.NOME_FANTA       >= '" + Mv_Par07              + "'"
	cQUERY +="        AND EMP.NOME_FANTA       <= '" + Mv_Par08              + "'"
	
	cQUERY +="        AND forn.nome            >= '" + AllTrim( Upper( Mv_Par10 ) ) + "'"
	cQUERY +="        AND forn.nome            <= '" + AllTrim( Upper( Mv_Par11 ) ) + "'"
	cQUERY +="        AND cid.uf               >= '" + AllTrim( Upper( Mv_Par12 ) ) + "'"
	cQUERY +="        AND cid.uf               <= '" + AllTrim( Upper( Mv_Par13 ) ) + "'" 	  
	cQUERY +="        AND cid.municipio        >= '" + AllTrim( Upper( Mv_Par14 ) ) + "'" 	  
	cQUERY +="        AND cid.municipio        <= '" + AllTrim( Upper( Mv_Par15 ) ) + "'" 	  
	cQUERY +="        AND ISNULL(FORN.INATIVIDADE,0) = 0 "  // Filtra os Fornecedores que estão ativos na base
	IF !Empty(MV_PAR17)
		cQUERY +="     AND forn.nome       LIKE '%"+ ALLTRIM(mV_pAR17) + "%' "
   EndIf
	IF !Empty(MV_PAR18)
		cQUERY +="     AND forn.ID              = '"+ ALLTRIM(mV_pAR18)+ "' "
   EndIf

	IF MV_PAR09 == 1
		cQuery += "ORDER BY ZF5_CODMOT, ZF5_DTSAID, ZF6_CERTIF "
	ELSEIF MV_PAR09 == 2
		cQuery += "ORDER BY ZF5_CODTRA, ZF5_DTSAID, ZF6_CERTIF "
	ELSEIF MV_PAR09 == 3
		cQuery += "ORDER BY ZF6_CODPRO, ZF5_DTSAID, ZF6_CERTIF "
	ELSEIF MV_PAR09 == 4
		cQuery += "ORDER BY ZF6_UF    , ZF5_DTSAID, ZF6_CERTIF "
	ELSEIF MV_PAR09 == 5
		cQuery += "ORDER BY ZF6_NOMMUN, ZF5_DTSAID, ZF6_CERTIF "
	ENDIF

	//cQuery := ChangeQuery(cQuery)
	MemoWrite("IPSF130A.SQL",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	
	TcSetField("TRB01", "ZF6_QTDE1" , "N",8,0)
	TcSetField("TRB01", "ZF6_QTDE2" , "N",8,0)
	TcSetField("TRB01", "ZF6_QTDE3" , "N",8,0)
	DbSelectArea("TRB01")
	Count To nRecno
	DbGotop()
	
	ProcRegua(nRecno)
	
	aList := {}
	If !Eof()
		***********************
		//Seleção por motorista
		***********************
		IF MV_PAR09 == 1
			
			cMotAnt := TRB01->ZF5_CODMOT   
			cNomeAnt:= TRB01->ZF5_NOMMOT
			nQtdTot := 0
			nVlrTot := 0
			nQtdMot := 0
			nVlrMot := 0
			Do While !Eof()
				IncProc()
				If TRB01->ZF5_CODMOT <> cMotAnt
					AAdd(aList,{"SubTotal",cNomeAnt,"",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
					AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","",""})
					nQtdMot := nVlrMot := 0
					cMotAnt := TRB01->ZF5_CODMOT
					cNomeAnt:= TRB01->ZF5_NOMMOT		
					
				EndIf                         
				
				nQtd := TRB01->ZF6_QTDE1 + TRB01->ZF6_QTDE2 + TRB01->ZF6_QTDE3
				                                                                        
				If MV_PAR16 == 1
				 
					AAdd(aList,{TRB01->ZF6_CERTIF,;
					TRB01->ZF6_DESPRO,;
					TRB01->ZF5_DTSAID,;
					TransForm( 	nQtd  ,"@E 999,999,999.99"),;
					TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;
					TRB01->ZF5_NOMMOT,;
					TRB01->ZF6_NOMFOR,;
					TRB01->ZF6_NOMMUN,;
					TRB01->ZF6_UF,;
					TRB01->ZF6_SELECA,;
					TRB01->ZF5_CODTRA,;
					TRB01->ZF5_NOMTRA})
				
				EndIf
									
				nQtdMot += 	nQtd
				nVlrMot += TRB01->ZF6_TOTAL
				nQtdTot += 	nQtd
				nVlrTot += TRB01->ZF6_TOTAL
				DbSkip()
			EndDo
			//AAdd(aList,{"","Total Motorista","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
			AAdd(aList,{"SubTotal",cNomeAnt,"",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
			AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","",""})
			AAdd(aList,{"","Total Geral"    ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","",""})
			
			****************************
			//Seleção por Transportadora
			****************************
		ElseIF MV_PAR09 == 2
			
			cTraAnt := TRB01->ZF5_CODTRA
			cNomeAnt:= TRB01->ZF5_NOMTRA                            
			
			nQtdTot := 0
			nVlrTot := 0
			nQtdTra := 0
			nVlrTra := 0
			Do While !Eof()
				IncProc()
				If TRB01->ZF5_CODTRA <> cTraAnt
					AAdd(aList,{"SubTotal",cNomeAnt,"",TransForm(nQtdTra,"@E 999,999,999.99"),TransForm(nVlrTra,"@E 999,999,999.99"),"","","","","","",""})					
					//AAdd(aList,{"","Total Tranportadora","",TransForm(nQtdTra,"@E 999,999,999.99"),TransForm(nVlrTra,"@E 999,999,999.99"),"","","","","","",""})
					AAdd(aList,{"",""               		,"",""                                    ,""                                    ,"","","","","","",""})
					nQtdTra := nVlrTra := 0
					cTraAnt := TRB01->ZF5_CODTRA
				EndIf   
				
				nQtd := TRB01->ZF6_QTDE1 + TRB01->ZF6_QTDE2 + TRB01->ZF6_QTDE3
	
				If MV_PAR16 == 1				
					AAdd(aList,{TRB01->ZF6_CERTIF,;
									TRB01->ZF6_DESPRO,;
									TRB01->ZF6_DATA,;
									TransForm(	nQtd ,"@E 999,999,999.99"),;
									TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;
									TRB01->ZF5_NOMMOT,;
									TRB01->ZF6_NOMFOR,;
									TRB01->ZF6_NOMMUN,;
									TRB01->ZF6_UF,;
									TRB01->ZF6_SELECA,;
									TRB01->ZF5_CODTRA,;
									TRB01->ZF5_NOMTRA})
				EndIf
													
				nQtdTra += 	nQtd
				nVlrTra += TRB01->ZF6_TOTAL
				nQtdTot += 	nQtd
				nVlrTot += TRB01->ZF6_TOTAL
				DbSkip()
			EndDo
			AAdd(aList,{"SubTotal",cNomeAnt,"",TransForm(nQtdTra,"@E 999,999,999.99"),TransForm(nVlrTra,"@E 999,999,999.99"),"","","","","","",""})					
			//AAdd(aList,{"","Total Transportadora","",TransForm(nQtdTra,"@E 999,999,999.99"),TransForm(nVlrTra,"@E 999,999,999.99"),"","","","","","",""})
			AAdd(aList,{"",""               		 ,"",""                                    ,""                                    ,"","","","","","",""})
			AAdd(aList,{"","Total Geral"    		 ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","",""})
			
			*********************
			//Seleção por Produto
			*********************
		ElseIF MV_PAR09 == 3
			
			cPROAnt  := TRB01->ZF6_CODPRO
			cNomeAnt := TRB01->ZF6_DESPRO
			nQtdTot := 0
			nVlrTot := 0
			nQtdPRO := 0
			nVlrPRO := 0
			Do While !Eof()
				IncProc()
				If TRB01->ZF6_CODPRO <> cPROAnt
					
					AAdd(aList,{"SubTotal",cNomeAnt,"",TransForm(nQtdPRO,"@E 999,999,999.99"),TransForm(nVlrPRO,"@E 999,999,999.99"),"","","","","","",""})
					AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","",""})
					nQtdPRO := nVlrPRO := 0
					cPROAnt := TRB01->ZF6_CODPRO
				EndIf
				
				nQtd := TRB01->ZF6_QTDE1 + TRB01->ZF6_QTDE2 + TRB01->ZF6_QTDE3
				If MV_PAR16 == 1
					AAdd(aList,{TRB01->ZF6_CERTIF,;
					TRB01->ZF6_DESPRO,;
					TRB01->ZF6_DATA,;
					TransForm(	nQtd,"@E 999,999,999.99"),;
					TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;
					TRB01->ZF5_NOMMOT,;
					TRB01->ZF6_NOMFOR,;
					TRB01->ZF6_NOMMUN,;
					TRB01->ZF6_UF,;
					TRB01->ZF6_SELECA,;
					TRB01->ZF5_CODTRA,;
					TRB01->ZF5_NOMTRA})
				EndIf					
				nQtdPRO += 	nQtd //TRB01->ZF6_QTDE
				nVlrPRO += TRB01->ZF6_TOTAL
				nQtdTot += 	nQtd //TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				
				
				// Agrupa pelo tipo de Produto
				//cTpProd := Posicione( "SB1",1, xfilial("SB1") + TRB01->ZF6_CODPRO , "B1_AUTOIND" )
				
				//cTpProd := If( cTpProd == "B" , "O" , cTpProd )
				
				nPos := aScan(aProd,{|x| x[1]== TRB01->ZF6_CODPRO })
				If nPos <= 0
					aAdd( aProd , { TRB01->ZF6_CODPRO , 0 } )
					nPos := Len( aProd )
				EndIf
				aProd[nPos,2] += nQtd
				
				DbSkip()
			EndDo

			AAdd(aList,{"SubTotal ",cNomeAnt,"",TransForm(nQtdPRO,"@E 999,999,999.99"),TransForm(nVlrPRO,"@E 999,999,999.99"),"","","","","","",""})			
			AAdd(aList,{"",""             ,"",""                                    ,""                                    ,"","","","","","",""})
			AAdd(aList,{"","Total Geral"  ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","",""})
	  		
			For nI := 1 To Len( aProd )
				
				If nI == 1
					AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","",""})
				EndIf
				
				AAdd(aList,{"", aProd[nI,1]  ,"",TransForm(aProd[nI,2],"@E 999,999,999.99"),"","","","","","","",""})
				
			Next
			
			*********************
			//por estado
			*********************
		ElseIf MV_PAR09 == 4
			
			cMotAnt := TRB01->ZF6_UF
			nQtdTot := 0
			nVlrTot := 0
			nQtdMot := 0
			nVlrMot := 0
			Do While !Eof()
				IncProc()
				If TRB01->ZF6_UF <> cMotAnt
					AAdd(aList,{"SubTotal",cMotAnt,"",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
					AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","",""})
					nQtdMot := nVlrMot := 0
					cMotAnt := TRB01->ZF6_UF
				EndIf
				
				nQtd := TRB01->ZF6_QTDE1 + TRB01->ZF6_QTDE2 + TRB01->ZF6_QTDE3

				If MV_PAR16 == 1	
					AAdd(aList,{TRB01->ZF6_CERTIF  ,;
					TRB01->ZF6_DESPRO  ,;
					TRB01->ZF5_DTSAID,;
					TransForm(	nQtd ,"@E 999,999,999.99"),;
					TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;
					TRB01->ZF5_NOMMOT,;
					TRB01->ZF6_NOMFOR,;
					TRB01->ZF6_NOMMUN,;
					TRB01->ZF6_UF,;
					TRB01->ZF6_SELECA,;
					TRB01->ZF5_CODTRA,;
					TRB01->ZF5_NOMTRA})
				EndIf					
				nQtdMot += 	nQtd //TRB01->ZF6_QTDE
				nVlrMot += TRB01->ZF6_TOTAL
				nQtdTot += 	nQtd //TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				DbSkip()
			EndDo
			AAdd(aList,{"SubTotal",cMotAnt,"",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
			AAdd(aList,{"",""                ,"",""                                    ,""                                    ,"","","","","","",""})
			AAdd(aList,{"","Total Geral"     ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","",""})
			
			
			*********************
			//Por municipio
			*********************
		ElseIf MV_PAR09 == 5
			
			cMotAnt := TRB01->ZF6_NOMMUN
			nQtdTot := 0
			nVlrTot := 0
			nQtdMot := 0
			nVlrMot := 0
			Do While !Eof()
				IncProc()
				If TRB01->ZF6_NOMMUN <> cMotAnt
					AAdd(aList,{"SubTotal",cMotAnt,"",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
					AAdd(aList,{"",""                  ,"",""                                    ,""                                    ,"","","","","","",""})
					nQtdMot := nVlrMot := 0
					cMotAnt := TRB01->ZF6_NOMMUN
				EndIf
				
				nQtd := TRB01->ZF6_QTDE1 + TRB01->ZF6_QTDE2 + TRB01->ZF6_QTDE3
				If MV_PAR16 == 1	
					AAdd(aList,{TRB01->ZF6_CERTIF  ,;
					TRB01->ZF6_DESPRO  ,;
					TRB01->ZF5_DTSAID	,;
					TransForm( 	nQtd ,"@E 999,999,999.99"),;
					TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;
					TRB01->ZF5_NOMMOT,;
					TRB01->ZF6_NOMFOR,;
					TRB01->ZF6_NOMMUN,;
					TRB01->ZF6_UF,;
					TRB01->ZF6_SELECA,;
					TRB01->ZF5_CODTRA,;
					TRB01->ZF5_NOMTRA})
				EndIf					
				nQtdMot += 	nQtd //TRB01->ZF6_QTDE
				nVlrMot += TRB01->ZF6_TOTAL
				nQtdTot += 	nQtd //TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				DbSkip()
			EndDo
			AAdd(aList,{"SubTotal",cMotAnt,"",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
	//		AAdd(aList,{"","Total do Municipio ","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","",""})
			AAdd(aList,{"",""                   ,"",""                                    ,""                                    ,"","","","","","",""})
			AAdd(aList,{"","Total Geral"     	,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","",""})
			
		EndIf
		
	Else
		Iw_MsgBox("Não há Dados para esta Seleção","","INFO")
		DbCloseArea()
		Return
	EndIf
	DbCloseArea()
	
	If Len( aList ) <= 0
		Iw_MsgBox("Não há Dados para esta Seleção","","INFO")
		Return
	EndIf
	
	Define MsDialog oDlgAlt Title cTitulo From 0,0 To 560,1000 Pixel of oMainWnd
	
	@ 255,190 	Button "Ok"                    Size 060,15 Of oDlgAlt Pixel Action(lOk:=.T. ,oDlgAlt:End())
	@ 255,260 	Button "Imprime"               Size 060,15 Of oDlgAlt Pixel Action(U_ImprimeA(aList),oDlgAlt:End())
	
	@ 010,010 	ListBox oLbx;
	Fields 	Header 	"Certificado",;
							"Produto",;
							"Data",;
							"Qtde",;
							"Valor",;
							"Motorista",;
							"Forncedor",;
							"Cidade",;
							"UF",;
							"Adquirido",;
							"Cod Transp",;
							"Nome Trans",;
							Size 	480,220;
							Of 	oDlgAlt;
							Pixel
	
	oLbx:SetArray( aList )
	//oLbx:Align := 3
	
	oLbx:bLine := {|| {	aList[oLbx:nAt,01],;
	                     aList[oLbx:nAt,02],;
	                     aList[oLbx:nAt,03],;
	                     aList[oLbx:nAt,04],;
	                     aList[oLbx:nAt,05],;
	                     aList[oLbx:nAt,06],;
					    		aList[oLbx:nAt,07],;
								aList[oLbx:nAt,08],;
								aList[oLbx:nAt,09],;
								aList[oLbx:nAt,10],;
								aList[oLbx:nAt,11],;
								aList[oLbx:nAt,12]}}
	
	Activate MsDialog oDlgAlt Centered
	
Return()
	
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSF130   ºAutor  ³Microsiga           º Data ³  12/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ImprimeA(aList)

	//VARIAVEIS DO LAYOUT
	LOCAL nLININI 	:= 100
	LOCAL nCOLINI 	:= 100
	LOCAL nLINFIM 	:= 2200
	LOCAL nCOLFIM 	:= 3300
	PRIVATE lCancel  := .t.
	
	//FONTES DO LAYOUT
	Private oFont8n  	:= TFont():New("Arial"				,9,08,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont8		:= TFont():New("Arial"				,9,08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont9n  	:= TFont():New("Arial"				,9,09,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont9		:= TFont():New("Arial"				,9,09,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont10n 	:= TFont():New("Arial"				,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont10  	:= TFont():New("Arial"				,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont11n 	:= TFont():New("Arial"				,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont11  	:= TFont():New("Arial"				,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont12n 	:= TFont():New("Arial"				,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont12  	:= TFont():New("Arial"				,9,12,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont14n 	:= TFont():New("Arial"				,9,14,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont14  	:= TFont():New("Arial"				,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oLuci10	:= TFont():New("Lucida Console"	,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oLuci10n	:= TFont():New("Lucida Console"	,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oLuci09	:= TFont():New("Lucida Console"	,9,09,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oLuci09n	:= TFont():New("Lucida Console"	,9,09,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oLuci08	:= TFont():New("Lucida Console"	,9,08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oLuci08n	:= TFont():New("Lucida Console"	,9,08,.T.,.T.,5,.T.,5,.T.,.F.)
	Private nLIN 		:= 100
	Private nPAG		:= 1
	Private cREPTITLE	:= ""
	Private cBITMAP 	:= "IPSLOGO.bmp"
	
	cREPTITLE := "CONTRL. DE REC. DE ÓLEO DA COL.:"
	
	oPrint:=TMSPrinter():New( "CONTROLE" )
	oPrint:SetLandscape() //SetPortrait()	//
	oPRINT:STARTPAGE()
	
	CABEC( nPag )
	
	For nC := 1 To Len(aList)
		
		IF nLIN >= 2400

			nPag += 1
			CABEC( nPag )
						
		ENDIF
		
		**************************************************************
		//Uso esta condição para imprimir em Negrito os valores totais
		**************************************************************
		IF	"Total" $ aLIST[nC,02]
			oPrint:SAY	(nLIN,0100, IIf( ValType( aLIST[nC,01] ) = "N", cValToChar( aLIST[nC,01] ), aLIST[nC,01] ) ,oFONT8)
			oPrint:SAY	(nLIN,0225, SUBSTR(aLIST[nC,02],1,30) ,oFONT8n)
			oPrint:SAY	(nLIN,0750, aLIST[nC,03] ,oFONT8)
			oPrint:SAY	(nLIN,0815, aLIST[nC,04] ,oLUCI08n)

			// Para o Total Geral que tenha valores em milhar ( 1.000,00 ) coloca mais a direita
			If "Geral" $ aLIST[nC,02] .And. "." $ aLIST[nC,05]
				oPrint:SAY	(nLIN,1065, aLIST[nC,05] ,oLUCI08n)
			Else
				oPrint:SAY	(nLIN,0995, aLIST[nC,05] ,oLUCI08n)
			EndIf

			oPrint:SAY	(nLIN,1300, SUBSTR(IIf( ValType( aLIST[nC,06] ) = "N", cValToChar( aLIST[nC,06] ), aLIST[nC,06] ),1,30) ,oFONT8)
			oPrint:SAY	(nLIN,1850, SUBSTR(aLIST[nC,07],1,30) ,oFONT8)
			oPrint:SAY	(nLIN,2450, aLIST[nC,08] ,oFONT8)
			oPrint:SAY	(nLIN,2780, aLIST[nC,09] ,oFONT8)
			//oPrint:SAY	(nLIN,2800, aLIST[nC,10] ,oFONT8)
			//oPrint:SAY	(nLIN,2900, aLIST[nC,11] ,oFONT8)
			oPrint:SAY	(nLIN,2830, SUBSTR(IIf( ValType( aLIST[nC,12] ) = "N", cValToChar( aLIST[nC,12] ), aLIST[nC,12] ),1,30) ,oFONT8)
			nLIN := nLIN+50
		ELSE
			oPrint:SAY	(nLIN,0100, IIf( ValType( aLIST[nC,01] ) = "N", cValToChar( aLIST[nC,01] ), aLIST[nC,01] ) ,oFONT8)
			oPrint:SAY	(nLIN,0225, SUBSTR(aLIST[nC,02],1,30) ,oFONT8)
			oPrint:SAY	(nLIN,0750, aLIST[nC,03] ,oFONT8)
			oPrint:SAY	(nLIN,0850, aLIST[nC,04] ,oLUCI08)
			oPrint:SAY	(nLIN,1030, aLIST[nC,05] ,oLUCI08)
			oPrint:SAY	(nLIN,1300, SUBSTR(IIf( ValType( aLIST[nC,06] ) = "N", cValToChar( aLIST[nC,06] ), aLIST[nC,06] ),1,30) ,oFONT8)
			oPrint:SAY	(nLIN,1850, SUBSTR(aLIST[nC,07],1,30) ,oFONT8)
			oPrint:SAY	(nLIN,2450, aLIST[nC,08] ,oFONT8)
			oPrint:SAY	(nLIN,2755, aLIST[nC,09] ,oFONT8)
			//oPrint:SAY	(nLIN,2800, aLIST[nC,10] ,oFONT8)
			//oPrint:SAY	(nLIN,2900, aLIST[nC,11] ,oFONT8)
			oPrint:SAY	(nLIN,2830, SUBSTR(IIf( ValType( aLIST[nC,12] ) = "N", cValToChar( aLIST[nC,12] ), aLIST[nC,12] ),1,30) ,oFONT8)
			nLIN := nLIN+50
		ENDIF
	Next
	
	oPrint:ENDPAGE()   	// Inicia uma nova página
	oPRINT:PREVIEW()
	
	
Return()
	
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSF130   ºAutor  ³Microsiga           º Data ³  12/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Cabec( _nPag )

	LOCAL NomeProg := "IPSF130"
	nLIN := 100
	
	//GRADE DE IMPRESSAO
	/*
	FOR nV := 0 TO 3300 STEP 100
		oPrint:SAY (1,nV,TRANSFORM(nV,"@E 9999"), oFONT8)
	NEXT
	
	FOR nH := 0 TO 2200 STEP 50
		oPrint:SAY (nH,0,TRANSFORM(nH,"@E 9999"), oFONT8)
	NEXT
	*/
	
	
	If _nPAG > 1
		oPrint:ENDPAGE()   	// Inicia uma nova página
		oPRINT:STARTPAGE()
	EndIf
	
	cREPTITLE:="CONSULTA DE CERTIFICADOS COLETADOS "

	IF MV_PAR09 == 1
		cORDEM := "POR MOTORISTA"
	ELSEIF MV_PAR09 == 2
		cORDEM := "POR TRANSPORTADORA"
	ELSEIF MV_PAR09 == 3
		cORDEM := "POR PRODUTO"
	ELSEIF MV_PAR09 == 4
		cORDEM := "POR ESTADO"
	ELSEIF MV_PAR09 == 5
		cORDEM := "POR MUNICIPIO"
	ENDIF
	
	//DIMENSOES DA CABEC BOX
	oPrint:BOX	(nLIN   ,0100,nLIN+200,3300) //CABEC REPORT BOX 200x2100 Px
	oPrint:BOX	(nLIN+10,0110,nLIN+190,3290)
	//DADOS DA CABEC BOX
	oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0180 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA
	oPrint:SAY	(nLIN+050,0550, NomeProg+"-"+DTOC(dDATABASE), oFONT8n )
	oPrint:SAY	(nLIN+080,0550, "Pag: "+ALLTRIM(TRANSFORM(nPAG,"@E 999")), oFONT8 )
	oPrint:SAY	(nLIN+110,0550, TIME(), oFONT8n )
	oPrint:SAY	(nLIN+050,0900, "INDÚSTRIA PETROQUÍMICA SUL", oFONT8n )
	oPrint:SAY	(nLIN+100,0900, cREPTITLE+cORDEM, oFONT12N )
	nLIN := 350
	
	//IMPRIME O SEGUNDO CABEÇALHO
	oPrint:SAY	(nLIN,0100, "CERTIF.", oFONT8n )	  		 //1
	oPrint:SAY	(nLIN,0225, "PRODUTO", oFONT8n )        //2
	oPrint:SAY	(nLIN,0750, "DATA", oFONT8n )           //3
	oPrint:SAY	(nLIN,0990, "QTDE", oFONT8n )           //4
	oPrint:SAY	(nLIN,1150, "VALOR", oFONT8n )          //5
	oPrint:SAY	(nLIN,1300, "MOTORISTA", oFONT8n )      //6
	oPrint:SAY	(nLIN,1850, "FORNECEDOR", oFONT8n )     //7
	oPrint:SAY	(nLIN,2450, "CIDADE", oFONT8n )         //8
	oPrint:SAY	(nLIN,2755, "UF", oFONT8n )             //9
	//oPrint:SAY	(nLIN,2800, "ADQUIRIDO", oFONT8n )      //10
	//oPrint:SAY	(nLIN,2900, "COD. TRANSP.", oFONT8n )   //11
	oPrint:SAY	(nLIN,2830, "NOME TRANSP.", oFONT8n )   //12
	nLIN := nLIN+50
	oPrint:LINE	(nLIN,0100,nLIN,3300 )
	nLIN := nLIN+50
	
	
RETURN()
