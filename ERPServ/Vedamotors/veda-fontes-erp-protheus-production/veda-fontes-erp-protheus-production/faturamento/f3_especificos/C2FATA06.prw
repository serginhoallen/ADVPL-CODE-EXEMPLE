#Include "Protheus.ch"

User Function C2FATA06()

	Local aTamGet := {60,11}
	Local aSize := MsAdvSize()
	Local nOpct := 0

	Private _oDlg
	Private oPanelTop
	Private oGetCateg := Space(TamSx3("X5_CHAVE")[1])
	Private oGetDCateg := Space(TamSx3("X5_DESCRI")[1])
	Private oGetGrup := Space(TamSx3("ZV_GRUPO")[1])
	Private oGetDGrup := Space(TamSx3("ZV_DESC")[1])
//	Private oGetProd := Space(TamSx3("B1_COD")[1])
//	Private oGetDescri := Space(TamSx3("B1_DESC")[1])
	Private oGetFabri := Space(TamSx3("Z01_CODIGO")[1])
	Private oGetDFabr := Space(TamSx3("Z01_DESCRI")[1])
	Private oGetMarc := Space(TamSx3("Z02_CODIGO")[1])
	Private oGetDMarc := Space(TamSx3("Z02_DESCRI")[1])
	Private oGetModel := Space(TamSx3("Z03_CODIGO")[1])
	Private oGetDMode := Space(TamSx3("Z03_DESCRI")[1])
//	Private oGetAFabri := Space(4)
//	Private oGetAModel := Space(4)
	Private _cAlias := GetNextAlias()
	Private _cAlias2:= GetNextAlias()
	Private aCpoBro := {}
	Private aCols := {}
	Private oGet
	Private lInverte	:= .F.
	Private cMark		:= GetMark()

	DEFINE MSDIALOG _oDlg TITLE "Amarração Produtos x Fabr x Cilindrada x Modelos " From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
		
		//Panel TOP
		oPanelTop := tPanel():Create(_oDlg,0,0,,,,,,,125,75)
		oPanelTop:Align := CONTROL_ALIGN_TOP
	
		@ 10, 010 SAY "Categoria:" PIXEL OF oPanelTop
		@ 10, 070 MSGET oGetCateg OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "ZV" Valid(C2VALID("SX5","X5_DESCRI","categoria",oGetCateg,@oGetDCateg, .F.))
		@ 10, 150 MSGET oGetDCateg OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
		
		@ 10, 230 SAY "Sub-Categoria:" PIXEL OF oPanelTop
		@ 10, 270 MSGET oGetGrup OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "SZV" Valid(C2VALID("SZV","ZV_DESC","sub-categoria",oGetGrup,@oGetDGrup, .F.))
		@ 10, 350 MSGET oGetDGrup OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
		
		@ 30, 010 SAY "Fabricante:" PIXEL OF oPanelTop
		@ 30, 070 MSGET oGetFabri OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "Z01" Valid(C2VALID("Z01","Z01_DESCRI","fabricante",oGetFabri,@oGetDFabr))
		@ 30, 150 MSGET oGetDFabr OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
		
		@ 30, 230 SAY "Cilindrada:" PIXEL OF oPanelTop
		@ 30, 270 MSGET oGetMarc OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "Z02" Valid(C2VALID("Z02","Z02_DESCRI","marca",oGetMarc,@oGetDMarc))
		@ 30, 350 MSGET oGetDMarc OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
		
		@ 50, 010 SAY "Modelo:" PIXEL OF oPanelTop
		@ 50, 070 MSGET oGetModel OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "Z03" Valid(C2VALID("Z03","Z03_DESCRI","modelo",oGetModel,@oGetDMode))
		@ 50, 150 MSGET oGetDMode OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
		
//		@ 50, 010 SAY "Ano Fabricação:" PIXEL OF oPanelTop
//		@ 50, 070 MSGET oGetAFabri OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "ZO"
//		
//		@ 50, 150 SAY "Ano Modelo:" PIXEL OF oPanelTop
//		@ 50, 190 MSGET oGetAModel OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton F3 "ZP"
	
		@ 50, 270 Button "Filtrar" OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL Action(MsgRun("Aguarde, carregando dados", "Filtrando", {|| C2MONTA()} ))
		
		C2MONTA()
		
		oGet:= MsSelect():New(_cAlias,"Z04_OK","",aCpoBro,@lInverte,@cMark,{17,1,150,400},,,_oDlg)
		oGet:bMark := {|| Disp(@oGet)}
		oGet:oBrowse:Align:= CONTROL_ALIGN_ALLCLIENT
		oGet:oBrowse:lUseDefaultColors := .F.
		oGet:oBrowse:SetBlkBackColor({|| C2CLR()})
		oGet:oBrowse:GoTop()	
	
	ACTIVATE MSDIALOG _oDlg ON INIT (oGet:oBrowse:Refresh(), EnchoiceBar(_oDlg,{|| nOpct := 1,_oDlg:End()},{|| nOpct := 2, _oDlg:End()}))
	
	If nOpct == 1 
	
		MsgRun("Aguarde, gravando os dados", "Gravacao da Amarracao", {|| C2GRV()} )
	
	EndIf

