#include 'totvs.ch'

/*/{Protheus.doc} FB104EST
Rotina para exibição e reimpressão das etiquetas das OPs.
Carrega os dados da CB0 e exibe um um Markbrow.
@type function
@author Bruno Silva.
@since 03/01/2017
@version 1.0
@param _cOP, Caracter, Numero da OP.
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function FB104EST(_cOP)	 	
	Local lSair := .F.
	Private cPerg  := PADR("FB104EST", LEN(SX1->X1_GRUPO), " ")
	Private _cRotina := "Impressão de Etiquetas"	
	Default _cOP := ""			
				
	dbSelectArea("CB0")
	CB0->(dbSetOrder(1))			
			
	ValidPerg()	
	If ! Empty(_cOP)
		U_GravaSX1(cPerg,"01",_cOP)		
	EndIf	
	While ! lSair 
		lSair := ! Pergunte(cPerg, .T., _cRotina)
		If ! lSair
			fShowMark()	
		EndIf					
	EndDo			

Return

/*/{Protheus.doc} fShowMark
Função que monta a tela de seleção de etiquetas.
@type function
@author Bruno Silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fShowMark()		
	Local aCpos 	 	:= {}				
	Private cCRLF       := CHR(13) + CHR(10)
	Private _cMark		:= GetMark()
	Private cTitulo     := _cRotina 	
	Private nIndItem    := 1			
	//variáveis obrigatorias para MarkBrow()
	Private cCadastro 	:= _cRotina	+ " | OP: " + MV_PAR01
	Private aRotina
	// Crio TRB utilizado no MsSelect
	_CriaTrb()
	
	// Define quais colunas (campos da TRB) serao exibidas na MsSelect
	_CriaSelect(@aCpos)	
	
	If ! _CarregaTrb()
		MsgAlert("Nenhuma etiqueta foi encontrada para a OP "+ Alltrim(MV_PAR01)+ ".",_cRotina)
		Return
	EndIf
		
	// Define quais botões aparecerao na enchoice		 
	aRotina     := {{ "Imprimir",   "U_104Print()", 0, 2},;
					    { "Sair",	"U_104Sair()", 0, 2}}				
							
	MarkBrow("TRB" /*cAlias*/, "OK" /*cCampo*/, /*cCpo*/, aCpos /*aCampos*/, .F. /*lInverte*/, _cMark /*cMarca*/, "U__Mark01(5)" /*cCtrlM*/, /*uPar8*/,;
	   	    /*cExpIni*/, /*cExpFim*/,"U__Mark01(4)" /*cAval*/, /*bParBloco*/, /*cExprFilTop*/, /*uPar14*/, /*aColors*/, /*uPar16*/,;
	    	/*uPar17*/, /*uPar18*/, .F. /*lShowAmb*/ )	
Return


//Faz a impressao dos itens marcados
User Function 104Print()
	Local aDadEtq
	Local lPrint := .F.
	Local nI
	
	dbSelectArea("CB0")
	CB0->(dbSetOrder(1))
	
	TRB->(DbGotop())
	While ! TRB->(Eof())
		If ! Empty(TRB->OK)
			lPrint := .T.
			aDadEtq := {}
			If CB0->(dbSeek(xFilial("CB0") + TRB->CB0_CODETI))	
				For nI := 1 To CB0->CB0_QTDE
					aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->CB0_CODETI})
				Next nI	
				// Chama rotina de impressão de Etiqueta
				If fBuscaCpo("SB1", 1, xFilial("SB1")+CB0->CB0_CODPRO, "B1_TIPO") == "PA"
					//Processa({ || U_FB101EST(aDadEtq,2)}, "Aguarde...", "Imprimindo PA" )
					Processa({ || U_FB101EST(aDadEtq,2,CB0->CB0_CODETI)}, "Aguarde...", "Imprimindo PA" )
				Else			
					Processa({ || U_FB101EST(aDadEtq,3)}, "Aguarde...", "Imprimindo" )
				EndIf
			EndIf																
		EndIf
		// Desmarca
		RecLock( "TRB", .F. )
		Replace TRB->OK With Space(2)
		MsUnLock()
		TRB->(dbSkip())
	EndDo
	
	If ! lPrint
		MsgAlert("Selecione pelo menos uma etiqueta.",_cRotina)
	Else
		//CloseBrowse() 
	EndIf
Return

User Function 104Sair()
	CloseBrowse()
Return

