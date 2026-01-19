#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF03   º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadstro de Regiao                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºUso       ³ IPS - FABRICA SIGASUL                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF03()
   
	Private cCadastro
	Private aRotina 
	Private oDlg1
    Private cAlias := 'ZF1' 
    
	DbSelectArea('ZF1') //Cadastro de Regiao
	DbSetOrder(1) 

	cCadastro := 'Cadastro de Regiao'   

   aRotina   := {{"Pesquisar  " ,"AXPESQUI"  ,0,1},; 
	              {"Visualizar " ,'U_IPSF03A' ,0,2},; 
	              {"Incluir"     ,'U_IPSF03A' ,0,3},; 
	              {"Alterar"     ,'U_IPSF03A' ,0,4},; 
	              {"Excluir"     ,'U_IPSF03A' ,0,5} }  


	              
	mBrowse(06,01,22,75,"ZF1") 

Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPSF03A ³ Autor ³ Fernando Mazzarolo    ³ Data ³ 11/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa Principal 										  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF03A(cAlias,nReg,nOpc)
          
	Local cTitulo := 'Cadastro de Regiao'   
	Local oDlg
	Local i,nI
	Local nCont
	Local nFolder
	Local bCampo
	Local cCampo
	Local lInit
	Local nCnt
	Local nOpca       := 0    
	Local oEnchoice
		
	Private lRefresh  := .T.
	Private aTela[0][0]
	Private aGets[0]
	Public  Inclui	  := .F.                              
	Public  Altera	  := .F.                              
	N := 1
	
	bCampo := {|nCPO| Field(nCPO)}               
	
	DbSelectArea("ZF1")
	Private nrecZF1 := Recno()
	For i := 1 To FCount()
		DbSelectArea("ZF1") 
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
	
	If nOpc == 4 //Alteracao
		Altera := .T.
	EndIf
	If nOpc == 3 //Incluir
		Inclui := .T.
	EndIf
	
	aLista := {}
		//VARRE O CADASTRO DE MUNICIPIO E VERICA OS QUE CONTEM A REGIAO CADASTRADA
	
	
	//pega os Municipios que estao ja marcados para esta regiao
	cQuery := "SELECT ZF3_FILIAL,ZF3_CODMUN,ZF3_DESCMU "
	cQuery += " FROM " + RetSqlName('ZF3') 
	cQuery += " WHERE ZF3_FILIAL = '" + xFilial("ZF3") + "'"
	cQuery += "   AND ZF3_CODREG = '" + M->ZF1_Cod     + "'"
	cQuery += "   AND D_E_L_E_T_ <> '*' "                 
	cQuery += " ORDER BY ZF3_FILIAL,ZF3_CODMUN "
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'_TMP2',.f.,.t.)
	dbSelectArea('_TMP2')
	dbGoTop()
	While !Eof()                                                                            
	
	    aAdd(aLista,{ .t. , _TMP2->ZF3_CodMun , _TMP2->ZF3_DescMu , "" })//Zf3->ZF3_bloq } )
	   dbSkip()
	Enddo 
	_TMP2->(dbCloseArea() )
	                
	//pega os Municipios que sao do estado selecionado
	cQuery := "SELECT ZF3_FILIAL,ZF3_CODMUN,ZF3_DESCMU "
	cQuery += " FROM " + RetSqlName('ZF3') 
	cQuery += " WHERE ZF3_FILIAL = '" + xFilial("ZF3")          + "'"
	cQuery += "   AND ZF3_CODREG = '" + Space(Len(M->ZF1_Cod))  + "'"   
	If Altera
		cQuery += "   AND ZF3_ESTADO = '" + M->ZF1_Estado           + "'"
	EndIf
	cQuery += "   AND D_E_L_E_T_ <> '*' "                 
	cQuery += " ORDER BY ZF3_FILIAL,ZF3_CODMUN "
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'_TMP3',.f.,.t.)
	dbSelectArea('_TMP3')
	dbGoTop()
	While !Eof()                                                                            
	
	
	    aAdd(aLista,{ .f. , _TMP3->ZF3_CodMun , _TMP3->ZF3_DescMu , "" })//Zf3->ZF3_bloq } )
	   dbSkip()
	Enddo 
	_TMP3->(dbCloseArea() )
	
	
	Private oOk      := Loadbitmap(GetResources(), 'LBOK')
    Private oNo      := Loadbitmap(GetResources(), 'LBNO')
    Dbselectarea("ZF1")

	Define MsDialog oDlg Title cTitulo From 05,00 To 34,80 Of oMainWnd
	
   	oEnchoice := Msmget():New("ZF1",nReg,nOpc,,,,,{15,1,030,250},,,,,,,,.T.)
	
	//@060,01 FOLDER oFolder OF oDlg PROMPTS "Municipios" Pixel Size 315,90 
	
	@040,010  LISTBOX oList FIELDS HEADER  '  ','Cod Municipio','Desc Municipio','' SIZE 315,105 PIXEL OF oDlg ;
                ON dblClick(aLista := SDTroca(oList:nAt,aLista),oList:Refresh())


	If Len( aLista ) > 0 // Existe Algum Municipios para ser apontados para alguma regiao
	
		oList:SetArray(aLista)
		oList:bLine:={|| {If(aLista[oList:nAt,01],oOk,oNo),  aLista[oList:nAt,02], aLista[oList:nAt,03], aLista[oList:nAt,04] }}
		oList:Refresh()
	EndIf
	
	If nOpc == 2 //Verifica se eh Visualizacao 
		
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,),;
											AlignObject(oDlg,{oEnchoice:oBox,oList}))

	    
	ElseIf nOpc == 3 .or. nOpc == 4 //Verifica se eh Inclusao ou Alteracao
	
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| nOpcA := 1, If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End() ) },{||oDlg:End()},,),;
											AlignObject(oDlg,{oEnchoice:oBox,oList}))
		
		If nOpcA == 1 	//Se Clicar no botao OK
			                                  
			lGravaOk := IPSF03B()  //Chama a Funcao de Gravacao 
	                       
			IF !lGravaOk                               
				HELP(" ",1,"A030S/ITEM")
			Endif               
		
			EvalTrigger()	//Processa Gatilhos
		EndIf
	
	ElseIf nOpc == 5	//Verifica se e exclusao                    
		
		Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| nOpcA:=1,oDlg:End()},{|| oDlg:End()}),;
											AlignObject(oDlg,{oEnchoice:oBox,oList}))
	    
		If nOpca == 1	//Se Clicar no OK
			lConfirmo := .t.
			IPSF03C() 	//Chama a Funcao DE Exclusao 
		EndIf
	
	EndIf
	
