//Bibliotecas
#Include "TOTVS.ch"

/*/{Protheus.doc} User Function zVid0020
Tela com vários componentes gráficos, usando FWLayer
@type Function
@author Atilio
@since 09/03/2022
@version 1.0
/*/

User Function zVid0020()
	Local aArea := GetArea()

	fMontaTela()

	RestArea(aArea)
Return

Static Function fMontaTela()
	Local nLargBtn      := 50
	Local nLinhaObj     := 0
	Local nLargPanel    := 0
	//Objetos e componentes gerais
	Private oDlgExemp
	Private oFwLayer
	Private oPanTitulo
	Private oPanGrid
	Private oPanCheck
	Private oPanTotal
	//Cabeçalho
	Private oSayModulo, cSayModulo := 'TOTVS'
	Private oSayTitulo, cSayTitulo := 'Filial Origem
	Private oSaySubTit, cSaySubTit := 'Transferencia de Cadastros'
	Private oSaySubOri, cSaySubOri := 'Origem'
	Private oSaySubDest,cSaySubDest:= 'Destino'
	//Tamanho da janela
	Private aSize := MsAdvSize(.F.)
	Private nJanLarg := aSize[5]
	Private nJanAltu := aSize[6]
	//Fontes
	Private cFontUti    := "Tahoma"
	Private oFontMod    := TFont():New(cFontUti, , -38)
	Private oFontSub    := TFont():New(cFontUti, , -20)
	Private oFontSubN   := TFont():New(cFontUti, , -20, , .T.)
	Private oFontBtn    := TFont():New(cFontUti, , -14)
	Private oFontSay    := TFont():New(cFontUti, , -12)
	//Grid
	Private aCampos := {}
	Private cAliasTmp := GetNextAlias()
	Private aColunas := {}
	Private oMarkBrowse
	Private oMarkDBrowse
	//Componentes da segunda coluna
	Private oSayChkDes
	Private oSayChkPer
	Private oSayChkVlr
	Private oCheck01, lCheck01 := .F., oGetPerc01, nGetPerc01 := 0, oGetTot01, nGetTot01 := 0
	Private oCheck02, lCheck02 := .F., oGetPerc02, nGetPerc02 := 0, oGetTot02, nGetTot02 := 0
	Private oCheck03, lCheck03 := .F., oGetPerc03, nGetPerc03 := 0, oGetTot03, nGetTot03 := 0
	Private oCheck04, lCheck04 := .F., oGetPerc04, nGetPerc04 := 0, oGetTot04, nGetTot04 := 0
	Private oCheck05, lCheck05 := .F., oGetPerc05, nGetPerc05 := 0, oGetTot05, nGetTot05 := 0
	//Componentes da terceira coluna
	Private oBtnProc, oBtnPrev

	//Adiciona as colunas que serão criadas na temporária
	aAdd(aCampos, { "OK"       , "C", 2    , 0 })
	aAdd(aCampos, { "CODIGO"   , "C", 8    , 0 })
	aAdd(aCampos, { "FILIAL"   , "C", 48   , 2 })

	//Cria a tabela temporária
	oTempTable:= FWTemporaryTable():New(cAliasTmp)
	oTempTable:SetFields( aCampos )
	oTempTable:Create()

	//Busca as colunas do browse
	aColunas := fCriaCols()

	//Popula a tabela temporária
	Processa({|| fPopula()}, "Processando...")

	//Cria a janela
	DEFINE MSDIALOG oDlgExemp TITLE "Transferencia de cadastros do condigurador de tributos"  FROM 0, 0 TO nJanAltu, nJanLarg PIXEL

	//Criando a camada
	oFwLayer := FwLayer():New()
	oFwLayer:init(oDlgExemp,.F.)

	//Adicionando 3 linhas, a de título, a superior e a do calendário
	oFWLayer:addLine("TITULO", 015, .F.)
	oFWLayer:addLine("CORPO",  702, .F.)
	oFWLayer:addLine("RODAPE", 002, .F.)

	//Adicionando as colunas das linhas
	oFWLayer:addCollumn("HEADERTEXT",   050, .T., "TITULO")
	oFWLayer:addCollumn("BLANKBTN",     040, .T., "TITULO")
	oFWLayer:addCollumn("BTNSAIR",      010, .T., "TITULO")

	oFWLayer:addCollumn("BLANKANTES",   001, .T., "CORPO")
	oFWLayer:addCollumn("COLGRID",      039, .T., "CORPO")
	oFWLayer:addCollumn("COLCHECK",     040, .T., "CORPO")
	oFWLayer:addCollumn("COLTOTAL",     019, .T., "CORPO")
	oFWLayer:addCollumn("BLANKDEPOIS",  001, .T., "CORPO")

	//Criando os paineis
	oPanHeader := oFWLayer:GetColPanel("HEADERTEXT", "TITULO")
	oPanSair   := oFWLayer:GetColPanel("BTNSAIR",    "TITULO")
	oPanGrid   := oFWLayer:GetColPanel("COLGRID",    "CORPO")
	oPanCheck  := oFWLayer:GetColPanel("COLCHECK",   "CORPO")
	oPanTotal  := oFWLayer:GetColPanel("COLTOTAL",   "CORPO")

	//Títulos e SubTítulos
	oSayModulo := TSay():New(004, 003, {|| cSayModulo}, oPanHeader, "", oFontMod,  , , , .T., RGB(149, 179, 215), , 200, 30, , , , , , .F., , )
	oSayTitulo := TSay():New(004, 065, {|| cSayTitulo}, oPanHeader, "", oFontSub,  , , , .T., RGB(081, 093, 185), , 200, 30, , , , , , .F., , )
	oSaySubTit := TSay():New(014, 065, {|| cSaySubTit}, oPanHeader, "", oFontSubN, , , , .T., RGB(081, 093, 185), , 300, 30, , , , , , .F., , )
	oSaySubTit := TSay():New(027, 010, {|| cSaySubOri}, oPanHeader, "", oFontSubN, , , , .T., RGB(081, 093, 185), , 300, 30, , , , , , .F., , )
	oSaySubTit := TSay():New(027, 275, {|| cSaySubDest}, oPanHeader, "", oFontSubN, , , , .T., RGB(081, 093, 185), , 300, 30, , , , , , .F., , )

	//Criando os botões
	oBtnSair := TButton():New(006, 001, "Fechar",             oPanSair, {|| oDlgExemp:End()}, nLargBtn, 018, , oFontBtn, , .T., , , , , , )

	//Cria a grid