/*/{Protheus.doc} _Mark01
Marca/Descamrca item.
@type function
@author Bruno Silva
@since 03/01/2017
@version 1.0
@param ${param}, ${param_type}, ${param_descr}
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function _Mark01( nO )		    
      If nO == 1
            fMarkAll( 1 )           
      //desmarca todos 
      ElseIf nO == 2
            fUnMarkAll()           
      //inverte marca  
      ElseIf nO == 3
            fMarkAll( 2 )     
      //ao clicar
      ElseIf nO == 4
            fMark()              
      ELseIf nO == 5
      	  //oMark:oBrowse:GoTop()
      	  fMarkInv()          
      Endif  
Return

/*/{Protheus.doc} fMark
Marcação do item.
@type function
@author bruno.silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fMark()
	
	Local oMark := GetMarkBrow()
	Local nPos := oMark:oBrowse:At()
	
	If IsMark( "OK", _cMark )
		RecLock( "TRB", .F. )
		Replace TRB->OK With Space(2)
		MsUnLock()
	Else	
		RecLock( "TRB", .F. )
		Replace TRB->OK With _cMark
		MsUnLock()
	EndIf
	
Return

/*/{Protheus.doc} fMarkAll
Marca todos os itens.
@type function
@author bruno.silva
@since 03/01/2017
@version 1.0
@param ${param}, ${param_type}, ${param_descr}
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fMarkAll( nOpc )
    Local oMark := GetMarkBrow()
     
    dbSelectArea("TRB")
    TRB->(dbGotop())
     
	While ! TRB->(Eof())
        If nOpc == 1
        	fMark()                         
        Else
            RecLock("TRB",.F.)
            TRB->OK := _cMark                 
            TRB->(MsUnLock())           
    	Endif           
	TRB->(dbSkip())           
    EndDo   
      
    MarkBRefresh() 
    oMark:oBrowse:GoTop()       
Return

/*/{Protheus.doc} fMarkInv
Inverte marca.
@type function
@author Bruno Silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fMarkInv()
    Local oMark := GetMarkBrow()
     
    dbSelectArea("TRB")
    TRB->(dbGotop())
     
	While ! TRB->(Eof())
		RecLock("TRB",.F.)
        If Empty(TRB->OK)        	
            TRB->OK := _cMark
        Else 
        	TRB->OK := Space(2)
    	EndIf
    	TRB->(MsUnLock())           
		TRB->(dbSkip())           
    EndDo   
      
  //  MarkBRefresh() 
//    oMark:oBrowse:GoTop()       
Return

/*/{Protheus.doc} fUnMarkAll
Descarca todos.
@type function
@author bruno.silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fUnMarkAll()
    Local oMark := GetMarkBrow()
     
    DbSelectArea("TRB")
    TRB->( dbGotop() )
      
    //oMark:oBrowse:Gotop()
     
	While ! TRB->( Eof() )
		RecLock( "TRB", .F. )
        TRB->OK := SPACE(2)                 
        TRB->( MsUnLock() )               
        TRB->( dbSkip() )     
    EndDo     
    //MarkBRefresh() 
    //oMark:oBrowse:Gotop()     
Return

/*/{Protheus.doc} _CriaTrb
 Cria arquivo de trabalho
