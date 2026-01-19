#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  DV_SZI  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Mai/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Bonificacoes por grupo                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function DV_SZI()

	Private cZIPOT  := ""

	SetPrvt("CCADASTRO,AROTINA,")
	ChkFile("ZZP")

	aCores    := {}
	cCadastro := "Bonificacoes p/Grupo QTDE"

	aRotina := {{ "Pesquisar"    , "AxPesqui"   , 0, 1} ,;
	{ "Visualizar"   , "AxVisual"   , 0, 2} ,;
	{ "Incluir"      , "U_SZIInclui", 0, 3} ,;
	{ "Alterar"      , "U_SZIAltera", 0, 4} ,;
	{ "Excluir"      , "U_SZIExclui", 0, 5}}

	aZZP	:= {{ "ZZP" , "U_DV_ZZP()" , "Itens Venda"}} //20170915 - Inclusão de nova função, array em outras ações para chamar MsGetNewDados

	MBrowse( 06, 01, 22, 75,"SZI",,,,,,,)

Return

//Incluir função para fazer validação do axIncluir e AxAltera
User Function SZIInclui()

	//nOpca := AxInclui("SZI",SZI->(Recno()), 3,,,, "U_SZPTUDOOK()", .F.,,aZZP,,,,.T.,,,,,)
	nOpca := AxInclui("SZI",SZI->(Recno()), 3,,,, "U_SZITUDOOK()", .F.,,aZZP,,,,.T.,,,,,)		
Return nOpca

User Function SZIAltera()

	//AxAltera(cAlias,nReg,nOpc,aAcho,aCpos,nColMens,cMensagem,cTudoOk,cTransact,cFunc, aButtons, aParam, aAuto, lVirtual, lMaximized, cTela,lPanelFin,oFather,aDim,uArea)

	nOpca := AxAltera("SZI",SZI->(Recno()),4,,,,,"U_SZITUDOOK()",,,aZZP,,,,.T.,,,,,)

Return nOpca

//20170915 - Tratamento para exclusão dos itens de venda na tabela ZZP vinculado a bonificação
User Function SZIExclui()

	nOpca := AxDeleta("SZI",SZI->(Recno()),5)
	
	DbSelectArea("ZZP")
	DbSetOrder(1)
	If DbSeek(xFilial("ZZP")+SZI->ZI_CODIGO)
		Do While !("ZZP")->(Eof()) .AND. ZZP->ZZP_CODIGO == SZI->ZI_CODIGO
			RecLock("ZZP")
			dbDelete()
			MsUnLock()
			dbSkip()
		EndDo
	EndIf

	

Return nOpca

//valida campos 
User Function SZITUDOOK()
	//20170921 - Valida se existem registros na tabela ZZP antes de gravar
	Local _lRet := .F.

	DbSelectArea("ZZP")
	DbSetOrder(1)
	If DbSeek(xFilial("ZZP")+M->ZI_CODIGO)
		_lRet := .T.
	Else
		MsgAlert("Informações sobre os itens de venda devem ser adicionadas a bonificação","Itens Venda")
	EndIf

Return _lret