Return

Static Function C2GRV()
	DbSelectArea(_cAlias)
	DbGoTop()
	
	While (_cAlias)->(!EoF())
	
		DbSelectArea("Z05")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("Z05")+(_cAlias)->Z04_CODIGO+(_cAlias)->B1_COD)
		
		lInclui := (_cAlias)->(Marked("Z04_OK")) .And. !Z05->(Found())
		lExclui := !(_cAlias)->(Marked("Z04_OK")) .And. Z05->(Found())
	
		If lInclui
		
			RecLock("Z05",.T.) 
		
			Z05->Z05_FILIAL := xFilial("Z05")
			Z05->Z05_CODIGO := (_cAlias)->Z04_CODIGO
			Z05->Z05_PRODUT := (_cAlias)->B1_COD
			
		ElseIf lExclui
		
			RecLock("Z05",.F.) 
			DbDelete()
			
		EndIf
		
		MsUnlock()
	
		(_cAlias)->(DbSkip())
	
	EndDo
Return

Static Function C2VALID(_cAlias, _cCampo, _cOque, _oObj1, _oObj, _lEmpty)

	Default _lEmpty := .T.
	
	If !_lEmpty .And. Empty(_oObj1)
		MsgInfo("Você deve preencher o " + _cOque + "!")
		Return .F.
	EndIf
	
	_oObj := Posicione(_cAlias,1,xFilial(_cAlias)+IIF(_cAlias == "SX5","ZV","")+_oObj1,_cCampo)

Return .T.

Static Function C2MONTA()

	//Sem categoria e sub-categoria, não efetua a busca, pois se não é muito produto
	If !Empty(oGetCateg) .And. !Empty(oGetGrup)
		MsgRun("Aguarde, efetuando filtro das informações...","Filtrando dados", {|| C2BUSCA() })
	EndIf
	
	C2HEADER()
	
	DbSelectArea(_cAlias)
	
	(_cAlias)->(DbGoTop())
	
	If oGet != Nil
		oGet:oBrowse:Refresh()
	EndIf

Return

Static Function Disp(oGet)

	DbSelectArea(_cAlias)
	
	RecLock(_cAlias,.F.)

		(_cAlias)->Z04_OK := If(Marked("Z04_OK"),cMark,"")

	MsUnlock()

	oGet:oBrowse:Refresh()

Return

Static Function C2HEADER()

	Local aStruct
	Local cArq
	Local nX
	
	aCpoBro := {}

	aStruct := C2Struct()

	For nX := 1 To Len(aStruct)

		if alltrim(aStruct[nX][1]) <> 'Z04_DESCRI'
			AADD(aCpoBro, { aStruct[nX][1],Nil,RetTitle(aStruct[nX][1]),"" })
		else
			AADD(aCpoBro, { aStruct[nX][1],Nil,"Fabricante+Cilindrada+Modelo","" })
		endif

	Next nX
	
	C2CLOSE(_cAlias)
	
	cArq:=CriaTrab(aStruct,.T.)

	DbUseArea(.T.,,cArq,_cAlias)
	
	DbSelectArea(_cAlias)
	DbGoTop()

	//Sem categoria e sub-categoria, não efetua a busca, pois se não é muito produto
	If !Empty(oGetCateg) .And. !Empty(oGetGrup)
	
		DbSelectArea(_cAlias2)
		DbGoTop()
		
		While (_cAlias2)->(!EoF())
		
			RecLock(_cAlias, .T.)
		
				(_cAlias)->Z04_OK := iif((_cAlias2)->EXISTE == 'S', cMark, "")
				(_cAlias)->B1_COD := (_cAlias2)->PRODUTO
				(_cAlias)->B1_DESC := (_cAlias2)->NOMPROD   //Posicione("SB1",1,xFilial("SB1")+(_cAlias2)->B1_COD,"B1_DESC") 
				(_cAlias)->Z04_CODIGO := (_cAlias2)->Z04_CODIGO
				(_cAlias)->Z04_DESCRICAO := ALLTRIM((_cAlias2)->FABRICANTE)+' '+ALLTRIM((_cAlias2)->CILINDRADA)+' '+ALLTRIM((_cAlias2)->MODELO)    //(_cAlias2)->Z04_DESCRICAO
				(_cAlias)->Z05_TEM := (_cAlias2)->EXISTE
			
			MsUnlock()
		
			(_cAlias2)->(DbSkip())
		
		EndDo
	
	EndIf