@type function
@author bruno.silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function _CriaTrb()
	Local nX
	Local aCampos		:= {}	
				
	AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELEÇÃO
	
	//CB0_CODETI,CB0_CODPRO, B1_DESC, CB0_QTDE, SALDOLOTE			
	
	aTam:=TamSX3 ("CB0_CODETI")
	AADD(aCampos,{"CB0_CODETI" , aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("CB0_CODPRO")
	AADD(aCampos,{"CB0_CODPRO" , aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("B1_DESC")
	AADD(aCampos,{"B1_DESC"    , aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("CB0_QTDE")
	AADD(aCampos,{"CB0_QTDE"   , aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("CB0_QTDE")
	AADD(aCampos,{"SALDOLOTE"  , aTam[3],aTam[1],aTam[2]})
			  		
	If Select("TRB") <> 0
		dbSelectArea("TRB")
		TRB->(dbCloseArea())
	EndIf
		
	cIndexKey := "CB0_CODETI+CB0_CODPRO"
	cArqTrab := CriaTrab( aCampos, .T. )
	dbUseArea(.T.,,cArqTrab,"TRB",.F.,.F.)
	IndRegua( "TRB", cArqTrab, cIndexKey )
		
Return

/*/{Protheus.doc} _CriaSelect
Alimenta arquivo de trabalho
@type function
@author bruno.silva
@since 03/01/2017
@version 1.0
@param ${param}, ${param_type}, ${param_descr}
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function _CriaSelect(aCpos)	
	aCpos := {}	
	dbSelectArea("SX3")
	_nOrdem := IndexOrd()
	SX3->(dbSetOrder(2))
	AADD(aCpos,{"OK",""," "})	
	
	//CB0_CODETI,CB0_CODPRO, B1_DESC, CB0_QTDE, SALDOLOTE			
	
	SX3->(DbSeek("CB0_CODETI"))
	AADD(aCpos,{"CB0_CODETI","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("CB0_CODPRO"))
	AADD(aCpos,{"CB0_CODPRO","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("B1_DESC"))
	AADD(aCpos,{"B1_DESC","",X3Titulo(),"@!S30"})

	SX3->(DbSeek("CB0_QTDE"))
	AADD(aCpos,{"CB0_QTDE","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("CB0_QTDE"))
	AADD(aCpos,{"SALDOLOTE","","Saldo Lote",SX3->X3_PICTURE})
		
	dbSetOrder(_nOrdem)
Return


/*/{Protheus.doc} _CarregaTrb
Carrega arquivo de trabalho
@type function
@author bruno.silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function _CarregaTrb()		
	Local cQuery
	Local nY
	Local cAliasTmp	
	Local lRet := .F.
		
	cAliasTmp := GetNextAlias()
				
	cQuery := " SELECT * " + cCRLF 
	cQuery += " FROM " + RetSQLName("CB0") + " CB0 " + cCRLF
	cQuery += " WHERE CB0.D_E_L_E_T_ = '' " + cCRLF
	cQuery += " AND CB0_FILIAL = '"+ xFilial("CB0") +"' " + cCRLF	
	cQuery += " AND CB0_OP = '" + MV_PAR01 + "' "  + cCRLF
	cQuery += " ORDER BY CB0_CODETI, CB0_CODPRO "  + cCRLF	
	 
	MemoWrite("C:\temp\.txt", cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )	
	dbSelectArea(cAliasTmp)
		
	Do While !(cAliasTmp)->(EOF())
		dbSelectArea("TRB")										
		RecLock("TRB",.T.)		
		lRet := .T.		
		//CB0_CODETI,CB0_CODPRO, B1_DESC, CB0_QTDE, SALDOLOTE	
			
		TRB->OK         :=  "" 
		TRB->CB0_CODETI := (cAliasTmp)->CB0_CODETI
		TRB->CB0_CODPRO := (cAliasTmp)->CB0_CODPRO
		TRB->CB0_QTDE   := (cAliasTmp)->CB0_QTDE		
		TRB->B1_DESC    := Alltrim(Posicione("SB1",1, xFilial("SB1") + (cAliasTmp)->CB0_CODPRO, "B1_DESC"))
		
		/*
		Parametros ?ExpC1 = String com o codigo do produto                     
		          ?ExpC2 = String com o local a ser pesquisado                
		          ?ExpC3 = String com o lote de Controle                      
		          ?ExpC4 = String com o Numero do lote                        
		          ?ExpL5 = Considera Empenho                                  
		          ?ExpL6 = Considera Lotes Vencidos                           
		          ?ExpL7 = Considera saldo a classificar                      
		          ?ExpD1 = Indica a data de referencia do saldo               
		          ?ExpC5 = Codigo da Ordem de Producao                        
		          ?ExpC6 = Considera que existe saldo caso venda de um P.V.   
		
		SaldoLote(cProduto,cLocal,cLoteCTL,cNumLote,lBaixaEmp,lConsVenc,lConsClas,dDataRef,cOP,lSaldo) */
		
				
		TRB->SALDOLOTE 	:= SaldoLote((cAliasTmp)->CB0_CODPRO,(cAliasTmp)->CB0_LOCAL,(cAliasTmp)->CB0_LOTE,(cAliasTmp)->CB0_SLOTE,.T.,,,,,) 			
		
		MsUnLock()
			
		(cAliasTmp)->(dbSkip())		
	EndDo
		
	(cAliasTmp)->(dbCloseArea())
		
	dbSelectArea("TRB")
	TRB->(dbGotop())	
	
Return lRet


/*/{Protheus.doc} ValidPerg
Manutenção das perguntas SX1.
@type function
@author Bruno Silva
@since 03/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	Local i
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME	
	AADD (_aRegs, {cPerg, "01"  , "OP "  , "", "",  "mv_ch1", "C", 13       ,  0,    0,  "G", "" ,  "mv_par01",  "",  "",     "",  "",  "",    "",  "",      "",      "", "",      "",   "",      "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SC2"    , ""})		
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Informe a OP.                           ", "                                        ", "                                        "}})	

	SX1->(DbSetOrder(1))

	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return