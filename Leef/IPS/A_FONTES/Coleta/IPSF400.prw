#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF400  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relacao de Frete por Transportador                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF400()

	Private aLinha       := {}
	Private cDesc1       := "Emitir relatorio de de Frete por Transportador"
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Relacao de Frete por Transportador"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "M"
	Private nomeprog     := "IPSF400" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := PADR("IPSF400N",10)
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF40" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "ZF5"
	Private Cabec2       := ""
	Private Cabec1       :=   "Transportadora                           Placa          Litragem       Valor NF      Frete         Peso      Prc M3"
	                        // AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA  XXXXXXXXXX 99,999,999.99 99,999,999.99 999,999.99 99,999,999.99 999,999.99 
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


	Local nTotSub1 := nTotSub2 := nTotSub3 := nTotSub4 := nTotSub5 := 0
	Local nTotGer1 := nTotGer2 := nTotGer3 := nTotGer4 := nTotGer5 := 0
	Local nPos2    := 0

	DbSelectArea("ZF5") 
	DbSetOrder(1)
	
	SetRegua( RecCount() ) 

//	cQuery := "SELECT ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,SUM(ZF5_QBRUTA) ZF5_QBRUTA ,SUM(ZF5_VALCER) ZF5_VALCER,SUM(ZF5_DIFFRT) ZF5_DIFFRT,SUM(ZF5_PCALC) ZF5_PCALC "
	cQuery := "SELECT ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,ZF5_COLETA,SUM(ZF5_QBRUTA) ZF5_QBRUTA, "