Return

Static Function C2Struct()

	Local aStruct := {}
	
	//Campos utilizados na estrutura do alias da MSSelect
	AADD(aStruct, {"Z04_OK"	,"C",002						,0})
	AADD(aStruct, {"B1_COD"	,"C",TamSx3("B1_COD")[1]		,0})
	AADD(aStruct, {"B1_DESC"	,"C",TamSx3("B1_DESC")[1]		,0})
	AADD(aStruct, {"Z04_CODIGO","C",TamSx3("Z04_CODIGO")[1]	,0})
	AADD(aStruct, {"Z04_DESCRI","C",TamSx3("Z04_DESCRI")[1]	,0})
	AADD(aStruct, {"Z05_TEM","C",001	,0})

Return aStruct

Static Function C2DESCRI(cCodigo)

	Local cRet := ""
	Local aIndice := {{1,2}		, {3,4}		, {7,4}, {11,4},{15,4}}
	Local aTabela := {"Z01"		,"Z02"		,"Z03"}
	Local aCampos := {"Z01_DESCRI"	,"Z02_DESCRI"	,"Z03_DESCRI"}
	Local nX := 0
	
	For nX := 1 To Len(aCampos)
	
		cRet += AllTrim(Posicione(aTabela[nX],1,xFilial(aTabela[nX])+SubStr(cCodigo,aIndice[nX][1],aIndice[nX][2]),aCampos[nX])) + " "
		
	Next nX
	
	For nX := 4 To Len(aIndice)
	
		cRet += SubStr(cCodigo, aIndice[nX][1], aIndice[nX][2]) + "/"
	
	Next nX 

Return cRet

