#Include 'Protheus.ch'

/*/{Protheus.doc} FB901EST
(long_description)
@type function
@author Everson da Costa Almeida
@since 07/07/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static __cProduto := ""
Static __aLogSD3 := {}

User Function FB901EST()
	Local cQuery := ""
	Local aSD3 := {}
	Local lEnd := .F.
	Local oBarra := nil	
	Local _x

	Local aRet := {}
	Local aParamBox := {}
	Local bOk := {|| .T. }
	Local aButtons := {}
	Local lCentered := .T.
	Local nPosX := 0
	Local nPosY := 0
	Local oDlg := nil
	Local cLoad := ""
	Local lCanSave := .F.
	Local lUserSave := .F.
	Local lRet := .F.	
	Private cFilialDe := ""
	Private cFilialAte := ""
	Private dDataDe := CTOD( "" )
	Private dDataAte := CTOD( "" )
	
	AADD( aParambox, { 1, "Data Base de", dDataBase, "", "", "", "", 50, .T. } )
	AADD( aParambox, { 1, "Data Base ate", dDataBase, "", "", "", "", 50, .T. } )
	AADD( aParambox, { 1, "Filial origem", Space( FWSizeFilial() ), "@!", "", "", "", 50, .T. } )
	AADD( aParambox, { 1, "Filial destino", Space( FWSizeFilial() ), "@!", "", "", "", 50, .T. } )	
	
	If ParamBox( aParamBox, "Parametros", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
	
		dDataDe := aRet[1]
		dDataAte := aRet[2]
		cFilialDe := aRet[3]
		cFilialAte := aRet[4]
	
		cQuery += " SELECT " + CRLF
		cQuery += " 	SD3.D3_FILIAL, " + CRLF
		cQuery += " 	SD3.D3_TM, " + CRLF
		cQuery += " 	SD3.D3_COD, " + CRLF
		cQuery += " 	SD3.D3_QUANT, " + CRLF
		cQuery += " 	SD3.D3_CF, " + CRLF
		cQuery += " 	SD3.D3_OP " + CRLF
		cQuery += " FROM " + RetSQLName( "SD3" ) + " SD3 " + CRLF
		cQuery += " WHERE SD3.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SD3.D3_FILIAL = '" + cFilialDe + "' " + CRLF
		cQuery += " 	AND SD3.D3_EMISSAO >= '" + DTOS( dDataDe ) + "' AND SD3.D3_EMISSAO <= '" + DTOS( dDataAte ) + "' " + CRLF
		cQuery += " 	AND SD3.D3_TM = '010' " + CRLF
		cQuery += " 	AND SD3.D3_CF = 'PR0' " + CRLF
		cQuery += " 	AND SD3.D3_OP <> ''	" + CRLF
		cQuery += " ORDER BY SD3.D3_OP	" + CRLF
		
		aSD3 := aClone( U_Qry2Array( cQuery ) )
		
		oBarra := MsNewProcess():New( {|lEnd| fProcessa( oBarra, @lEnd, aSD3 ) }, "Leitura de Movimentos", "Lendo Registros...", .T. )
	
		oBarra:Activate()

	//	U_ShowArray( __aLogSD3 )
		
		_aExcelCab := {}
		_aExcelDad := {}
	
		// Gera cabeçalho
		aadd(_aExcelCab,"Filial")
		aadd(_aExcelCab,"Tipo Movimento")
		aadd(_aExcelCab,"Produto")
		aadd(_aExcelCab,"Quantidade")
		aadd(_aExcelCab,"CF")
		aadd(_aExcelCab,"OP")
	
		
		//gera dados
		// for _x := 1 to len(aReport)
		 for _x := 1 to len(__aLogSD3)

				aadd(_aExcelDad,{__aLogSD3[_x,1],;
				__aLogSD3[_x,2],;
				__aLogSD3[_x,3],;
				__aLogSD3[_x,4],;
				__aLogSD3[_x,5],;
				__aLogSD3[_x,6] } )
				
		next
		
		DlgToExcel({ {"ARRAY", "Validação", _aExcelCab, _aExcelDad} })	
	
	Endif

	MsgInfo( "Processo Finalizado!!", "Atenção!" )
		
Return

Static Function fProcessa( oBarra, lEnd, aSD3 )
	Local nI := 0
	Local nContador := Len( aSD3 )
	Local cOp := ""

	oBarra:SetRegua1( Len( aSD3 ) )
	oBarra:IncRegua1( "Lendo Registro: " + cValToChar( nI ) + " de " + cValToChar( Len( aSD3) ) )

	For nI := 1 To Len( aSD3 )
	
		oBarra:IncRegua1( "Lendo Registro: " + cValToChar( nI ) + " de " + cValToChar( Len( aSD3) ) + " | " + aSD3[nI][3] )
		
		__cProduto := aSD3[nI][3]
		
		If cOp <> aSD3[nI][6]
			
			cOp := aSD3[nI][6]
			
			fLinhaSD3( aSD3[nI] )//processa por registro
		
		Endif
	
	Next nI

Return

Static Function fLinhaSD3( aLinhaSD3 )
	Local cQuery := ""
	Local aCompSD3 := {}
	Local nI := 0

	cQuery += " SELECT " + CRLF
	cQuery += " 	SD3.D3_FILIAL, " + CRLF
	cQuery += " 	SD3.D3_TM, " + CRLF
	cQuery += " 	SD3.D3_COD,	" + CRLF
	cQuery += " 	SD3.D3_QUANT,	" + CRLF
	cQuery += " 	SD3.D3_CF, " + CRLF
	cQuery += " 	SD3.D3_OP " + CRLF
	cQuery += " FROM " + RetSQLName( "SD3" ) + " SD3 " + CRLF
	cQuery += " WHERE SD3.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SD3.D3_FILIAL = '" + cFilialDe + "' " + CRLF
	cQuery += " 	AND SD3.D3_OP = '" + aLinhaSD3[6] + "' " + CRLF
	cQuery += " ORDER BY SD3.D3_OP	" + CRLF

	aCompSD3 := aClone( U_Qry2Array( cQuery ) )
	
	For nI := 1 To Len( aCompSD3 )
		
		If aCompSD3[nI][2] == "010" 
	
			Loop // se atingir o código 010, sai do laço pois chegou ao fim
	
		Endif
		
		fCompSD3( aCompSD3[nI] )//processa por registro
	
	Next nI

Return

Static Function fCompSD3( aCompSD3 )
	Local cQuery := ""
	Local nI := 0
	Local nJ := 0
	Local aProd03 := {}
	Local aOP03 := {}
	
	cQuery += " SELECT " + CRLF
	cQuery += " 	SD3.D3_FILIAL, " + CRLF
	cQuery += " 	SD3.D3_TM, " + CRLF
	cQuery += " 	SD3.D3_COD, " + CRLF
	cQuery += " 	SD3.D3_QUANT, " + CRLF
	cQuery += " 	SD3.D3_CF, " + CRLF
	cQuery += " 	SD3.D3_OP " + CRLF
	cQuery += " FROM " + RetSQLName( "SD3" ) + " SD3 " + CRLF
	cQuery += " WHERE SD3.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SD3.D3_FILIAL = '" + cFilialAte + "' " + CRLF//olha na outra filial
	cQuery += " 	AND SD3.D3_COD = '" + aCompSD3[3] + "' " + CRLF
	cQuery += " 	AND SD3.D3_EMISSAO >= '" + DTOS( dDataDe ) + "' AND SD3.D3_EMISSAO <= '" + DTOS( dDataAte ) + "' " + CRLF
	cQuery += " 	AND SD3.D3_TM = '010' " + CRLF
	cQuery += " 	AND SD3.D3_CF = 'PR0' " + CRLF
	cQuery += " 	AND SD3.D3_OP <> ''	" + CRLF
	cQuery += " ORDER BY SD3.D3_OP	" + CRLF	

	aProd03 := aClone( U_Qry2Array( cQuery ) )
	
	For nI := 1 To Len( aProd03 )
		
		cQuery := ""
		cQuery += " SELECT " + CRLF
		cQuery += " 	SD3.D3_FILIAL, " + CRLF
		cQuery += " 	SD3.D3_TM, " + CRLF
		cQuery += " 	SD3.D3_COD,	" + CRLF
		cQuery += " 	SD3.D3_QUANT,	" + CRLF
		cQuery += " 	SD3.D3_CF, " + CRLF
		cQuery += " 	SD3.D3_OP " + CRLF
		cQuery += " FROM " + RetSQLName( "SD3" ) + " SD3 " + CRLF
		cQuery += " WHERE SD3.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SD3.D3_FILIAL = '" + cFilialAte + "' " + CRLF
		cQuery += " 	AND SD3.D3_OP = '" + aProd03[nI][6] + "' " + CRLF
		cQuery += " ORDER BY SD3.D3_OP	" + CRLF
		
		aOP03 := aClone( U_Qry2Array( cQuery ) )
	 	
	 	if len(aop03) <1
	 	Loop
	 	endif
	 	
		For nJ := 1 To Len( aOP03 )

			If aOP03[nJ][2] == "010" 
		
				Loop // se atingir o código 010, sai do laço pois chegou ao fim
		
			Endif		
			
			If aOP03[nJ][3] == __cProduto
			
				AADD( __aLogSD3, { aOP03[nJ][1], aOP03[nJ][2], aOP03[nJ][3], aOP03[nJ][4], aOP03[nJ][5], aOP03[nJ][6] } )
			
			Else
			
				fCompSD3( aOP03[nJ] )
				
			Endif
		
		Next nJ
	
	Next nI

Return
