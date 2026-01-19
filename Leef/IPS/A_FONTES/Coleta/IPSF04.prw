#Include "PROTHEUS.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF04   º Autor ³ Fernando Mazzarolo º Data ³  15/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tabela de Calculos       				 	              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - Fabrica     		  							      º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF04()

	DbSelectArea("ZF4") 

	cCadastro := "Arquivo de Calculos"

	aRotina   := {{"Pesquisar  " ,"AXPESQUI"  ,0,1},; 
	              {"Visualizar " ,'U_IPSF04A' ,0,2},; 
	              {"Incluir"     ,'U_IPSF04A' ,0,3},; 
	              {"Alterar"     ,'U_IPSF04A' ,0,4},; 
	              {"Excluir"     ,'U_IPSF04A' ,0,5} } 		

	mBrowse(06,01,22,75,"ZF4" )
	
Return

**********************************************************************************************
**********************************************************************************************
**********************************************************************************************

User Function IPSF04A(cAlias,nReg,nOpc)

	Local aContadores := Array(1)
	Local bCampo
	Local cCampo
	Local cSvAlias    := Alias()
	Local oEnchoice
	Local i,n1
	Local lInit
	Local nCont
	Local nFolder
	Local nCnt
	Local nOpca       := 0
	Local nSvOrd      := IndexOrd()
	Local nSX3Ord     := SX3->(IndexOrd())
	Local nSavRegSX3
	Private oDlg 
	Private nAntN	  := IIF( Type("n") <> "U" , n , 1 )
	Private nAtuFolder:= 1
	Private aRecsZF4  := {}
	Private aSvN      := Array(1)
	Private aSvHeader := Array(1)
	Private aSvCols   := Array(1)
	Private aGetDados := Array(1)
	Private aHeader   := {}
	Private aCols     := {}
	Private aItensA7  := {}
	Private aPosAnt	  := {}
	Private aTela[0][0]
	Private aGets[0]
	Private lRefresh  := .T.
	Private Inclui	  := .F.
	Private cNumero   := ZF4->ZF4_CodCal
	Private cSeq      := "000"                               
	        
	DbSelectArea("SX3")
	DbSetOrder(2)
	
	DbSelectArea("ZF4")
	DbSetOrder(1)
	DbSeek( xFilial('ZF4') + cNumero + cSeq )     //Se pocisiona no primeiro Registro no Item 000
	
	N := 1                                                                       
	
	// Zera contadores
	For i := 1 To Len(aContadores)
		aContadores[i] := 0
	Next
	
	//Cria as matrizes conforme o numero de Folders
	For i := 1 To Len(aSvN)
		aSvN[i] := 1
	Next
	
	bCampo := {|nCPO| Field(nCPO)}
	
	//Cria as matrizes conforme o numero de Folders
	For i := 1 To Len(aSvHeader)
		aSvHeader[i] := {}
	Next
	
	For i := 1 To Len(aSvCols)
		aSvCols[i] := {}
	Next
	
	nUsado := 0

	nUsado := 0       
	aCamp := {}  
	aAdd( aCamp ,"ZF4_CODCAL") 
	aAdd( aCamp ,"ZF4_TPCALC")
	aAdd( aCamp ,"ZF4_PRODUT") 
	aAdd( aCamp ,"ZF4_CODFOR") 
	aAdd( aCamp ,"ZF4_BLOQ") 
	aAdd( aCamp ,"ZF4_CLASSE")
	
	aCamA := {}  
	aAdd( aCamA ,"ZF4_TPCALC")
	aAdd( aCamA ,"ZF4_PRODUT") 
	aAdd( aCamA ,"ZF4_CODFOR") 
	aAdd( aCamA ,"ZF4_BLOQ") 
	aAdd( aCamA ,"ZF4_CLASSE")
	
	
	cCpoNaoGet := "ZF4_FILIAL|ZF4_CODCAL|ZF4_TPCALC|ZF4_PRODUT|ZF4_CODFOR|ZF4_BLOQ|ZF4_CLASSE"
	cCpoGet    := "ZF4_SEQUEN|ZF4_REGDE|ZF4_REGATE|ZF4_APLIC|ZF4_INDIC|ZF4_TOLER|"
	aSvHeader[1] := U_FabHeader("ZF4",cCpoNaoGet,@nUsado,.f.,cCpoGet) 
	
	DbSelectArea("ZF4") 
	For i := 1 To FCount()
		cCampo := Eval(bCampo,i)
		lInit := .f.
		If ExistIni(cCampo) .And. nOpc == 3
			lInit := .t.
			M->&(cCampo) := InitPad(SX3->X3_RELACAO)
			If ValType(M->&(cCampo)) = "C"
				M->&(cCampo) := Padr(M->&(cCampo),SX3->X3_TAMANHO)
			EndIf
			If M->&(cCampo) == NIL
				lInit := .f.
			EndIf
		EndIf
		If !lInit
			M->&(cCampo) := FieldGet(i)
			If nOpc == 3 //Incluir
				M->&(cCampo) := CriaVar(cCampo)
			EndIf
		EndIf
	Next i
	
	If nOpc == 2 .Or. nOpc == 4 .Or. nOpc == 5	//Visualizar, Alterar ou Excluir
		
		//FAZ PARA A PASTA - FOLDER[ 1 ]
		Inclui := .F.
		cAlias1 := "ZF4"
		
		DbSelectArea("SX3")
		DbSeek(cAlias1) 
		nSavRegSX3 := Recno()
		nCnt := nUsado := 0	
		
		DbSelectArea(cAlias1)
		DbSetOrder(1)
		DbSeek( xFilial(cAlias1) + cNumero + cSeq )                    
		While !Eof() .And. ZF4->ZF4_Filial + ZF4->ZF4_CodCal == xFilial(cAlias1) + cNumero
		

			nCnt++
			nUsado  := 0
			nFolder := 0
			lVez    := .T.      
			
			If ZF4->ZF4_Sequen <> "000"

				aAdd( aRecsZF4, Recno() )			
				
				//cVar := "nTot" + N54->N54_Tipo		
			    //&(cVar) += N54->N54_Valor
			
				DbSelectArea("SX3")
				DbGoTo(nSavRegSX3)
				
				While !Eof() .And. (X3_Arquivo == calias1 )	//Varre o Sx3 com o N34
					IF X3USO(X3_Usado) .And. !Trim(X3_Campo) $ cCpoNaoGet
					//IF Trim(X3_Campo) $ cCpoGet	.OR. ( !Trim(X3_Campo) $ cCpoNaoGet )
					
						If lVez
							nFolder := 1 //Procedimentos
							nUsado  := Len(aSvHeader[nFolder])
							// Verifica se o elemento do array inicial está zerado
							If Empty(aSvCols[nFolder])
								// Cria o primeiro elemento do array
								aSvCols[nFolder] := {Array(nUsado+1)}
							Else
								// Adiciona elementos ao array gerado
								aadd(aSvCols[nFolder],Array(nUsado+1))
							EndIf
							
							// Incrementa contadores referentes aos folders existentes
							aContadores[nFolder]++
							
							For i := 1 To nUsado
								aSvCols[nFolder][aContadores[nFolder]][i] := CriaVar(aSvHeader[nFolder][i][2])
							Next
							aSvCols[nFolder][aContadores[nFolder]][nUsado+1] := .F.
							
							aSvCols[nFolder][aContadores[nFolder]][1] := &("ZF4->ZF4_SEQUEN") 
							nUsado := 1
							
						EndIf
						
						If lVez == .F.
							nUsado++
							aSvCols[nFolder][aContadores[nFolder]][nUsado] := &(cAlias1 +"->"+(x3_campo))
						EndIf
						
						lVez := .F.
					EndIf
					&("M->" + AllTrim(X3_Campo)) := &("ZF4->" + AllTrim(X3_Campo))
					DbSkip()
				EndDo
			EndIf
			DbSelectArea(cAlias1)
			DbSkip()
		EndDo
		
		For nCont := 1 To Len(aSvHeader)			//Varre todos os folders
			If Empty(aSvCols[nCont])                //Verifica se está vazio
				// Cria o primeiro elemento do array
				nUsado := Len(aSvHeader[nCont])
				aSvCols[nCont] := {Array(nUsado+1)}
				For i := 1 To nUsado
					aSvCols[nCont][1][i] := CriaVar(aSvHeader[nCont][i][2])
				Next
				aSvCols[nCont][1][nUsado+1] := .F.
			EndIf
		Next
		
	Endif
	
	If nOpc == 3 //Incluir
		Inclui := .T.
		nUsado := Len(aSvHeader[1])
		aSvCols[1] := {Array(nUsado+1)}
		For i := 1 To nUsado
			aSvCols[1][1][i] := CriaVar(aSvHeader[1][i][2])
		Next
		aSvCols[1][1][nUsado+1] := .F.
	End
	
	
	DbSelectArea("ZF4")
	DbSetOrder(1)
	DbSeek( xFilial('ZF4') + cNumero + cSeq )     //Se pocisiona no primeiro Registro no Item 000
	
	aPosAnt	:= Aclone(aSvCols)
	
	aHeader := aSvHeader[1]
	aCols   := aSvCols[1]
   

	  	                                                 
	Define MsDialog oDlg Title "Arquivo de Calculo" From 05,00 To 34,80 Of oMainWnd
	
	oEnchoice := Msmget():New("ZF4",nReg,nOpc,,,,aCamp,{15,1,030,250},aCamA,,,,,,,.T.)	
	
	@090,01 FOLDER oFolder OF oDlg PROMPTS "Registros" Pixel Size 315,90 
	oFolder:bSetOption := {|nOpt| ChgFolder(oFolder:nOption,nOpt)}
	
	aHeader := aSvHeader[1]
	aCols   := aSvCols[1]
	
	aGetDados[1] := MsGetDados():New(01,01,115,312,nOpc,"U_IPSF04E(nAtuFolder)",.T.,"" ,.T.,,,,200,,,,,oFolder:aDialogs[1]) 
    aGetDados[1]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	If nOpc == 2 //Verifica se eh Visualizacao 
		
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,),;
											AlignObject(oDlg,{oEnchoice:oBox,oFolder}))
	    
	ElseIf nOpc == 3 .or. nOpc == 4 //Verifica se eh Inclusao ou Alteracao
	
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| nOpcA := 1, aSvCols[nAtuFolder] := Aclone(aCols),If(!U_IPSF04D(),nOpcA := 0,If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End() ) ) },{||oDlg:End()},,),;
											AlignObject(oDlg,{oEnchoice:oBox,oFolder}))
		
		If nOpcA == 1 	//Se Clicar no botao OK
			                                  
			lGravaOk := IPSF04B('ZF4')  //Chama a Funcao de Gravacao 
	                       
			IF !lGravaOk                               
				HELP(" ",1,"A030S/ITEM")
			Endif               
		
			EvalTrigger()	//Processa Gatilhos
		EndIf
	
	ElseIf nOpc == 5	//Verifica se e exclusao                    
		
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| nOpcA:=1,aSvCols[nAtuFolder] := Aclone(aCols),oDlg:End()},{|| oDlg:End()}),;
											AlignObject(oDlg,{oEnchoice:oBox,oFolder}))
	    
		If nOpca == 1	//Se Clicar no OK
			lConfirmo := .t.
			IPSF04C('ZF4') 	//Chama a Funcao DE Exclusao 
		EndIf
	
	EndIf
	
	SX3->(DbSetOrder(nSX3Ord))
	DbSelectArea(cSvAlias)
	DbSetOrder(nSvOrd)
	
	n := nAntN
	