Static Function C2BUSCA()

	Local _cQuery := ""
	Local cTmpQry := ""
	
	_cQuery += "SELECT 'S' EXISTE, ZV_FAMILIA, RTRIM(X5_DESCRI) CATEGORIA, ZV_GRUPO, RTRIM(ZV_DESC) SUBCATEGORIA, B1_COD PRODUTO, RTRIM(B1_DESC) NOMPROD, " 
	_cQuery += "Z04_CODIGO, RTRIM(Z01_DESCRI) FABRICANTE, RTRIM(Z02_DESCRI) CILINDRADA, RTRIM(Z03_DESCRI) MODELO "
	_cQuery += "FROM " + RetSqlName("Z04") + " Z04 "
	_cQuery += "INNER JOIN " + RetSqlName("Z01") + " Z01 ON Z01.D_E_L_E_T_ <> '*' AND Z01_FILIAL = '"+xFILIAL('Z01')+"' AND Z01_CODIGO = SUBSTRING(Z04_CODIGO,1,2) "
	if !empty(oGetFabri)
		_cQuery += "AND Z01_CODIGO = '" + oGetFabri + "' "
	endif
	_cQuery += "INNER JOIN " + RetSqlName("Z02") + " Z02 ON Z02.D_E_L_E_T_ <> '*' AND Z02_FILIAL = '"+xFILIAL('Z02')+"' AND Z02_CODIGO = SUBSTRING(Z04_CODIGO,3,4) "
	if !empty(oGetMarc)
		_cQuery += "AND Z02_CODIGO = '" + oGetMarc + "' "
	endif
	_cQuery += "INNER JOIN " + RetSqlName("Z03") + " Z03 ON Z03.D_E_L_E_T_ <> '*' AND Z03_FILIAL = '"+xFILIAL('Z03')+"' AND Z03_CODIGO = SUBSTRING(Z04_CODIGO,7,4), "
	if !empty(oGetModel)
		_cQuery += "AND Z03_CODIGO = '" + oGetModel + "' "
	endif
	_cQuery += RetSqlName("SB1") + " B1 "
	_cQuery += "INNER JOIN " + RetSqlName("SZV") + " SZV ON SZV.D_E_L_E_T_ <> '*' AND ZV_FILIAL = '"+xFILIAL('SZV')+"' AND B1_GRVENDA = ZV_GRUPO "
	_cQuery += "INNER JOIN " + RetSqlName("SX5") + " X5 ON X5.D_E_L_E_T_ <> '*' AND X5_FILIAL = '"+xFILIAL('SX5')+"' AND X5_TABELA = 'ZV' AND X5_CHAVE = ZV_FAMILIA "
	_cQuery += "WHERE B1.D_E_L_E_T_ <> '*' AND B1_FILIAL = '"+xFILIAL('SB1')+"' AND B1_MSBLQL <> '1' AND B1_TIPO <> 'PX' "
	_cQuery += "AND B1_GRVENDA = '" + oGetGrup + "' "
	_cQuery += "AND ZV_FAMILIA = '" + oGetCateg + "' "
	_cQuery += "AND Z04.D_E_L_E_T_ <> '*' AND Z04_FILIAL = '"+xFILIAL('Z04')+"' "
	_cQuery += "AND Z04_CODIGO+B1_COD IN (SELECT Z05_CODIGO+Z05_PRODUT FROM " + RetSqlName("Z05") + " Z05 WHERE Z05.D_E_L_E_T_ <> '*' AND Z05_FILIAL = '"+xFILIAL('Z05')+"') "
	_cQuery += "UNION ALL "
	_cQuery += "SELECT ' ' EXISTE, ZV_FAMILIA, RTRIM(X5_DESCRI) CATEGORIA, ZV_GRUPO, RTRIM(ZV_DESC) SUBCATEGORIA, B1_COD PRODUTO, RTRIM(B1_DESC) NOMPROD,  "
	_cQuery += "Z04_CODIGO, RTRIM(Z01_DESCRI) FABRICANTE, RTRIM(Z02_DESCRI) CILINDRADA, RTRIM(Z03_DESCRI) MODELO "
	_cQuery += "FROM " + RetSqlName("Z04") + " Z04 "
	_cQuery += "INNER JOIN " + RetSqlName("Z01") + " Z01 ON Z01.D_E_L_E_T_ <> '*' AND Z01_FILIAL = '"+xFILIAL('Z01')+"' AND Z01_CODIGO = SUBSTRING(Z04_CODIGO,1,2) "
	if !empty(oGetFabri)
		_cQuery += "AND Z01_CODIGO = '" + oGetFabri + "' "
	endif
	_cQuery += "INNER JOIN " + RetSqlName("Z02") + " Z02 ON Z02.D_E_L_E_T_ <> '*' AND Z02_FILIAL = '"+xFILIAL('Z02')+"' AND Z02_CODIGO = SUBSTRING(Z04_CODIGO,3,4) "
	if !empty(oGetMarc)
		_cQuery += "AND Z02_CODIGO = '" + oGetMarc + "' "
	endif
	_cQuery += "INNER JOIN " + RetSqlName("Z03") + " Z03 ON Z03.D_E_L_E_T_ <> '*' AND Z03_FILIAL = '"+xFILIAL('Z03')+"' AND Z03_CODIGO = SUBSTRING(Z04_CODIGO,7,4), "
	if !empty(oGetModel)
		_cQuery += "AND Z03_CODIGO = '" + oGetModel + "' "
	endif
	_cQuery += RetSqlName("SB1") + " B1 "
	_cQuery += "INNER JOIN " + RetSqlName("SZV") + " SZV ON SZV.D_E_L_E_T_ <> '*' AND ZV_FILIAL = '"+xFILIAL('SZV')+"' AND B1_GRVENDA = ZV_GRUPO "
	_cQuery += "INNER JOIN " + RetSqlName("SX5") + " X5 ON X5.D_E_L_E_T_ <> '*' AND X5_FILIAL = '"+xFILIAL('SX5')+"' AND X5_TABELA = 'ZV' AND X5_CHAVE = ZV_FAMILIA "
	_cQuery += "WHERE B1.D_E_L_E_T_ <> '*' AND B1_FILIAL = '"+xFILIAL('SB1')+"' AND B1_MSBLQL <> '1' AND B1_TIPO <> 'PX' "
	_cQuery += "AND B1_GRVENDA = '" + oGetGrup + "' "
	_cQuery += "AND ZV_FAMILIA = '" + oGetCateg + "' "
	_cQuery += "AND Z04.D_E_L_E_T_ <> '*' AND Z04_FILIAL = '"+xFILIAL('Z04')+"' "
	_cQuery += "AND Z04_CODIGO+B1_COD NOT IN (SELECT Z05_CODIGO+Z05_PRODUT FROM " + RetSqlName("Z05") + " Z05 WHERE Z05.D_E_L_E_T_ <> '*' AND Z05_FILIAL = '"+xFILIAL('Z05')+"') "
	_cQuery += "ORDER BY B1_COD"

