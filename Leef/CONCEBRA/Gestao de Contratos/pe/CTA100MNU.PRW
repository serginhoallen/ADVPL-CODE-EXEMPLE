#Include 'totvs.ch'

User Function CTA100MNU()
	Local area        := GetArea()

	aAdd(aRotina,{'Consulta Acesso','U_ECCTAPER',0,4})

	RestArea(area)

return NIL



/*/{Protheus.doc} ECCTAPER
Função para apresentar na tela os usuários que tem permissão para realizar manutenção no contrato
@type function
@version  1.0
@author Eder Fernandes
@since 14/05/2021
/*/
User Function ECCTAPER()

	Local aArea := GetArea()
	Local cFontUti    := "Tahoma"
	Local oFontBtn    := TFont():New(cFontUti,,-14)

	Private cContrato  := CN9->CN9_NUMERO
	Private dDataini   := CN9->CN9_DTINIC
	Private dDatafim   := CN9->CN9_DTFIM
	Private nValini    := AllTrim(TRANSFORM(CN9->CN9_VLINI,"@E 9,999,999,999.99"))
	Private cTpcto     := CN9->CN9_TPCTO
	Private cDescto    := Posicione('CN1',1,xFilial('CN1')+cTpcto,'CN1_DESCRI')
	Private oDlgGrp
	Private oPanGrid
	Private oGetGrid
	Private aColunas  := {}
	Private cAliasTab := "TMPCNN"
	Private aTamanho  := MsAdvSize()
	Private nJanLarg  := aTamanho[5]
	Private nJanAltu  := aTamanho[6]


	oTempTable := FWTemporaryTable():New(cAliasTab)

	aFields := {}
	aadd(aFields, {"CODIGO", "C", TamSX3( 'CNN_USRCODE' )[01], 0})
	aadd(aFields, {"NOME"  , "C", 30   , 0})
	aadd(aFields, {"EMAIL" , "C", 40   , 0})


	oTempTable:SetFields( aFields )
	oTempTable:AddIndex("1", {"CODIGO"} )
	oTempTable:Create()

	fMontaHead()

	FWMsgRun(, {|oSay| fMontDados(oSay, cContrato) }, "Processando", "Buscando Dados")

	DEFINE MSDIALOG oDlgGrp TITLE "Relação de usuário(s) com acesso ao contrato" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL

	@ 005, 010 SAY "Nr. Contrato "  SIZE 40, 030 PIXEL
	@ 005, 080 SAY "Data Início "   SIZE 40, 030 PIXEL
	@ 005, 130 SAY "Data Fim "      SIZE 40, 030 PIXEL
	@ 030, 010 SAY "Valor Inicial " SIZE 50, 030 PIXEL
	@ 030, 080 SAY "Tipo Cto."      SIZE 40, 030 PIXEL
	@ 030, 110 SAY "Descrição"      SIZE 40, 030 PIXEL


	@ 015, 010 MSGET cContrato SIZE 60 , 08 when .f. OF oDlgGrp PIXEL
	@ 015, 080 MSGET dDataini  SIZE 40 , 08 when .f. OF oDlgGrp PIXEL
	@ 015, 130 MSGET dDatafim  SIZE 40 , 08 when .f. OF oDlgGrp PIXEL
	@ 040, 010 MSGET nValini   SIZE 60 , 08 when .f. OF oDlgGrp PIXEL
	@ 040, 080 MSGET cTpcto    SIZE 20 , 08 when .f. OF oDlgGrp PIXEL
	@ 040, 110 MSGET cDescto   SIZE 120, 08 when .f. OF oDlgGrp PIXEL

	@ 006, (nJanLarg/2-001)-(0052*01) BUTTON oBtnFech PROMPT "Fechar" SIZE 055, 018 OF oDlgGrp ACTION (oDlgGrp:End()) FONT oFontBtn PIXEL

	oPanGrid := tPanel():New(060, 006, "", oDlgGrp, , , , RGB(000,000,000), RGB(254,254,254), (nJanLarg/2 - 13),     (nJanAltu/2 - 60))
	oGetGrid := FWBrowse():New()
	oGetGrid:DisableFilter()
	oGetGrid:DisableConfig()
	oGetGrid:DisableReport()
	oGetGrid:DisableSeek()
	oGetGrid:DisableSaveConfig()
	oGetGrid:SetFontBrowse(oFontBtn)
	oGetGrid:SetAlias(cAliasTab)
	oGetGrid:SetDataTable()
	oGetGrid:SetInsert(.F.)
	oGetGrid:SetDelete(.F., { || .F. })
	oGetGrid:lHeaderClick := .F.
	oGetGrid:SetColumns(aColunas)
	oGetGrid:SetOwner(oPanGrid)
	oGetGrid:Activate()
	ACTIVATE MsDialog oDlgGrp CENTERED

	oTempTable:Delete()

	RestArea(aArea)