Return(.t.) 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF03B  º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para gravacao do ZF1(regioes) e dos Municipios       º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IPSF03B(cAlias,cAlias1)		

	Local nx, bCampo, aAnterior := {}, nCntDel:=0, aAntN3E := {}
	Local nCont, nGrava
	Local i,nI
	bCampo := {|nCpo| Field(nCpo) }
	DbSelectArea("ZF1")
		  
	Begin Transaction
	    
	    //If Inclui
		//	M->DA4_COD :=  xxxxx   ///GSPFNVCOD1('N35','N35_CODIGO',1,"" )// funcao sequencial
	    //EndIf
	    
		DbSelectArea("ZF1") //Grava o ZF1 - Regiao
		RecLock("ZF1",IIF(Inclui,.T.,.F.))
	    
		For I := 1 To FCount()
			
			If "FILIAL"$Field(i)
				FieldPut(i,cFilial)
			Else
	            FieldPut(i,M->&(EVAL(bCampo,i)))
			EndIf
		Next i
	 	MsUnLock()   
	                 
	    For nI := 1 To Len(aLista)
		    
		    DbSelectArea("ZF3")
		    DbSetOrder(1)  
	    	If DbSeek( xFilial("ZF3") + aLista[nI,2] ) //Se posiciona no Municipio    
		        RecLock( "ZF3" , .f. )
	            ZF3->ZF3_CodReg := If( aLista[nI,1] , ZF1->ZF1_Cod  , Space(Len( ZF1->ZF1_Cod  )) )
	            ZF3->ZF3_DescRe := If( aLista[nI,1] , ZF1->ZF1_Desc , Space(Len( ZF1->ZF1_Desc )) )                      
	    		MsUnLock()
	        EndIf
	    Next
	
	End Transaction
	
	DbSelectArea("ZF1")

