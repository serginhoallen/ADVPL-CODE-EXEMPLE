#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_CCR    º Autor ³ Jose Vergani       º Data ³  23/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa gera a consulta de clientes x roteiro confor-º±±
±±º          ³ me os parametros informados pelo usuario                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ML_CCR()
	
	Local oButton1
	Local oButton2
	Local oComboBox1
	Local nComboBox1 := 1
	Local oComboBox2
	Local nComboBox2 := 1
	Local oSay1
	Local oSay2
	Local oSay3
	
	Local aItensC2   := {"", "Semana 0", "Semana 1"}
	Local aFieldsTot := {"A1_COD","A1_NOME","A1_TITPROT","E1_VALOR"}
	
	Private aItensC1   := {"", "Rota 001", "Rota 002", "Rota 003", "Rota 004", "Rota 005", "Rota 006", "Rota 007", "Rota 008", ;
		"Rota 009", "Rota 010", "Rota 011", "Rota 012", "Rota 013", "Rota 014", "Rota 015", "Rota 016", ;
		"Rota 017", "Rota 018", "Rota 019", "Rota 020", "Rota 021", "Rota 022", "Rota 023", "Rota 024", ;
		"Rota 025", "Rota 026"}
	
	
	STATIC oFolder1
	STATIC oFolderPage1
	STATIC oFolderPage2
	STATIC oFolderPage3
	STATIC oFolderPage4
	STATIC oFolderPage5
	STATIC oMSNewGetDados1
	STATIC oMSNewGetDados2
	STATIC oMSNewGetDados3
	STATIC oMSNewGetDados4
	STATIC oMSNewGetDados5
	
	Public _sRota   := ""
	Public _sSemana := ""
	Public oDlg
	
	DEFINE MSDIALOG oDlg TITLE "Consulta Titulos x Clientes x Roteiro" FROM 000, 000  TO 500, 800 COLORS 0, 16777215 PIXEL
	
	@ 004, 127 SAY oSay1 PROMPT "Consulta de Títulos Devedores de Clientes x Roteiro" SIZE 126, 008 OF oDlg COLORS 0, 16777215 PIXEL
	@ 021, 028 SAY oSay2 PROMPT "Rota:" SIZE 015, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 021, 125 SAY oSay3 PROMPT "Semana:" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 019, 044 MSCOMBOBOX oComboBox1 VAR nComboBox1 ITEMS aItensC1 SIZE 045, 010 OF oDlg COLORS 0, 16777215 ON CHANGE _GeraInf1(nComboBox1, @_sRota) PIXEL
	@ 019, 152 MSCOMBOBOX oComboBox2 VAR nComboBox2 ITEMS aItensC2 SIZE 045, 010 OF oDlg COLORS 0, 16777215 ON CHANGE _GeraInf2(nComboBox2, @_sSemana, oFolder1, @oMSNewGetDados1, aFieldsTot) PIXEL
	@ 044, 004 FOLDER oFolder1 SIZE 388, 186 OF oDlg ITEMS "Segunda-Feira","Terça-Feira","Quarta-Feira","Quinta-Feira","Sexta-Feira" COLORS 0, 14215660 PIXEL
	DEFINE SBUTTON oButton2 FROM 019, 260 TYPE 06 OF oDlg ENABLE ACTION _Relatorio(aItensC1)
	DEFINE SBUTTON oButton1 FROM 232, 363 TYPE 01 OF oDlg ENABLE ACTION oDlg:End()
	
	fGetDados1(@oFolder1, @oMSNewGetDados1, aFieldsTot, _sRota, _sSemana)
	oMSNewGetDados1:Refresh()
	fGetDados2(@oFolder1, @oMSNewGetDados2, aFieldsTot, _sRota, _sSemana)
	oMSNewGetDados2:Refresh()
	fGetDados3(@oFolder1, @oMSNewGetDados3, aFieldsTot, _sRota, _sSemana)
	oMSNewGetDados3:Refresh()
	fGetDados4(@oFolder1, @oMSNewGetDados4, aFieldsTot, _sRota, _sSemana)
	oMSNewGetDados4:Refresh()
	fGetDados5(@oFolder1, @oMSNewGetDados5, aFieldsTot, _sRota, _sSemana)
	oMSNewGetDados5:Refresh()
	
	ACTIVATE MSDIALOG oDlg
	
	
