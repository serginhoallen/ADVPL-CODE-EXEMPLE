#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF450  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relacao de Fonecedores Inativos                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF450()

	Private aLinha       := {}
	Private cDesc1       := "Emitir Relacao de Fonecedores Inativos  "
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Relacao de Fonecedores Inativos  "
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "G"
	Private nomeprog     := "IPSF450" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := PADR("IPSF45",10)
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF450" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "SE2"
	Private Cabec1       :=   "                              F O R N E C E D O R                                                                                                       |                C O L E T A S                    "
	Private Cabec2       :=   "CNPJ            RAZAO SOCIAL                             ENDERECO                                 BAIRRO          CIDADE                UF  TELEFONE    | Ult Coleta   Qtd Tot Oleo   Nr.Coleta     Media "
	                        // xxxxxxxxxxxxxxx AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAaaaaaaaaa XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX xxxxxxxxxxxxxxx XXXXXXXXXXXXXXXXXXXX  xxx xxxxxxxxxX   XX/XX/XXXX  999,999,999.99  xxxxxx     xxxxxxxxxx 99/99/99 99/99/99 999,999.99 999,999.99 XXX 999999 99 XXXXXXXXXXXXXXX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13       14        15         16       17        18        190
	                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/
	
	DbSelectArea(cString)
	
	ValidPerg()
	
	If !Pergunte(cPerg,.t.)
		Return	
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a interface padrao com o usuario...                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
	
	If nLastKey == 27
		Return
	EndIf
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
	
	DbSelectArea("SA2") 
	DbSetOrder(1)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| FImpre() },"Imprimindo.. ","Aguarde.." ) 
	

	If aReturn[5] == 1
		ourspool(wnrel) //Chamada do Spool de Impressao
	Endif
	MS_FLUSH() //Libera fila de relatorios em spool
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FIMPRE   บ Autor ณ Fernando Mazzarolo บ Data ณ  11/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina Principal de Impressao                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FImpre()


	DbSelectArea("SA2") 
	DbSetOrder(1)
	ProcRegua( RecCount() )
	      
	nReg   := 0
	aDados := {}
	cQuery := "SELECT A2_FILIAL,A2_COD,A2_CGC,A2_LOJA,A2_NOME,A2_EST,A2_MUNCOL,A2_CEP,A2_TEL,A2_END,A2_BAIRRO "
	cQuery += "  FROM " + RetSQLName("SA2") + " SA2  "
	cQuery += "     WHERE A2_FILIAL   = '" + xFilial("SA2")      + "'"
	cQuery += "       AND A2_COD     >= '" + Mv_Par01            + "'"
	cQuery += "       AND A2_COD     <= '" + Mv_Par02            + "'"
	cQuery += "       AND A2_EST     >= '" + Mv_Par03            + "'"
	cQuery += "       AND A2_EST     <= '" + Mv_Par04            + "'"
	cQuery += "       AND A2_MUNCOL  >= '" + Mv_Par05            + "'"
	cQuery += "       AND A2_MUNCOL  <= '" + Mv_Par06            + "'"
	cQuery += "       AND ( A2_TPFOR = '2' OR A2_TPFOR = '3' )  "    
	cQuery += "       AND SA2.D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)                       
	DbGoTop()
	While !Eof()         
                                                      
		nReg += 1
		
    	IncProc( " Processando: " + cValtoChar(nReg ) )

                                                     
        nCont   := 0	                
        cColeta := ""
        nQtdTot := 0                       
        dData   := CtoD("")                   
        
        lInativo := .t.
        cQuery := "SELECT ZF6_CODFOR, SUM(ZF6_QTDE) ZF6_QTDE "
		cQuery += "  FROM " + RetSQLName("ZF6") + " ZF6, " + RetSQLName("ZF5") + " ZF5 " 
		cQuery += "     WHERE ZF6_FILIAL  = '" + xFilial("ZF6")      + "'"
		cQuery += "       AND ZF6_CODFOR  = '" + TW1->A2_Cod         + "'"
		cQuery += "       AND ZF6_DATA    > '" + DtoS(Mv_Par07)      + "'"
		cQuery += "       AND ZF6_STATUS  = 'S' "                           
		cQuery += "       AND ZF5_COLETA  = ZF6_COLETA "                           
		cQuery += "       AND ZF5_CODMOT >= '" + Mv_Par09    + "'"                           
		cQuery += "       AND ZF5_CODMOT <= '" + Mv_Par10    + "'"                           
		cQuery += "       AND ZF5.D_E_L_E_T_ <> '*' " 
		cQuery += "       AND ZF6.D_E_L_E_T_ <> '*' " 
		cQuery += " GROUP BY ZF6_CODFOR"  
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW3",.F.,.T.)                   
		If !Eof() .And. TW3->Zf6_QTDE > 0
			lInativo := .f.        
        EndIf
		TW3->( DbCloseArea() )
		
		
		If lInativo         
             
        	//Verifica os dados das ultimas coletas
			cQuery := "SELECT ZF6_COLETA, SUM(ZF6_QTDE) ZF6_QTDE, MAX(ZF6_DATA) ZF6_DATA  "
			cQuery += "  FROM " + RetSQLName("ZF6") + " ZF6, " + RetSQLName("ZF5") + " ZF5 " 
			cQuery += "     WHERE ZF6_FILIAL  = '" + xFilial("ZF6")      + "'"
			cQuery += "       AND ZF6_CODFOR  = '" + TW1->A2_Cod         + "'"
			cQuery += "       AND ZF6_DATA    < '" + DtoS(Mv_Par07)      + "'"
			cQuery += "       AND ZF6_STATUS  = 'S' "           
			cQuery += "       AND ZF5_COLETA  = ZF6_COLETA "                           
			cQuery += "       AND ZF5_CODMOT >= '" + Mv_Par09    + "'"                           
			cQuery += "       AND ZF5_CODMOT <= '" + Mv_Par10    + "'"                           
			cQuery += "       AND ZF5.D_E_L_E_T_ <> '*' " 
			cQuery += "       AND ZF6.D_E_L_E_T_ <> '*' " 
			cQuery += " GROUP BY ZF6_COLETA"  
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                   
			TcSetField("TW2","ZF6_DATA","D",8,0)    
			DbGoTop()
			While !Eof()         
		                                                      
				nCont   += 1       
				nQtdTot += TW2->ZF6_QTDE
	            cColeta := TW2->ZF6_COLETA
	            dData   := TW2->ZF6_DATA
	            
				DbSelectArea("TW2")
			    DbSkip()
			EndDo		
			TW2->( DbCloseArea() )	        
				
	        cDescMun := Posicione( "ZF3",1,xFilial( "ZF3")+ TW1->A2_MUNCOL ,"ZF3_DESCMU" )                                                      
	                    
	
	        If nCont >= Mv_Par08 .And. nCont > 0 // Maior que a Frequencia Minima
	                                            
				aAdd( aDados, { TW1->A2_CGC, TW1->A2_NOME, cDescMun ,TW1->A2_EST ,TW1->A2_TEL,TW1->A2_CEP , dData, nQtdTot , nCont , ( nQtdTot/nCont) , TW1->A2_END , TW1->A2_BAIRRO } )
				///					1			2				3         4            5            6          7      8        9           10                11           12
	
			EndIf
	        
		EndIf



		DbSelectArea("TW1")
	    DbSkip()
	EndDo		
	TW1->( DbCloseArea() )	        


    Titulo += " - Desde : " + DtoC( Mv_Par07 )

    ProcRegua(Len( aDados ))
    For nI := 1 To Len( aDados )

	   
		If Li > 60
		   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
	                
	    IncProc("Imprimindo: "  + Str( nI )) 
  
