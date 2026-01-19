Static Function WS10Regras( cContrato, cRevisao, cAcnID, cProduto, cRole,cCliente )

Local nX			:= 0
Local nY			:= 0
Local cProdCNB		:= ""
Local cQuery		:= ""
Local cAliasCNB		:= GetNextAlias()
Local aRet			:= {}
Local aCampos		:= {}
Local aQuery		:= {}
Local lAchou		:= .F.
Local cProdMed		:=""

// Array com os campos que serao gravados nas tabelas CNB, SZ3 e SB1
aAdd(aCampos,{"CNB_CC"     ,"CNB_CLVL"       ,"CNB_ITEMCT"     ,"CNB_EC05DB"     ,"CNB_EC06DB"     ,"CNB_EC07DB"     ,"CNB_EC08DB"    ,"CNB_EC09DB"		,"CNB_CLORCD" 	,"CNB_CLORCC"	 ,"CNB_OPERC"	 ,"CNB_OPERC"    } )
aAdd(aCampos,{"SZ3->Z3_CC" ,"SZ3->Z3_CLVL"   ,"SZ3->Z3_ITEMCT" ,"SZ3->Z3_EC05DB" ,"SZ3->Z3_EC06DB" ,"SZ3->Z3_EC07DB" ,"SZ3->Z3_EC08DB","SZ3->Z3_EC09DB" ,"SZ3->Z3_CLORCD" ,"SZ3->Z3_CLORCC","SZ3->Z3_OPERC","SZ3->Z3_OPERD"} )
aAdd(aCampos,{"SB1->B1_CC" ,"SB1->B1_CLORCAM","SB1->B1_ITEMCC" ,"SB1->B1_EC05DB" ,"SB1->B1_EC06DB" ,"SB1->B1_EC07DB" ,"SB1->B1_EC08DB","SB1->B1_EC09DB" ,"SB1->B1_CLORCD" ,"SB1->B1_CLORCC","SB1->B1_OPERC","SB1->B1_OPERD"} )

For nX := 1 to Len( aCampos[1] )
	
	lAchou := .F.
	
	//1o nivel  - CONTRATO
	If !Empty( cContrato ) // Caso haja contrato
		
		aAdd( aQuery,cProduto )
		aAdd( aQuery,cRole )
		
		For nY := 1 to 2
			
			If !lAchou
				
				// Faz a busca pelo Role ou pelo Produto
				cQuery := " SELECT CNB_CC,"
				cQuery += "        CNB_CLVL,"
				cQuery += "        CNB_ITEMCT,"
				cQuery += "        CNB_EC05DB,"
				cQuery += "        CNB_EC06DB,"
				cQuery += "        CNB_EC07DB,"
				cQuery += "        CNB_EC08DB,"
				cQuery += "        CNB_EC09DB,"
				cQuery += "        CNB_CLORCD,"
				cQuery += "        CNB_CLORCC,"
				cQuery += "        CNB_OPERC,"
				cQuery += "        CNB_PRODUT,"
				cQuery += "        CNB_OPERD"
				cQuery += "  FROM " + RetSQLName("CNB")
				cQuery += " WHERE CNB_FILIAL  = '" + xFilial("CNB") + "'"
				cQuery += "   AND CNB_CONTRA  = '" + cContrato + "'"
				cQuery += "   AND CNB_REVISA  = '" + cRevisao + "'"
				cQuery += "   AND CNB_PRODUT  = '" + aQuery[nY] + "'"
				cQuery += "   AND D_E_L_E_T_ <> '*'"
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )
				
				IF !EOF()
					cProdMed:= (cAliasCNB )-> CNB_PRODUT
				END
				
				If !Empty( ( cAliasCNB )->&( aCampos[CNB,nX] ) ) // CNB->CNB_CC
					aAdd( aRet,( cAliasCNB )->&( aCampos[CNB,nX] ) )
					lAchou	:= .T.
				EndIf
				
				( cAliasCNB )->( dbCloseArea() )
				
			EndIf
			
		Next nY
		
		//2o nivel - ACCOUNT ID
		If !lAchou // Se nao encontrou na CNB, procura na SZ3
			
			dbSelectArea("SZ3")
			dbSetOrder(1)
			If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
				
				If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
					aAdd( aRet,&(aCampos[SZ3,nX]) )
					lAchou	:= .T.
				EndIf
				
			EndIf
			
		EndIf
		
		//3o nivel 
		If !lAchou .and.!empty(cProdMed) // Se nao encontrou na SZ3, procura na SB1 DO PRODUTO DA MEDICAO
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			
			If dbSeek( xFilial("SB1") + PadR( cProdMed,TamSX3("B1_COD")[1] ) )
				
				If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
					aAdd( aRet,&(aCampos[SB1,nX]) )
					lAchou	:= .T.
				EndIf
				
			EndIf
			
		EndIf
		//--------------------------------------------------------
		//4o nivel 
		//--------------------------------------------------------
		If !lAchou // Se nao encontrou na SZ3, procura na SB1
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			
			If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )
				
				If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
					aAdd( aRet,&(aCampos[SB1,nX]) )
					lAchou	:= .T.
				EndIf
				
			EndIf
			
		EndIf
		
	Else // NAO TEM CONTRATO INFORMADO
		
		//--------------------------------------------------------
		//2o nivel --ACCOUNT ID
		//--------------------------------------------------------
		dbSelectArea("SZ3")
		dbSetOrder(1)
		If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
			
			If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
				aAdd( aRet,&(aCampos[SZ3,nX]) )
				lAchou	:= .T.
			EndIf
			
		EndIf
		
	EndIf
	
	//--------------------------------------------------------
	//3o nivel -- PRODUTO (PESSOA - PROTHEUSITEMID)
	//--------------------------------------------------------
	If !lAchou // Se nao achou, procura na SB1
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		
		If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )
			
			If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
				aAdd( aRet,&(aCampos[SB1,nX]) )
				lAchou	:= .T.
			EndIf
			
		EndIf
		
	EndIf
	
	If !lAchou // Se nao encontrou nehum valor, adiciona uma string vazia
		aAdd( aRet,"" )
	EndIf
	
Next nX

Aadd(aRet,"") //unid orcamentaria
cUnidOrc:=Posicione("SA1",1,xFilial("SA1")+cCliente+"01","A1_UNIORC")
If Empty(cUnidOrc)
	
	dbSelectArea("SZ3")
	dbSetOrder(1)
	If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
		If !Empty(Z3_UNIDORC)
			cUnidOrc:=Z3_UNIDORC
		End
	EndIf
End
If Empty(cUnidOrc)
	cUnidOrc:=cCliente
End
aRet[UNIDORC]:=cUnidOrc   //pos 13

Return( aRet )
