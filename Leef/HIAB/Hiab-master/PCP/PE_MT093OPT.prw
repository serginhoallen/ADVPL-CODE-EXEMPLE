#Include 'Protheus.ch'
#Define  CRLF    (chr(13)+chr(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MT093OPT  ³ Autor ³ Joao Mattos           ³ Data ³ 27-08-2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao dos Grupos.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Array do ParamIxb                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA093									                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT093OPT()

Local aArea      := GetArea()
Local aAreaSBQ   := SBQ->( GetArea() )
Local aAreaX
Local aReturn    := ParamIXB
Local lOk        := ( SBQ->BQ_TIPDEF == "1" .Or. SBQ->BQ_TIPDEF == "2" ) // ira efetuar filtro se for somente tipo de definicao - 1=Manual ou 2=Conjunto
Local cQuery     := ""
Local aVarCod    := { "AllTrim(SBS->BS_CODIGO)"	, "AllTrim(SBX->BX_CODOP)" } 
Local aVarAtivo  := { "SBS->BS_ATIVO" 	, "SBX->BX_ATIVO" }
Local aAlias     := { "SBS"				, "SBX" } 
Local cFiltro    := ""
Local cFiltro2   := ""
Local cFiltroBkp := ""
Local aFiltro    := {}
Local aSelecao   := {}
Local aTemp      := {}
Local nX         := 0
Local nZ         := 0
Local nY         := 0
Local nW         := 0
Local nV         := 0
Local cTemp      := ""
Local aVariaveis := {}
Local aEstruTemp := {}
Local nScan      := 0

Public aEstrutura 
Public cIdAnt

Default aEstrutura := {}
Default cIdAnt     := ""      

        
cIDAnt  := AllTrim(SBQ->BQ_ID)

If SBQ->BQ_Item == '001'
	aEstrutura := {}
EndIf

//FERNANDO 13/11/12 
//CAMPO NOVO PARA NAO FILTRAR DETERMINADOS CONJUNTO/MANUAL
IF SBQ->BQ_FILTRA == "N" 
	Return ( aReturn )
EndIf

// Alert("ESTOU NO PE_MT093OPT")

// Limpeza das variaveis caso retorne                                             
cQuery := " SELECT BQ_ITEM, R_E_C_N_O_, BQ_TAMANHO,BQ_ID,BQ_TIPDEF FROM " + RetSqlName("SBQ") + " SBQ " + CRLF
cQuery += " WHERE BQ_FILIAL = '" + xFilial("SBQ") + "' " + CRLF
cQuery += " AND   BQ_BASE   = '" + AllTrim(SBP->BP_BASE) + "' " + CRLF
cQuery += " AND   SBQ.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " ORDER BY BQ_ITEM " + CRLF
MEMOWRITE( "\CPROVA\PE_MT093OPT_M_VARIAVEIS.SQL" ,cQuery ) // Grava query na pasta cprova
cQuery := ChangeQuery(cQuery)                           
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "VARIAVEIS", .F., .T.) // executa query
DbGoTop()
While !Eof()

	If VARIAVEIS->BQ_ITEM >= SBQ->BQ_ITEM
	
		&("M->_" + AllTrim(Str(VARIAVEIS->R_E_C_N_O_)) ) := Space( VARIAVEIS->BQ_TAMANHO )
		
	Else
	 	
	    //proximo id	 	                                  
	 	cIDAnt  := AllTrim(SBQ->BQ_ID)
	 	cIDProx := AllTrim(SBQ->BQ_ID)
	 	cQuery := " SELECT TOP 1 BQ_ID FROM " + RetSqlName("SBQ") + " SBQ " + CRLF
		cQuery += " WHERE BQ_FILIAL = '" + xFilial("SBQ") + "' " + CRLF
		cQuery += " AND   BQ_BASE   = '" + AllTrim(SBP->BP_BASE) + "' " + CRLF
		cQuery += " AND   BQ_ITEM   > '" + VARIAVEIS->BQ_ITEM    + "' " + CRLF
		cQuery += " AND   SBQ.D_E_L_E_T_ = ' ' " + CRLF
		MEMOWRITE( "\CPROVA\PE_MT093OPT_M_prox_Id.SQL" ,cQuery ) // Grava query na pasta cprova
		cQuery := ChangeQuery(cQuery)                           
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "PROX_ID", .F., .T.) // executa query
		IF !Eof()
			cIDProx := PROX_ID->BQ_ID
		EndIF
		PROX_ID->( DbCloseArea() )   
	 	                                   
	 	   
		nPos := AsCan( aEstrutura, { |X| X[8] == VARIAVEIS->R_E_C_N_O_ } ) 
		If nPos > 0 
			aEstrutura[nPos][6] := 	&("M->_" + AllTrim(Str(VARIAVEIS->R_E_C_N_O_)) )
			aEstrutura[nPos][4] := AllTrim(cIDProx) 	//AllTrim(SBQ->BQ_ID)
		Else
		
	   		aAdd ( aEstrutura, {	VARIAVEIS->BQ_ITEM,; 					// 1 - item atual
									cIdAnt,;						// 2 - id anterior
									AllTrim(VARIAVEIS->BQ_ID),;			// 3 - id atual
									AllTrim(cIDProx)	,;							// 4 - id a filtrar
									aVarCod[Val(VARIAVEIS->BQ_TIPDEF)],;	// 5 - nome da variavel atual
									&("M->_" + AllTrim(Str(VARIAVEIS->R_E_C_N_O_)) ),;							// 6 - codigo da opcao ou caracteristica
									VARIAVEIS->BQ_TIPDEF,;				// 7 - Tipo de Definicao
									VARIAVEIS->R_E_C_N_O_;				// 8 - RECNO DO SBQ
									} )  
			//	cIdAnt := AllTrim(VARIAVEIS->BQ_ID)		
		EndIf
	
		
		
	EndIf
	
	
	DbSelectArea("VARIAVEIS")
	DbSkip()