Return(.t.) 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CHGFOLDER ºAutor  ³ Fernando Mazzarolo º Data ³  23/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para mudanca do Folder                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Prefeituras - Postos Saude - Atendimento            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ChgFolder(nOption,nNext)

	aSvN[nOption]     := n		//Grava o aHeader atual no vetor
	aSvHeader[nOption]:= Aclone(aHeader)	//Grava o aHeader atual no vetor
	aSvCols[nOption]  := Aclone(aCols)		//Grava o aCols atual no vetor
	aGetDados[nOption]:oBrowse:lDisablePaint := .T.

	n       := aSvN[nNext]
	aHeader := Aclone(aSvHeader[nNext])	//Grava no aSvHeader o aHeader escolhido
	aCols   := Aclone(aSvCols[nNext])		//Grava no aSvCols o aCols escolhido
	aGetDados[nNext]:oBrowse:lDisablePaint := .F.
	nAtuFolder := nNext
    
	aGetDados[nNext]:oBrowse:Refresh()

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF04B  º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para gravacao do ZF4                                 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IPSF04B(cAlias)		

	Local nx, bCampo, aAnterior := {}, nCntDel:=0, aAntN3E := {}
	Local nCont, nGrava
	Local i,ny
	bCampo := {|nCpo| Field(nCpo) }
	
	
	DbSelectArea("ZF4")
	DbSetOrder(1)
	DbSeek( xFilial("ZF4") + M->ZF4_CODCAL )
	
		
	  
	Begin Transaction
	    
	    //If Inclui
		//	M->DA4_COD :=  xxxxx   ///GSPFNVCOD1('N35','N35_CODIGO',1,"" )// funcao sequencial
	    //EndIf
	    
		DbSelectArea("ZF4")
		RecLock("ZF4",IIF(Inclui,.T.,.F.))