Return

//------------------------------------------------
Static Function fGetDados1(oFolder1, oMSNewGetDados1, aFields, _sRota, _sSemana)
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aAlterFields := {}
	Local _sRotAn := ""
	Local _sQuery := ""
	Local cTmpAlias := ""
	Local cAliasTmp := ""
	
	
	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_F3,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX,;
				SX3->X3_RELACAO})
		Endif
	Next nX
	
	//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
	If _sSemana == "0"
		_sRotAn := _sRota+"0"
	ElseIf _sSemana == "1"
		_sRotAn := _sRota+"5"
	EndIf
	
	If !Empty(_sSemana) .And. (_sSemana $ "0/1")
		// Carga dos Dados
		_aAreaQry := getArea()
		cTmpAlias := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA   = '"+_sRotAn+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_sRota)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_sRota)+"' "
		_sQuery += " ORDER BY DA7_SEQUEN, "
		_sQuery += "          DA7_CLIENT "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		Do While !(cTmpAlias)->(EOF())
			
			aFieldFill := {}
			
			//BUSCA OS TITULOS EM ABERTO
			cAliasTmp := GetNextAlias()
			_sQuery := ""
			_sQuery += " SELECT COUNT(SE1.E1_NUM) AS TITULOS, "
			_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
			_sQuery += "        "+RetSqlName("SE1")+" SE1 "
			_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
			_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
			_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
			_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
			_sQuery += "    AND SE1.E1_CLIENTE = '"+(cTmpAlias)->CLIENTE+"' "
			_sQuery += "    AND SE1.E1_LOJA    = '"+(cTmpAlias)->LOJA+"' "
			_sQuery += "    AND SE1.E1_SALDO   > 0 "
			_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'
			_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
			If !(cAliasTmp)->(Eof())
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, (cAliasTmp)->TITULOS)
				aAdd(aFieldFill, (cAliasTmp)->VALOR)
				aAdd(aFieldFill, .F.)
			Else
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, .F.)
			EndIf
			(cAliasTmp)->(DbCloseArea())
			
			(cTmpAlias)->(DbSkip())
			
			Aadd(aColsEx, aclone (aFieldFill))
			
		EndDo
		(cTmpAlias)->(DbCloseArea())
		restArea(_aAreaQry)
	EndIf
	
	If Len(aFieldFill) < 1
		For nX := 1 to Len(aFields)
			If DbSeek(aFields[nX])
				Aadd(aFieldFill,CriaVar(SX3->X3_CAMPO))
			Endif
		Next nX
	EndIf
	
	oMSNewGetDados1 := MsNewGetDados():New( 001, 000, 169, 383, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolder1:aDialogs[1], aHeaderEx, aColsEx)
	
Return