EndDo
DbSelectArea("VARIAVEIS")
DbCloseArea()
      

     	                                   
nPos := AsCan( aEstrutura, { |X| X[1] == SBQ->BQ_ITEM } ) 
If nPos <= 0 
	   
	    cIDProx := AllTrim(SBQ->BQ_ID)
	 	cQuery := " SELECT TOP 1 BQ_ID FROM " + RetSqlName("SBQ") + " SBQ " + CRLF
		cQuery += " WHERE BQ_FILIAL = '" + xFilial("SBQ") + "' " + CRLF
		cQuery += " AND   BQ_BASE   = '" + AllTrim(SBP->BP_BASE) + "' " + CRLF
		cQuery += " AND   BQ_ITEM   > '" + SBQ->BQ_ITEM    + "' " + CRLF
		cQuery += " AND   SBQ.D_E_L_E_T_ = ' ' " + CRLF
		MEMOWRITE( "\CPROVA\PE_MT093OPT_M_prox_Id.SQL" ,cQuery ) // Grava query na pasta cprova
		cQuery := ChangeQuery(cQuery)                           
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "PROX_ID", .F., .T.) // executa query
		IF !Eof()
			cIDProx := Alltrim(PROX_ID->BQ_ID)
		EndIF
		PROX_ID->( DbCloseArea() )   
	 	 	                                 
	 	
    	aAdd ( aEstrutura, {	SBQ->BQ_ITEM,; 					// 1 - item atual
							cIdAnt,;						// 2 - id anterior
							AllTrim(SBQ->BQ_ID),;			// 3 - id atual
							cIDProx,;
							aVarCod[Val(SBQ->BQ_TIPDEF)],;	// 5 - nome da variavel atual
							"",;							// 6 - codigo da opcao ou caracteristica
							SBQ->BQ_TIPDEF,;				// 7 - Tipo de Definicao
							SBQ->( Recno() );				// 8 - RECNO DO SBQ
							} )  

EndIf

/*
// Monta a Estrutura conforme a posicao que esta sendo digitado
aEstruTemp := aClone(aEstrutura)
aEstrutura := {}
aSort( aEstruTemp 	,,, { |X,Y| X[1] < Y[1] } ) // Recno do SBQ
For nX := 1 to Len(aEstruTemp)

	If aEstruTemp[nX][1] < SBQ->BQ_ITEM
	
		aAdd( aEstrutura, {} )
		For nZ := 1 to 8 // quantidade de colunas do array aEstrutura
		
			aAdd( Atail(aEstrutura), aEstruTemp[nX][nZ]  )
		Next nZ
	EndIf
Next nX
 */
 
 
//IF LEn( aEstrutura )<= 0 .And. !Empty(cIDAnt)
//	MSgAlert( "Nao encontrei a estrutura, nao foi acionado os filtros! Reiniciei utilizando o botao de filtro.")
//	Return ( aReturn )
//EndIf