/*...	For I := 1 To FCount()
			
			If "FILIAL"$Field(i)
				FieldPut(i,cFilial)
			Else
	            FieldPut(i,M->&(EVAL(bCampo,i)))
			EndIf
		Next i      ...*/                       
		
		If Inclui  			          
			ZF4->ZF4_FILIAL  := xFilial("ZF4")
			ZF4->ZF4_CODCAL  := M->ZF4_CODCAL
		EndIf	
		ZF4->ZF4_TPCALC  := M->ZF4_TPCALC 
		ZF4->ZF4_PRODUT  := M->ZF4_PRODUT
		ZF4->ZF4_CODFOR  := M->ZF4_CODFOR
		ZF4->ZF4_BLOQ    := M->ZF4_BLOQ  
		ZF4->ZF4_CLASSE  := M->ZF4_CLASSE  
		ZF4->ZF4_SEQUEN  := "000" 
	 	MsUnLock()   
	                                            		
		For nGrava := 1 To Len(aSvHeader) //Dois Folder
			nCont  := 0 //Zera a cada Folder
		    For nx := 1 To Len(aSvCols[nGrava])   
		    
				If nGrava == 1 
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³FOLDER 1                                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
					If Empty(aSvCols[nGrava][nx][1])	//Verifica se o Procedimento Esta em Branco
						Exit			       
					Else
						nCont += 1
					Endif
			    
					DbSelectArea(cAlias) 
					If Len(aRecsZF4) >= nCont	//Verifica se e' alteracao
						DbGoto(aRecsZF4[nCont]) //Vai No Registro q esta gravado no array
						dbSelectArea( cAlias )
						RecLock(cAlias,.F.)
					Else
						RecLock(cAlias,.T.)   	//Se for inclusao
					EndIf                              
					
					//Verifica se o aCols está deletado
					If aSvCols[nGrava][nx][Len(aSvCols[nGrava][nx])] 
						DbSelectArea(cAlias)								
						If Altera 
							DbDelete()
							nCntDel++
						EndIf	
					Else
						For ny := 1 to Len(aSvHeader[nGrava])		//Varre o aHeader
				            cVar := Trim(aSvHeader[nGrava][ny][2]) //Joga o nome do campo no cVar
		        	        Replace &cVar. With aSvCols[nGrava][nx][ny]	
						Next ny  
		                
						If Inclui
							ZF4->ZF4_FILIAL := xFilial("ZF4")
							ZF4->ZF4_CODCAL := M->ZF4_CODCAL
						EndIf
							
						ZF4->ZF4_TPCALC := M->ZF4_TPCALC
						ZF4->ZF4_PRODUT := M->ZF4_PRODUT
						ZF4->ZF4_CODFOR := M->ZF4_CODFOR
						ZF4->ZF4_BLOQ   := M->ZF4_BLOQ
						ZF4->ZF4_CLASSE := M->ZF4_CLASSE  						
						
						If Inclui 
						  //    Se precisar gravar mais algum campo 
						  //	RecLock("xxx",.F.)
						  //	Replace xx_xxxx With xxxxxxxx
					      //	MsUnLock()
						Endif
					EndIf
					MsUnLock()
				EndIf 
				
			Next nx
		Next
	
	End Transaction
	
	DbSelectArea(cAlias)

