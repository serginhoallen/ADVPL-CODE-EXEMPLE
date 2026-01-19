#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF20   บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Baixa de Adiantamento de Motorista                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF20()

	Private aLinha       := {}
	Private cDesc1       := "Emitir relatorio de Baixa de Adiantamento Logistica"
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Baixa de Adiantamento Logistica"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "M"
	Private nomeprog     := "IPSF20" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := PADR("IPSF20",10)
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF20" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "SE2"
	Private Cabec2       := ""
	Private Cabec1       :=   "Fornecedor(Transportadora)                  Numero  Emissao    Vencto     Vlr Orig      Saldo  Vlr Baixado  Coleta       Data "
	                        // xxxxxx xx AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA xxxxxxxxx 99/99/9999 99/99/99 999,999.99 999,999.99   999,999.99  XXXXXX  XX/XX/XXXX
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
                           
	DbSelectArea("ZF8") 
	DbSetOrder(1)
	
	SetRegua( RecCount() ) 

	cQuery := "SELECT * " 
	cQuery += "  FROM " + RetSQLName("ZF8") + " ZF8 " 
	cQuery += "     WHERE ZF8_FILIAL   = '" + xFilial("ZF8")      + "'"
	cQuery += "       AND ZF8_CODFOR  >= '" + Mv_Par01            + "'"
	cQuery += "       AND ZF8_CODFOR  <= '" + Mv_Par02            + "'"
	cQuery += "       AND ZF8_DTEMIS  >= '" + DtoS( Mv_Par03 )    + "'"
	cQuery += "       AND ZF8_DTEMIS  <= '" + DtoS( Mv_Par04 )    + "'"
	cQuery += "       AND ZF8_LIB      = 'S' " 
	cQuery += "       AND ZF8.D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY ZF8_FILIAL,ZF8_CODFOR,ZF8_LOJA,ZF8_NUM "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)                       
	TcSetField("TW1","ZF8_DTEMIS","D",8,0)
	TcSetField("TW1","ZF8_VENCTO" ,"D",8,0)
	DbGoTop()
	While !Eof()         
	   
		If Li > 55
		   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
	                
	    cFornec  := TW1->ZF8_CodFor
	    cLojaFor := TW1->ZF8_Loja
	    cNomeFor := Posicione( "SA2",1, xFilial("SA2") + cFornec + cLojaFor , "A2_NREDUZ" ) 
	    nTotForA := 0
	    nTotForB := 0
	    While !Eof() .And. cFornec + cLojaFor == TW1->ZF8_CodFor + TW1->ZF8_Loja
	
         	IncRegua() 

			If Li > 55
			   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
			EndIf

			cEncerrado := If( TW1->ZF8_Saldo == 0 , "SIM", " " )

			Li += 1 
			@ Li, 001 PSay TW1->ZF8_CodFor + " " + TW1->Zf8_Loja
			@ Li ,011 PSay cNomeFor
			@ Li ,042 PSay TW1->ZF8_Num
			@ Li ,052 PSay TW1->ZF8_DtEmis
			@ Li ,063 PSay TW1->ZF8_Vencto
			@ Li ,073 PSay TW1->ZF8_VlrTit   Picture "@E 999,999.99"		  
		    @ Li ,083 PSay TW1->ZF8_Saldo    Picture "@E 999,999.99"		  
		    @ Li ,094 PSay cEncerrado
			    
			///
			
			cQuery := "SELECT * " 
			cQuery += "  FROM " + RetSQLName("ZFM") + " ZFM " 
			cQuery += "     WHERE ZFM_FILIAL   = '" + xFilial("ZFM")      + "'"
			cQuery += "       AND ZFM_CODFOR   = '" + TW1->ZF8_CodFor     + "'"
			cQuery += "       AND ZFM_LOJA     = '" + TW1->Zf8_Loja       + "'"
			cQuery += "       AND ZFM_NUM      = '" + TW1->ZF8_Num        + "'"
			cQuery += "       AND ZFM.D_E_L_E_T_ <> '*' " 
			cQuery += " ORDER BY ZFM_FILIAL,ZFM_DATA "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                       
			TcSetField("TW1","ZFM_DATA","D",8,0)
			DbGoTop()
			While !Eof()         
			   
				If Li > 55
				   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
				EndIf
		    
		    	@ Li ,096 PSay TW2->ZFM_Valor   Picture "@E 999,999.99"		  
			    @ Li ,108 PSay TW2->ZFM_Coleta
			    @ Li ,116 PSay TW2->ZFM_Data
			    Li += 1
		                
				DbSelectArea("TW2")
            	DbSkip()
            EndDo
			TW2->( DbCloseArea() )
			            
			
		    nTotForA += TW1->ZF8_VlrTit                       
		    nTotForB += TW1->ZF8_Saldo 

		    nTotGerA += TW1->ZF8_VlrTit
	    	nTotGerB += TW1->ZF8_Saldo 
		    
			DbSelectArea("TW1")
			DbSkip()
		EndDo

		If nTotForA > 0
			
			Li += 2 
			@ Li, 015  PSay "Total do Fornecedor ->( " + AllTrim(cNomeFor) + " ) " 
			@ Li ,071  PSay nTotForA  Picture "@E 99,999,999.99"
			@ Li ,081  PSay nTotForB  Picture "@E 99,999,999.99"
			Li += 1 
			
			nTotForA := 0
  	        nTotForB := 0
			
		EndIf	
		
	EndDo		
	TW1->( DbCloseArea() )	        
	            
	If nTotGerA > 0
	
		Li += 2 
		@ Li, 000  PSay "Total Geral -> " 
		@ Li ,071  PSay nTotGerA  Picture "@E 999,999,999.99"
		@ Li ,081  PSay nTotGerB  Picture "@E 999,999,999.99"
       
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
	aAdd( aPerg , { "01", "Do Fornecedor ........?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Fornecedor .....?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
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
