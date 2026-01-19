#Include "Protheus.ch"

//Tela principal do reprocesso
User Function VED10A02()

	Local oDlg, oPanel, oMark, cArq
	Local nOpct 	:= 2
	Local nX		:= 0
	Local aStruct	:= {}
	Local aCpoBro	:= {}
	Local cPict	:= ""
	Local aReproc := {}

	Private lInverte	:= .F.
	Private cMark		:= GetMark()

	VEDSQL("TRB")

	DbSelectArea("TRB")

	aStruct := DbStruct()

	For nX := 1 To Len(aStruct)

		//Procura a Picture caso seja um alias
		//cPict := IIF(aStruct[nX][1] $ "D3" ,PesqPict("SD3", aStruct[nX][1]), "")
		cPict := IIF(aStruct[nX][1] $ "H6" ,PesqPict("SH6", aStruct[nX][1]), "")
		cPict := IIF(aStruct[nX][1] $ "B1" ,PesqPict("SB1", aStruct[nX][1]), "")
		cPict := IIF(aStruct[nX][1] $ "C2" ,PesqPict("SC2", aStruct[nX][1]), "")

		AADD(aCpoBro, { aStruct[nX][1],Nil,RetTitle(aStruct[nX][1]),cPict })

	Next nX

	cArq:=CriaTrab(aStruct,.T.)

	DbUseArea(.T.,,carq,"TTRB")

	aReproc := VEDBUSCA()

	While TRB->(!EoF())

		//Caso o apontamento já tenha uma OP de reprocesso criada
		If aScan(aReproc, AllTrim(TRB->H6_OP)) > 0
			TRB->(DbSKip())
			Loop
		EndIf

		DbSelectArea("TTRB")
		RecLock("TTRB",.T.)

			For nX := 1 To Len(aStruct)

				&("TTRB->" + aStruct[nX][1]) := &("TRB->" + aStruct[nX][1])

			Next nX

		TTRB->(MsunLock())

		TRB->(DbSKip())
	EndDo

	CLOSEAREA("TRB")

	DbSelectArea("TTRB")
	DbGoTop()

	DEFINE MSDIALOG oDlg TITLE "Registro de Ordem de Produção de Reprocesso" From 9,0 To 25,75 OF oMainWnd

		oPanel:= tPanel():New(01,01,"",oDlg,,,,,,,100)
		oPanel:Align:= CONTROL_ALIGN_TOP

		TButton():Create(oPanel,05,60,"Reprocesso",{||VEDREPRO()},50,25,,,,.T.)
			TSay():Create(oPanel,{||"Gera as Ordens de Produção de Reprocesso, baseado nos itens selecionados na seleção abaixo."},15,115)

		TButton():Create(oPanel,35,60,"Fechamento",{||VEDFECREP()},50,25,,,,.T.)
			TSay():Create(oPanel,{||"Efetua o fechamento das Ordens de Produção de Reprocesso."},45,115)

		//TButton():Create(oPanel,35,60,"Fechamento",{||VEDFECHA()},50,25,,,,.T.)
		//	TSay():Create(oPanel,{||"Efetua o fechamento das Ordens de Produção originais das Ordens de Produção de Reprocesso."},45,115)

		TButton():Create(oPanel,65,60,"Relatório"	,{||VEDRELAT()},50,25,,,,.T.)
			TSay():Create(oPanel,{||"Relatório de Ordens de Produção de Reprocesso."},75,115)

		oMark:= MsSelect():New("TTRB","TRB_OK","",aCpoBro,@lInverte,@cMark,{17,1,150,400},,,oDlg)
		oMark:bMark := {|| Disp(@oMark)}
		oMark:oBrowse:Align:= CONTROL_ALIGN_ALLCLIENT


	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| nOpct := 1,oDlg:End()},{|| nOpct := 2, oDlg:End()}), oMark:oBrowse:GoTop())

	CLOSEAREA("TTRB")

Return

