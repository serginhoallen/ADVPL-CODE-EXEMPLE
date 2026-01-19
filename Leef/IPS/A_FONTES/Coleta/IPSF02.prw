#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF02   º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadstro de Fornecedor x Regiao                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºUso       ³ IPS - FABRICA SIGASUL                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF02()
   
	Private cCadastro
	Private aRotina 
	Private oDlg1
    Private cAlias := 'SA2' 
    
	DbSelectArea('SA2') //Cadastro de Fornecedor
	DbSetOrder(1) 

	cCadastro := 'Cadastro de Fornecedor x Regiao'   

	aRotina   := {{"Pesquisar  " ,"AXPESQUI",0,1},; 
	              {"Visualizar " ,'U_IPSF02A' ,0,2},; 
	              {"Editar"      ,'U_IPSF02A' ,0,4} } 
	                           
	cSA2Filtro := " A2_IDFOR = '1' .OR. A2_IDFOR = '2' "
	aIndexSA2  := {}
	bFiltraBrw := {|| FilBrowse("SA2",@aIndexSA2,@cSA2Filtro) }
	Eval(bFiltraBrw)
	
	mBrowse(06,01,22,75,"SA2" ,,,,,,)
	
	EndFilBrw( "SA2", aIndexSA2 )
Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPSF02A ³ Autor ³ Fernando Mazzarolo    ³ Data ³ 11/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa Principal 										  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF02A(cAlias,nReg,nOpc)
          
	Local cTitulo := 'Cadastro de Fornecedor x Regiao'   
	Local oDlg
	Local i,nI
	Local nCont
	Local nFolder
	Local bCampo
	Local cCampo
	Local lInit
	Local nCnt
	Local nOpca       := 0    
	Local cSvAlias    := Alias()
	Local nSvOrd      := IndexOrd()
	Local nSX3Ord     := SX3->(IndexOrd())
	Local aContadores := Array(1)
	Local nSavRegSX3
	Local oEnchoice
		
	Private nAntN	  := IIF( Type("n") <> "U" , n , 1 )
	Private aSvN      := Array(1)
	Private aSvHeader := Array(1)
	Private aSvCols   := Array(1)
	Private aGetDados := Array(1)
	Private aHeader   := {}
	Private aCols     := {}
	Private aItensA7  := {}
	Private aPosAnt	  := {}                               
	Private nAtuFolder:= 1
	Private lRefresh  := .T.
	Private aTela[0][0]
	Private aGets[0]
	Public  Inclui	  := .F.                              
	Public  Altera	  := .F.                              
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
	aSvHeader[1] := U_FabHeader("ZF2","ZF2_COD|ZF2_LOJA|ZF2_NOME|",@nUsado,.F.,"ZF2_REGIAO|ZF2_DESCRE") 