//------------------------------------------------
Static Function fGetDados2(oFolder1, oMSNewGetDados2, aFields, _sRota, _sSemana)
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aAlterFields := {}
	Local _sRotAn := ""
	Local _sQuery := ""
	Local cTmpAlias := ""
	Local cAliasTmp := ""
	
	
	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_F3,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX,;
				SX3->X3_RELACAO})
		Endif
	Next nX
	
	//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
	If _sSemana == "0"
		_sRotAn := _sRota+"1"
	ElseIf _sSemana == "1"
		_sRotAn := _sRota+"6"
	EndIf
	
	If !Empty(_sSemana) .And. (_sSemana $ "0/1")
		// Carga dos Dados
		_aAreaQry := getArea()
		cTmpAlias := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA   = '"+_sRotAn+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_sRota)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_sRota)+"' "
		_sQuery += " ORDER BY DA7_SEQUEN, "
		_sQuery += "          DA7_CLIENT "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		Do While !(cTmpAlias)->(EOF())
			
			aFieldFill := {}
			
			//BUSCA OS TITULOS EM ABERTO
			cAliasTmp := GetNextAlias()
			_sQuery := ""
			_sQuery += " SELECT COUNT(SE1.E1_NUM) AS TITULOS, "
			_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
			_sQuery += "        "+RetSqlName("SE1")+" SE1 "
			_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
			_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
			_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
			_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
			_sQuery += "    AND SE1.E1_CLIENTE = '"+(cTmpAlias)->CLIENTE+"' "
			_sQuery += "    AND SE1.E1_LOJA    = '"+(cTmpAlias)->LOJA+"' "
			_sQuery += "    AND SE1.E1_SALDO   > 0 "
			_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'
			_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
			If !(cAliasTmp)->(Eof())
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, (cAliasTmp)->TITULOS)
				aAdd(aFieldFill, (cAliasTmp)->VALOR)
				aAdd(aFieldFill, .F.)
			Else
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, .F.)
			EndIf
			(cAliasTmp)->(DbCloseArea())
			
			(cTmpAlias)->(DbSkip())
			
			Aadd(aColsEx, aclone (aFieldFill))
			
		EndDo
		(cTmpAlias)->(DbCloseArea())
		restArea(_aAreaQry)
	EndIf
	
	If Len(aFieldFill) < 1
		For nX := 1 to Len(aFields)
			If DbSeek(aFields[nX])
				Aadd(aFieldFill,CriaVar(SX3->X3_CAMPO))
			Endif
		Next nX
	EndIf
	
	oMSNewGetDados2 := MsNewGetDados():New( 001, 000, 169, 383, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolder1:aDialogs[2], aHeaderEx, aColsEx)
	
Return

//------------------------------------------------
Static Function fGetDados3(oFolder1, oMSNewGetDados3, aFields, _sRota, _sSemana)
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aAlterFields := {}
	Local _sRotAn := ""
	Local _sQuery := ""
	Local cTmpAlias := ""
	Local cAliasTmp := ""
	
	
	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_F3,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX,;
				SX3->X3_RELACAO})
		Endif
	Next nX
	
	// Define field values
	//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
	If _sSemana == "0"
		_sRotAn := _sRota+"2"
	ElseIf _sSemana == "1"
		_sRotAn := _sRota+"7"
	EndIf
	
	If !Empty(_sSemana) .And. (_sSemana $ "0/1")
		// Carga dos Dados
		_aAreaQry := getArea()
		cTmpAlias := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA   = '"+_sRotAn+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_sRota)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_sRota)+"' "
		_sQuery += " ORDER BY DA7_SEQUEN, "
		_sQuery += "          DA7_CLIENT "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		Do While !(cTmpAlias)->(EOF())
			
			aFieldFill := {}
			
			//BUSCA OS TITULOS EM ABERTO
			cAliasTmp := GetNextAlias()
			_sQuery := ""
			_sQuery += " SELECT COUNT(SE1.E1_NUM) AS TITULOS, "
			_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
			_sQuery += "        "+RetSqlName("SE1")+" SE1 "
			_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
			_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
			_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
			_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
			_sQuery += "    AND SE1.E1_CLIENTE = '"+(cTmpAlias)->CLIENTE+"' "
			_sQuery += "    AND SE1.E1_LOJA    = '"+(cTmpAlias)->LOJA+"' "
			_sQuery += "    AND SE1.E1_SALDO   > 0 "
			_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'
			_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
			If !(cAliasTmp)->(Eof())
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, (cAliasTmp)->TITULOS)
				aAdd(aFieldFill, (cAliasTmp)->VALOR)
				aAdd(aFieldFill, .F.)
			Else
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, .F.)
			EndIf
			(cAliasTmp)->(DbCloseArea())
			
			(cTmpAlias)->(DbSkip())
			
			Aadd(aColsEx, aclone (aFieldFill))
			
		EndDo
		(cTmpAlias)->(DbCloseArea())
		restArea(_aAreaQry)
	EndIf
	
	If Len(aFieldFill) < 1
		For nX := 1 to Len(aFields)
			If DbSeek(aFields[nX])
				Aadd(aFieldFill,CriaVar(SX3->X3_CAMPO))
			Endif
		Next nX
	EndIf
	
	oMSNewGetDados3 := MsNewGetDados():New( 001, 000, 169, 383, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolder1:aDialogs[3], aHeaderEx, aColsEx)
	