//Cria a grid
	oMarkBrowse := FWMarkBrowse():New()
	oMarkBrowse:SetAlias(cAliasTmp)
	oMarkBrowse:DisableFilter()
	oMarkBrowse:DisableConfig()
	oMarkBrowse:DisableReport()
	oMarkBrowse:DisableSeek()
	oMarkBrowse:DisableSaveConfig()
	oMarkBrowse:SetFontBrowse(oFontSay)
	oMarkBrowse:SetFieldMark('OK')
	oMarkBrowse:SetTemporary(.T.)
	oMarkBrowse:SetColumns(aColunas)
	oMarkBrowse:SetOwner(oPanGrid)
	oMarkBrowse:bAllMark := {|| fMarkOrigemUnico(oMarkBrowse)} // <- ADICIONAR ESTA LINHA
	oMarkBrowse:Activate()

	//Cria os componentes da segunda coluna
	@ 001, 001 SCROLLBOX oScroll VERTICAL HORIZONTAL SIZE oPanCheck:nHeight / 2, oPanCheck:nWidth / 2 OF oPanCheck
	oMarkDBrowse := FWMarkBrowse():New()
	oMarkDBrowse:SetAlias(cAliasTmp)
	oMarkDBrowse:DisableFilter()
	oMarkDBrowse:DisableConfig()
	oMarkDBrowse:DisableReport()
	oMarkDBrowse:DisableSeek()
	oMarkDBrowse:DisableSaveConfig()
	oMarkDBrowse:SetFontBrowse(oFontSay)
	oMarkDBrowse:SetFieldMark('OK')
	oMarkDBrowse:SetTemporary(.T.)
	oMarkDBrowse:SetColumns(aColunas)
	oMarkDBrowse:SetOwner(oPanCheck)  // <- CORREÇÃO AQUI
	oMarkDBrowse:Activate()

	//Cria os componentes da terceira coluna
	nLargPanel := (oPanTotal:nWidth) / 2
	nLinhaObj  := 05
	nLinhaObj += 20
	oBtnProc := TButton():New(nLinhaObj, 003, "Perfil de participante ", oPanTotal, {|| Alert("botão 1")}, nLargPanel - 3, 018, , oFontBtn, , .T., , , , , , )
	nLinhaObj += 25
	oBtnPrev := TButton():New(nLinhaObj, 003, "Perfil de Produto ", oPanTotal, {|| Alert("botão 2")}, nLargPanel - 3, 018, , oFontBtn, , .T., , , , , , )
	nLinhaObj += 25
	oBtnPrev := TButton():New(nLinhaObj, 003, "Regra base de calculo ", oPanTotal, {|| Alert("botão 2")}, nLargPanel - 3, 018, , oFontBtn, , .T., , , , , , )
	nLinhaObj += 25
	oBtnPrev := TButton():New(nLinhaObj, 003, "Regra de base de aliquata ", oPanTotal, {|| Alert("botão 2")}, nLargPanel - 3, 018, , oFontBtn, , .T., , , , , , )
	nLinhaObj += 25
	oBtnPrev := TButton():New(nLinhaObj, 003, "Regra de calculo de doc. fiscal ", oPanTotal, {|| Alert("botão 2")}, nLargPanel - 3, 018, , oFontBtn, , .T., , , , , , )

	Activate MsDialog oDlgExemp Centered
	oTempTable:Delete()