/*	
	DbSelectArea("SA2") 
	For i := 1 To FCount()
		DbSelectArea("SA2")  
		cCampo := Eval(bCampo,i)
		M->&(cCampo) := FieldGet(i)
	Next i
*/	
	
	If nOpc == 2 .Or. nOpc == 3 //4 .Or. nOpc == 5	//Visualizar, Alterar ou Excluir
			
		//FAZ PARA A PASTA  - FOLDER[ 1 ]
		
		If nOpc == 3 //Alteracao
			Altera := .T.
		EndIf
	
		cAlias1 := "ZF2"
		cAlias2 := "SA2"  
		
		DbSelectArea("SX3")
		DbSeek("ZF2") 
		nSavRegSX3 := Recno()

		nCnt := nUsado := 0
		DbSelectArea("ZF2")
		DbSetOrder(1)
		DbSeek( xFilial('ZF2') + SA2->A2_COD + SA2->A2_Loja ) 
		While !Eof() .And. ZF2->ZF2_FILIAL + ZF2->ZF2_COD + ZF2->ZF2_Loja == xFilial('ZF2') + SA2->A2_COD + SA2->A2_Loja
		
			nCnt++
			nUsado  := 0
			nFolder := 0
			lVez    := .T.

			DbSelectArea("SX3")
			DbGoTo(nSavRegSX3)
		    While !Eof() .And. (X3_Arquivo == "ZF2")  //Varre o Sx3 com o ZF2
		        IF X3USO(X3_Usado) .And. !Trim(X3_Campo) $ "ZF2_COD|ZF2_LOJA|ZF2_NOME|" 
	        	                                 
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
							
						aSvCols[nFolder][aContadores[nFolder]][1] := &("ZF2->ZF2_REGIAO") 
	 					nUsado := 1
			
					EndIf
					
					If lVez == .F.
						nUsado++
						aSvCols[nFolder][aContadores[nFolder]][nUsado] := &(cAlias1 +"->"+(x3_campo))	
					EndIf
					
					lVez := .F.
				EndIf	
	
		        &("M->" + AllTrim(X3_Campo)) := &("ZF2->" + AllTrim(X3_Campo))
		        
		        DbSkip()
			EndDo
		    
		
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
	
	
	EndIf
	      
	
	cCod  := SA2->A2_COD
	cNome := SA2->A2_NOME  
	cLoja := SA2->A2_LOJA

	aHeader := aSvHeader[1]
	aCols   := aSvCols[1]   
			
	Define MsDialog oDlg Title cTitulo From 05,00 To 34,80 Of oMainWnd
	
	aPosAnt	:= Aclone(aSvCols)
	
	@ 000,000 MSPANEL oPanel Of oDlg
	@ 003,005 Say 'Codigo' Of oPanel Pixel 
	@ 003,040 MsGet cCod   Size 30,10 When .F. Of oPanel Pixel	
	
	@ 003,105 Say 'Loja' Of oPanel Pixel 
	@ 003,140 MsGet cLoja   Size 30,10 When .F. Of oPanel Pixel	
	
	@ 015,005 Say 'Nome'   Of oPanel Pixel 
	@ 015,040 MsGet cNome  Size 140,10 When .F. Of oPanel Pixel	 
    
	@ 035,000 MSPANEL oPanel2 Of oDlg
	oGet := MsGetDados():New(05,05,135,300,nOpc,"U_IPSF02E(1)",.T.,"" ,.T.,,,,200,,,,,oPanel2) 
	oGet :oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	 
	If nOpc == 2 //Verifica se eh Visualizacao 
		
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,),;
										AlignObject(oDlg,{oPanel,oPanel2},1,,{070})) 
										
	ElseIf nOpc == 3 //Verifica se eh Inclusao ou Alteracao ou Exclusao

		Activate MsDialog oDlg On Init ( EnchoiceBar(oDlg,{|| nOpcA := 1, aSvCols[nAtuFolder] := Aclone(aCols),If(!U_IPSF02D(),nOpcA := 0,If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End() ) ) },{||oDlg:End()},,) ,;
 										  AlignObject(oDlg,{oPanel,oPanel2},1,,{070}))
	                                                      
		If nOpcA == 1 	//Se Clicar no botao OK
			                                  
			lGravaOk := IPSF02B('ZF2')  //Chama a Funcao de Gravacao 
	                       
			IF !lGravaOk                               
				HELP(" ",1,"A030S/ITEM")
			Endif               
		
			EvalTrigger()	//Processa Gatilhos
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
±±ºPrograma  ³ IPSF02B  º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para gravacao do DA4, ZF2                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IPSF02B(cAlias)		

	Local nx, bCampo, aAnterior := {}, nCntDel:=0, aAntN3E := {}
	Local nCont, nGrava
	Local i,ny
	bCampo := {|nCpo| Field(nCpo) }
	  
	Begin Transaction
	    
		//Verifica se tem alguma coisa Gravada no ( ZF2 - Motorista x Regiao )
		DbSelectArea(cAlias); DbSetOrder(1)  
		If DbSeek(xFilial(cAlias) + SA2->A2_Cod + SA2->A2_Loja )
			While !Eof() .And. ZF2->ZF2_COD + ZF2->ZF2_Loja == SA2->A2_Cod + SA2->A2_Loja 
				aAdd(aAnterior,Recno())
				DbSkip()
			EndDo
		EndIf                                                            
		
		For nGrava := 1 To Len(aSvHeader) //Dois Folder
			nCont  := 0 //Zera a cada Folder
		    For nx := 1 To Len(aSvCols[nGrava])   
		    
				If nGrava == 1 
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³FOLDER DE PROCEDIMENTO                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
					If Empty(aSvCols[nGrava][nx][1])	//Verifica se o Procedimento Esta em Branco
						Exit			       
					Else
						nCont += 1
					Endif
			    
					DbSelectArea(cAlias) 
					If Len(aAnterior) >= nCont	//Verifica se e' alteracao
						DbGoto(aAnterior[nCont]) //Vai No Registro q esta gravado no array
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
		
						Replace ZF2_COD    With SA2->A2_Cod  ,;  
						        ZF2_LOJA   With SA2->A2_Loja ,;  
							    ZF2_NOME   With SA2->A2_NOME
		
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPSF020D ³ Autor ³ Fernando Mazzarolo    ³ Data ³11/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Vefica se os campos obrigatorios de cada folder estao      ³±±
±±³          ³ preenchidos                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF02D(o)
	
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
					lRet := U_IPSF02E(nCont)		//Chama a funcao IPSF02E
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
						lRet := U_IPSF02E(nCont)		//Chama a funcao IPSF02E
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
±±ºPrograma  ³ IPSF02E  ºAutor  ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificacao se os campos "obrigatorios" da linhaº±±
±±º          ³corrente, de um determinado folder, estao preenchidos       º±±
±±º          ³O parametro utilizado nFol, vem da GetDados				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF02E(nFol) //nFol informa o Folder atual

	LOCAL ny,lRet := .T.
	
	If ProcName(1) == "IPSF02D"
		aHeader := Aclone(aSvHeader[nFol])	 //Grava no aSvHeader o aHeader escolhido
		aCols   := Aclone(aSvCols[nFol])	  //Grava no aSvCols o aCols escolhido
		n       := nMaxLin
	Endif
	
	If aCols[n][Len(aCols[n])] //Verifica se o registro está deletado
		lRet:= .T.
	Else
	    If nFol == 1 //Regioes
	    
	        If !Empty(aCols[n][1]) //Se Preenchido campo Cod. Regiao
				DbSelectArea("ZF1")
				DbSetOrder(1)	
				If !DbSeek (xFilial('ZF1')+ aCols[n][1])//Procura a Regiao
					MsgStop("Regiao Inválida!")
					Return .F.
				EndIf
			EndIf	
		EndIf                        
	EndIf
	DbSelectArea("ZF2") 
	
