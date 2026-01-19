#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF730   บ Autor ณ Fernando Mazzarolo บ Data ณ  2/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rel Mensal Extrato de Motorista                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Uni Solucao                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF730()

	Private aLinha       := {}
	Private cDesc1       := "Emitir Relatorio mensal do Extrato do motorista"
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Extrato Mensal do Motorista"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "M"
	Private nomeprog     := "IPSF730" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := PADR("IPSF730",10)
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF730" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "ZK3"
	Private Cabec2       := ""
	Private Cabec1       :=   "Transportadora                |Motorista                    |Saldo Inicial|Adiantamentos|        Frete|  Nota Fiscal|  Saldo Final| "
	                        // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxx 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 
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
	
	DbSelectArea("ZK3") 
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
    
	aDados := {}	
    nCont  := 0
	nTotAdi := 0 
	nTotFre := 0
	nTotNF  := 0
	    

    ******* Busca Saldo Inicial por Motorista/Loja
    cQuery := "SELECT MOTORISTA, LOJA, SUM(VALENT) VALENT, SUM(VALSAI) VALSAI "
	cQuery += "  FROM (  SELECT ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA, ZK3_VALOR VALENT, 0 VALSAI "
  	cQuery += "           FROM " + RetSQLName("ZK3") + " ENT "
    cQuery += "    		  WHERE (  ZK3_DATA  < '" + DtoS(Mv_Par03) + "' AND  "
    cQuery += "                    ZK3_TIPO  = 'A'                       AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "         UNION ALL "
    cQuery += "          SELECT  ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA , 0 VALENT , ZK3_VALOR VALSAI "
	cQuery += "           FROM " + RetSQLName("ZK3") + " SAI "	 
    cQuery += "    		  WHERE (  ZK3_DATA  < '" + DtoS(Mv_Par03) + "' AND  "
    cQuery += "                    ( ZK3_TIPO  = 'N' OR ZK3_TIPO  = 'F' ) AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "          )  AS TRAB  "
   	cQuery += " GROUP BY MOTORISTA, LOJA  "
	cQuery += " ORDER BY MOTORISTA, LOJA  "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPINI",.F.,.T.)
	Count to nCont
	ProcRegua( nCont )
	DbGotop()
	While !Eof()          

	    DbSelectArea("SA2")
	    DbSetOrder(1)
	    DbSeek( xFilial("SA2") + TMPINI->MOTORISTA + TMPINI->LOJA ) 

	    If SA2->A2_ADIMIN <= 0
	        DbSelectArea("TMPINI")	
			DbSkip()	
	        Loop
	    EndIf
		    
		IncProc("Saldo Inicial" )
		nSldIni := TMPINI->VALSAI - TMPINI->VALENT
		aAdd( aDados, {  TMPINI->MOTORISTA, TMPINI->LOJA , nSldIni , 0 , 0 , 0 , 0  , SA2->A2_TRANSP } )
		
	    DbSelectArea("TMPINI")
		DbSkip()	
    EndDo
    TMPINI->( DbCloseArea() )

    ******* Busca Movimentos do Periodo por Motorista/Loja
    cQuery := "SELECT MOTORISTA, LOJA, SUM(VALADI) VALADI, SUM(VALFRE) VALFRE , SUM( VALNF ) VALNF "
	cQuery += "  FROM (  SELECT ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA, ZK3_VALOR VALADI, 0 VALFRE, 0 VALNF "
  	cQuery += "           FROM " + RetSQLName("ZK3") + " ADI "
    cQuery += "    		  WHERE (  ZK3_DATA  >= '" + DtoS(Mv_Par03) + "' AND  "
    cQuery += "                    ZK3_DATA  <= '" + DtoS(Mv_Par04) + "' AND  "
    cQuery += "                    ZK3_TIPO   = 'A'                      AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "         UNION ALL "
    cQuery += "          SELECT  ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA , 0 VALADI , ZK3_VALOR VALFRE, 0 VALNF "
	cQuery += "           FROM " + RetSQLName("ZK3") + " FRE "	 
    cQuery += "    		  WHERE (  ZK3_DATA  >= '" + DtoS(Mv_Par03) + "' AND  " 
    cQuery += "                    ZK3_DATA  <= '" + DtoS(Mv_Par04) + "' AND  "
    cQuery += "                    ZK3_TIPO  = 'F'                       AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "         UNION ALL "
    cQuery += "          SELECT  ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA , 0 VALADI , 0 VALFRE, ZK3_VALOR VALNF "
	cQuery += "           FROM " + RetSQLName("ZK3") + " NF "	 
    cQuery += "    		  WHERE (  ZK3_DATA  >= '" + DtoS(Mv_Par03) + "' AND  " 
    cQuery += "                    ZK3_DATA  <= '" + DtoS(Mv_Par04) + "' AND  "
    cQuery += "                    ZK3_TIPO  = 'N'                       AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "          )  AS TRAB  "
   	cQuery += " GROUP BY MOTORISTA, LOJA  "
	cQuery += " ORDER BY MOTORISTA, LOJA  "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPMES",.F.,.T.)
	Count to nCont
	ProcRegua( nCont )
	DbGotop()
	While !Eof()          

	    DbSelectArea("SA2")
	    DbSetOrder(1)
	    DbSeek( xFilial("SA2") + TMPMES->MOTORISTA + TMPMES->LOJA )     
	    
	    If SA2->A2_ADIMIN <= 0
	        DbSelectArea("TMPMES")	
			DbSkip()	
	        Loop
	    EndIf
	    
		IncProc("Movimento do Periodo" )

        nPos := aScan(aDados,{ |x| x[1] == TMPMES->MOTORISTA .And. x[2] == TMPMES->LOJA })
		If nPos <= 0
			aAdd( aDados, {  TMPMES->MOTORISTA, TMPMES->LOJA , 0 , 0, 0 , 0 , 0 , SA2->A2_TRANSP } )
			nPos := Len( aDados )
		EndIf	                                                           
		
		aDados[nPos][4] += TMPMES->VALADI
		aDados[nPos][5] += TMPMES->VALFRE
		aDados[nPos][6] += TMPMES->VALNF
		
		DbSelectArea("TMPMES")	
		DbSkip()	
    EndDo
    TMPMES->( DbCloseArea() )


    aSort(aDados,,,{|X,Y| X[8]+X[1]+X[2] < Y[8]+Y[1]+Y[2]}) 
    	    
	ProcRegua( Len( aDados ) )
	For nI := 1 To Len( aDados )
		                    
		IncProc( "Imprimindo ..." )		   
		
		If Li > 60
		   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
	                
	    DbSelectArea("SA2")
	    DbSetOrder(1)
	    DbSeek( xFilial("SA2") + aDados[nI][1] + aDados[nI][2] )
	    
	    DbSelectArea("SA4")
	    DbSetOrder(1)
	    DbSeek( xFilial("SA4") + SA2->A2_TRANSP  )
	    
			                           
		nSaldoFim := aDados[nI][3]  //Saldo Inicial
		nSaldoFim += ( aDados[nI][5] + aDados[nI][6] ) //Vlr Frete e NF
		nSaldoFIm -= aDados[nI][4] //Adiantamentos
							
		Li += 1 
		@ Li, 000 PSay Left( SA4->A4_Nome,30)
		@ Li ,031 PSay Left( SA2->A2_Nome,30)
		@ Li ,061 PSay aDados[nI][3]     Picture "@E 99,999,999.99"		  
	    @ Li ,075 PSay aDados[nI][4]     Picture "@E 99,999,999.99"		  
		@ Li ,089 PSay aDados[nI][5]     Picture "@E 99,999,999.99"		  
	    @ Li ,103 PSay aDados[nI][6]     Picture "@E 99,999,999.99"		  
		@ Li ,117 PSay nSaldoFim         Picture "@E 99,999,999.99"		  
		                       
		
		nTotAdi += aDados[nI][4] 
		nTotFre += aDados[nI][5]
	    nTotNF  += aDados[nI][6]
		
	Next 

	If ( nTotAdi + nTotFre +nTotNF ) > 0

		If Li > 60
		   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
		
		Li += 2
				
		@ Li, 005 PSay "Total Geral -> "
	    @ Li ,075 PSay nTotAdi      Picture "@E 99,999,999.99"		  
		@ Li ,089 PSay nTotFre      Picture "@E 99,999,999.99"		  
	    @ Li ,103 PSay nTotNF       Picture "@E 99,999,999.99"		  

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
	aAdd( aPerg , { "01", "Do Motorista  ........?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Motorista  .....?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Emissao ...........?", "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "04", "Ate a Emissao ........?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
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
