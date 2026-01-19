#INCLUDE "rwmake.ch"
#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"

User Function MT120TEL( )      

	Local aArea := GetArea()

	AAdd( aTitles, 'Nota de Entrada' )

	RestArea( aArea )

Return Nil

User Function MT120FOL()

	Local aArea		:= GetArea()
	Local nOpc		:= PARAMIXB[1]
	Local aPosGet	:= PARAMIXB[2]
	Local cNota		:= ""
	Local cAliasTMP	:= GetNextAlias()
	Local aNota		:= {}  
	Local aNotaServ	:= {}  

	cQry := " SELECT DISTINCT C7_DOC, C7_SERIE, C7_DTDOC, C7_PRODUTO, B1_DESC " 
	cQry += " FROM " + RetSQLTab("SC7") + " LEFT JOIN " + RetSQLTab("SB1") + " ON B1_COD = C7_PRODUTO "
	cQry += " WHERE SC7.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' "
	cQry += "   AND C7_NUM = '" + M->CA120NUM + "'"
	cQry += " ORDER BY C7_SERIE, C7_DOC "

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAliasTMP, .F., .T. )
	While ! (cAliasTMP)->(Eof())
		If cNota <> (cAliasTMP)->C7_DOC
			If "SERVICO" $ (cAliasTMP)->B1_DESC
				aadd(aNotaServ,{(cAliasTMP)->C7_DOC, (cAliasTMP)->C7_SERIE, DToC(SToD((cAliasTMP)->C7_DTDOC))})
			Else
				aadd(aNota,{(cAliasTMP)->C7_DOC, (cAliasTMP)->C7_SERIE, DToC(SToD((cAliasTMP)->C7_DTDOC))})
			EndIf
		EndIf
		cNota := (cAliasTMP)->C7_DOC
		(cAliasTMP)->(DbSkip())
	End
	(cAliasTMP)->(DbGoTop())

	//Picture '99/99/9999'
	If !(cAliasTMP)->(Eof()) //!Empty((cAliasTMP)->C7_DOC
		If Len(aNota) > 0
			@ 006,aPosGet[1,1] SAY OemToAnsi('Nota de Entrada Produtos:')	OF oFolder:aDialogs[7] PIXEL SIZE 070,009
			@ 005,aPosGet[1,2] MSGET aNota[1][1] OF oFolder:aDialogs[7] PIXEL WHEN .F. SIZE 100,009 HASBUTTON  
			@ 019,aPosGet[1,1] SAY OemToAnsi('Série NF Produtos:')			OF oFolder:aDialogs[7] PIXEL SIZE 070,009
			@ 018,aPosGet[1,2] MSGET aNota[1][2] OF oFolder:aDialogs[7] PIXEL WHEN .F. SIZE 100,009 HASBUTTON  
			@ 032,aPosGet[1,1] SAY OemToAnsi('Data NF Produtos:')			OF oFolder:aDialogs[7] PIXEL SIZE 070,009
			@ 031,aPosGet[1,2] MSGET aNota[1][3] OF oFolder:aDialogs[7] PIXEL WHEN .F. SIZE 100,009 HASBUTTON
		EndIf
		If Len(aNotaServ) > 0
			@ 006,aPosGet[1,3] SAY OemToAnsi('Nota de Entrada Serviço:')	OF oFolder:aDialogs[7] PIXEL SIZE 070,009
			@ 005,aPosGet[1,4] MSGET aNotaServ[1][1] OF oFolder:aDialogs[7] PIXEL WHEN .F. SIZE 100,009 HASBUTTON  
			@ 019,aPosGet[1,3] SAY OemToAnsi('Série NF Serviço:')    		OF oFolder:aDialogs[7] PIXEL SIZE 070,009
			@ 018,aPosGet[1,4] MSGET aNotaServ[1][2] OF oFolder:aDialogs[7] PIXEL WHEN .F. SIZE 100,009 HASBUTTON    
			@ 032,aPosGet[1,3] SAY OemToAnsi('Data NF Serviço:')	        OF oFolder:aDialogs[7] PIXEL SIZE 070,009
			@ 031,aPosGet[1,4] MSGET aNotaServ[1][3] OF oFolder:aDialogs[7] PIXEL WHEN .F. SIZE 100,009 HASBUTTON		
		EndIf        
	Endif                        
	
	DbSelectArea((cAliasTmp))
	DbCloseArea()
	RestArea( aArea )