Return

//------------------------------------------------
Static Function fGetDados4(oFolder1, oMSNewGetDados4, aFields, _sRota, _sSemana)
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aAlterFields := {}
	Local _sRotAn := ""
	Local _sQuery := ""
	Local cTmpAlias := ""
	Local cAliasTmp := ""
	
	
	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_F3,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX,;
				SX3->X3_RELACAO})
		Endif
	Next nX
	
	//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
	If _sSemana == "0"
		_sRotAn := _sRota+"3"
	ElseIf _sSemana == "1"
		_sRotAn := _sRota+"8"
	EndIf
	
	If !Empty(_sSemana) .And. (_sSemana $ "0/1")
		// Carga dos Dados
		_aAreaQry := getArea()
		cTmpAlias := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA   = '"+_sRotAn+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_sRota)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_sRota)+"' "
		_sQuery += " ORDER BY DA7_SEQUEN, "
		_sQuery += "          DA7_CLIENT "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		Do While !(cTmpAlias)->(EOF())
			
			aFieldFill := {}
			
			//BUSCA OS TITULOS EM ABERTO
			cAliasTmp := GetNextAlias()
			_sQuery := ""
			_sQuery += " SELECT COUNT(SE1.E1_NUM) AS TITULOS, "
			_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
			_sQuery += "        "+RetSqlName("SE1")+" SE1 "
			_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
			_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
			_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
			_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
			_sQuery += "    AND SE1.E1_CLIENTE = '"+(cTmpAlias)->CLIENTE+"' "
			_sQuery += "    AND SE1.E1_LOJA    = '"+(cTmpAlias)->LOJA+"' "
			_sQuery += "    AND SE1.E1_SALDO   > 0 "
			_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'
			_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
			If !(cAliasTmp)->(Eof())
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, (cAliasTmp)->TITULOS)
				aAdd(aFieldFill, (cAliasTmp)->VALOR)
				aAdd(aFieldFill, .F.)
			Else
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, .F.)
			EndIf
			(cAliasTmp)->(DbCloseArea())
			
			(cTmpAlias)->(DbSkip())
			
			Aadd(aColsEx, aclone (aFieldFill))
			
		EndDo
		(cTmpAlias)->(DbCloseArea())
		restArea(_aAreaQry)
	EndIf
	
	If Len(aFieldFill) < 1
		For nX := 1 to Len(aFields)
			If DbSeek(aFields[nX])
				Aadd(aFieldFill,CriaVar(SX3->X3_CAMPO))
			Endif
		Next nX
	EndIf
	
	oMSNewGetDados4 := MsNewGetDados():New( 001, 000, 169, 383, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolder1:aDialogs[4], aHeaderEx, aColsEx)
	
Return