Return lRet

                        
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FabHeader ºAutor  ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Forma o Header da GetDados                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FabHeader(cArqui,cNaoCampos,nUsado , lSoUsado, cSimCampos )    

   /*
   Local aTmpHeader := {}
   If lSoUsado == Nil
      lSoUsado := .f.
   End   
   DbSelectArea("SX3")
   DbSetOrder(1)
   DbSeek( cArqui )
   While cArqui == X3_Arquivo .and. !Eof()
        If lSoUsado 
            If ( !Trim(X3_Campo) $ cNaoCampos ) .Or. Trim(X3_Campo) $ cSimCampos
           		nUsado ++
           		aAdd( aTmpHeader , {Trim(X3Titulo()) , X3_Campo , X3_Picture, X3_Tamanho, X3_Decimal, X3_Valid, X3_Usado,X3_Tipo, X3_Arquivo , X3_Context } )
           EndIf		
        Else
	        If x3uso(x3_usado)
	           // .. Retirado o Contexto Visual - deve ser enviado If lSoUsado .Or. ( cNivel >= X3_Nivel .And. ( !Trim(X3_Campo) $ cNaoCampos ) .And. X3_Context <> "V" ) .Or. Trim(X3_Campo) $ cSimCampos
	           If ( cNivel >= X3_Nivel .And. !Trim(X3_Campo) $ cNaoCampos ) .Or. Trim(X3_Campo) $ cSimCampos
	           		nUsado ++
	           		aAdd( aTmpHeader , {Trim(X3Titulo()) , X3_Campo , X3_Picture, X3_Tamanho, X3_Decimal, X3_Valid, X3_Usado,X3_Tipo, X3_Arquivo , X3_Context } )
	           EndIf		
	        EndIf
		EndIf
        DbSkip()
   EndDo
Return( aTmpHeader )                                                                                         
        */
        

   Local aTmpHeader := {}
   If lSoUsado == Nil
      lSoUsado := .f.
   EndIf
      
   DbSelectArea("SX3")
   DbSetOrder(1)
   DbSeek( cArqui )
   While cArqui == X3_Arquivo .and. !Eof()
        If x3uso(x3_usado)
           // .. Retirado o Contexto Visual - deve ser enviado If lSoUsado .Or. ( cNivel >= X3_Nivel .And. ( !Trim(X3_Campo) $ cNaoCampos ) .And. X3_Context <> "V" ) .Or. Trim(X3_Campo) $ cSimCampos
           If lSoUsado .Or. ( cNivel >= X3_Nivel .And. !Trim(X3_Campo) $ cNaoCampos ) .Or. Trim(X3_Campo) $ cSimCampos
           		nUsado ++
           		aAdd( aTmpHeader , {Trim(X3Titulo()) , X3_Campo , X3_Picture, X3_Tamanho, X3_Decimal, X3_Valid, X3_Usado,X3_Tipo, X3_Arquivo , X3_Context } )
           End		
        EndIf
        DbSkip()
   EndDo

Return( aTmpHeader )                                                                                         
    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF02val ºAutor  ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao vALIDA A REGAI E ATUALIZA A DESCRIAO                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF02Val(nLin)

	LOCAL lRet := .T.
	
    If !Empty(aCols[n][1]) //Se Preenchido campo Cod. Regiao

		DbSelectArea("ZF1")
		DbSetOrder(1)	
		If DbSeek( xFilial('ZF1')+ aCols[n][1] )//Procura a Regiao
			aCols[n][2]	:= ZF1->ZF1_Desc
		Else
			lRet := .F.
		EndIf                        
		
	EndIf
	
Return lRet