If lOk == .t. // Se for manual ou conjunto

	// Tipo de Definicao
	// SBQ->BQ_TIPDEF  
	// 1=Manual;2=Conjunto;3=Intervalo
	aFiltro := {}

	If Len(aEstrutura) > 1
	    
		nPosAnt := Len(aEstrutura) -1
		// Neste primeiro nivel não necessitara filtro
	//	aEstrutura := {} // Inicializa a Estrutura
	//Else
	
		// Atualiza o ID a filtrar
		//If Empty(aEstrutura[Len(aEstrutura)][4])

		//	aEstrutura[Len(aEstrutura)][4] := AllTrim(SBQ->BQ_ID)
		//EndIf

		// Atualiza a informacao digitada anteriormente
		//If Empty(aEstrutura[Len(aEstrutura)][6])

		//	aEstrutura[Len(aEstrutura)][6] := &(aEstrutura[Len(aEstrutura)][5])
		//EndIf
        
        
		If !Empty( aEstrutura[nPosAnt][6]) .And. !Empty(aEstrutura[nPosAnt][4] )
		//aFiltro := {}
        
			// filtro em relacao ao proximo a digitar
			cQuery := " SELECT BT_REGRA AS REGRA FROM " + RetSqlName("SBT") + CRLF
			cQuery += " WHERE BT_FILIAL = '" + xFilial("SBT") + "' " + CRLF
			cQuery += " AND   BT_BASE = '" + AllTrim(SBP->BP_BASE) + "' " + CRLF
			cQuery += " AND   BT_IDC2  LIKE ('%" + AllTrim(aEstrutura[nPosAnt][3]) + "%') " + CRLF // id
			cQuery += " AND   BT_IDC2  LIKE ('%" + AllTrim(aEstrutura[nPosAnt][6]) + "%') " + CRLF // conteudo do id
			cQuery += " AND   BT_REGRA LIKE ('%" + AllTrim(aEstrutura[nPosAnt][4]) + "%') " + CRLF // filtro
			cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
			MEMOWRITE( "\CPROVA\PE_MT093OPT_1oFiltro.SQL" ,cQuery ) // Grava query na pasta cprova
			cQuery := ChangeQuery(cQuery)                           
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "REGRA", .F., .T.) // executa query
			DbGoTop()
			While !Eof()
		
				cTemp := REGRA->REGRA
				For nZ := 1 to Len(aEstrutura)
				
					cTemp := StrTran(cTemp,"@"+AllTrim(aEstrutura[nZ][4]),aVarCod[Val(SBQ->BQ_TIPDEF)])
					cTemp := StrTran(cTemp,"==","=")
				Next nZ
				aAdd ( aFiltro, cTemp )
	
				DbSelectArea("REGRA")
				DbSkip()
			EndDo
			DbSelectArea("REGRA")
			DbCloseArea()
		EndIf
         
    EndIf

	// Primeiro Filtro
	cFiltro  := "{ || ( " + aVarAtivo[Val(SBQ->BQ_TIPDEF)]  + " == '1' ) "
	cFiltro2 := "(" + aVarAtivo [Val(SBQ->BQ_TIPDEF)]  + " == '1' )"
	For nX := 1 to Len(aFiltro)
	
		If nX == 1
		
			cFiltro  += " .And. ( "
			cFiltro2 += " .And. ( "
		EndIf

		cFiltro  += AllTrim(aFiltro[nX])
		cFiltro2 += AllTrim(aFiltro[nX])
		
		If nX < Len(aFiltro)
		
			cFiltro  += " ) .And. ( "
			cFiltro2 += " ) .And. ( "
		EndIf
	Next nX

	If SBQ->BQ_TIPDEF == "1" // manual - incrementar o filtro da base mais id
		                      

		cFiltro  += IF(Len(aFiltro)>0," )","")+ " .And. ( SBS->BS_BASE = '" + AllTrim(SBQ->BQ_BASE) + "' ) .And. ( SBS->BS_ID = '" + AllTrim(SBQ->BQ_ID) + "' )"
		cFiltro2 += IF(Len(aFiltro)>0," )","")+ " .And. ( SBS->BS_BASE = '" + AllTrim(SBQ->BQ_BASE) + "' ) .And. ( SBS->BS_ID = '" + AllTrim(SBQ->BQ_ID) + "' )"
	else
		cFiltro  += IF(Len(aFiltro)>0," )","")
	    cFiltro2 += IF(Len(aFiltro)>0," )","")
	EndIf

	cFiltroBkp := cFiltro
	cFiltro    += " }"
	
	// Segundo filtro
	If Len(aEstrutura) > 1

		aSelecao := {}
		aAreaX   := &( aAlias[Val(SBQ->BQ_TIPDEF)] + "->( GetArea())")
		
		DbSelectArea( aAlias[Val(SBQ->BQ_TIPDEF)] ) // SBS=Opcoes para caracteristica ou SBX=Opcoes dos Conjuntos
		DbSetOrder(1) // SBS=BS_FILIAL+BS_BASE+BS_ID+BS_CODIGO --ou-- SBX=BX_FILIAL + BX_CONJUN + BX_CODOP
		DbGoTop()
		dbSetFilter( &cFiltro, cFiltro2 )
		While !Eof()
	
			If SBQ->BQ_TIPDEF == "1" // Tipo de Definicao Caracteristica - Manual
			
				If ( nScan := AsCan( aSelecao, { |X| X[1] = SBS->BS_CODIGO } ) ) == 0

					aAdd ( aSelecao, { SBS->BS_CODIGO, .t., "SBS->BS_CODIGO" } )
				EndIf
			ElseIf SBQ->BQ_TIPDEF == "2" //  // Tipo de Definicao Caracteristica - Conjunto
			
				If SBX->BX_CONJUN == SBQ->BQ_CONJUNT
	
					If ( nScan := AsCan( aSelecao, { |X| X[1] = SBX->BX_CODOP } ) ) == 0

						aAdd ( aSelecao, { SBX->BX_CODOP, .t., "SBX->BX_CODOP" } )
					EndIf
				EndIf
			EndIf 
			DbSelectArea(aAlias[Val(SBQ->BQ_TIPDEF)])
			DbSkip()
		EndDo
		RestArea( aAreaX )
		
		cFiltro := cFiltroBkp

		For nX := 1 to Len(aSelecao)  
		
			For nZ := 1 to Len(aEstrutura)-1

				aFiltro := {}

				// regra DA LINHA 
				cQuery := " SELECT BT_REGRA AS REGRA FROM " + RetSqlName("SBT") + CRLF
				cQuery += " WHERE BT_FILIAL = '" + xFilial("SBT") + "' " + CRLF
				cQuery += " AND   BT_BASE = '" + AllTrim(SBP->BP_BASE) + "' " + CRLF
				
				//cQuery += " AND   BT_IDC2  LIKE ('%" + aEstrutura[Len(aEstrutura)][4] + "%') " + CRLF // id   
				cQuery += " AND   BT_IDC2  LIKE ('%" + Alltrim(SBQ->BQ_ID ) + "%') " + CRLF // id   
				cQuery += " AND   BT_IDC2  LIKE ('%" + aSelecao[nX][1] + "%') " + CRLF // conteudo do id
				cQuery += " AND   BT_REGRA LIKE ('%" + AllTrim(aEstrutura[nZ][3]) + "%') " + CRLF // filtro
				cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
				MEMOWRITE( "\CPROVA\PE_MT093OPT_2oFiltro-id2-regra.SQL" ,cQuery ) // Grava query na pasta cprova
				cQuery := ChangeQuery(cQuery)                           
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "REGRA", .F., .T.) // executa query
				DbGoTop()
				While !Eof()
				
					cTemp := AllTrim(REGRA->REGRA)
					If !Empty( cTemp )
						For nY := 1 to Len(aEstrutura)-1 
	
							cTemp := StrTran(cTemp,"@"+AllTrim(aEstrutura[nY][3]),'"' + AllTrim(aEstrutura[nY][6]) + '"' )
							cTemp := StrTran(cTemp,"==","=" )
						Next nY
						aAdd ( aFiltro, cTemp )
	                EndIf
					DbSelectArea("REGRA")
					DbSkip()
				EndDo
				DbSelectArea("REGRA")
				DbCloseArea()
                
				*******************************************
				
				If Len(aEstrutura) > 1
	
					For nW := 1 to Len(aEstrutura)-1
	
						// filtro em relacao do proximo a digitar aos que ja foram digitados
						cQuery := " SELECT BT_REGRA AS REGRA FROM " + RetSqlName("SBT") + CRLF
						cQuery += " WHERE BT_FILIAL = '" + xFilial("SBT") + "' " + CRLF
						cQuery += " AND   BT_BASE = '" + AllTrim(SBP->BP_BASE) + "' " + CRLF
						cQuery += " AND   BT_IDC2  LIKE ('%" + AllTrim(aEstrutura[nW][3]) + "%') " + CRLF // id
						cQuery += " AND   BT_IDC2  LIKE ('%" + aEstrutura[nW][6]          + "%') " + CRLF // conteudo do id
						cQuery += " AND   BT_REGRA LIKE ('%" + AllTrim(SBQ->BQ_ID)        + "%') " + CRLF // filtro
						//cQuery += " AND   BT_REGRA LIKE ('%" + aEstrutura[Len(aEstrutura)][4] + "%') " + CRLF // filtro
						cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
						MEMOWRITE( "\CPROVA\PE_MT093OPT_1oFiltro.SQL" ,cQuery ) // Grava query na pasta cprova
						cQuery := ChangeQuery(cQuery)                           
						dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "REGRA", .F., .T.) // executa query
						DbGoTop()
						While !Eof()
						           
							cTemp := REGRA->REGRA
							cTemp := AllTrim(REGRA->REGRA)
							If !Empty( cTemp )
					
								For nV := 1 to Len(aEstrutura)-1
								
									//cTemp := StrTran(cTemp,"@"+AllTrim(aEstrutura[nV][4]),"'" + AllTrim(aEstrutura[nV][6]) + "'" )
									cTemp := StrTran(cTemp,"@"+AllTrim(aEstrutura[nV][4]),'"' + AllTrim(aSelecao[nX][1]) + '"' )
									cTemp := StrTran(cTemp,"==","=")
								Next nV
								aAdd ( aFiltro, cTemp )
			                EndIf
			                
							DbSelectArea("REGRA")
							DbSkip()
						EndDo
						DbSelectArea("REGRA")
						DbCloseArea()
					Next nW	
				EndIf				
				
				For nY := 1 to Len(aFiltro)
					
					If &(aFiltro[nY]) == .f.
					
						aSelecao[nX][2] := .f.
						Exit
					EndIf
				Next nY
				*******************************************
			Next nZ
		Next nX

		//Elimina os registros validos
		aTemp := {}  
		For nX := 1 to Len(aSelecao)
		
			If aSelecao[nX][2] == .f.
				
				aAdd( aTemp, {} )
				aAdd( Atail(aTemp), aSelecao[nX][1]  )
				aAdd( Atail(aTemp), aSelecao[nX][2]  )
				aAdd( Atail(aTemp), aSelecao[nX][3]  )
			EndIf 
		Next nX
		aSelecao := aClone(aTemp)

		// Monta o segundo filtro conforme a escolha dos niveis anteriores
		For nX := 1 to Len(aSelecao)
		
			If nX == 1

				cFiltro  += " .And. ( "
			EndIf

			cFiltro  += "AllTrim(" + aSelecao[nX][3] + ") <> '" + AllTrim(aSelecao[nX][1]) + "'" 

			If nX < Len(aSelecao)
			
				cFiltro  += " .And. "
			EndIf
			
			If nX == Len(aSelecao)
			
				cFiltro  += " )"
			EndIf
        Next nX

		cFiltro  += " }"
	EndIf

	aReturn[3] := &cFiltro 
/*	
	aAdd ( aEstrutura, {	SBQ->BQ_ITEM,; 					// 1 - item atual
							cIdAnt,;						// 2 - id anterior
							AllTrim(SBQ->BQ_ID),;			// 3 - id atual
							"",;							// 4 - id a filtrar
							aVarCod[Val(SBQ->BQ_TIPDEF)],;	// 5 - nome da variavel atual
							"",;							// 6 - codigo da opcao ou caracteristica
							SBQ->BQ_TIPDEF,;				// 7 - Tipo de Definicao
							SBQ->( Recno() );				// 8 - RECNO DO SBQ
							} )  
    
	cIdAnt := AllTrim(SBQ->BQ_ID) // id para filtrar o proximo nivel
	
	*/
EndIf

RestArea( aAreaSBQ )
RestArea( aArea )

// Limpa os filtros antes de enviar os filtros novamente
DbSelectArea("SBS")
DbClearAllFilter()

DbSelectArea("SBX")
DbClearAllFilter()

Return ( aReturn )