//------------------------------------------------
Static Function fGetDados5(oFolder1, oMSNewGetDados5, aFields, _sRota, _sSemana)
	//------------------------------------------------
	Local nX
	Local aHeaderEx := {}
	Local aColsEx := {}
	Local aFieldFill := {}
	Local aAlterFields := {}
	Static oMSNewGetDados5
	Local _sRotAn := ""
	Local _sQuery := ""
	Local cTmpAlias := ""
	Local cAliasTmp := ""
	
	
	// Define field properties
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields)
		If SX3->(DbSeek(aFields[nX]))
			Aadd(aHeaderEx, {AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_F3,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX,;
				SX3->X3_RELACAO})
		Endif
	Next nX
	
	//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
	If _sSemana == "0"
		_sRotAn := _sRota+"4"
	ElseIf _sSemana == "1"
		_sRotAn := _sRota+"9"
	EndIf
	
	If !Empty(_sSemana) .And. (_sSemana $ "0/1")
		// Carga dos Dados
		_aAreaQry := getArea()
		cTmpAlias := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA   = '"+_sRotAn+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_sRota)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_sRota)+"' "
		_sQuery += " ORDER BY DA7_SEQUEN, "
		_sQuery += "          DA7_CLIENT "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		Do While !(cTmpAlias)->(EOF())
			
			aFieldFill := {}
			
			//BUSCA OS TITULOS EM ABERTO
			cAliasTmp := GetNextAlias()
			_sQuery := ""
			_sQuery += " SELECT COUNT(SE1.E1_NUM) AS TITULOS, "
			_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
			_sQuery += "        "+RetSqlName("SE1")+" SE1 "
			_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
			_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
			_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
			_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
			_sQuery += "    AND SE1.E1_CLIENTE = '"+(cTmpAlias)->CLIENTE+"' "
			_sQuery += "    AND SE1.E1_LOJA    = '"+(cTmpAlias)->LOJA+"' "
			_sQuery += "    AND SE1.E1_SALDO   > 0 "
			_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'
			_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
			If !(cAliasTmp)->(Eof())
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, (cAliasTmp)->TITULOS)
				aAdd(aFieldFill, (cAliasTmp)->VALOR)
				aAdd(aFieldFill, .F.)
			Else
				aAdd(aFieldFill, (cTmpAlias)->CLIENTE)
				aAdd(aFieldFill, fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME") )
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, 0)
				aAdd(aFieldFill, .F.)
			EndIf
			(cAliasTmp)->(DbCloseArea())
			
			(cTmpAlias)->(DbSkip())
			
			Aadd(aColsEx, aclone (aFieldFill))
			
		EndDo
		(cTmpAlias)->(DbCloseArea())
		restArea(_aAreaQry)
	EndIf
	
	If Len(aFieldFill) < 1
		For nX := 1 to Len(aFields)
			If DbSeek(aFields[nX])
				Aadd(aFieldFill,CriaVar(SX3->X3_CAMPO))
			Endif
		Next nX
	EndIf
	
	oMSNewGetDados5 := MsNewGetDados():New( 001, 000, 169, 383, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oFolder1:aDialogs[5], aHeaderEx, aColsEx)
	
Return

//----------------------------
Static Function _GeraInf1(nPos, _sRota)
	Do Case
	Case nPos == "Rota 001"
		_sRota := "001"
	Case nPos == "Rota 002"
		_sRota := "002"
	Case nPos == "Rota 003"
		_sRota := "003"
	Case nPos == "Rota 004"
		_sRota := "004"
	Case nPos == "Rota 005"
		_sRota := "005"
	Case nPos == "Rota 006"
		_sRota := "006"
	Case nPos == "Rota 007"
		_sRota := "007"
	Case nPos == "Rota 008"
		_sRota := "008"
	Case nPos == "Rota 009"
		_sRota := "009"
	Case nPos == "Rota 010"
		_sRota := "010"
	Case nPos == "Rota 011"
		_sRota := "011"
	Case nPos == "Rota 012"
		_sRota := "012"
	Case nPos == "Rota 013"
		_sRota := "013"
	Case nPos == "Rota 014"
		_sRota := "014"
	Case nPos == "Rota 015"
		_sRota := "015"
	Case nPos == "Rota 016"
		_sRota := "016"
	Case nPos == "Rota 017"
		_sRota := "017"
	Case nPos == "Rota 018"
		_sRota := "018"
	Case nPos == "Rota 019"
		_sRota := "019"
	Case nPos == "Rota 020"
		_sRota := "020"
	Case nPos == "Rota 021"
		_sRota := "021"
	Case nPos == "Rota 022"
		_sRota := "022"
	Case nPos == "Rota 023"
		_sRota := "023"
	Case nPos == "Rota 024"
		_sRota := "024"
	Case nPos == "Rota 025"
		_sRota := "025"
	Case nPos == "Rota 026"
		_sRota := "026"
	End
	