Return .T.                                     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF04C  º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Exclusao  			   							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IPSF04C(cAlias)

	Begin Transaction
	                
	    cNumero := ZF4->ZF4_CodCal
	    DbSelectArea(cAlias)
	    DbSetOrder(1)
	    DbSeek( xFilial(cAlias) + cNumero )
	    While ZF4_FILIAL + ZF4_CODCAL == xFilial(cAlias) + cNumero
	       
	        RecLock("ZF4",.F.)
	        DbDelete()					//Deleta os itens
	        MsUnLock()	        
	        DbSkip()
	    EndDo
        
	End Transaction
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPSF040D ³ Autor ³ Fernando Mazzarolo    ³ Data ³11/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Vefica se os campos obrigatorios de cada folder estao      ³±±
±±³          ³ preenchidos                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF04D(o)
	
	Local ny, lRet:=.T.
	Local nCont
	Local aColsAnt := aClone(aCols)
	Local aHeadAnt := aClone(aHeader)
	Local nAnt     := n
	Local nMaxLin2
	Public nMaxLin
	
	If lRet
		For nCont := 1 to Len(aSvHeader)	//Varre todos os folders
		
			nMaxLin := Len(aSvCols[nCont])	 	//Verifica o numero de itens do Folder
			For ny := 1 to Len(aSvHeader[nCont])			//Verifica os campos dentro da GetDados
				If Empty(aSvCols[nCont][nMaxLin][ny])	//Verifica se o campo está vazio
					nMaxLin--
					lRet := .T.
					Exit
				Elseif !Empty(aSvCols[nCont][nMaxLin][ny]) 
					lRet := U_IPSF04E(nCont)		//Chama a funcao IPSF02E
					If !lRet								
						Exit
					Endif
				Endif
			Next ny
			If !lRet								
				Exit
			Endif
		Next nCont
		
		//Verifica linha por linha da GetDados
		For nCont := 1 to Len(aSvHeader)			//Varre todos os folders
			For nMaxLin2 := 1 to Len(aSvCols[nCont])	//Verifica o numero de itens 
				For ny := 1 to Len(aSvHeader[nCont])	//Verifica os campos dentro da GetDados
					If !Empty(aSvCols[nCont][nMaxLin2][ny]) 
						nMaxLin := nMaxLin2
						lRet := U_IPSF04E(nCont)		//Chama a funcao IPSF02E
						If !lRet								
							aCols := Aclone(aColsAnt)
							aHeader := Aclone(aHeadAnt)
							n := nAnt
							Return lRet
						Endif
					Endif
				Next ny
			Next nMaxLin2
			If !lRet								
				Exit
			Endif
		Next nCont
	EndIf
	        
	aCols   := Aclone(aColsAnt)
	aHeader := Aclone(aHeadAnt)
	n       := nAnt
	
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF04E  ºAutor  ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificacao se os campos "obrigatorios" da linhaº±±
±±º          ³corrente, de um determinado folder, estao preenchidos       º±±
±±º          ³O parametro utilizado nFol, vem da GetDados				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF04E(nFol) //nFol informa o Folder atual

	LOCAL ny,lRet := .T.
	
	If ProcName(1) == "IPSF04D"
		aHeader := Aclone(aSvHeader[nFol])	 //Grava no aSvHeader o aHeader escolhido
		aCols   := Aclone(aSvCols[nFol])	  //Grava no aSvCols o aCols escolhido
		n       := nMaxLin
	Endif
	
	If aCols[n][Len(aCols[n])] //Verifica se o registro está deletado
		lRet:= .T.
	Else
	    If nFol == 1 //Regioes
	       /*...
	        If !Empty(aCols[n][1]) //Se Preenchido campo Cod. Regiao
				DbSelectArea("ZF1")
				DbSetOrder(1)	
				If !DbSeek (xFilial('ZF1')+ aCols[n][1])//Procura a Regiao
					MsgStop("Regiao Inválida!")
					Return .F.
				EndIf
			EndIf	
			...*/
		EndIf                        
	EndIf
	DbSelectArea("ZF4") 
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF04Val ºAutor  ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao campos chaves                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF04Val()

	Local lRet := .T.
	                     
	DbSelectarea("ZF4")
	DbSetOrder(2)
	If DbSeek( xFilial("ZF4")+ M->ZF4_TPCALC + M->ZF4_CODFOR + M->ZF4_PRODUT + M->ZF4_CLASSE )
		lRet := .f.	
	EndIf               
	
Return( lRet )