//consulta no campo ZI_POTENCI
User Function DWCONPOT()

	Local i := 0

	Private nTam      := 0
	Private aCat      := {}
	Private MvRet     := Alltrim(ReadVar())
	Private MvPar     := ""
	Private cTitulo   := ""
	Private MvParDef  := ""

	#IFDEF WINDOWS
	oWnd := GetWndDefault()
	#ENDIF


	//Tratamento para carregar variaveis da lista de opcoes
	nTam:=1
	cTitulo := "Informe o Potencial"
	MvParDef := '54321' // cada campo // P=Platinum;G=Gold;S=Silver;B=Bronze                                                                                             
	/*20170926 - Antes alteração novo potencial
	aAdd(aCat,'P - Platinum')
	aAdd(aCat,'G - Gold')
	aAdd(aCat,'S - Silver')
	aAdd(aCat,'B - Bronze')
	*/
	aAdd(aCat,'5 - 5 Estrelas')
	aAdd(aCat,'4 - 4 Estrelas')
	aAdd(aCat,'3 - 3 Estrelas')
	aAdd(aCat,'2 - 2 Estrelas')
	aAdd(aCat,'1 - 1 Estrelas')
	MvPar:= PadR(AllTrim(StrTran(&MvRet,";","")),Len(aCat))
	&MvRet:= PadR(AllTrim(StrTran(&MvRet,";","")),Len(aCat))

	//Executa funcao que monta tela de opcoes
	f_Opcoes(@MvPar,cTitulo,aCat,MvParDef,12,49,.F.,nTam)

	//Tratamento para separar retorno com barra "/"
	&MvRet := ""
	For i:=1 to Len(MvPar)
		If !(SubStr(MvPar,i,1) $ " |*")
			&MvRet  += SubStr(MvPar,i,1) + ";"
		EndIf
	Next	

	//Trata para tirar o ultimo caracter
	&MvRet := SubStr(&MvRet,1,Len(&MvRet)-1)

	//Guarda numa variavel private o retorno da função
	cZIPOT:= &MvRet