Return

//----------------------------
Static Function _GeraInf2(nPos, _sSemana, oFolder1, oMSNewGetDados1, aFieldsTot)
	Do Case
	Case nPos == "Semana 0"
		_sSemana := "0"
	Case nPos == "Semana 1"
		_sSemana := "1"
	End
	//Executa gatilho
	If !Empty(_sRota) .And. (_sSemana $ "0/1")
		fGetDados1(@oFolder1, @oMSNewGetDados1, aFieldsTot, _sRota, _sSemana)
		oMSNewGetDados1:Refresh()
		fGetDados2(@oFolder1, @oMSNewGetDados2, aFieldsTot, _sRota, _sSemana)
		oMSNewGetDados2:Refresh()
		fGetDados3(@oFolder1, @oMSNewGetDados3, aFieldsTot, _sRota, _sSemana)
		oMSNewGetDados3:Refresh()
		fGetDados4(@oFolder1, @oMSNewGetDados4, aFieldsTot, _sRota, _sSemana)
		oMSNewGetDados4:Refresh()
		fGetDados5(@oFolder1, @oMSNewGetDados5, aFieldsTot, _sRota, _sSemana)
		oMSNewGetDados5:Refresh()
	EndIf
Return


Static Function _Relatorio()
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
	
Return


// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oBreak
	Local cTitulo:='Relatório Clientes x Roteiros'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	
	oReport := TReport():New("ML_CCR",cTitulo,,{|oReport| PrintReport(oReport)},"Este relatório gerar as informações de clientes com titulos pendentes separados por rota.")
	
	
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	
	//SESSÃO 1 - vendedor
	
	oSection1 := TRSection():New(oReport,"Vendedor",{""})
	
	TRCell():New(oSection1,"CODVEND", 		" ","Código",	" "						,10,/*lPixel*/,{|| _CodVend },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"VENDEDOR", 		" ","Vendedor",	" "  					,60,/*lPixel*/,{|| _NomeVend },"LEFT",,,,,,,,.T.)
	
	oBreak := TRBreak():New(oSection1,oSection1:Cell("CODVEND"),"Total Vendedor",.F.         ,     ,     .T.)
	oSection1:AddBreak(oBreak)
	
	
	oSection1:SetTotalInLine(.F.)
	
	//"A1_COD","A1_NOME","A1_TITPROT","E1_VALOR"
	//SESSÃO 2 - Clientes
	oSection2 := TRSection():New(oSection1,"Clientes",{""})
	oSection2:SetTotalInLine(.F.)
	
	TRCell():New(oSection2,"SEMANA"    , 	" ","Semana"   ,	   		" "						,10,/*lPixel*/,{|| _cSemana 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"DIA"       , 	" ","Dia"      ,  	   		" "						,15,/*lPixel*/,{|| _cDia 	    },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"A1_COD"    , 	" ","Cod.Cli"  ,	   		" "						,10,/*lPixel*/,{|| _cCodCli 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"A1_NOME"   , 	" ","Nome Cli.",  	   		""						,40,/*lPixel*/,{|| _cNomCli 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"A1_TITPROT", 	" ","Tit. Protestados",  	"@E 99,999,999.99"		,10,/*lPixel*/,{|| _nTitPro 	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"E1_VALOR"  , 	" ","Valor",  				"@E 99,999,999.99"		,20,/*lPixel*/,{|| _nValor  	},"RIGHT",,,,,,,,.T.)
	
	TRFunction():New(oSection2:Cell("E1_VALOR"),/* cID */,"SUM",    ,"Total ",,,,.F.,.F.)
	
	
Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	
	
	Local aVend 	:= {}
	Local aInd 		:= {}
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(1):Section(1)
	
	oReport:SetTitle("Relatório Clientes x Roteiros ")
	
	/*
	_cSemana
	_cDia
	_cCodCli
	_cNomCli
	_nTitPro
	_nValor
	*/
	
	//imprimir apenas a semana selecionada
	For a:=2 to LEN(aItensC1)
		
		_sRotAn   := Substr(aItensC1[a],6,3) // Rota 001
		_CodVend  := _sRotAn
		_NomeVend := fBuscaCpo("SA3",1,xFilial("SA3")+_sRotAn, "A3_NOME")
		
		_sSemR := ""
		If _sSemana == "0"
			_sSemR := "0;1;2;3;4"
		ElseIf _sSemana == "1"
			_sSemR := "5;6;7;8;9"
		EndIf
		
		//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
		
		// Carga dos Dados
		_aAreaQry := getArea()
		cTmpAlias := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT DA7_PERCUR,DA7_ROTA,DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND SUBSTRING(DA6.DA6_ROTA,1,3)   = '"+_sRotAn+"' "
		//20160324 - filtra apenas  a semana selecionada
		if !empty(_sSemR)
			_sQuery += "    AND SUBSTRING(DA6.DA6_ROTA,4,1)   IN " + FormatIN(_sSemR,";")
		Endif
		//_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_sRota)+"' "
		//_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_sRota)+"' "
		_sQuery += " ORDER BY DA7_PERCUR, "
		_sQuery += "          DA7_SEQUEN "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		
		
		If !(cTmpAlias)->(EOF())
			
			oSection1:Init()
			oSection1:PrintLine()
			
			oSection2:Init()
			Do While !(cTmpAlias)->(EOF())
				
				
				//BUSCA OS TITULOS EM ABERTO
				cAliasTmp := GetNextAlias()
				_sQuery := ""
				_sQuery += " SELECT COUNT(SE1.E1_NUM) AS TITULOS, "
				_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
				_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
				_sQuery += "        "+RetSqlName("SE1")+" SE1 "
				_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
				_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
				_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
				_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
				_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
				_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
				_sQuery += "    AND SE1.E1_CLIENTE = '"+(cTmpAlias)->CLIENTE+"' "
				_sQuery += "    AND SE1.E1_LOJA    = '"+(cTmpAlias)->LOJA+"' "
				_sQuery += "    AND SE1.E1_SALDO   > 0 "
				_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'
				_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
				If !(cAliasTmp)->(Eof())
					
					If (cAliasTmp)->VALOR > 0
						_sDia := SUBSTR((cTmpAlias)->DA7_PERCUR,4,1)
						
						If _sDia >= '0' .and. _sDia <= '4'
							_cSemana  :=  "Semana 0"
						Else
							_cSemana  :=  "Semana 1"
						Endif
						
						If _sDia == '0' .or. _sDia == '5'
							_cDia     :=  "Segunda-feira"
						ElseIf _sDia == '1' .or. _sDia == '6'
							_cDia     :=  "Terça-feira"
						ElseIf _sDia == '2' .or. _sDia == '7'
							_cDia     :=  "Quarta-feira"
						ElseIf _sDia == '3' .or. _sDia == '8'
							_cDia     :=  "Quinta-feira"
						ElseIf _sDia == '4' .or. _sDia == '9'
							_cDia     :=  "Sexta-feira"
						Endif
						
						_cCodCli  :=  (cTmpAlias)->CLIENTE
						_cNomCli  :=  fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->CLIENTE+(cTmpAlias)->LOJA, "A1_NOME")
						_nTitPro  := (cAliasTmp)->TITULOS
						_nValor   := (cAliasTmp)->VALOR
						
						oSection2:PrintLine()
					Endif
				EndIf
				(cAliasTmp)->(DbCloseArea())
				
				(cTmpAlias)->(DbSkip())
				
				
				
			EndDo
		Else
			//não encontrou vendedor
			
		Endif
		oSection2:Finish()
		
		(cTmpAlias)->(DbCloseArea())
		restArea(_aAreaQry)
		
		
	Next
	oSection1:Finish()
	
	
Return