Static Function VEDREPRO()

	Local aSD3 		:= {}
	Local aMata650 	:= {}
	Local nPos 		:= 0
	Local nQtde 	:= 0
	Local cUm 		:= ""
	Local cProd 	:= ""
	Local cOporig 	:= ""
	Local cMotivo 	:= ""

	Private lMsErroAuto := .F.

	DbSelectArea("TTRB")
	DbGoTop()

	While TTRB->(!EoF())

		If Marked("TRB_OK")

			nPos := aScan(aSD3, {|arr| arr[1] == TTRB->H6_OP})

			If nPos == 0
				AADD(aSD3, {TTRB->H6_OP, TTRB->H6_QTDEREP, TTRB->H6_PRODUTO, TTRB->H6_MOTIREP, TTRB->C2_ROTEIRO, TTRB->C2_LOCAL, TTRB->H6_OPERAC})
			Else
				aSD3[nPos][2] += TTRB->H6_QTDEREP
			EndIf

		EndIf

		TTRB->(DbSkip())

	EndDo

	TTRB->(DbGoTop())

	If Len(aSD3) == 0
		MsgStop("Você deve selecionar pelo menos um apontamento!")
		Return
	EndIf

	If MsgYesNo("Serão criadas " + cValToChar(Len(aSD3)) + " Ordens de Produção de Reprocessos... Continuar?")

		Processa( {|| VEDAUTO(aSD3) },"Gerando Ordens de Produção de Reprocesso")

	EndIf

Return

Static Function VEDAUTO(aSD3)

	Local nX 	:= 0
	Local nQtde 	:= 0
	Local lUlt	:= .T.
	Local cLocal1	:= SuperGetMv("VM_LOCREP",.F.,"")
	Local cLocal 	:= ""
	Local cMotivo	:= ""
	Local cProd 	:= ""
	Local cOporig	:= ""
	Local cUm 	:= ""
	Local cOper	:= ""

	//Parametro em branco, deve ser preenchido
	If Empty(cLocal1)
		ShowHelpDlg ( "VM_LOCREP", {"Parâmetro do armazém VM_LOCREP não está configurado"}, 5, {"Acesse o configurador e ajuste o parâmetro com o armazem utilizado para Reprocesso"}, 5 )
		Return
	EndIf

	For nX := 1 To Len(aSD3)

		cOp 		:= StrZero(Val(GetSxeNum("SC2", "C2_NUM")) + 1, TamSx3("C2_NUM")[1])
		cItem	:= StrZero(1, Tamsx3("C2_ITEM")[1])
		cSequen	:= StrZero(1, Tamsx3("C2_SEQUEN")[1])
		cOperac	:= aSD3[nX][7]
		cLocal 	:= aSD3[nX][6]
		cOper	:= aSD3[nX][5]
		cMotivo 	:= aSD3[nX][4]
		cProd 	:= aSD3[nX][3]
		nQtde 	:= aSD3[nX][2]
		cOporig 	:= aSD3[nX][1]
		cUm 		:= Posicione("SB1",1,xFilial("SB1")+cProd, "B1_UM")

		//Sem rotina automatica para não ter problemas de ajustes de empenho e saldo
		RecLock("SC2", .T.)

			SC2->C2_FILIAL	:= xFilial("SC2")
			SC2->C2_NUM 		:= cOP
			SC2->C2_ITEM		:= cItem
			SC2->C2_SEQUEN	:= cSequen
			SC2->C2_PRODUTO	:= cProd
			SC2->C2_LOCAL 	:= "QR"//cLocal
			SC2->C2_UM		:= cUm
			SC2->C2_QUANT		:= nQtde
			SC2->C2_DATPRI	:= dDataBase
			SC2->C2_DATPRF	:= dDataBase
			SC2->C2_EMISSAO	:= dDataBase
			SC2->C2_TPOP		:= "F" //Firme
			SC2->C2_ROTEIRO	:= cOper
			//SC2->C2_OPERAC	:= cOperac

			SC2->C2_TIPOOP	:= "R" //Reprocesso
			SC2->C2_OPORIG	:= cOpOrig
			SC2->C2_MOTIRET	:= cMotivo

		MsUnlock()

		ConfirmSX8()

		DbSelectArea("SG2")
		DbSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
		DbGoTop()
		DbSeek(xFilial("SG2")+cProd)

		While SG2->(!EoF()) .And. SG2->G2_FILIAL == xFilial("SG2") .And. SG2->G2_PRODUTO == cProd

			//Verifica se é a última operação
			lUlt := cOperac >= SG2->G2_OPERAC

			SG2->(Dbskip())

		EndDo

		Processa( {|| VEDREQUI(cProd, cLocal1, nQtde, cOP+cItem+cSequen, .T.) }, "")

		If lUlt
			Processa( {|| VEDREQUI(cProd, cLocal , nQtde, cOP+cItem+cSequen, .F.) }, "")
		EndIf

	Next nX

	MsgInfo("Processo finalizado!")

	DbSelectArea("TTRB")
	DbGoTOp()

	While TTRB->(!EoF())

		If Marked("TRB_OK")
			RecLock("TTRB", .F.)
				DbDelete()
			MsUnlock()
		EndIf

		TTRB->(DBSkip())
	EndDo

	DbGoTOp()