Return(.T.)
//20170915 - Criação da opção Itens Venda no menu Outras Ações dentro da inclusão / alteração / exclusão
User Function DV_ZZP() 
	Local aAlter	:= {"ZZP_CODPRO","ZZP_QTDVEN", "ZZP_VLRVEN", "ZZP_OBRIGA","ZZP_DESCRI","ZZP_TIPO"} 
	Local aCampos	:= {"ZZP_CODPRO","ZZP_QTDVEN", "ZZP_VLRVEN", "ZZP_OBRIGA","ZZP_DESCRI","ZZP_TIPO"} // Campos que serão exibidos na tela
	Local nOpc		:= GD_INSERT+GD_DELETE+GD_UPDATE
		
	
	Local lZZP		:= .F.
	
	Private oLista                   //Declarando o objeto do browser
	Private nCols		:= 0
	Private aHead		:= {}         //Variavel que montará o aHeader do grid
	Private aCol		:= {}
	
	//Carrega a estrutura do aHeader
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aCampos)
		If SX3->(DbSeek(aCampos[nX]))
			If X3_BROWSE == "S"
				Aadd(aHead,{ AllTrim(X3Titulo()),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE ,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3 		,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO})
			EndIf
		EndIf
	Next

	//Carregar dos dados
	DbSelectArea("ZZP")
	DbSetOrder(1)
	If DbSeek(xFilial("ZZP")+M->ZI_CODIGO)
		lZZP := .T.
		Do While !("ZZP")->(Eof()) .AND. ZZP->ZZP_CODIGO == M->ZI_CODIGO
			AADD (aCol, Array (len(aHead) + 1))
			nCols++
			For i := 1 to len(aHead)
				aCol[nCols,i] := Fieldget(Fieldpos(aHead[i,2]))
			Next i
			aCol [nCols, (len(aHead) + 1)] := .F.  // Linha nao deletada
			DbSelectArea("ZZP")
			DbSkip()
		EndDo
	Else

		//Gera Acos
		aCol := aClone(CargaACol())


	EndIf

	If !Empty(Len(aCol))
		DEFINE MSDIALOG oDlg TITLE "Itens Venda" FROM 387, 336  TO 628, 1039  PIXEL
		//Monta o browser com inclusão, remoção e atualização
		oLista := MsNewGetDados():New( 000, 000, 100, 349, nOpc, "AllwaysTrue", "AllwaysTrue", "AllwaysTrue", aAlter, , 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHead, aCol)

		//Botões
		//busca novamente a lista de acordo com a definição da ação
		oBtConf := TButton():New( 102,209,"Atualizar",oDlg,{|| AtuAcols(@oLista) },037,012,,,,.T.,,'',,,,.F. )
		oBtConf := TButton():New( 102,253,"Confirmar",oDlg,{|| lRet := .T. , oDlg:End()},037,012,,,,.T.,,'',,,,.F. )
		oBtCanc := TButton():New( 102,297,"Cancelar" ,oDlg,{|| lRet := .F., oDlg:End()} ,037,012,,,,.T.,,'',,,,.F. )

		//Alinho o grid para ocupar todo o meu formulário
		//oLista:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		//Ao abrir a janela o cursor está posicionado no meu objeto
		oLista:oBrowse:SetFocus()

		//EnchoiceBar(oDlg, {|| oDlg:End() }, {|| oDlg:End() })

		ACTIVATE MSDIALOG oDlg CENTERED

		aCols1	:= aClone(oLista:aCols)

		If lRet
			If lZZP
				DbSelectArea("ZZP")
				DbSetOrder(1)
				If DbSeek(xFilial("ZZP")+M->ZI_CODIGO)
					lZZP := .T.
					Do While !("ZZP")->(Eof()) .AND. ZZP->ZZP_CODIGO == M->ZI_CODIGO
						Reclock("ZZP")
						ZZP->(DbDelete())
						MsUnlock()
						DbSelectArea("ZZP")
						DbSkip()
					EndDo
			 	Endif
			 	
				/*For i := 1 To Len(aCols1)
				 	
				 	
				 	if aCols1[i][len(aCols1[i])]
				 	//Remove os itens existentes e 
						RecLock("ZZP",.F.)
						ZZP->ZZP_FILIAL := xFilial("ZZP")
						ZZP->ZZP_CODPRO	:= aCols1[i,1]	
						ZZP->ZZP_TIPO	:= aCols1[i,2]
						ZZP->ZZP_QTDVEN	:= aCols1[i,3]
						ZZP->ZZP_VLRVEN	:= aCols1[i,4]
						ZZP->ZZP_CODIGO	:= M->ZI_CODIGO	
						ZZP->ZZP_OBRIGA	:= aCols1[i,5]		
						MsUnlock("ZZP")
					Endif
				Next i*/
			EndIf
			For i := 1 To Len(aCols1) 
				if !aCols1[i][len(aCols1[i])]
					RecLock("ZZP",.T.)
					ZZP->ZZP_FILIAL := xFilial("ZZP")
					ZZP->ZZP_CODPRO	:= aCols1[i,1]
					ZZP->ZZP_DESCRI	:= posicione("SB1",1,xFilial("SB1") + aCols1[i,1],"B1_DESC")
					ZZP->ZZP_TIPO	:= aCols1[i,6] //aCols1[i,2]
					ZZP->ZZP_QTDVEN	:= aCols1[i,2]
					ZZP->ZZP_VLRVEN	:= aCols1[i,3]
					ZZP->ZZP_CODIGO	:= M->ZI_CODIGO	
					ZZP->ZZP_OBRIGA	:= aCols1[i,4]				 //aCols1[i,4]

					MsUnlock("ZZP")
				Endif
			Next i
		EndIf
	EndIf
Return


