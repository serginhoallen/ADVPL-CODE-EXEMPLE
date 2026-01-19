#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF18   บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Extrato de Adiantamento de Coleta                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF18()

	Private aLinha       := {}
	Private cDesc1       := "Emitir relatorio de Extrato de Adiantamento de Coleta"
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Extrato de Adiantamento de Coleta"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "M"
	Private nomeprog     := "IPSF18" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := PADR("IPSF18",10)
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF18" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "SE2"
	Private Cabec2       := ""
	Private Cabec1       :=   "Fornecedor(Transportadora)  Pref Numero   Parc Tipo Natureza   Emissao  Vencto     Vlr Orig      Saldo Enc Motorista                |"
	                        // xxxxxx xx AAAAAAAAAAAAAAAAA xxx xxxxxxxxx xxx  xxx  xxxxxxxxxx 99/99/99 99/99/99 999,999.99 999,999.99 XXX 999999 99 XXXXXXXXXXXXXXX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13
	                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/
	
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
	
	DbSelectArea("SE2") 
	DbSetOrder(1)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RptStatus({|| FImpre() },"Imprimindo.. ","Aguarde.." ) 
	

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


	Local cCodigo  := "" 
	Local cLoja    := ""
	Local nTotMotA := 0
	Local nTotMotB := 0
	Local nTotForA := 0
	Local nTotForB := 0
	Local nTotGerA := 0
	Local nTotGerB := 0
                           
	DbSelectArea("SE2") 
	DbSetOrder(1)
	
	SetRegua( RecCount() ) 