Return

Static Function fMontaHead()
	Local nAtual
	Local aHeadAux := {}

	//Adicionando colunas
	//[1] - Campo da Temporaria
	//[2] - Titulo
	//[3] - Tipo
	//[4] - Tamanho
	//[5] - Decimais
	//[6] - Máscara
	aadd(aHeadAux, {"CODIGO", "Código", "C", TamSX3( 'CNN_USRCOD' )[01], 0, ""})
	aadd(aHeadAux, {"NOME"  , "Nome"  , "C", 30  , 0, ""})
	aadd(aHeadAux, {"EMAIL" , "e-Mail", "C", 30  , 0, ""})
	

	For nAtual := 1 To Len(aHeadAux)
		oColumn := FWBrwColumn():New()
		oColumn:SetData(&("{|| " + cAliasTab + "->" + aHeadAux[nAtual][1] +"}"))
		oColumn:SetTitle(aHeadAux[nAtual][2])
		oColumn:SetType(aHeadAux[nAtual][3])
		oColumn:SetSize(aHeadAux[nAtual][4])
		oColumn:SetDecimal(aHeadAux[nAtual][5])
		oColumn:SetPicture(aHeadAux[nAtual][6])
		aAdd(aColunas, oColumn)
	Next
Return

Static Function fMontDados(oSay, nQtdProg, nQtdAtend,cC5NUM)
	Local aArea := GetArea()
	Local cQry  := ""
	Local nAtual := 0
	Local nTotal := 0

	aColsGrid := {}

	oSay:SetText("Montando a consulta")
	cQry := " SELECT DISTINCT "                                           		+ CRLF
	cQry += "    CN.CNN_USRCOD, "                                               + CRLF
	cQry += "    US.USR_NOME, "                                                 + CRLF
	cQry += "    US.USR_EMAIL"													+ CRLF
	cQry += " FROM " + RetSQLName( "CNN" ) + " CN "                            	+ CRLF
	cQry += "   INNER JOIN  SYS_USR US ON"	 						   		    + CRLF
	cQry += " 		CN.CNN_FILIAL = '" + XFILIAL("CNN") + "' AND"	            + CRLF
	cQry += "  		CN.CNN_USRCOD = US.USR_ID  AND"                             + CRLF
	cQry += " 		CN.D_E_L_E_T_ = US.D_E_L_E_T_ " 				            + CRLF
	cQry += " WHERE "                                                  			+ CRLF
	cQry += "   CN.D_E_L_E_T_ = ' ' AND"                                  		+ CRLF
	cQry += "   CN.CNN_TRACOD IN ('001','041') AND"                        		+ CRLF
	cQry += "   CN.CNN_CONTRA = '" + cContrato + "'"                   			+ CRLF

	oSay:SetText("Executando a consulta")
	PLSQuery(cQry, "QRY_TMP")

	If ! QRY_TMP->(EoF())

		DbSelectArea("QRY_TMP")
		Count To nTotal
		QRY_TMP->(DbGoTop())
		While ! QRY_TMP->(EoF())
			nAtual++
			oSay:SetText("Adicionando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

			RecLock(cAliasTab, .T.)
			(cAliasTab)->CODIGO := QRY_TMP->CNN_USRCOD
			(cAliasTab)->NOME   := QRY_TMP->USR_NOME
			(cAliasTab)->EMAIL  := QRY_TMP->USR_EMAIL
			(cAliasTab)->(MsUnlock())

			QRY_TMP->(DbSkip())
		EndDo

	EndIf
	QRY_TMP->(DbCloseArea())
	(cAliasTab)->(DbGoTop())

	RestArea(aArea)
Return