Return

Static Function VEDFECREP()

	Local oDlg
	Local nOpct := 2
	Local cOp := Space(TamSx3("D3_OP")[1])
	Local dData := dDataBase

	DEFINE MSDIALOG oDlg TITLE "Fechamento das Ordens de Produção Reprocesso" From 9,0 To 25,75 OF oMainWnd

		@ 10,010 Say		Padc("Esta rotina serve para fechar as Ordens de Produção de Reprocesso"	, 150)	PIXEL OF oDlg
		@ 20,010 Say		Padc("Baseada nos parâmetros indicados para o fechamento"					, 150)	PIXEL OF oDlg

		@ 45,080 Say		"Ordem de Produção"	PIXEL OF oDlg
		@ 55,080 MSGet	cOp					PIXEL OF oDlg F3 "SC2" HasButton SIZE 80,11

		@ 70,080 Say		"Data de Encerramento"	PIXEL OF oDlg
		@ 85,080 MSGet	dData				PIXEL OF oDlg HasButton SIZE 80,11

		@ 70,180 Button	"Ok" 		Size 35,11 Action(nOpct := 1, oDlg:End()) PIXEL OF oDlg
		@ 85,180 Button	"Cancelar"	Size 35,11 Action(nOpct := 2, oDlg:End()) PIXEL OF oDlg

	ACTIVATE MSDIALOG oDlg

	If nOpct != 2

		Processa( {|| FECHAOP(cOp, dData) },"Efetuando fechamento das OPs originais...")

		MsgInfo("Processo finalizado")

	EndIf

Return

Static Function FECHAOP(cOp, dData)

	Local aAreaSC2 := SC2->(GetArea())
	Local cLocal := ""
	Local lUlt := .F.
	Local cLocPad := ""
	Local cProd := ""
	Local cOperac := ""
	Local cLocalT := GetMv("VM_LOCRET") //Local padrão de retrabalho
	Local cLocalR := GetMv("VM_LOCREP") //Local padrão de reprocesso

	If Empty(cOP)
		ShowHelpDlg ("Ordem de Produção", {"Ordem de produção em branco"}, 5, {"Digite alguma informação no campo!"}, 5 )
		VEDFECREP()
		Return
	EndIf

	If Empty(dData)
		ShowHelpDlg ("Data de Fechamento", {"Data de Fechamento em branco"}, 5, {"Digite alguma informação no campo!"}, 5 )
		VEDFECREP()
		Return
	EndIf

	DbSelectArea("SC2")
	DbSetOrder(1)
	DbGoTop()

	If DbSeek(xFilial("SC2")+cOp)

		If SC2->C2_TIPOOP == "R"
			cLocal := cLocalR
		ElseIf SC2->C2_TIPOOP == "T"
			cLocal := cLocalT
		Else
			ShowHelpDlg ("Ordem de Produção", {"OP não é de retrabalho e nem de reprocesso"}, 5, {"Esta rotina é apenas para OP's de reprocesso ou retrabalho"}, 5 )
			RestArea(aAreaSC2)
			VEDFECREP()
			Return
		EndIf

		If !Empty(cLocal)
			RecLock("SC2",.F.)
				SC2->C2_DATRF := dData
			MsUnlock()

			cProd := SC2->C2_PRODUTO
			cOperac := SC2->C2_ROTEIRO
			cLocPad := Posicione("SB1",1,xFilial("SB1")+cProd,"B1_LOCPAD")

			//Finaliza os apontamentos na SH6
			VEDFECSH6()

			DbSelectArea("SG2")
			DbSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
			DbGoTop()
			DbSeek(xFilial("SG2")+cProd)

			While SG2->(!EoF()) .And. SG2->G2_FILIAL == xFilial("SG2") .And. SG2->G2_PRODUTO == cProd

				//Verifica se é a última operação
				lUlt := cOperac >= SG2->G2_OPERAC

				SG2->(Dbskip())

			EndDo

			//Se for de reprocesso e última operação, deverá requisitar no armazem de reprocesso
			//e devolve para o armazem padrão
			If cLocal == cLocalR //.And. lUlt

				If lUlt
					VEDREQUI(SC2->C2_PRODUTO, cLocal, SC2->C2_QUANT, SC2->(C2_NUM + C2_ITEM + C2_SEQUEN), .F.)
					VEDREQUI(SC2->C2_PRODUTO, cLocPad, SC2->C2_QUANT, SC2->(C2_NUM + C2_ITEM + C2_SEQUEN), .T.)
				EndIf

			EndIf

			If cLocalT == cLocal

				//VEDREQUIT(SC2->C2_PRODUTO, cLocPad, 0, SC2->(C2_NUM + C2_ITEM + C2_SEQUEN), .T.)
				//VEDREQUI2(SC2->C2_PRODUTO, cLocPad, SC2->C2_QUANT, SC2->(C2_NUM + C2_ITEM + C2_SEQUEN), .T.)

			EndIf

			//Remover as movimentações do armazem QR
			//VEDFECQR(SC2->C2_PRODUTO)
			DbSelectArea("SB2")
			DbSetOrder(1)//B2_FILIAL+B2_COD+B2_LOCAL
			DbGoTop()
			
			If DbSeek(xFilial("SB2")+SC2->C2_PRODUTO+"QR")
			
				RecLock("SB2", .F.)
					SB2->B2_SALPEDI := 0
				MsUnlock()
			
			EndIf

		Else
			MsgStop("A Ordem de Produção selecionada deve ser de Reprocesso/Retrabalho!")
		EndIf

	EndIf

	RestArea(aAreaSC2)