Return .T.                                     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF03C  º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Exclusao  			   							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IPSF03C(cAlias,cAlias1)

	Begin Transaction

	    For nI := 1 To Len(aLista)
		    
		    DbSelectArea("ZF3")
		    DbSetOrder(1)  
	    	If DbSeek( xFilial("ZF3") + aLista[nI,2] ) //Se posiciona no Municipio    
		        RecLock( "ZF3" , .f. )
	            ZF3->ZF3_CodReg := Space(Len( ZF1->ZF1_Cod  )) 
	            ZF3->ZF3_DescRe := Space(Len( ZF1->ZF1_Desc ))                       
	    		MsUnLock()
	        EndIf
	    Next
	
	    DbSelectArea("ZF1")
	    RecLock("ZF1",.F.)///Tela o ZF1
	    dbDelete()    
        MsUnLock()	                     

	End Transaction
	
Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SDTroca º Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Troca o flag de marcacao do browse do registro posicionado  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SDTroca(nIt,aVetor)
                    
    aVetor[nIt,1] := !aVetor[nIt,1]	 	
	
Return(aVetor)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF03ESTº Autor ³ Fernando Mazzarolo º Data ³  11/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza as Cidades pelo Estado                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF03EST()
     
    Local lRet := .t.                                              
    
	aLista := {}
	//VARRE O CADASTRO DE MUNICIPIO E VERICA OS QUE CONTEM A REGIAO CADASTRADA
	
	//pega os Municipios que estao ja marcados para esta regiao
	cQuery := "SELECT ZF3_FILIAL,ZF3_CODMUN,ZF3_DESCMU "
	cQuery += " FROM " + RetSqlName('ZF3') 
	cQuery += " WHERE ZF3_FILIAL = '" + xFilial("ZF3") + "'"
	cQuery += "   AND ZF3_CODREG = '" + M->ZF1_Cod     + "'"
	cQuery += "   AND D_E_L_E_T_ <> '*' "                 
	cQuery += " ORDER BY ZF3_FILIAL,ZF3_CODMUN "
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'_TMP2',.f.,.t.)
	dbSelectArea('_TMP2')
	dbGoTop()
	While !Eof()                                                                            
	
	    aAdd(aLista,{ .t. , _TMP2->ZF3_CodMun , _TMP2->ZF3_DescMu , "" })//Zf3->ZF3_bloq } )
	   dbSkip()
	Enddo 
    _TMP2->(	dbCloseArea() )
	                
	//pega os Municipios que estao ja marcados para esta regiao
	cQuery := "SELECT ZF3_FILIAL,ZF3_CODMUN,ZF3_DESCMU "
	cQuery += " FROM " + RetSqlName('ZF3') 
	cQuery += " WHERE ZF3_FILIAL = '" + xFilial("ZF3")          + "'"
	cQuery += "   AND ZF3_CODREG = '" + Space(Len(M->ZF1_Cod))  + "'"
	cQuery += "   AND ZF3_ESTADO = '" + M->ZF1_Estado           + "'"
	cQuery += "   AND D_E_L_E_T_ <> '*' "                 
	cQuery += " ORDER BY ZF3_FILIAL,ZF3_CODMUN "
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'_TMP3',.f.,.t.)
	dbSelectArea('_TMP3')
	dbGoTop()
	While !Eof()                                                                            
	
	    aAdd(aLista,{ .f. , _TMP3->ZF3_CodMun , _TMP3->ZF3_DescMu , "" })//Zf3->ZF3_bloq } )
	   dbSkip()
	Enddo 
	_TMP3->(dbCloseArea() )
	Dbselectarea("ZF1")

	Dbselectarea("ZF3")
	
	oList:SetArray(aLista)
	oList:bLine:={|| {If(aLista[oList:nAt,01],oOk,oNo),  aLista[oList:nAt,02], aLista[oList:nAt,03], aLista[oList:nAt,04] }}
	oList:Refresh()
	
Return(lRet)
