#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF420  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relacao de Coletas por Transportador                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF420()

	Private aLinha       := {}
	Private cDesc1       := "Emitir Relatorio de Coletas por Transportador"
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Relacao de Coletas por Transportador"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "G"
	Private nomeprog     := "IPSF420" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := PADR("IPSF42",10)
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF42" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "ZF5"
	Private Cabec2       := ""
	Private Cabec1       :=   "Transportadora                           Placa      Produto             Litragem    Vlr Uni        Valor NF  Certificados"
	                        // AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA  XXXXXXXXXX XXXXXXXXXXXXXXX 99,999,999.99 999.9999999 99,999,999.99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13       14        15        16        17        18       19        20         21
	                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/
	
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
	Local nTotSub1 := nTotSub2 :=  0
	Local nTotGer1 := nTotGer2 :=  0             
	Local nTotPlc1 := nTotPlc2 :=  0
	Local nCertif  := 0
	Local nPos     := 0
   Local aDados   := {}
   Local aCertif  := {}
    
	DbSelectArea("ZF5") 
	DbSetOrder(1)
	
	SetRegua( RecCount() ) 

	cQuery := "SELECT ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,ZF5_CODPRO,ZF5_COLETA, ZF5_QBRUTA,ZF5_VALCER "
	cQuery += "  FROM " + RetSQLName("ZF5") 
	cQuery += "     WHERE ZF5_FILIAL   = '" + xFilial("ZF5")      + "'"
	cQuery += "       AND ZF5_CODTRA  >= '" + Mv_Par01            + "'"
	cQuery += "       AND ZF5_CODTRA  <= '" + Mv_Par02            + "'"
	cQuery += "       AND ZF5_PLVEIC  >= '" + Mv_Par03            + "'"
	cQuery += "       AND ZF5_PLVEIC  <= '" + Mv_Par04            + "'"
	cQuery += "       AND ZF5_DTSAID  >= '" + DtoS( Mv_Par05 )    + "'"
	cQuery += "       AND ZF5_DTSAID  <= '" + DtoS( Mv_Par06 )    + "'"

	// Filtrar as NF's jแ geradas
	If Mv_Par07 = 1 // Nใo
		cQuery += "    AND ZF5_NFDECE  = '"  + Space(12)           + "'"
	Else
		cQuery += "    AND ZF5_NFDECE  <> '" + Space(12)           + "'"
	EndIf

	cQuery += "       AND ZF5_STATUS  = 'S' " 
	cQuery += "       AND D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,ZF5_CODPRO "
	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)
	                       
	DbGoTop()
	While !Eof()         
	   
 		lCont   := .t.
	   aCertif := {}
		cQuery  := "SELECT ZF6_FILIAL,ZF6_CERTIF,ZF6_COLETA,ZF6_TES,ZF6_NF "
		cQuery  += "  FROM " + RetSQLName("ZF6") 
		cQuery  += "     WHERE ZF6_FILIAL   = '" + xFilial("ZF6")      + "'"
		cQuery  += "       AND ZF6_COLETA   = '" + TW1->ZF5_COLETA     + "'"
		cQuery  += "       AND ZF6_STATUS   = 'S' " 
		cQuery  += "       AND D_E_L_E_T_ <> '*' " 
		cQuery  += " ORDER BY ZF6_FILIAL,ZF6_CERTIF "
		cQuery  := ChangeQuery(cQuery)                           
		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                       
		DbGoTop()
		While !Eof()         
    				    
            //aDados[nPos,6] += TW2->ZF6_CERTIF + ","         
	        AADD( aCertif, TW2->ZF6_CERTIF )
	                     
	        If ( ( TW2->ZF6_TES == "101" ) .Or. ( !Empty(TW2->ZF6_NF) ) ) //TES DE NF DO PRODUTOR  ou possui nf
		        	lCont := .f.
	        EndIf
	        
	        DbSelectArea("TW2")
        	DbSkip()
		EndDo                
		TW2->( DbCloseArea() )
		
		If lCont 
			
			// Ordena o array
   		If Len( aCertif ) > 0
   			aCertif := aSort( aCertif,,, { |x,y| x < y } )
			EndIf

			nPos  := aScan( aDados,{|x| X[1] == TW1->ZF5_CODTRA .And. X[2] == TW1->ZF5_PLVEIC .And. X[3] == TW1->ZF5_CODPRO  })		
	   
		   If nPos <= 0
		      aAdd( aDados,{ TW1->ZF5_CODTRA , TW1->ZF5_PLVEIC , TW1->ZF5_CODPRO , 0 , 0 , {} }) 
		      //                      1             2                   3          4   5   6
		    	nPos := Len( aDados)
		   EndIf
		                                     
		   aDados[nPos,4] += TW1->ZF5_QBRUTA
	      aDados[nPos,5] += TW1->ZF5_VALCER
	      
	      For nCertif := 1 To Len( aCertif )
	      	AADD( aDados[nPos,6], aCertif[ nCertif ] )
	      Next
	        
		EndIf	

		DbSelectArea("TW1")
		DbSkip()
		
	EndDo		
	TW1->( DbCloseArea() )
	        
	If Len( aDados) > 0
	
		 cTransp := aDados[1,1]
		 cPlaca  := aDados[1,2]

	EndIf     
	
	 
	For nI := 1 To Len( aDados )
	
 	   // Ordena todos os Certificados da posi็ใo 6
	 	aDados[nI,6] := aSort( aDados[nI,6],,, { |x,y| x < y } )
	    
		If Li > 60
		   	Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		   	@ Li ,000 PSay "Periodo: " + DtoC(Mv_Par05) + " a " + DtoC(Mv_Par06) 
			Li += 2	
		EndIf
	    If cPlaca <> aDados[nI,2]
	    
		    Li += 2 
			@ Li, 000 PSay "Total Placa->( " + cPlaca + " )" 
			@ Li ,068 PSay nTotPlc1            Picture "@E 99,999,999.99" 
			@ Li ,094 PSay nTotPlc2            Picture "@E 99,999,999.99" 
			Li += 1 
  			nTotPlc1 := nTotPlc2 :=  0			
  			
	    EndIf
	    
	                
	    If cTransp <> aDados[nI,1]
	    
		    Li += 2 
			@ Li, 000 PSay "Total Transp.->( " + AllTrim(cNomeTra) + " )" 
			@ Li ,068 PSay nTotSub1            Picture "@E 99,999,999.99"		  
			@ Li ,094 PSay nTotSub2            Picture "@E 99,999,999.99" 
			Li += 1 
			
			nTotSub1 := nTotSub2 :=  0			
  			nTotPlc1 := nTotPlc2 :=  0			
  			
	    EndIf
	    
	    
	    cNomeTra := AllTrim(Left( Posicione("SA4",1,xFilial("SA4") + aDados[nI,1] , "A4_NOME" ),30 )) 
	    cCodFor  := Posicione("SA4",1,xFilial("SA4") + aDados[nI,1] , "A4_FORNECE" )
		cTransp  := aDados[nI,1]
		cPlaca   := aDados[nI,2]

		IncRegua() 
	               
		Li += 1        
		nVlrUnit := Round( aDados[nI,5] / aDados[nI,4] ,7)
		@ Li ,000 PSay cNomeTra + "(" + cCodFor +")" 
		@ Li ,041 PSay cPlaca
		@ Li ,052 PSay aDados[nI,3]       //Produto
		@ Li ,068 PSay aDados[nI,4]        Picture "@E 99,999,999.99" 
		@ Li ,082 PSay nVlrUnit            Picture "@E 999.9999999" 
		@ Li ,094 PSay aDados[nI,5]        Picture "@E 99,999,999.99" 
      
      // Coloca todo o conte๚do da posi็ใo 6 do array em uma string antes de imprimir
      cCertif := ""
      For nPos := 1 To Len( aDados[nI,6] )
			cCertif += cValToChar( aDados[nI,6,nPos] ) + ","
		Next

		// Tira a ๚ltima virgula
		cCertif := Left( cCertif, Len( cCertif ) - 1 )
		
		@ Li ,108 PSay SubStr( cCertif ,1,110)
	
	   DescP  := SubStr( cCertif,111)
      
      While Len(DescP) > 0
      	Li += 1
         @ Li , 108 PSAY SubStr(DescP,1,110)
         DescP := Substr(DescP,111)
      EndDo 
	
			//Sub-Totais       
		nTotSub1 += aDados[nI,4]
		nTotSub2 += aDados[nI,5]
		
		nTotGer1 += aDados[nI,4]
		nTotGer2 += aDados[nI,5] 
		
		nTotPlc1 += aDados[nI,4]
		nTotPlc2 += aDados[nI,5] 
		
	Next
	            
	If nTotSub2 > 0
			
		Li += 2                                            
		@ Li, 000 PSay "Total Placa->( " + cPlaca + " )" 
		@ Li ,068 PSay nTotPlc1            Picture "@E 99,999,999.99" 
		@ Li ,094 PSay nTotPlc2            Picture "@E 99,999,999.99" 
		Li += 1 
			
		nTotPlc1 := nTotPlc2 :=  0			
			
	EndIf	
		        
	
	If nTotSub2 > 0
			
		Li += 2 
		@ Li, 000 PSay "Total Transp.->( " + AllTrim(cNomeTra) + " )" 
		@ Li ,068 PSay nTotSub1            Picture "@E 99,999,999.99"		  
		@ Li ,094 PSay nTotSub2            Picture "@E 99,999,999.99" 
		Li += 1 
		
		nTotSub1 := nTotSub2 :=  0			
		
	EndIf	
	
	If nTotGer2 > 0
			
		Li += 2 
		@ Li, 000 PSay "Total Geral ->
		@ Li ,068 PSay nTotGer1            Picture "@E 99,999,999.99"		  
		@ Li ,094 PSay nTotGer2            Picture "@E 99,999,999.99" 
		Li += 1 
		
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
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3     Def01       Def02         Def03       Def04      Def05 Valida็ao
	aAdd( aPerg , { "01", "Do Transportador .....?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA4", "       "  ,"          " ,"        " ,""        ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Transportador ..?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA4", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Placa .............?", "mv_ch3", "C",  7 , 0 ,"MV_PAR03","G" ,"DA3", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Ate a Placa ..........?", "mv_ch4", "C",  7 , 0 ,"MV_PAR04","G" ,"DA3", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Da Data ..............?", "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "06", "Ate a Data ...........?", "mv_ch6", "D",  8 , 0 ,"MV_PAR06","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
    aAdd( aPerg , { "07", "NF Geradas............?", "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C" ,"   ", "Nใo"      ,"Sim"        ,""         ,""        ,"" , ""  ,""   ,""   })	
	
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
	
Return
