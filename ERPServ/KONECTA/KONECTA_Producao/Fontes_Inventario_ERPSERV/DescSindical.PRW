/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ medica   ³ Autor ³ Ivan Rocha            ³ Data ³ 28.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calculo especifico de Contribuicao Assistencial            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		        ³      ³                                              ³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function DescSindical

//Inicia Variaveis


LOCAL nTETO 		:= 0
LOCAL nPERC 		:= 0  
LOCAL nTETO1 		:= 0
LOCAL nPERC1 		:= 0      
LOCAL nMENSA 		:= 0 
LOCAL nAssoc		:= 0
LOCAL nDSindica_ 	:= fBuscaPd("410") * -1
LOCAL nSaldo_		:= 0 
LOCAL aArea:= GetArea()           


//If nDSindica_ = 0	// Verifica se o colaborador tem desconto de Contribuicao Sindical, caso sim, nao executa o Roteiro

	nTETO  := POSICIONE("RCE",1,xFILIAL("RCE") + SRA->RA_SINDICA,"RCE_LMTASS")
	nPERC  := POSICIONE("RCE",1,xFILIAL("RCE") + SRA->RA_SINDICA,"RCE_PERASS") 
	nTETO1 := POSICIONE("RCE",1,xFILIAL("RCE") + SRA->RA_SINDICA,"RCE_LMTMES")
	nPERC1 := POSICIONE("RCE",1,xFILIAL("RCE") + SRA->RA_SINDICA,"RCE_PERMES")
	nMENSA := POSICIONE("RCE",1,xFILIAL("RCE") + SRA->RA_SINDICA,"RCE_MENSIN")
    nAssoc := POSICIONE("RCE",1,xFILIAL("RCE") + SRA->RA_SINDICA,"RCE_ASSOCIA")
	
	//Processamento
	
	If c__Roteiro == 'FOL'	  // Verifica em qual Roteiro o programa sera executado                         
	
		IF SRA-> RA_ASSOCIA =='N'// Verifica se o colaborador e Associado ao Sindicato
		
			IF SALARIO * NPERC/100 > NTETO
				FGeraVerba("412",Round(NTETO,2),NPERC,,,,,,,,.T.)
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)
			ELSE
		    	FGeraVerba("412",Round(SALARIO * NPERC/100,2),NPERC,,,,,,,,.T.)	
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)		    	
			ENDIF 
					
		ELSE
			IF SALARIO * NPERC1/100 > NTETO1
				FGeraVerba("412",Round(NTETO1,2),NPERC1,,,,,,,,.T.)  
				FGeraVerba("421",Round(NMENSA,2),,,,,,,,,.T.)
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)				
			ELSEIf NPERC1 > 0 
		    	FGeraVerba("412",Round(SALARIO * NPERC1/100,2),NPERC1,,,,,,,,.T.)
		    	FGeraVerba("421",Round(NMENSA,2),,,,,,,,,.T.)
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)		    		
			ENDIF 
		   
		ENDIF
		
	ElseIf c__Roteiro == 'RES'                  // Caso for rescisao o sistema devera calcular proporcional
	                                            
		nSaldo_ := fBuscaPd("241")   			// Grava o valor da verba de Saldo de Salario
		nMensa  := (nMensa/30)*DiasTrab       	// Proporcionaliza o valor da Mensalidade Sindical para os Associados
	
	
		IF SRA-> RA_ASSOCIA =='N'             // Verifica se o colaborador e Associado ao Sindicato
		
			IF nSaldo_ * NPERC/100 > NTETO
				FGeraVerba("412",Round(NTETO,2),NPERC,,,,,,,,.T.) 
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)				
			ELSE
	    		FGeraVerba("412",Round(nSaldo_ * NPERC/100,2),NPERC,,,,,,,,.T.)	
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)	    		
			ENDIF 
					
		ELSE
			IF nSaldo_ * NPERC1/100 > NTETO1
				FGeraVerba("412",Round(NTETO1,2),NPERC1,,,,,,,,.T.)  
				FGeraVerba("421",Round(NMENSA,2),,,,,,,,,.T.)               
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)				
			ELSE
	    		FGeraVerba("412",Round(nSaldo_ * NPERC1/100,2),NPERC1,,,,,,,,.T.)
	    		FGeraVerba("421",Round(NMENSA,2),,,,,,,,,.T.)	                 
				FGeraVerba("430",Round(nAssoc,2),,,,,,,,,.T.)	    		
			ENDIF 
		   
		ENDIF
	                    
	                    
	EndIF

//Else
	     
    Return()        

//EndIF
RestArea(aArea)

Return(0)