/*	
	cQuery := "SELECT E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA,E2_NOMFOR,E2_NATUREZ,E2_EMISSAO,E2_VENCTO,E2_VALOR,E2_SALDO,E2_MOTORIS,E2_MOTLOJA "
	cQuery += "  FROM " + RetSQLName("SE2") + " SE2, " 
	cQuery +=             RetSQLName("SA4") + " SA4  "
	cQuery += "     WHERE A4_FILIAL   = '" + xFilial("SA4")      + "'"
	cQuery += "       AND A4_COD     >= '" + Mv_Par01            + "'"
	cQuery += "       AND A4_COD     <= '" + Mv_Par02            + "'"
	cQuery += "       AND A4_FORNECE  = E2_FORNECE  "
	cQuery += "       AND A4_LOJA     = E2_LOJA     "    
	cQuery += "       AND E2_FILIAL   = '" + xFilial("SE2")      + "'" 
	//cQuery += "       AND E2_PREFIXO  = '" + GetMv("IP_PREFADI") + "'"
	cQuery += "       AND E2_MOTORIS >= '" + Mv_Par03            + "'"
	cQuery += "       AND E2_MOTORIS <= '" + Mv_Par04            + "'"
	cQuery += "       AND E2_MOTORIS <> '" + Space(6)            + "'"
	cQuery += "       AND E2_EMISSAO >= '" + DtoS( Mv_Par05 )    + "'"
	cQuery += "       AND E2_EMISSAO <= '" + DtoS( Mv_Par06 )    + "'"
	cQuery += "       AND E2_TIPO     = 'PA ' " 
	cQuery += "       AND SA4.D_E_L_E_T_ <> '*' " 
	cQuery += "       AND SE2.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY E2_FILIAL,E2_FORNECE,E2_LOJA,E2_MOTORIS,E2_MOTLOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO "
  */




	cQuery := "SELECT E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA,E2_NOMFOR,E2_NATUREZ,E2_EMISSAO,E2_VENCTO,E2_VALOR,E2_SALDO,E2_MOTORIS,E2_MOTLOJA "
	cQuery += "  FROM " + RetSQLName("SE2") + " SE2, " 
	cQuery +=             RetSQLName("SA2") + " SA2  "
	cQuery += "     WHERE A2_FILIAL   = '" + xFilial("SA2")      + "'"
	cQuery += "       AND A2_TRANSP  >= '" + Mv_Par01            + "'"
	cQuery += "       AND A2_TRANSP  <= '" + Mv_Par02            + "'"
	cQuery += "       AND A2_COD      = E2_FORNECE  "
	cQuery += "       AND A2_LOJA     = E2_LOJA     "    
	cQuery += "       AND E2_FILIAL   = '" + xFilial("SE2")      + "'" 
	//cQuery += "       AND E2_PREFIXO  = '" + GetMv("IP_PREFADI") + "'"
	cQuery += "       AND E2_MOTORIS >= '" + Mv_Par03            + "'"
	cQuery += "       AND E2_MOTORIS <= '" + Mv_Par04            + "'"
	cQuery += "       AND E2_MOTORIS <> '" + Space(6)            + "'"
	cQuery += "       AND E2_EMISSAO >= '" + DtoS( Mv_Par05 )    + "'"
	cQuery += "       AND E2_EMISSAO <= '" + DtoS( Mv_Par06 )    + "'"
	cQuery += "       AND E2_TIPO     = 'PA ' " 
	cQuery += "       AND SA2.D_E_L_E_T_ <> '*' " 
	cQuery += "       AND SE2.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY E2_FILIAL,E2_FORNECE,E2_LOJA,E2_MOTORIS,E2_MOTLOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO "



	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)                       
	TcSetField("TW1","E2_EMISSAO","D",8,0)
	TcSetField("TW1","E2_VENCTO" ,"D",8,0)
	DbGoTop()
	While !Eof()         
	   
		If Li > 55
		   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
	                
	    cFornec  := TW1->E2_Fornece
	    cLojaFor := TW1->E2_Loja
	    cNomeFor := SubStr( Posicione( "SA2",1, xFilial("SA2") + TW1->E2_Fornece + TW1->E2_Loja , "A2_NREDUZ" ) , 1 , 16 )//SubStr(TW1->E2_NomFor,17)
	    nTotForA := 0
	    nTotForB := 0
	    While !Eof() .And. cFornec + cLojaFor == TW1->E2_Fornece + TW1->E2_Loja

			cMotoris := TW1->E2_Motoris
		    cLojaMot := TW1->E2_MotLoja
		    nTotMotA := 0
		    nTotMotB := 0
		    While !Eof() .And. cMotoris + cLojaMot == TW1->E2_Motoris + TW1->E2_MotLoja
	
	         	IncRegua() 

				If Li > 55
				   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
				EndIf
		

				cNomeMot   := SubStr( Posicione( "SA2",1, xFilial("SA2") + TW1->E2_Motoris + TW1->E2_MotLoja , "A2_NREDUZ" ) , 1 , 15 )	

				If Mv_Par07 == 1 //Analitico			
		
					cEncerrado := If( TW1->E2_Saldo == 0 , "SIM", " " )
					
					Li += 1 
					@ Li, 001 PSay TW1->E2_Fornece + " " + TW1->E2_Loja
					@ Li ,011 PSay cNomeFor
					@ Li ,028 PSay TW1->E2_Prefixo
					@ Li ,032 PSay TW1->E2_Num
					@ Li ,042 PSay TW1->E2_Parcela
					@ Li ,047 PSay TW1->E2_Tipo
					@ Li ,052 PSay TW1->E2_Natureza
					@ Li ,063 PSay TW1->E2_Emissao
					@ Li ,072 PSay TW1->E2_Vencto
					@ Li ,081 PSay TW1->E2_Valor     Picture "@E 999,999.99"		  
				    @ Li ,092 PSay TW1->E2_Saldo     Picture "@E 999,999.99"		  
				    @ Li ,103 PSay cEncerrado
				    @ Li, 107 PSay TW1->E2_Motoris + " " + TW1->E2_MotLoja
					@ Li ,117 PSay cNomeMot
				    
				EndIf
				
				//Sub-Totais       
				nTotMotA += TW1->E2_Valor                       
			    nTotMotB += TW1->E2_Saldo 

			    nTotForA += TW1->E2_Valor                       
			    nTotForB += TW1->E2_Saldo 

			    nTotGerA += TW1->E2_Valor                       
		    	nTotGerB += TW1->E2_Saldo 
			    
				DbSelectArea("TW1")
			    DbSkip()
			EndDo
            
			If nTotMotA > 0
				
				Li += 2 
				@ Li, 030  PSay "Total do Motorista ->( " + AllTrim(cNomeMot) + " ) "  
				@ Li ,078  PSay nTotMotA  Picture "@E 99,999,999.99"
				@ Li ,089  PSay nTotMotB  Picture "@E 99,999,999.99"
				Li += 1 
				
				nTotMotA := 0
	  	        nTotMotB := 0
				
			EndIf	

		EndDo

		If nTotForA > 0
			
			Li += 2 
			@ Li, 015  PSay "Total do Fornecedor ->( " + AllTrim(cNomeFor) + " ) " 
			@ Li ,078  PSay nTotForA  Picture "@E 99,999,999.99"
			@ Li ,089  PSay nTotForB  Picture "@E 99,999,999.99"
			Li += 1 
			
			nTotForA := 0
  	        nTotForB := 0
			
		EndIf	
		
	EndDo		
	TW1->( DbCloseArea() )	        
	            
	If nTotGerA > 0
	
		Li += 2 
		@ Li, 000  PSay "Total Geral -> " 
		@ Li ,077  PSay nTotGerA  Picture "@E 999,999,999.99"
		@ Li ,088  PSay nTotGerB  Picture "@E 999,999,999.99"
       
		Roda(0,"",Tamanho)

	EndIf	
	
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
	aAdd( aPerg , { "01", "Da Transportadora ....?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA4", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate a Transportadora..?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA4", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Do Fornecedor ........?", "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Ate o Fornecedor .....?", "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Da Emissao ...........?", "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "06", "Ate a Emissao ........?", "mv_ch6", "D",  8 , 0 ,"MV_PAR06","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
    aAdd( aPerg , { "07", "Analitico/Sint้tico...?", "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C" ,"   ", "Analitico","Sintetico" ,""           ,""           ," ", " " ,""   ,""   })
	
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