//	Private Cabec1       :=   "                              F O R N E C E D O R                                                                                                       |                C O L E T A S                    "
//	Private Cabec2       :=   "CNPJ            RAZAO SOCIAL                             ENDERECO                                 BAIRRO          CIDADE                UF  TELEFONE    | Ult Coleta   Qtd Tot Oleo   Nr.Coleta     Media "
	                        // xxxxxxxxxxxxxxx AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAaaaaaaaaa XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX xxxxxxxxxxxxxxx XXXXXXXXXXXXXXXXXXXX  xxx xxxxxxxxxX   XX/XX/XXXX  999,999,999.99  xxxxxx     xxxxxxxxxx 99/99/99 99/99/99 999,999.99 999,999.99 XXX 999999 99 XXXXXXXXXXXXXXX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13       14        15         16       17        18        190
	                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/
		Li += 1 
		@ Li, 001 PSay aDados[nI,1] //cnpj
		@ Li ,016 PSay Left(aDados[nI,2],40) //cNomeFor
		@ Li ,057 PSay Left(aDados[nI,11],40) //ENDERECO
		@ Li ,098 PSay Left(aDados[nI,12],15) //BAIRRO
		@ Li ,114 PSay Left(aDados[nI,3],20) //cidade
		@ Li ,137 PSay aDados[nI,4] //uf
		@ Li ,141 PSay Left(aDados[nI,5],10) //tel
		@ Li ,153 PSay aDados[nI,7] //data
		@ Li ,165 PSay aDados[nI,8]     Picture "@E 999,999,999.99"		  
	    @ Li ,182 PSay aDados[nI,9]     Picture "@E 999999"		  
	    @ Li ,192 PSay aDados[nI,10]    Picture "@E 999,999.99"		  
		
	Next

	Roda(0,"",Tamanho)


Return
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Do Fornecedor ........?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA2" , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Fornecedor .....?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA2" , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Do Estado ... ........?", "mv_ch3", "C",  2 , 0 ,"MV_PAR03","G" ,"12 " , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Ate o Estado .... ....?", "mv_ch4", "C",  2 , 0 ,"MV_PAR04","G" ,"12 " , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Do Municipio..........?", "mv_ch5", "C",  7 , 0 ,"MV_PAR05","G" ,"ZF3" , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "06", "Ate o Municipio ......?", "mv_ch6", "C",  7 , 0 ,"MV_PAR06","G" ,"ZF3" , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
    aAdd( aPerg , { "07", "Data .................?", "mv_ch7", "D",  8 , 0 ,"MV_PAR07","G" ,""    , ""         ,""           ,""           ,""           ," ", " " ,""   ,""   })
    aAdd( aPerg , { "08", "Frequen Minima Coleta ?", "mv_ch8", "N",  5 , 0 ,"MV_PAR08","G" ,""    , ""         ,""           ,""           ,""           ," ", " " ,""   ,""   })
  	aAdd( aPerg , { "09", "Do Motorista .........?", "mv_ch9", "C",  6 , 0 ,"MV_PAR09","G" ,"SA2" , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "10", "Ate o Motorista  .....?", "mv_cha", "C",  6 , 0 ,"MV_PAR10","G" ,"SA2" , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })

    	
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
