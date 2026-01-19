#Include "Protheus.ch"

//Cadastro de amarração de Fabricante X Cilindrada X Modelo

User Function C2FATA05()

	Private cCadastro := "Cadastro de Fabricante X Cilindrada X Modelo"
	Private aRotina := {}
	Private aDados := {}
	Private aCabec := {}
	Private lTroca := .F.

	C2MENUDEF()

	DbSelectArea("Z04")
	DbGoTop()

	MBrowse(,,,,"Z04")

Return

//Inclusão de vários itens
User Function FATA05IN()

	Local cPerg := "C2FATA05"
	Local aSize := MsAdvSize()
	Local nOpct := 0
	Local aTamGet := {60,11}
	Local oImgMark
	Local oImgDMark
	Local nX
	
	C2SX1PERG(cPerg)

	If Pergunte(cPerg)
	
//		If Empty(MV_PAR04) .Or. Empty(MV_PAR05) //Caso o ano de fabricação esteja em branco, não deixa passar
//			MsgStop("Você deve informar o ano de fabricação!")
//			U_C2FATA05()
//			Return
//		EndIf

		C2DADOS()
		
		If Len(aDados) == 0
			MsgInfo("Não foram encontrados dados com os parâmetros informados.")
			U_FATA05IN()
			Return
		EndIf

		DEFINE MSDIALOG oDlg TITLE "Cadastro de Fabricante X Cilindrada X Modelo" From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
	
			AADD(aCabec, "")
			AADD(aCabec, "Código")
			AADD(aCabec, "Descrição")

			//Panel TOP
			oPanelTop := tPanel():Create(oDlg,0,0,,,,,,,100,75)
			oPanelTop:Align := CONTROL_ALIGN_TOP

			@ 10, 10 SAY "Fabricante:" PIXEL OF oPanelTop
			@ 20, 10 MSGET MV_PAR01 OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
			
			@ 10, 100 SAY "Cilindrada:" PIXEL OF oPanelTop
			@ 20, 100 MSGET MV_PAR02 OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
			
			@ 10, 190 SAY "Modelo:" PIXEL OF oPanelTop
			@ 20, 190 MSGET MV_PAR03 OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
			
//			@ 40, 10 SAY "Ano Fabricação Inicio:" PIXEL OF oPanelTop
//			@ 50, 10 MSGET MV_PAR04 OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
//			
//			@ 40, 100 SAY "Ano Fabricação Fim:" PIXEL OF oPanelTop
//			@ 50, 100 MSGET MV_PAR05 OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
			
			oImgMark 	:= LoadBitmap(GetResources(),'LBTIK')
			oImgDMark	:= LoadBitmap(GetResources(),'LBNO')
			
			oBrowse:= TCBROWSE():New(1,1,1,1,,aCabec,{},oDlg,,,,,{||},,oDlg:oFont,,,,,.F.,,.T.,,.F.)
			oBrowse:align := CONTROL_ALIGN_ALLCLIENT
			
			oBrowse:SetArray(aDados)
			oBrowse:lAdjustColSize 	:= .T.
			oBrowse:bLDblClick		:= {|nRow, nCol| aDados[oBrowse:nAt,01] := !aDados[oBrowse:nAt,01] }
			oBrowse:bChange			:= {||SetFocus(oBrowse:hWnd)} 
			oBrowse:bHeaderClick	:= {|nRow, nCol| If(nCol == 1,(lTroca := !lTroca, AEval(aDados, {|arr| arr[1] := lTroca}),oBrowse:Refresh()),Nil) }
			oBrowse:bLine 			:= {||{ If(aDados[oBrowse:nAt,01],oImgMark,oImgDMark),;
												aDados[oBrowse:nAt,02],;
												aDados[oBrowse:nAt,03]}}
	
		

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpct := 1,oDlg:End()},{|| nOpct := 2, oDlg:End()})

		If nOpct == 1

			For nX := 1 To Len(aDados)

				If !aDados[nX][1]
					Loop
				EndIf

				//Adiciona amarração
				RecLock("Z04", .T.)
					Z04->Z04_FILIAL := xFilial("Z04")
					Z04->Z04_CODIGO := aDados[nX][2]
				MsUnlock()

			Next nX

		EndIf

	EndIf

Return

//Gera os códigos 
Static Function C2DADOS()

	Local cFabric := MV_PAR01
	Local cCilind := MV_PAR02
	Local cModelo := MV_PAR03