//memowrite('crele.sql',_cQuery)	
	/*
	_cQuery := ""
	_cQuery += "Select '  ' Z04_OK, Z04_CODIGO, "
	_cQuery += "(LTRIM(RTRIM(Z01_DESCRI)) + ' ' + "
	_cQuery += "LTRIM(RTRIM(Z02_DESCRI)) + ' ' + "
	_cQuery += "LTRIM(RTRIM(Z03_DESCRI))) Z04_DESCRI,  "
	_cQuery += "B1_COD "
	_cQuery += "From " + RetSqlName("SB1") + " SB1, " + RetSqlName("Z04") + " Z04 "
	_cQuery += "Inner Join " + RetSqlName("Z01") + " Z01 "
	_cQuery += "On Z01_CODIGO = SUBSTRING(Z04_CODIGO,1,2) "
	_cQuery += "And Z01_FILIAL = '" + xFilial("Z01") + "' And Z01.D_E_L_E_T_ = '' "
	_cQuery += "Inner Join " + RetSqlName("Z02") + " Z02 "
	_cQuery += "On Z02_CODIGO = SUBSTRING(Z04_CODIGO,3,4) "
	_cQuery += "And Z02_FILIAL = '" + xFilial("Z02") + "' And Z02.D_E_L_E_T_ = '' "
	_cQuery += "Inner Join " + RetSqlName("Z03") + " Z03 "
	_cQuery += "On Z03_CODIGO = SUBSTRING(Z04_CODIGO,7,4) "
	_cQuery += "And Z03_FILIAL = '" + xFilial("Z03") + "' And Z03.D_E_L_E_T_ = '' "
	_cQuery += "Where Z04.D_E_L_E_T_ = '' And Z04_FILIAL = '" + xFilial("Z04") + "' "
	_cQuery += "And SB1.D_E_L_E_T_ = '' And B1_FILIAL = '" + xFilial("SB1") + "' "
	_cQuery += "And Left(B1_GRVENDA,2) = '" + oGetCateg + "' And B1_GRVENDA = '" + oGetGrup + "' "


	
	If !Empty(oGetFabri)
		_cQuery += C2TRANS(1)
	EndIf
	
	If !Empty(oGetMarc)
		_cQuery += C2TRANS(2)
	EndIf
	
	If !Empty(oGetModel)
		_cQuery += C2TRANS(3)
	EndIf
	
//	If !Empty(oGetAFabri)
//		_cQuery += C2TRANS(4)
//	EndIf
//	
//	If !Empty(oGetAModel)
//		_cQuery += C2TRANS(5)
//	EndIf
	*/
	C2SQL(_cQuery)
	
Return

Static Function C2TRANS(nQual)

	Local cRet := "And SUBSTRING(Z04_CODIGO,%1%,%2%) = '%CODIGO%' "
	Local aCampos := {oGetFabri,oGetMarc,oGetModel}//,oGetAFabri,oGetAModel}
	Local aIndice := {{"1","2"},{"3","4"},{"7","4"}}//,{"11","4"},{"15","4"}}

	cRet := StrTran(cRet,"%1%"		,aIndice[nQual][1])
	cRet := StrTran(cRet,"%2%"		,aIndice[nQual][2])
	cRet := StrTran(cRet,"%CODIGO%"	,aCampos[nQual])

Return cRet

Static Function C2CLR(_aCols, nLinha)

	Local nCor1 := 16777215 //Ok
	Local nCor2 := 08421631 //ÑOk
	Local nRet  := nCor1
	
	/*
	DbSelectArea("Z05")
	DbSetOrder(1)
	DbGoTop()
	
	//Caso já tenha registro, troca a cor
	If DbSeek(xFilial("Z05")+(_cAlias)->Z04_CODIGO+(_cAlias)->B1_COD)
	
		nRet := nCor2
		
		RecLock(_cAlias, .F.)
			(_cAlias)->Z04_OK := cMark
		MsUnlock()
		
		
	EndIf
	*/
	
	if (_cAlias)->Z05_TEM == 'S'
		nRet := nCor2
		
		/*RecLock(_cAlias, .F.)
			(_cAlias)->Z04_OK := cMark
		MsUnlock()*/
			
	Endif

Return nRet

Static Function C2SQL(_cQuery)

	C2CLOSE(_cAlias2)

	_cQuery := ChangeQuery(_cQuery)

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,_cQuery),_cAlias2,.T.,.F.)

Return

Static Function C2CLOSE(_cAlias)

	If Select(_cAlias) > 0
		DbSelectArea(_cAlias)
		DbCloseArea()
	EndIf

Return
