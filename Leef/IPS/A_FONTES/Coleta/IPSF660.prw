#Include "Protheus.Ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IPSF660  ³ Autor ³ Fernando Mazzarolo    ³ Data ³22/09/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importa CSV - Atualizando Cod Fepam no cadastro de Fornecedor³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SEM PARAMETROS                                             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PETROQUIMICA DO SUL                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF660()
	
	Local aDados := {}
	Local cTipo  := "Arquivos (*.csv) |*.csv|"
	Local nReg   := 0
	Local cPathArq                             

	If !MsgYesNo("Programa de Importa CSV - Atualizando Cod Fepam no cadastro de Fornecedor. Deseja Continuar ?" )
		Return                 
	EndIf
		
	// Usuario seleciona o arquivo a ser processado
	cPathArq := cGetFile( cTipo , "Selecione o arquivo *.CSV",,)
	
	If FT_FUse( cPathArq ) <> -1 //Verifica se o Projeto esta Disponivel para uso
	
		// posiciona no Inicio do Arquivo
		FT_FGOTOP()
		
		While !FT_FEOF()
			
			IncProc("Lendo Arquivo Texto...")
	
			cLinha := AllTrim( FT_FREADLN() )
					
		   	nPosVirg := At( ';' , cLinha ) 
			
			If nPosVirg > 0
			
				cCnpjCpf  :=  SubStr(cLinha,1,nPosVirg-1) 
				cCodFepam :=  SubStr(cLinha,nPosVirg+1)

				cCnpjCpf  := If( Left( cCnpjCpf, 3) == "000", SubStr(cCnpjCpf,4) , cCnpjCpf )
                
				cQuery := " SELECT R_E_C_N_O_  "
				cQuery += " FROM " + RetSqlName("SA2") 
				cQuery += " WHERE	A2_FILIAL  = '" + xFilial("SA2") + "' "  
				cQuery += "     AND A2_CGC     = '" + cCnpjCpf       + "' "        
				cQuery += "     AND D_E_L_E_T_ = ' ' "  
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMPSA2", .F., .T.) // executa query
				dbGoTop()
				If !Eof()
				
					DbSelectArea("SA2")
					DbGoTo( TMPSA2->R_E_C_N_O_ )
			
				//DbSelectArea("SA2")
				//DbSetOrder(3) //Filial + CGC
     			//If DbSeek( xFilial("SA2") + cCnpjCpf )
					RecLock("SA2",.f.)  
					SA2->A2_FEPAM := cCodFepam 
					MsUnlock()                 
					
					nReg += 1
					
			    EndIf
			    TMPSA2->( DbCloseArea() )
			    
			EndIf
				
	
			// Proxima linha
			FT_FSKIP()
		EndDo
		
		// libera o arquivo
		FT_FUSE()
	EndIf
	
	If nReg > 0
		MsgInfo("Atualizado " + cValtoChar( nReg )+  " registro de cod fepam no cadastro de fornecedores!"      )
	
	EndIf	                
	
Return               