//	Local cAnoIni := MV_PAR04
//	Local cAnoFim := MV_PAR05
	Local cFabDesc:= ""
	Local aModelos := {}
	Local aCilind := {}
	Local nX := 0
	Local nJ := 0
	Local nK := 0

	aDados := {}

	cFabDesc := AllTrim(Posicione("Z01",1,xFilial("Z01")+cFabric,"Z01_DESCRI"))

	If Empty(cCilind)

		DbSelectArea("Z02")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("Z02"))

		While Z02->(!EoF()) .And. Z02->Z02_FILIAL == xFilial("Z02")

			AADD(aCilind, {Z02->Z02_CODIGO, AllTrim(Z02->Z02_DESCRI)})

			Z02->(DbSkip())
		EndDo	

	Else
		AADD(aCilind, {cCilind, AllTrim(Posicione("Z02",1,xFilial("Z02")+cCilind,"Z02_DESCRI"))})
	EndIf

	If Empty(cModelo)

		DbSelectArea("Z03")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("Z03"))

		While Z03->(!EoF()) .And. Z03->Z03_FILIAL == xFilial("Z03")

			AADD(aModelos, {Z03->Z03_CODIGO, AllTrim(Z03->Z03_DESCRI)})

			Z03->(DbSkip())
		EndDo

	Else
		AADD(aModelos, {cModelo, AllTrim(Posicione("Z03",1,xFilial("Z03")+cCilind,"Z03_DESCRI"))})
	EndIf
	
//	DbSelectArea("SX5")
//	DbGoTop()
//	DbSeek(xFilial("SX5")+"ZO"+cAnoIni)
//	
//	While SX5->(!EoF()) ;
//		.And. SX5->X5_FILIAL == xFilial("SX5") ;
//			.And. SX5->X5_TABELA == "ZO" ;
//				.And. SX5->X5_CHAVE <= cAnoFim
//
//		AADD(aAnos, {AllTrim(SX5->X5_CHAVE) + AllTrim(SX5->X5_CHAVE), AllTrim(SX5->X5_CHAVE) + "/" + AllTrim(SX5->X5_CHAVE)})
//
//		If cValToChar(Val(SX5->X5_CHAVE) + 1) <= cAnoFim
//			AADD(aAnos, {AllTrim(SX5->X5_CHAVE) + cValToChar(Val(SX5->X5_CHAVE) + 1), AllTrim(SX5->X5_CHAVE) + "/" + cValToChar(Val(SX5->X5_CHAVE) + 1)})
//		EndIf
//		
//		SX5->(DbSkip())
//
//	EndDo

	For nX := 1 To Len(aCilind)

		For nJ := 1 To Len(aModelos)

//			For nK := 1 To Len(aAnos)

			//Verifica a existência do registro
			DbSelectArea("Z04")
			DbSetOrder(1)
			DbGoTop()

			If !DbSeek(xFilial("Z04")+cFabric + aCilind[nX][1] + aModelos[nJ][1])

				AADD(aDados, {.T., ; //Selecionada no browse
							cFabric + aCilind[nX][1] + aModelos[nJ][1],; //Codigo
							cFabDesc + " " + aCilind[nX][2] + " " + aModelos[nJ][2]}) //Descrição

			EndIf
				
//			Next nK
		
		Next nJ

	Next nX

Return

//Define as rotinas nas opções
Static Function C2MENUDEF()

	AADD(aRotina, {"Pesquisar"	, "AxPesqui", 0, 1 })
	AADD(aRotina, {"Visualizar"	, "AxVisual", 0, 2 })
	AADD(aRotina, {"Incluir"	, "U_FATA05IN", 0, 3 })
	//AADD(aRotina, {"Alterar"	, "AxAltera", 0, 4 })
	AADD(aRotina, {"Excluir"	, "AxDeleta", 0, 5 })

Return

//Parametros da rotina
Static Function C2SX1PERG(cPerg)

	PutSx1(cPerg,"01","Fabricante"			,"","","MV_CH1","C",2,0,0,"C","NaoVazio()"	,"Z01"	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"02","Cilindrada"			,"","","MV_CH2","C",4,0,0,"C",""			,"Z02"	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"03","Modelo"				,"","","MV_CH3","C",4,0,0,"C",""			,"Z03"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
//	PutSx1(cPerg,"04","Fabricação Inicio"	,"","","MV_CH4","C",4,0,0,"C","NaoVazio()"	,"ZO"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})
//	PutSx1(cPerg,"05","Fabricação Fim"		,"","","MV_CH5","C",4,0,0,"C","NaoVazio()"	,"ZO"	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})

Return

//Revisão 000 - FABRICIO E. RECHE - 11/09/2013 - 'Criação'