//  cQuery += " (SELECT ROUND(SUM(ZF6.ZF6_TOTAL),2,1) FROM " +RetSQLName("ZF6") +" ZF6  WHERE ZF6.D_E_L_E_T_ <> '*' and ZF6.ZF6_COLETA=ZF5.ZF5_COLETA) ZF5_VALCER ,SUM(ZF5_DIFFRT) ZF5_DIFFRT,SUM(ZF5_PCALC) ZF5_PCALC "
//	cQuery += " (SELECT ROUND(ROUND(SUM(ZF6.ZF6_QTDE * ZF6.ZF6_PRUNIT)/SUM(ZF6.ZF6_QTDE),7,1)*SUM(ZF6.ZF6_QTDE),2,1)  FROM " +RetSQLName("ZF6") +" ZF6  WHERE ZF6.D_E_L_E_T_ <> '*' and ZF6.ZF6_COLETA=ZF5.ZF5_COLETA) ZF5_VALCER ,SUM(ZF5_DIFFRT) ZF5_DIFFRT,SUM(ZF5_PCALC) ZF5_PCALC "
	cQuery += " (SELECT ROUND(ROUND(SUM(ZF6.ZF6_QTDE * ZF6.ZF6_PRUNIT)/SUM(ZF6.ZF6_QTDE),7,0)*SUM(ZF6.ZF6_QTDE),7,0)  FROM " +RetSQLName("ZF6") +" ZF6  WHERE ZF6.D_E_L_E_T_ <> '*' and ZF6.ZF6_COLETA=ZF5.ZF5_COLETA) ZF5_VALCER ,SUM(ZF5_DIFFRT) ZF5_DIFFRT,SUM(ZF5_PCALC) ZF5_PCALC "//altera็ใo no round aline 24022021 4:32hrs
	cQuery += "  FROM " + RetSQLName("ZF5") + " ZF5 "  
	cQuery += "     WHERE ZF5_FILIAL   = '" + xFilial("ZF5")      + "'"
	cQuery += "       AND ZF5_CODTRA  >= '" + Mv_Par01            + "'"
	cQuery += "       AND ZF5_CODTRA  <= '" + Mv_Par02            + "'"
	cQuery += "       AND ZF5_PLVEIC  >= '" + Mv_Par03            + "'"
	cQuery += "       AND ZF5_PLVEIC  <= '" + Mv_Par04            + "'"
	cQuery += "       AND ZF5_DTSAID  >= '" + DtoS( Mv_Par05 )    + "'"
	cQuery += "       AND ZF5_DTSAID  <= '" + DtoS( Mv_Par06 )    + "'"
	cQuery += "       AND ZF5_STATUS   = 'S' " 
	cQuery += "       AND D_E_L_E_T_ <> '*' " 
	cQuery += " GROUP BY ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,ZF5_COLETA "
	cQuery += " ORDER BY ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC "
	MEMOWRITE("c:\leef\IPSF400.sql",cQuery)
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)                       
	TcSetField("TW1","ZF5_DTSAID","D",8,0)
	DbGoTop()
	While !Eof()         
	   
		If Li > 60
		   	Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		   	Li += 1
		   	@ Li ,000 PSay "Periodo: " + DtoC(Mv_Par05) + " a " + DtoC(Mv_Par06) 
			Li += 1	
		EndIf
	                
	    cTransp  := TW1->ZF5_CodTra
	    cNomeTra := AllTrim(Left( Posicione("SA4",1,xFilial("SA4") + TW1->ZF5_CodTra , "A4_NOME" ),30 ))
	    While !Eof() .And. cTransp == TW1->ZF5_CodTra

		    cTransp  := TW1->ZF5_CodTra
		    cNomeTra := AllTrim(Left( Posicione("SA4",1,xFilial("SA4") + TW1->ZF5_CodTra , "A4_NOME" ),30 ))
		
		   	IncRegua() 
                                                                                                    
			nLitros :=  ( TW1->ZF5_DIFFRT / TW1->ZF5_QBRUTA ) * 1000
			Li += 1 
			@ Li ,000 PSay cNomeTra + "(" + cTransp +")" 
			@ Li ,041 PSay TW1->ZF5_PLVEIC
			@ Li ,052 PSay TW1->ZF5_QBRUTA     Picture "@E 99,999,999.99"		  
			@ Li ,066 PSay TW1->ZF5_VALCER     Picture "@E 99,999,999.99" 
			@ Li ,080 PSay TW1->ZF5_DIFFRT     Picture "@E    999,999.99" 
			@ Li ,091 PSay TW1->ZF5_PCALC      Picture "@E 99,999,999.99" 							
			@ Li ,105 PSay nLitros             Picture "@E    999,999.99" 


			//Sub-Totais       
			nTotSub1 += TW1->ZF5_QBRUTA                     
			nTotSub2 += TW1->ZF5_VALCER 
			nTotSub3 += TW1->ZF5_DIFFRT                     
			nTotSub4 += TW1->ZF5_PCALC
			nTotSub5 += nLitros                     

			nTotGer1 += TW1->ZF5_QBRUTA                     
			nTotGer2 += TW1->ZF5_VALCER 
			nTotGer3 += TW1->ZF5_DIFFRT                     
			nTotGer4 += TW1->ZF5_PCALC
			nTotGer5 += nLitros                     

            

			    
			DbSelectArea("TW1")
			DbSkip()
		EndDo
        
		If nTotSub2 > 0
			
			Li += 2 
			@ Li, 000 PSay "Total Transp.->( " + AllTrim(cNomeTra) + " )" 
			@ Li ,052 PSay nTotSub1            Picture "@E 99,999,999.99"		  
			@ Li ,066 PSay nTotSub2            Picture "@E 99,999,999.99" 
			@ Li ,080 PSay nTotSub3            Picture "@E    999,999.99" 
			@ Li ,091 PSay nTotSub4            Picture "@E 99,999,999.99" 							
			@ Li ,105 PSay nTotSub5            Picture "@E    999,999.99" 
			Li += 1 
			
			nTotSub1 := nTotSub2 := nTotSub3 := nTotSub4 := nTotSub5 := 0			
		
			If Mv_Par07 == 2 //Analitico = 2 -> Listo os certificados Coletados pela Transportadora
		       
		    	aCertif := {}
		    	
		    	cQuery := "SELECT ZF6_CERTIF "
				cQuery += "  FROM " + RetSQLName("ZF5") + " ZF5, " + RetSQLName("ZF6") + " ZF6 " 
				cQuery += "     WHERE ZF5_FILIAL   = '" + xFilial("ZF5")      + "'"
				cQuery += "       AND ZF5_CODTRA   = '" + cTransp             + "'"
				cQuery += "       AND ZF5_DTSAID  >= '" + DtoS( Mv_Par05 )    + "'"
				cQuery += "       AND ZF5_DTSAID  <= '" + DtoS( Mv_Par06 )    + "'"
				cQuery += "       AND ZF5_STATUS   = 'S' " 
				cQuery += "       AND ZF5.D_E_L_E_T_ <> '*' " 
				cQuery += "       AND ZF6_FILIAL   = '" + xFilial("ZF6")      + "'"
				cQuery += "       AND ZF5_COLETA   = ZF6_COLETA " 				
				cQuery += "       AND ZF6_STATUS   = 'S' " 
				cQuery += "       AND ZF6.D_E_L_E_T_ <> '*' " 
				cQuery += " ORDER BY ZF6_CERTIF "
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                       
				DbGoTop()
				While !Eof()         

		        	aAdd( aCertif , TW2->ZF6_CERTIF )
		        	
		        	DbSkip()	
				EndDo
				TW2->( DbCloseArea() )	        
								
				cCertif := ""
				If Len( aCertif ) > 0      

					cAtu    := ""
					cProx   := ""
					cIni    := aCertif[1]
					cFim    := aCertif[1]
					
				    For nPos2 := 1 To Len( aCertif )
		
						cAtu := aCertif[ nPos2 ]
						
						cProx := soma1( cAtu )
						
						If nPos2 < Len( aCertif )
						
						   If cProx == aCertif[ nPos2 + 1 ]
						      cFim := cProx
						   Else 
						       If cFim > cIni
							      cCertif += cIni + " a " + cFim + ","
						   	   Else
							   	  cCertif += cAtu + "," 
						   	   EndIf
			               
			                   cIni    := aCertif[ nPos2 + 1 ]
						       cFim    := aCertif[ nPos2 + 1 ]	
						      
						   EndIf
		
						Else
						
						   If cFim > cIni
						      cCertif += cIni + " a " + cFim + ","
						   Else
							  cCertif += cAtu + ","				      
						   EndIf
						   
						EndIf
					Next
	            
	            EndIf
	            
				If Right( cCertif, 1 ) == ","
				   cCertif:= Substr( cCertif, 1, Len( cCertif ) - 1 )
				EndIf
				
				nCont := 0
				While Len( cCertif ) > 0
			
					nCont += 1
					
					If nCont == 1                                               
						Li += 1
						@ Li ,000 PSay "Certificados: " + Substr(cCertif,1,110)
					Else
						@ Li ,015 PSay Substr(cCertif,1,110)
					EndIf	
					Li += 1	
					cCertif := SubStr( cCertif, 111 )	
					
					If Li > 60
					   	Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
					EndIf     
				   					
				EndDo	
		
			EndIf
				
		EndIf	
		
		DbSelectArea("TW1")
	EndDo		
	TW1->( DbCloseArea() )	        
	
	If nTotSub2 > 0
			
		Li += 2 
		@ Li, 000 PSay "Total Transp.->( " + AllTrim(cNomeTra) + " )" 
		@ Li ,052 PSay nTotSub1            Picture "@E 99,999,999.99"		  
		@ Li ,066 PSay nTotSub2            Picture "@E 99,999,999.99" 
		@ Li ,080 PSay nTotSub3            Picture "@E    999,999.99" 
		@ Li ,091 PSay nTotSub4            Picture "@E 99,999,999.99" 							
		@ Li ,105 PSay nTotSub5            Picture "@E    999,999.99" 
		Li += 1 
		
		nTotSub1 := nTotSub2 := nTotSub3 := nTotSub4 := nTotSub5 := 0			
		         
		If Mv_Par07 == 2 //Analitico = 2 -> Listo os certificados Coletados pela Transportadora
		    
		        aCertif := {}
		    	
		    	cQuery := "SELECT ZF6_CERTIF "
				cQuery += "  FROM " + RetSQLName("ZF5") + " ZF5, " + RetSQLName("ZF6") + " ZF6 " 
				cQuery += "     WHERE ZF5_FILIAL   = '" + xFilial("ZF5")      + "'"
				cQuery += "       AND ZF5_CODTRA   = '" + cTransp             + "'"
				cQuery += "       AND ZF5_DTSAID  >= '" + DtoS( Mv_Par05 )    + "'"
				cQuery += "       AND ZF5_DTSAID  <= '" + DtoS( Mv_Par06 )    + "'"
				cQuery += "       AND ZF5_STATUS   = 'S' " 
				cQuery += "       AND ZF5.D_E_L_E_T_ <> '*' " 
				cQuery += "       AND ZF6_FILIAL   = '" + xFilial("ZF6")      + "'"
				cQuery += "       AND ZF5_COLETA   = ZF6_COLETA " 				
				cQuery += "       AND ZF6_STATUS   = 'S' " 
				cQuery += "       AND ZF6.D_E_L_E_T_ <> '*' " 
				cQuery += " ORDER BY ZF6_CERTIF "
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                       
				DbGoTop()
				While !Eof()         

		        	aAdd( aCertif , TW2->ZF6_CERTIF )
		        	
		        	DbSkip()	
				EndDo
				TW2->( DbCloseArea() )	        
								
				cCertif := ""
				If Len( aCertif ) > 0      

					cAtu    := ""
					cProx   := ""
					cIni    := aCertif[1]
					cFim    := aCertif[1]
					
				    For nPos2 := 1 To Len( aCertif )
		
						cAtu := aCertif[ nPos2 ]
						
						cProx := soma1( cAtu )
						
						If nPos2 < Len( aCertif )
						
						   If cProx == aCertif[ nPos2 + 1 ]
						      cFim := cProx
						   Else 
						       If cFim > cIni
							      cCertif += cIni + " a " + cFim + ","
						   	   Else
							   	  cCertif += cAtu + "," 
						   	   EndIf
			               
			                   cIni    := aCertif[ nPos2 + 1 ]
						       cFim    := aCertif[ nPos2 + 1 ]	
						      
						   EndIf
		
						Else
						
						   If cFim > cIni
						      cCertif += cIni + " a " + cFim + ","
						   Else
							  cCertif += cAtu + ","				      
						   EndIf
						   
						EndIf
					Next
	            
	            EndIf
	            
				If Right( cCertif, 1 ) == ","
				   cCertif:= Substr( cCertif, 1, Len( cCertif ) - 1 )
				EndIf
				
				nCont := 0
				While Len( cCertif ) > 0
			
					nCont += 1
					
					If nCont == 1                                               
						Li += 1
						@ Li ,000 PSay "Certificados: " + Substr(cCertif,1,110)
					Else
						@ Li ,015 PSay Substr(cCertif,1,110)
					EndIf	
					Li += 1	
					cCertif := SubStr( cCertif, 111 )	
					
					If Li > 60
					   	Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
					EndIf     
				   					
				EndDo	
		
		
			
		EndIf
		
		
	EndIf	
	
	If nTotGer2 > 0
			
		Li += 2 
		@ Li, 000 PSay "Total Geral ->
		@ Li ,052 PSay nTotGer1            Picture "@E 99,999,999.99"		  
		@ Li ,066 PSay nTotGer2            Picture "@E 99,999,999.99" 
		@ Li ,080 PSay nTotGer3            Picture "@E    999,999.99" 
		@ Li ,091 PSay nTotGer4            Picture "@E 99,999,999.99" 							
		@ Li ,105 PSay nTotGer5            Picture "@E    999,999.99" 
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
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Do Transportador .....?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA4NOM", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Transportador ..?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA4NOM", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Placa .............?", "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,"DA3", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Ate a Placa ..........?", "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"DA3", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Da Data ..............?", "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "06", "Ate a Data ...........?", "mv_ch6", "D",  8 , 0 ,"MV_PAR06","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "07", "Sintetico/Analitico...?", "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C" ,"   ", "Sintetico","Analitico" ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	    
	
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