Return

Static Function fCriaCols()
	Local nAtual   := 0
	Local aColunas := {}
	Local aEstrut  := {}
	Local oColumn

	//Adicionando campos que serão mostrados na tela
	aAdd(aEstrut, {"CODIGO", "Codigo",             "C",  8,   2, ""})
	aAdd(aEstrut, {"FILIAL", "Filial",             "C", 10,   0, ""})

	//Percorrendo todos os campos da estrutura
	For nAtual := 1 To Len(aEstrut)
		//Cria a coluna
		oColumn := FWBrwColumn():New()
		oColumn:SetData(&("{|| (cAliasTmp)->" + aEstrut[nAtual][1] +"}"))
		oColumn:SetTitle(aEstrut[nAtual][2])
		oColumn:SetType(aEstrut[nAtual][3])
		oColumn:SetSize(aEstrut[nAtual][4])
		oColumn:SetDecimal(aEstrut[nAtual][5])
		oColumn:SetPicture(aEstrut[nAtual][6])

		//Adiciona a coluna
		aAdd(aColunas, oColumn)
	Next

Return aColunas

Static Function fPopula()
	Local cQryDados := ""

	//Query para buscar os vendedores disponiveis
	cQryDados += " SELECT M0_CODFIL, M0_FILIAL  "
	cQryDados += " FROM SYS_COMPANY  "
	PLSQuery(cQryDados, 'QRYDADTMP')

	//Definindo o tamanho da régua
	DbSelectArea('QRYDADTMP')
	QRYDADTMP->(DbGoTop())

	While ! QRYDADTMP->(EoF())
		//Grava na temporária
		RecLock(cAliasTmp, .T.)
		(cAliasTmp)->OK     := ""
		(cAliasTmp)->CODIGO  := QRYDADTMP->M0_CODFIL
		(cAliasTmp)->FILIAL  := QRYDADTMP->M0_FILIAL
		(cAliasTmp)->(MsUnlock())

		QRYDADTMP->(DbSkip())
	enddo

Return

Static Function fMarkOrigemUnico(oMarkBrowse)
	Local cMarca := oMarkBrowse:Mark()
	Local cAlias := oMarkBrowse:Alias()

	// Se está marcando
	If !Empty((cAlias)->OK)
		// Salva o registro atual
		nRecAtual := (cAlias)->(Recno())

		// Desmarca todos os outros registros
		(cAlias)->(DbGoTop())
		While !(cAlias)->(Eof())
			If (cAlias)->(Recno()) != nRecAtual .And. !Empty((cAlias)->OK)
				RecLock(cAlias, .F.)
				(cAlias)->OK := ""
				(cAlias)->(MsUnlock())
			EndIf
			(cAlias)->(DbSkip())
		EndDo

		// Volta para o registro atual
		(cAlias)->(DbGoTo(nRecAtual))

		// Atualiza o browse
		oMarkBrowse:Refresh(.T.)
	EndIf

Return .T.