Return Nil 

User Function MT120LOK()
	Local cQry := ""
	Local cAliasSD1 := GetNextAlias()
	Local cAliasSC7 := GetNextAlias()
	lRet	:= .T.
	nPosDOC	:= aScan(aHeader, {|x| AllTrim(x[2])=="C7_DOC"})
	nPosSeri:= aScan(aHeader, {|x| AllTrim(x[2])=="C7_SERIE"})
	nPosDT	:= aScan(aHeader, {|x| AllTrim(x[2])=="C7_DTDOC"})
	
	If !Empty(aCols[n,nPosDOC]) .AND. Empty(aCols[n,nPosSeri]) //.AND. Empty(aCols[n,nPosDT])
		MsgAlert("É necessário preencher a série da NF","Aviso")
		lRet := .F.  
	Else
		/*20190604
		If !Empty(aCols[n,nPosDOC]) .AND. Empty(aCols[n,nPosSeri])
			MsgAlert("É necessário preencher a série da NF","Aviso") //necessário True nessa validação para sair do campo C7_DOC e ir para o campo C7_SERIE
			lRet := .F. 
		EndIf*/
		If !Empty(aCols[n,nPosDOC]) .AND. !Empty(aCols[n,nPosSeri])
			
			cQry := " SELECT D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_PEDIDO "
			cQry += " FROM " + RetSQLTab("SD1") + " "
			cQry += " WHERE D_E_L_E_T_ = '' "
			cQry += "   AND D1_DOC = '" + aCols[n,nPosDOC] + "' "
			cQry += "   AND D1_FORNECE = '" + CA120FORN + "' "
			cQry += "   AND D1_LOJA = '" + CA120LOJ + "' "
			
			TCQuery cQry New Alias (cAliasSD1)
			If !(cAliasSD1)->(Eof())  .AND. SD1->D1_PEDIDO <> CA120NUM
				MsgAlert("Essa NF já está vinculada ao pedido: " + SD1->D1_PEDIDO,"Aviso")
				aCols[n,nPosDOC]	:= "              "
				aCols[n,nPosSeri]	:= "   "
				aCols[n,nPosDT]		:= CTOD("  /  /  ")
				lRet := .F. 		
				GetDRefresh()	
			EndIf
			(cAliasSD1)->(DbCloseArea())
				
			cQry := " SELECT C7_NUM, C7_DOC, C7_SERIE, C7_DOC, C7_SERIE, C7_FORNECE"
			cQry += " FROM " + RetSQLTab("SC7") + " "
			cQry += " WHERE D_E_L_E_T_ = '' "
			cQry += "   AND C7_DOC = '" + aCols[n,nPosDOC] + "' "
			cQry += "   AND C7_FORNECE = '" + CA120FORN + "' "
			
			TCQuery cQry New Alias (cAliasSC7)
							
			If !(cAliasSC7)->(Eof()) 
				While !Eof() .AND. AllTrim((cAliasSC7)->C7_DOC) == AllTrim(aCols[n,nPosDOC])
					If AllTrim((cAliasSC7)->C7_NUM) <> AllTrim(CA120NUM) .AND. AllTrim((cAliasSC7)->C7_FORNECE) == AllTrim(CA120FORN)
						MsgAlert("Essa NF já está vinculada ao pedido: " + (cAliasSC7)->C7_NUM,"Aviso")
						aCols[n,nPosDOC]	:= "              "
						aCols[n,nPosSeri]	:= "   "
						aCols[n,nPosDT]		:= CTOD("  /  /  ")
						lRet := .F. 
						GetDRefresh()				
					EndIf
					(cAliasSC7)->(DbSkip())
				End		
			EndIf
			(cAliasSC7)->(DbCloseArea())
		EndIf
	EndIf

Return lRet