Static Function CargaACol()

	Local aCol := {}
	Local aAux	 	:= {}         //Variável que receberá os dados
	Local nCols := 0
	
	If (M->ZI_QTDMIX > 0 .AND. M->ZI_QTDLAN > 0 .AND. M->ZI_QTDFLEX)
		AADD(aCol,{"","M",M->ZI_QTDMIX	,0,"",.F.})
		AADD(aCol,{"","L",M->ZI_QTDLAN	,0,"",.F.})
		AADD(aCol,{"","O",M->ZI_QTDFLEX	,0,"",.F.})
	Else
		_sQuery := "SELECT B1_COD, 1 QTDVEN , 0 VLRVEN, 'N' OBRIGA, B1_DESC,  ' ' TIPO  "
		_sQuery += "FROM " + RetSqlName("SB1") + " SB1 "
		_sQuery += "WHERE SB1.D_E_L_E_T_ = ' ' "

		If !Empty(M->ZI_SUBGRP)
			_sQuery += " AND SB1.B1_SUBGPO = '"+M->ZI_SUBGRP +"'"
		Endif

		If !Empty(M->ZI_GRUPO)
			_sQuery += " AND SB1.B1_GRUPO = '"+M->ZI_GRUPO +"'"
		Endif

		If !Empty(M->ZI_PRODVEN)
			_sQuery += " AND SB1.B1_COD = '"+M->ZI_PRODVEN +"'"
		Endif

		If !Empty(M->ZI_PVENESP)
			_sQuery += "AND SB1.B1_COD IN "+formatIN(alltrim(M->ZI_PVENESP),";")+" "
		Endif

		If (Empty(M->ZI_SUBGRP) .AND. Empty(M->ZI_GRUPO) .AND. Empty(M->ZI_PRODVEN) .AND. Empty(M->ZI_PVENESP))
			AADD(aCol,{"","",0,0,"",.F.})
		Else
			aAux = U_Qry2Array (_sQuery)
			For x := 1 to len(aAux)
				AADD (aCol, Array (len(aHead) + 1))
				nCols++
				For i := 1 to len(aHead)
					aCol[nCols,i] := aAux[nCols,i]
				Next i
				aCol [nCols, (len(aHead) + 1)] := .F.  // Linha nao deletada
			Next x
		EndIf
	Endif

Return aCol



Static Function AtuAcols(oLista)
	

	oLista:aCols := aClone(CargaACol())
		
	oLista:oBrowse:Refresh()
	
	oLista:Refresh()

Return

User Function DWCANAL()

	Local i := 0

	Private nTam      := 0
	Private aCat      := {}
	Private MvRet     := Alltrim(ReadVar())
	Private MvPar     := ""
	Private cTitulo   := ""
	Private MvParDef  := ""

	#IFDEF WINDOWS
	oWnd := GetWndDefault()
	#ENDIF


	//Tratamento para carregar variaveis da lista de opcoes
	nTam:=1
	cTitulo := "Informe o Canal"
	MvParDef := "54321"//'PHB6B4B3B2' // cada campo // P=Platinum;G=Gold;S=Silver;B=Bronze                                                                                             
	/*20170926 - Antes alteração novo potencial
	aAdd(aCat,'P - Platinum')
	aAdd(aCat,'G - Gold')
	aAdd(aCat,'S - Silver')
	aAdd(aCat,'B - Bronze')
	*/
	aAdd(aCat,'5 - PH - AUTO SERVICO HPF')
	aAdd(aCat,'4 - B6 - BI MOBILE')
	aAdd(aCat,'3 - B4 - BI FOOD SERVICE')
	aAdd(aCat,'2 - B3 - BI PEQUENO VAREJO')
	aAdd(aCat,'1 - B2 - BI AUTO SERVICO')
	MvPar:= "         " //PadR(AllTrim(StrTran(&MvRet,";","")),Len(aCat))
	&MvRet:= "         " //PadR(AllTrim(StrTran(&MvRet,";","")),Len(aCat))

	//Executa funcao que monta tela de opcoes
	f_Opcoes(@MvPar,cTitulo,aCat,MvParDef,12,49,.F.,nTam)

	//Tratamento para separar retorno com barra "/"
	&MvRet := ""
	For i:=1 to Len(MvPar)
		If !(SubStr(MvPar,i,1) $ " |*")
			&MvRet  += SubStr(acat[i],5,2) + ";" // SubStr(MvPar,i,2) + ";" //parei aqui 4 , 2
		EndIf
	Next	

	//Trata para tirar o ultimo caracter
	//&MvRet := SubStr(&MvRet,1,Len(&MvRet)-1)

	//Guarda numa variavel private o retorno da função
	cZIPOT:= &MvRet

Return(.T.)