Return

Static Function VEDFECQR(cProduto)

	Local nCusto := 0
	Local nQuant := 0
	Local cDoc := ""
	Local cUm := ""
	Local cCodigoTM := SuperGetMv("VM_MOVQR",.F.,"")
	Local cLocal := "QR"
	Local _aCab1 := {}
	Local _aItem := {}
	Local _aTotItem := {}

	Local aAreaSB2 := SB2->(GetArea())

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVQR", {"Parâmetro do movimento de requisição de ajuste do armazem QR não configurado"}, 5, {"Configure o parâmetro VM_MOVQR com o movimento de requisição para correção do armazem QR"}, 5 )
		Return
	EndIf

	lMsErroAuto := .F.

	DbSelectArea("SB2")
	DbSetOrder(1)//B2_FILIAL+B2_COD+B2_LOCAL
	DbGoTop()

	If DbSeek(xFilial("SB2")+cProduto+cLocal)

		cUm    := Posicione("SB1",1,xFilial("SB1")+cProduto, "B1_UM")
		cDoc   := CriaVar('D3_DOC')
		nCusto := SB2->B2_VATU1
		nQuant := SB2->B2_QATU

		_aCab1 := {{"D3_DOC",cDoc,NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

		AADD(_aItem, {"D3_COD" 		,cProduto			,NIL})
		AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
		AADD(_aItem, {"D3_LOCAL" 	,cLocal 			,NIL})
		AADD(_aItem, {"D3_QUANT" 	,nQuant				,NIL})
		AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
		//AADD(_aItem, {"D3_CUSTO1"	,nCusto				,NIL})

		AADD(_aTotItem,_aItem)

		If nQuant > 0 //.Or. nCusto > 0
			MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_aTotItem,3) //Inclusao
		EndIf

		If lMsErroAuto

			AutoGrLog(Replicate("-",80))
			AutoGrLog("Erro no fechamento das movimentações QR.")
			AutoGrLog("Documento: " + cDoc)
			AutoGrLog("Armazem: " + cLocal)
			AutoGrLog("Movimento: " + cCodigoTM)
			AutoGrLog("Produto: " + cProduto)
			AutoGrLog(Replicate("-",80))

			Mostraerro()
			DisarmTransaction()

		EndIf

	EndIf

	RestArea(aAreaSB2)

Return

Static Function VEDREQUI2(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 		:= {}
	Local _aItem 		:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local cDoc		:= ""
	Local nCusto	:= 0
	Local cPar		:= IIF(lAjust, "VM_MOVREP1", "VM_MOVREP")
	Local cTipoPar	:= IIF(lAjust, "Devolução", "Requisição")
	Local cCodigoTM	:= SuperGetMv("VM_MOVRET3",.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVRET3", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVRET3 com o movimento de requisição para reprocesso"}, 5 )
		Return
	EndIf

	//Verifica se já existe o armazem destino em questão
	DbSelectArea("SB2")
	DbGoTop()
	DbSetOrder(1) //B2_FILIAL+B2_COD+B2_LOCAL

	If !DbSeek(xFilial("SB2")+cCodProd+cLocal)

		//Se não existir cria o armazem

		Processa( {|| GERASALDO(cCodProd, cLocal, @lRetorno) }, "Gerando saldos atuais para o armazem " + cLocal)

		If !lRetorno
			Return
		EndIf

	EndIf

	cDoc	:= CriaVar('D3_DOC')
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := VEDCUSTO(cOp)

	_aCab1 := {{"D3_DOC",cDoc,NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 			,NIL})
	AADD(_aItem, {"D3_QUANT" 	,0					,NIL}) //Não é para passar a quantidade, apenas o custo!
	AADD(_aItem, {"D3_OPRET"	,cOp				,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp				,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_CUSTO1"	,nCusto				,NIL})

	AADD(_aTotItem,_aItem)

	If nCusto > 0
		MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao
	EndIf

	If lMsErroAuto

		AutoGrLog(Replicate("-",80))
		AutoGrLog("Erro na transferência do reprocesso (VM_MOVRET3).")
		AutoGrLog("Documento: " + cDoc)
		AutoGrLog("Armazem: " + cLocal)
		AutoGrLog("Movimento: " + cCodigoTM)
		AutoGrLog("Produto: " + cCodProd)
		AutoGrLog(Replicate("-",80))

		Mostraerro()
		DisarmTransaction()

	EndIf

Return

Static Function VEDREQUIT(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 	:= {}
	Local _aItem 	:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local cLocPad 	:= ""
	Local cDoc		:= ""
	Local nCusto	:= 0
	Local cCodigoTM	:= SuperGetMv("VM_MOVRET3",.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVRET3", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVREP com o movimento de requisição para reprocesso"}, 5 )
		Return
	EndIf

	//Verifica se já existe o armazem destino em questão
	DbSelectArea("SB2")
	DbGoTop()
	DbSetOrder(1) //B2_FILIAL+B2_COD+B2_LOCAL

	If !DbSeek(xFilial("SB2")+cCodProd+cLocal)

		//Se não existir cria o armazem

		Processa( {|| GERASALDO(cCodProd, cLocal, @lRetorno) }, "Gerando saldos atuais para o armazem " + cLocal)

		If !lRetorno
			Return
		EndIf

	EndIf

	cDoc	:= CriaVar('D3_DOC')
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := VEDCUSTO(cOp)

	_aCab1 := {{"D3_DOC",cDoc,NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 			,NIL})
	AADD(_aItem, {"D3_QUANT" 	,0					,NIL}) //Não é para passar a quantidade, apenas o custo!
	AADD(_aItem, {"D3_OPRET"	,cOp				,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp				,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_CUSTO1"	,nCusto				,NIL})

	AADD(_aTotItem,_aItem)

	If nCusto > 0
		MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao
	EndIf

	If lMsErroAuto

		AutoGrLog(Replicate("-",80))
		AutoGrLog("Erro na transferência do retrabalho (VM_MOVRET3).")
		AutoGrLog("Documento: " + cDoc)
		AutoGrLog("Armazem: " + cLocal)
		AutoGrLog("Movimento: " + cCodigoTM)
		AutoGrLog("Produto: " + cCodProd)
		AutoGrLog(Replicate("-",80))

		Mostraerro()
		DisarmTransaction()

	EndIf

Return

Static Function VEDFECSH6()

	Local cQuery := ""

	cQuery += "Update " + RetSqlName("SH6") + " "
	cQuery += "Set H6_PT = 'T' "
	cQuery += "Where H6_IDENT = ( "
	cQuery += "Select Top(1) H6_IDENT "
	cQuery += "From " + RetSqlName("SH6") + " "
	cQuery += "Where D_E_L_E_T_ = '' "
	cQuery += "And H6_FILIAL = '" + xFilial("SH6") + "' "
	cQuery += "And H6_OP = '" + SC2->(C2_OPORIG) + "' "
	cQuery += "And H6_PRODUTO = '" + SC2->C2_PRODUTO + "' "
	cQuery += "And H6_QTDEREP > 0 "
	cQuery += "Order By H6_OPERAC Desc)"

	If (TCSQLExec(cQuery) < 0)
	    MsgStop("TCSQLError() " + TCSQLError())
	EndIf

Return

Static Function VEDFECHA()

	Local oDlg
	Local nOpct := 2
	Local cPerg := "VDFECHA"

	VEDSX1(cPerg)

	DEFINE MSDIALOG oDlg TITLE "Fechamento das Ordens de Produção Originais" From 9,0 To 25,75 OF oMainWnd

		@ 10,010 Say		Padc("Esta rotina serve para criar os apontamentos das Ordens de Produção"	, 150)	PIXEL OF oDlg
		@ 20,010 Say		Padc("Que possuem Ordens de Produção de Reprocesso finalizadas"			, 150)	PIXEL OF oDlg
		@ 30,010 Say		Padc("Baseada nos parâmetros indicados para o fechamento"					, 150)	PIXEL OF oDlg
		@ 70,100 Button	"Parâmetros"	Size 35,11 Action(Pergunte(cPerg)) 		PIXEL OF oDlg
		@ 70,140 Button	"Ok" 		Size 35,11 Action(nOpct := 1, oDlg:End()) PIXEL OF oDlg
		@ 70,180 Button	"Cancelar"	Size 35,11 Action(nOpct := 2, oDlg:End()) PIXEL OF oDlg

	ACTIVATE MSDIALOG oDlg

	If nOpct != 2

		Processa( {|| FECHAMENTO() },"Efetuando fechamento das OPs originais...")

	EndIf

Return

Static Function FECHAMENTO()

	Local cQuery 	:= ""
	Local nRegs 	:= 0
	Local cLocal 	:= SuperGetMv("VM_LOCREP",.F.,"")

	//Parametro em branco, deve ser preenchido
	If Empty(cLocal)
		ShowHelpDlg ( "VM_LOCREP", {"Parâmetro do armazém VM_LOCREP não está configurado"}, 5, {"Acesse o configurador e ajuste o parâmetro com o armazem utilizado para Reprocesso"}, 5 )
		Return
	EndIf

	cQuery += "Select C2_OPORIG, C2_QUANT, C2_PRODUTO, C2_LOCAL "
	cQuery += "From " + RetSqlName("SC2") + " SC2 "
	cQuery += "Where SC2.D_E_L_E_T_ = '' And C2_OPORIG <> '' "
	cQuery += "And C2_NUM + C2_ITEM + C2_SEQUEN >= '" + MV_PAR01 + "' "
	cQuery += "And C2_NUM + C2_ITEM + C2_SEQUEN <= '" + MV_PAR02 + "' "
	cQuery += "And C2_EMISSAO >= '" + DtoS(MV_PAR03) + "' "
	cQuery += "And C2_EMISSAO <= '" + DtoS(MV_PAR04) + "' "
	cQuery += "Order By C2_OPORIG"

	cQuery := ChangeQuery(cQuery)

	//Verifica se já existe
	If Select("TRB") > 0
		DbSelectArea("TRB")
		CloseArea("TRB")
	EndIf

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TRB",.T.,.F.)

	nRegs := TRB->(RecCount())

	If nRegs == 0
		MsgInfo("Não foram encontrados registros com os parâmetros informados!")
		Return
	EndIf

	ProcRegua(nRegs)

	While(TRB->(!EoF()))

		IncProc("Gerando requisições para o armazem: " + cLocal)

		VEDREQUI(TRB->C2_PRODUTO, cLocal, TRB->C2_QUANT, TRB->C2_OPORIG, .F.)

		TRB->(DbSkip())

	EndDo

	//Fecha a tabela
	CloseArea("TRB")

	MsgInfo("Processo finalizado!")

Return

Static Function VEDREQUI(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 		:= {}
	Local _aItem 		:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local nCusto		:= 0
	Local cLocPad	:= ""
	Local cPar		:= IIF(lAjust, "VM_MOVREP1", "VM_MOVREP")
	Local cTipoPar	:= IIF(lAjust, "Devolução", "Requisição")
	Local cCodigoTM	:= SuperGetMv(cPar,.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( cPar, {"Parâmetro do movimento de " + cTipoPar + " de reprocesso não configurado"}, 5, {"Configure o parâmetro " + cPar + " com o movimento de " + cTipoPar + " para reprocesso"}, 5 )
		Return
	EndIf

	//Verifica se já existe o armazem destino em questão
	DbSelectArea("SB2")
	DbGoTop()
	DbSetOrder(1) //B2_FILIAL+B2_COD+B2_LOCAL

	If !DbSeek(xFilial("SB2")+cCodProd+cLocal)

		//Se não existir cria o armazem

		Processa( {|| GERASALDO(cCodProd, cLocal, @lRetorno) }, "Gerando saldos atuais para o armazem " + cLocal)

		If !lRetorno
			Return
		EndIf

	EndIf

	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := Posicione("SB2",1,xFilial("SB2")+cCodProd+cLocPad, "B2_CM1") * nQtde

	_aCab1 := { {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd	,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 		,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 	,NIL})
	AADD(_aItem, {"D3_QUANT" 	,nQtde		,NIL})
	AADD(_aItem, {"D3_QUANT2" 	,nQtde		,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp		,NIL})
	AADD(_aItem, {"D3_OPRET"	,cOp		,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})

	If lAjust
		AADD(_aItem, {"D3_CUSTO1",nCusto,NIL})
	EndIf

	AADD(_aItem, {"D3_DOC",space(TamSx3('D3_DOC')[1]),NIL})

	AADD(_atotitem,_aitem)

	MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao

	If lMsErroAuto

		Mostraerro()
		DisarmTransaction()

	EndIf

Return

Static Function VEDSX1(cPerg)

	PutSx1(cPerg,"01","Da OP:"		,"","","mv_ch1","C",13,0,0,"G","","SC2"	,"","","mv_par01","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"02","Ate OP:"	,"","","mv_ch2","C",13,0,0,"G","","SC2"	,"","","mv_par02","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"03","Da Data:"	,"","","mv_ch3","D",08,0,0,"G","",""   	,"","","mv_par03","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"04","Ate Data:"	,"","","mv_ch4","D",08,0,0,"G","",""	,"","","mv_par04","","","","","","","","","","","","","","","","")

Return

Static Function GERASALDO(cProduto, cLocal, lRetorno)

	Local PARAMIXB1 := {}

	Private lMsErroAuto := .F.

	Begin Transaction

		AADD(PARAMIXB1,{"B9_COD"	,cProduto,})
		AADD(PARAMIXB1,{"B9_LOCAL"	,cLocal	,})
		AADD(PARAMIXB1,{"B9_QINI"	,0		,})

		MSExecAuto({|x,y| MATA220(x,y)},PARAMIXB1,3)

		If lMsErroAuto
			lRetorno := .F.
			MostraErro()
		EndIf

	End Transaction

Return

Static Function VEDRELAT()
	U_VED10R02() //Chama a rotina de relatório
Return

Static Function VEDSQL(cAlias)

	Local cQuery := ""

	cQuery += "Select Distinct '  ' TRB_OK, H6_OP, H6_QTDEREP, H6_PRODUTO, H6_OPERAC, B1_DESC, H6_MOTIREP, C2_ROTEIRO, C2_LOCAL From "
	cQuery += RetSqlName("SH6") + " SH6 "
	cQuery += "Inner Join " + RetSqlName("SB1") + " SB1 "
	cQuery += "On B1_COD = H6_PRODUTO And B1_FILIAL = '" + xFilial("SB1") + "' And SB1.D_E_L_E_T_ = '' "
	cQuery += "Inner Join " + RetSqlName("SC2") + " SC2 "
	cQuery += "On (C2_NUM + C2_ITEM + C2_SEQUEN) = H6_OP And C2_OPORIG = '' And C2_DATRF = '' "
	cQuery += "And SC2.D_E_L_E_T_ = '' And C2_FILIAL = '" + xFilial("SC2") + "' "
	cQuery += "Where SH6.D_E_L_E_T_ = '' And H6_FILIAL = '" + xFilial("SH6") + "' "
	cQuery += "And H6_QTDEREP > 0 "

	cQuery := ChangeQuery(cQuery)

	//Verifica se já existe alias aberto
	CLOSEAREA(cAlias)

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAlias,.T.,.F.)

Return

Static Function CLOSEAREA(cAlias)

	If Select(cAlias) > 0
		DbSelectArea(cAlias)
		DbCloseArea()
	EndIf

Return

//Funcao executada ao Marcar/Desmarcar um registro.
Static Function Disp(oMark)

	RecLock("TTRB",.F.)

		If Marked("TRB_OK")
			TTRB->TRB_OK 		:= cMark
			//TTRB->H6_MOTIREP	:= GETMOTIVO()
		Else
			TTRB->TRB_OK := ""
		EndIf


	MsUnlock()

	oMark:oBrowse:Refresh()

Return

Static Function GETMOTIVO()

	Local cMotivo := TTRB->H6_MOTIREP
	Local oDlg

	DEFINE MSDIALOG oDlg TITLE "Motivo" FROM 0,0 TO 90,200 PIXEL

		@ 02,010 Say	"Motivo do Reprocesso:"	PIXEL OF oDlg
		@ 10,010 MSGet	cMotivo 	Size Len(cMotivo)*2,09 			PIXEL OF oDlg
		@ 30,035 Button	"Ok" 	Size 30,11 Action(oDlg:End()) 	PIXEL OF oDlg

	ACTIVATE MSDIALOG oDlg CENTERED

	If Empty(cMotivo)
		ShowHelpDlg ( "Motivo", {"Motivo de reprocesso em branco"}, 5, {"Digite um motivo pelo reprocesso deste apontamento"}, 5 )
		cMotivo := GETMOTIVO()
	EndIf

Return cMotivo

Static Function VEDBUSCA(cOP, cOperac)

	Local aArea := GetArea()
	Local cQuery := ""
	Local cAlias := "_T_R_B_"
	Local aRet := {}

	//cQuery += "Select top(1) C2_OPORIG From " + RetSqlName("SC2") + " SC2 "
	//cQuery += "Inner Join " + RetSqlName("SH6") + " SH6 "
	//cQuery += "On H6_OP = C2_NUM+C2_ITEM+C2_SEQUEN "
	//cQuery += "Where C2_OPORIG = '" + cOp
	//cQuery += "' And H6_FILIAL = '" + xFilial("SH6") + "' And H6_OPERAC = '" + cOperac + "' "
	//cQuery += "And SH6.D_E_L_E_T_ = '' "
	//cQuery += "And SC2.D_E_L_E_T_ = '' And C2_FILIAL = '" + xFilial("SC2") + "' "
	//cQuery += "And C2_LOCAL <> 'QR' "

	cQuery += "Select Distinct C2_OPORIG From " + RetSqlName("SC2") + " SC2 "
	cQuery += "Where C2_OPORIG <> '' "
	cQuery += "And SC2.D_E_L_E_T_ = '' "
	cQuery += "And C2_FILIAL = '" + xFilial("SC2") + "' "
	//cQuery += "And C2_DATRF = '' "
	cQuery += "And C2_TIPOOP = 'R' "

	cQuery := ChangeQuery(cQuery)

	//Verifica se já existe
	If Select(cAlias) > 0
		DbSelectArea(cAlias)
		CloseArea(cAlias)
	EndIf

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAlias,.T.,.F.)

	//Caso tenha dado algum retorno é porque achou
	While(cAlias)->(!EoF())

		AADD(aRet, AllTrim((cAlias)->C2_OPORIG))

		(cAlias)->(DbSkip())
	EndDo

	DbSelectArea(cAlias)
	CloseArea(cAlias)

	RestArea(aArea)

Return aRet

Static Function VEDCUSTO(cOp)

	Local nCusto := 0
	Local cAlias := GetNextAlias()
	Local cQuery := ""

	cQuery += "Select * From " + RetSqlName("SD3") + " SD3 "
	cQuery += "Where SD3.D_E_L_E_T_ = '' And D3_FILIAL = '" + xFilial("SD3") + "' "
	cQuery += "And D3_ESTORNO = '' And D3_OP = '" + cOp + "' "
	cQuery += "And Left(D3_CF,2) = 'RE' " //Apenas requisições

	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAlias,.T.,.F.)

	TCSetField(cAlias, "D3_CUSTO1", "N", TamSx3("D3_CUSTO1")[1], TamSx3("D3_CUSTO1")[2])

	While (cAlias)->(!EoF())

		nCusto += (cAlias)->D3_CUSTO1

	    (cAlias)->(DbSkip())

	EndDo

	If Select(cAlias) > 0
		DbSelectArea(cAlias)
		DbCloseArea()
	EndIf

Return nCusto

//Revisão 000 - FABRICIO E. RECHE
//Revisão 001 - FABRICIO E. RECHE 'Adicionada função para fechamento dos apontamentos que estão parciais (VEDFECSH6)'
//Revisão 002 - FABRICIO E. RECHE - 15/05/2013 'Adicionado calculo de custo através da função VEDCUSTO'
//Revisão 003 - FABRICIO E. RECHE - 17/05/2013 'Adicionado parametro VM_MOVQR para requisição de acerto do armazem QR'
//Revisão 004 - FABRICIO E. RECHE - 11/06/2013 'Removido a função de acerto do armazem QR para ficar nas movimentações'
//Revisão 005 - FABRICIO E. RECHE - 13/06/2013 'Acerto da função MsSelect'
//Revisão 006 - FABRICIO E. RECHE - 18/06/2013 'Acerto de movimentação de devolução (estava no reprocesso, mas deveria estar no retrabalho)'