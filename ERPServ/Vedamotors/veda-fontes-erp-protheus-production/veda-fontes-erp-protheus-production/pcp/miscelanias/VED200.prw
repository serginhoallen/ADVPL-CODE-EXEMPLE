#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

User Function VED200()
	************************
	Local cKey 		:= CriaVar("F1_CHVNFE",.F.)
	Local cCodCond  := CriaVar("F1_COND",.F.)
	Local cTesSvc 	:= CriaVar("D1_TES",.F.)
	Local cTesMat 	:= CriaVar("D1_TES",.F.)
	
	oDlgx := MSDialog():New(180,200,430,550,OemToAnsi("Beneficiamento"),,,.F.,,,,,,.T.,,,.F.)
	oDlgx:lEscClose  := .T.
	
	TGet():New( 10,010,bSetGet(cKey),oDlgx,150,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cKey,,,,, , ,"Chave NF",1 )
	oGetTes := TGet():New( 30,010,bSetGet(cTesSvc),oDlgx,10,009,"@!",,0,,,.T.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cTesSvc,,,,, , ,"Tes Serviço",1 )
	oGetTes:cF3 := "SF4"

	oGetTesMat := TGet():New( 50,010,bSetGet(cTesMat),oDlgx,10,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cTesMat,,,,, , ,"Tes Material",1 )
	oGetTesMat:cF3 := "SF4"

	oGetCond := TGet():New( 70,010,bSetGet(cCodCond),oDlgx,10,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cCodCond,,,,, , ,"Cond. Pgto.",1 )
	oGetCond:cF3 := "SE4"
	
	TButton():New(100,100,"Continuar",oDlgx,{|| fLoad(cKey, cTesSvc, cTesMat, cCodCond) },60,17,,,,.T.)
		
	Activate MSDialog oDlgx On Init (oDlgx) Centered
Return

Static Function fLoad(cKey, cTesSvc, cTesMat, cCodCond)
	********************************************************************
	Local cCodProd
	Local i     		:= 0
	Local nPTerc		:= 0
	Local lRet 			:= .T.
	Local lMsgSA5 		:= .F.	
	Local lTemSA5 		:= .F.
	Local aProdxForn	:= {}
	Local aSTProc  		:= {} //Saldo em terceiro por produto	
	
	Local cTesServ		:= cTesSvc
	Local cTesRet		:= cTesMat
	
	Private lValid		:= .T.
	Private aColsServ	:= {}
	Private aColsMerc	:= {}
	Private aColsIts	:= {} //Pedidos de compras selecionados
	Private aColsNfs	:= {} //Notas de remessas selecionadas
	Private aDadosTmp	:= {}
	Private aTFolder 	:= { 'Serviços', 'Materiais' }
	Private cMensagem   := ""
	Private cNumNf    	:= CriaVar("F1_DOC",.F.)
	Private cSerieNf 	:= CriaVar("F1_SERIE",.F.)
	Private cFornece  	:= CriaVar("F1_FORNECE",.F.)
	Private cLojaF 	  	:= CriaVar("F1_LOJA",.F.)
	Private cCondPgto	:= cCodCond
	Private cChave		:= cKey
	Private oTFolder
	Private oT1BrwIt
	Private oT1BrwM
	Private oDlgBen
	
	if(Empty(trim(cChave)))
		MsgInfo("Favor informe a chave da nota!")
		Return .F.
	endIf

	ZF1->(dbSetOrder(4)) //ZF1_FILIAL+ZF1_CHVNFE
	If !ZF1->(dbSeek(xFilial("ZF1")+cChave))
		MsgInfo("Chave não encontrada!")
		Return .F.
	EndIf

	aTFolder := { 'Serviços', 'Materiais' }
	SF1->(dbSetOrder(8)) //F1_FILIAL+F1_CHVNFE
	If !SF1->(dbSeek(xFilial("SF1")+cChave))
		cNumNf    := ZF1->ZF1_DOC
		cSerieNf  := ZF1->ZF1_SERIE
		cFornece  := ZF1->ZF1_FORNEC
		cLojaF	  := ZF1->ZF1_LOJA
		aColsServ := {}
		aColsMerc := {}
		ZD1->(dbSetOrder(1)) //ZD1_FILIAL+ZD1_FORNECE+ZD1_LOJA+ZF1_CGCFOR+ZD1_dOC+ZD1_SERIE+ZD1_ITEM
		SB1->(DbSetOrder(1))
		
		If ZD1->(dbSeek(xFilial("ZD1")+ZF1->ZF1_FORNEC+ZF1->ZF1_LOJA+ZF1->ZF1_CGCFOR+ZF1->ZF1_DOC+ZF1->ZF1_SERIE))
			While ZD1->(!Eof()) .And. ZD1->(ZD1_FILIAL+ZD1_FORNEC+ZD1_LOJA+ZD1_CGCDES+ZD1_DOC+ZD1_SERIE) == ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCFOR+ZF1_DOC+ZF1_SERIE)
				if AllTrim(ZF1->ZF1_CGCFOR) == AllTrim(SM0->M0_CGC) //Se for nota de formulario proprio
					cCodProd := ZD1->ZD1_COD
					if (lTemSA5)
						lTemSA5 := .T.
					endif
				Else
					lTemSA5 := .F.
					cCodProd := Space(TamSx3("B1_COD")[1])
					SA5->(DbSetOrder(14))
					if SA5->(dbSeek(xFilial("SA5") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA + ZD1->ZD1_COD))
						cCodProd := SA5->A5_PRODUTO
						lTemSA5 := .T.
					Else
						lMsgSA5 := .T.
						aadd(aProdxForn,{CriaVar("B1_COD",.F.), ZD1->ZD1_COD, ZD1->ZD1_DESCOD, .F.})
					Endif
				Endif

				nSldTerc := 0

				if SB1->(dbSeek(xFilial("SB1") + cCodProd))
					if SB1->B1_TIPO <> 'BN' .and. SB1->B1_TIPO <> 'MO' .and. !('-SE'$SB1->B1_COD)
						aadd(aColsMerc,{cCodProd, ZD1->ZD1_DESCOD, ZD1->ZD1_QUANT, 0, cTesRet, ZD1->ZD1_VUNIT, ZD1->ZD1_TOTAL, ZD1->(RECNO()), ZD1->ZD1_ITEM, 0, .F. })
					Endif
					
					if (SB1->B1_TIPO = 'BN' .or. SB1->B1_TIPO = 'MO') .or. ('-SE'$SB1->B1_COD) 
						aadd(aColsServ,{cCodProd, ZD1->ZD1_DESCOD, ZD1->ZD1_QUANT, cTesServ, ZD1->ZD1_VUNIT, ZD1->ZD1_TOTAL, ZD1->ZD1_OP, ZD1->(RECNO()), ZD1->ZD1_ITEM, 0, .F. })
						aadd(aTFolder, "OP " + cValToChar(Len(aColsServ)))
					endif
				elseif (!lMsgSA5)
					Alert("Produto/Serviço: "+Alltrim(cCodProd)+" não cadastrado " )
					Return .F.
				endIf
				ZD1->(dbSkip())
			EndDo
			
			If lMsgSA5
				nOpcAmarr := Aviso("Atenção","Existem produtos sem amarração Produto x Fornecedor!",{"Cadastrar Amarração"})
				if nOpcAmarr == 1
					if (!U_fA5PrdF())
						Return .F.
					else 
						return .F.//fLoad(cKey)
					Endif
				else
					return .F.
				Endif
			Endif
		Else
			MsgInfo("Itens da nota não encontrados. Tente novamente!")
			Return .F.
		Endif
	Else
		MsgInfo("Nota de Serviço/Produto já lançada!")
		Return .F.
	Endif
	
	oMainWnd:ReadClientCoords()
	oDlgBen := MSDialog():New(oMainWnd:nTop,oMainWnd:nLeft,oMainWnd:nBottom,oMainWnd:nRight,OemToAnsi("Beneficiamento"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgBen:lMaximized := .T.
	
	oPnlMain := TFolder():New(0,0,aTFolder,,oDlgBen,,,,,,40,40)
	oPnlMain:Align := CONTROL_ALIGN_ALLCLIENT

	oTFolder := TFolder():New(001,01,aTFolder,,oPnlMain,,,,,,40,40)
	oTFolder:Align := CONTROL_ALIGN_ALLCLIENT
	
	//Dados da aba de serviços
	oT1Cli := tPanel():New(0,0,"",oTFolder:aDialogs[1],,,,,,40,40)
	oT1Cli:Align := CONTROL_ALIGN_ALLCLIENT

	oT1PnlIt:= tPanel():New(0,0,"",oT1Cli,,,,,,100,100)
	oT1PnlIt:Align := CONTROL_ALIGN_ALLCLIENT

	oT1BrwIt := MsNewGetDados():New(000,000,182,248,GD_INSERT+GD_DELETE+GD_UPDATE,,,,,,,,,,oT1PnlIt,fHeaderS(),aColsServ)
	oT1BrwIt:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT	
	oT1BrwIt:oBrowse:BLDBLCLICK :=  {|| IIF(fEditPc(), fGetPC(), oT1BrwIt:EditCell()) }
	
	//Dados da Aba de materiais
	oT1Mat := tPanel():New(0,0,"",oTFolder:aDialogs[2],,,,,,10,10)
	oT1Mat:Align := CONTROL_ALIGN_ALLCLIENT

	oT1Mat2:= tPanel():New(0,0,"",oT1Mat,,,,,,100,100)
	oT1Mat2:Align := CONTROL_ALIGN_ALLCLIENT
	
	oT1BrwM := MsNewGetDados():New(000,000,182,248,GD_INSERT+GD_DELETE+GD_UPDATE,,,,,,,,,,oT1Mat2,fHeaderM(),aColsMerc)
	oT1BrwM:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oT1BrwM:oBrowse:aColumns[1]:bClrBack := {|| IIf(Round(oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("TMP_QTD_OPS",oT1BrwM:aHeader)],4) < Round(oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("D1_QUANT",oT1BrwM:aHeader)], 4), oT1BrwM:oBrowse:aColumns[1]:bClrBack,RGB(154,205,50))}	
	oT1BrwM:oBrowse:BLDBLCLICK :=  {|| IIF(fEditNfr(), fGetNfRem(), oT1BrwM:EditCell()) }

	ASort(aColsMerc,,,{|x,y| x[1] < y[1]})

	oT1BrwM:SetArray(aColsMerc)
	oT1BrwM:ForceRefresh()
	
	ASort(aColsServ,,,{|x,y| x[1] < y[1]})
	oT1BrwIt:SetArray(aColsServ)
	oT1BrwIt:ForceRefresh()
	
	aDadosTmp := {}
	For i := 1 to Len(aColsServ)
		if (!fSetOps(oTFolder:aDialogs[2+i], aColsServ[i][1], aColsServ[i][3], 2+i))
			return
		endif
	Next i
	
	oPnlBtMain:= tPanel():New(0,0,"",oPnlMain,,,,,,25,25)
	oPnlBtMain:Align := CONTROL_ALIGN_BOTTOM

	TButton():New(01,01,"Gerar NF",oPnlBtMain,{|| Processa( {|| fGeraNf() }, "Aguarde...", "Gerando NF...",.F.)},60,17,,,,.T.)
	
	if (!fValid())
		Activate MSDialog oDlgBen On Init (oDlgBen:End()) Centered
		return .F.
	endIf
	
	Activate MSDialog oDlgBen On Init (oDlgBen) Centered
	
Return lRet

Static Function fGeraNf()	
	Local i, j, x := 0
	Local nQtdEst, nQtdEmp, nPosicao, nPUnit := 0
	Local aColOP	  := {}
	Local aHeadOP	  := {}
	Local aCabec 	  := {}
	Local aItem		  := {}
	Local aIteMata103 := {}
	Local aSldSB6	  := {}
	Local cOp 		  := ''
	Local cMsg 		  := ''
	Local cTes 		  := ''
	Local cProdu	  := ''
	Local cQuery	  := ''
	Local cNomArq	  := ''
	Local nQtdReg	  := 0
	Local y
	if Len(aColsIts) <= 0
		for i := 1 to Len(oT1BrwIt:aCols) //aServicos
			cServico := oT1BrwIt:aCols[i][gdFieldPos("D1_COD", fHeaderS())]
			nQtdServ := oT1BrwIt:aCols[i][gdFieldPos("D1_QUANT", fHeaderS())]
			nRecZD1	 := oT1BrwIt:aCols[i][gdFieldPos("TR_RECNO", fHeaderS())]
			nPUnit 	 := oT1BrwIt:aCols[i][gdFieldPos("D1_VUNIT", fHeaderS())]
			
			//NUM, ITEM, PRODUTO, QUANTIDADE, QUJE, SALDO, RECNO, RecnoZd1, UNITARIO
			aadd(aColsIts,{'', '', cServico, nQtdServ, nQtdServ, 0, 0, nRecZD1, nPUnit, '', 0, .F.})
		next i

		if Len(aColsIts) <= 0
			Aviso("Atenção","Pedido de compras deve ser informado!",{"Ok"})
			return
		endIf	
	endIf
	
	if Len(aColsNfs) <= 0
		Aviso("Atenção","Nota de remessa deve ser informado!",{"Ok"})
		return	
	endIf

	Begin Transaction
	
	//VALIDAÇÔES DE MERCADORIA
	for i := 1 to Len(oT1BrwM:aCols) //Lista de Mercadorias	
		cTes 	:= oT1BrwM:aCols[i][gdFieldPos("TMP_TES", fHeaderM())]
		cProdu 	:= oT1BrwM:aCols[i][gdFieldPos("D1_COD", fHeaderM())]
		
		IncProc("Validar TES das Mercadorias...") 
		if (!fValidTes(cProdu, cTes))
			Aviso("Atenção","Produto: "+Trim(cProdu)+", Favor informar um TES que controla estoque e de poder de terceiro!",{"OK"})
			oTFolder:ShowPage(2)
			DisarmTransaction()
			return
		endif
		
		lAchou := .F.
		for x := 1 to Len(aDadosTmp) // Ops
			IncProc("Validar produtos da estrutura...") 
			if aScan(aDadosTmp[x][01]:aCols,{|x| x[gdFieldPos("D1_COD", fHeaderOp())] = cProdu}) > 0
				lAchou := .T.
				Exit
			Endif
		Next i
		
		if !lAchou
			Aviso("Atenção","Produto: "+Trim(cProdu)+", não encontrado na(s) estrutura(s)!",{"OK"})
			oTFolder:ShowPage(2)
			DisarmTransaction()
			return
		Endif
	Next i	
		
	nQtdReg := Len(oT1BrwM:aCols) + Len(aColsIts) + Len(oT1BrwM:aCols) + Len(aColsNfs) + Len(aDadosTmp)
	ProcRegua(nQtdReg)
	
	SA2->(dbSetOrder(1))
	SA2->(dbSeek(xFilial("SA2") + cFornece + cLojaF))
	
	//Serviços x Pedidos de compra 
	for i := 1 to Len(oT1BrwIt:aCols) //aServicos
		cTes 	 := oT1BrwIt:aCols[i][gdFieldPos("TMP_TES", fHeaderS())]
		cItem 	 := oT1BrwIt:aCols[i][gdFieldPos("D1_ITEM", fHeaderS())]
		cServico := oT1BrwIt:aCols[i][gdFieldPos("D1_COD", fHeaderS())]
		nQtdServ := oT1BrwIt:aCols[i][gdFieldPos("D1_QUANT", fHeaderS())]
		cOP	   	 := oT1BrwIt:aCols[i][gdFieldPos("D1_OP", fHeaderS())]
		nRecZD1	 := oT1BrwIt:aCols[i][gdFieldPos("TR_RECNO", fHeaderS())]
		
		IncProc("Processando OP") 
		if Empty(cOp)
			IncProc("Gerando OP...")
			if !fGerOP(@cOP, Replace(cServico, "-SE", "   "), nQtdServ)
				Aviso("Atenção","Produto: "+Trim(cServico)+", Ocorreu um erro ao gerar a OP!",{"Ok"})
				DisarmTransaction()				
				return		
			Else
				aColsIts[i][10] := cOP
				
				ZD1->(dbSetOrder(1)) //ZD1_FILIAL+ZD1_FORNECE+ZD1_LOJA+ZF1_CGCFOR+ZD1_dOC+ZD1_SERIE+ZD1_ITEM
				ZD1->(dbSeek(xFilial("ZD1")+Padr(cFornece,TamSx3("D1_FORNECE")[1])+Padr(cLojaF,TamSx3("D1_LOJA")[1])+SA2->A2_CGC+Padr(cNumNf,TamSx3("D1_DOC")[1])+Padr(cSerieNf,TamSx3("D1_SERIE")[1])+Padr(cItem,TamSx3("ZD1_ITEM")[1])))
				
				RecLock("ZD1", .F.)
				ZD1->ZD1_OP := cOP						
				ZD1->(MsUnLock())
			Endif
		else
			if Len(aColsIts) > 0
				aColsIts[i][10] := cOP
			endif
		endIf
		
			
		IncProc("Validando TES") 
		if (!fValidTes(cProdu, cTes))
			Aviso("Atenção","Serviço: "+Trim(cServico)+", Favor informar um TES que controla estoque!",{"OK"})
			oTFolder:ShowPage(1)
			DisarmTransaction()	
			return
		endif


		For x := 1 to Len(aColsIts) //NUM, ITEM, PRODUTO, QUANTIDADE, QUJE, SALDO, RECNO, RecnoZd1, UNITARIO
			IncProc("Processando Pedidos de compras") 
			if aColsIts[x][3] == cServico .and. nRecZD1 == aColsIts[x][8]
				if nQtdServ > 0
					if nQtdServ >= aColsIts[x][4]
						nQuant 	:= aColsIts[x][4]
						nPUnit	:= aColsIts[x][9]
						
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial("SB1") + cServico))
						
						aItem := {}
						aadd(aItem,{"D1_FILIAL" ,xFilial("SD1")  , NiL})
						aadd(aItem,{"D1_COD"	,SB1->B1_COD	 , NiL})
						aadd(aItem,{"D1_CLVL" 	,"01"  			 , ".T."})
						aadd(aItem,{"D1_UM"		,SB1->B1_UM 	 , NiL})
						aadd(aItem,{"D1_DESCPRO",SB1->B1_DESC 	 , NiL})
						aadd(aItem,{"D1_QUANT"	,nQuant 		 , NiL})
						aadd(aItem,{"D1_VUNIT"	,Round(nPUnit, TamSx3("D1_VUNIT")[2]), NiL})						
						aadd(aItem,{"D1_TOTAL"	,Round(Round(nPUnit, TamSx3("D1_VUNIT")[2]) * nQuant,TamSx3("D1_TOTAL")[2])	,NiL})
						aadd(aItem,{"D1_TES"    ,cTes	 		 , NIL})
						
						if !Empty(aColsIts[x][1])
							aadd(aItem,{"D1_PEDIDO" ,aColsIts[x][1]  , Nil})
							aadd(aItem,{"D1_ITEMPC" ,aColsIts[x][2]  , Nil})
						endIf
						
						aadd(aItem,{"D1_OP"     ,cOp 			 , Nil})
						aadd(aItem,{"D1_CLVL" 	,"01"  			 , ".T."})
						aadd(aIteMata103,aItem)
						
						nQtdServ -= aColsIts[x][4]
					Else
						nQuant := nQtdServ
						nPUnit := aColsIts[x][9]
				
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial("SB1") + cServico))
						
						aItem := {}
						aadd(aItem,{"D1_FILIAL" ,xFilial("SD1")  , NiL})
						aadd(aItem,{"D1_COD"	,SB1->B1_COD	 , NiL})			
						aadd(aItem,{"D1_CLVL" 	,"01"  			 , ".T."})
						aadd(aItem,{"D1_UM"		,SB1->B1_UM 	 , NiL})		
						aadd(aItem,{"D1_DESCPRO",SB1->B1_DESC 	 , NiL})		
						aadd(aItem,{"D1_QUANT"	,nQuant 		 , NiL})
						aadd(aItem,{"D1_VUNIT"	,Round(nPUnit, TamSx3("D1_VUNIT")[2])		,NiL})
						aadd(aItem,{"D1_TOTAL"	,Round(Round(nPUnit, TamSx3("D1_VUNIT")[2]) * nQuant,TamSx3("D1_TOTAL")[2])	,NiL})
						aadd(aItem,{"D1_TES"    ,cTes	 		 , NIL})
						
						if !Empty(aColsIts[x][1])
							aadd(aItem,{"D1_PEDIDO" ,aColsIts[x][1]  , Nil})
							aadd(aItem,{"D1_ITEMPC" ,aColsIts[x][2]  , Nil})
						endIf
						
						aadd(aItem,{"D1_OP"     ,cOp , Nil})
						aadd(aItem,{"D1_CLVL" 	,"01"  			 , ".T."})
						aadd(aIteMata103,aItem)
						nQtdServ := 0
						Exit
					Endif
				Else
					Exit
				Endif
			Endif
			
			if nQtdServ == 0
				Exit
			Endif 
		Next x		
	Next i

	if nQtdServ > 0
		Aviso("Atenção","Servico: "+Trim(cServico)+", possui quantidade usada menor que da nota!",{"OK"})
		DisarmTransaction()
		return
	Endif

	for i := 1 to Len(aDadosTmp) // Ops
		aColOP   := aDadosTmp[i][01]:aCols
		aHeadOP  := aDadosTmp[i][01]:aHeader
		cServico := aDadosTmp[i][02]
		nAba	 := aDadosTmp[i][04]
		
		IncProc("Processando dados das OPs") 
		lAchou := .F.
		for x := 1 to Len(aColOp)
			cProdu 	:= aColOp[x][gdFieldPos("D1_COD",aHeadOP)]
			nQtdEst := aColOp[x][gdFieldPos("TMP_QTD_EST",aHeadOP)]
			nQtdEmp := aColOp[x][gdFieldPos("TMP_QTD_EMP",aHeadOP)]

			lAchou := aScan(oT1BrwM:aCols,{|x| x[gdFieldPos("D1_COD", aHeadOP)] = cProdu}) > 0
			if !lAchou
				Aviso("Atenção","Componente: "+Trim(cProdu)+", consta na estrutura e não encontrado na lista de materiais!",{"OK"})
				oTFolder:ShowPage(nAba)
				DisarmTransaction()
				return
			endIf
			
			nPosicao := aScan(aColsNfs, {|xx| xx[1] == cProdu}) //Validar ITEM		
			if (nPosicao <= 0 )
				Aviso("Atenção","Produto: "+Trim(cProdu)+", Favor selecionar Nota de remessa!",{"Ok"})
				oTFolder:ShowPage(2)
				DisarmTransaction()
				return			
			endIf


			
			for y := 1 to Len(aColsNfs)//Produto, DOC, SERIE, QUANT, SALDO, RECNO, UNITARIO, IDENT, RECNOD1, Unitario Grid, cItem
				nPUnit := aColsNfs[y][10]
				cIdent := aColsNfs[y][8]
				cItem  := aColsNfs[y][11]

				IncProc("Gerando itens da NF...") 
				if aColsNfs[y][1] == cProdu
					if (alltrim(cProdu) == '20.25.23')
						conout(cProdu)
					endIf	
					if nQtdEst > 0
						if nQtdEst >= aColsNfs[y][4] .or. QtdEst >= aColsNfs[y][5]
							nQuant := aColsNfs[y][4]
						
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial("SB1") + cProdu))
							
							nPosicao := aScan(oT1BrwM:aCols, {|yy| yy[1] == cProdu}) //adicionar ITEM (ZD1)
							if (nPosicao > 0)
								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial("SB1") + cProdu))
								cTes := oT1BrwM:aCols[nPosicao][gdFieldPos("TMP_TES",fHeaderM())]
							
								nPosicao := aScan(aColsIts, {|xx| xx[3] == cServico}) //Validar ITEM
								if (nPosicao <= 0) 
									Aviso("Atenção","Serviço: "+Trim(cServico)+", Não foi encontrada a OP referente a este serviço!",{"Ok"})
									DisarmTransaction()								
									return			
								endIf
						
								SD2->(DbSetOrder(4))
								SD2->(MsSeek(xFilial("SD2") + cIdent))
								
								aItem := {}
								aadd(aItem,{"D1_FILIAL" ,xFilial("SD1")										,NIL})
								aadd(aItem,{"D1_COD"	,SB1->B1_COD										,NIL})		
								aadd(aItem,{"D1_UM"		,SB1->B1_UM      									,NiL})		
								aadd(aItem,{"D1_NFORI"	,SD2->D2_DOC										,NiL})
								aadd(aItem,{"D1_SERIORI",SD2->D2_SERIE										,NiL})
								aadd(aItem,{"D1_ITEMORI",SD2->D2_ITEM										,NiL})
								aadd(aItem,{"D1_IDENTB6",cIdent												,NiL})	
								aadd(aItem,{"D1_QUANT"	,nQuant												,NiL})
								aadd(aItem,{"D1_VUNIT"	,Round(nPUnit, TamSx3("D1_VUNIT")[2])				,NiL})	
								aadd(aItem,{"D1_TOTAL"	,Round(nPUnit * nQuant,TamSx3("D1_TOTAL")[2])		,NiL})
								aadd(aItem,{"D1_OP"     ,aColsIts[nPosicao][10]								,NiL})
								aadd(aItem,{"D1_LOCAL"	,SD2->D2_LOCAL										,NiL})
								aadd(aItem,{"D1_TES"    ,cTes												,NIL})
								aadd(aItem,{"D1_TOTAL"	,Round(nPUnit * nQuant,TamSx3("D1_TOTAL")[2])		,NiL})
								aadd(aIteMata103,aItem)
							else
								Aviso("Atenção","Produto: "+Trim(cProdu)+", Não encontrado na lista de materiais!",{"Ok"})
								oTFolder:ShowPage(2)
								DisarmTransaction()
								return			
							endif			
						
							nQtdEst -= aColsNfs[y][4]
						else
							nQuant := nQtdEst

							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial("SB1") + cProdu))
							
							nPosicao := aScan(oT1BrwM:aCols, {|xx| xx[1] == cProdu}) //Validar ITEM	
							if (nPosicao > 0)	
								cTes 	 := oT1BrwM:aCols[nPosicao][gdFieldPos("TMP_TES",fHeaderM())]
								nPosicao := aScan(aColsIts, {|xx| xx[3] == cServico}) //Validar ITEM
								if (nPosicao <= 0) 
									Aviso("Atenção","Serviço: "+Trim(cServico)+", Não foi encontrada OP referente a este serviço!",{"Ok"})
									DisarmTransaction()								
									return			
								endIf
									
								nPosicao := aScan(aColsIts, {|xx| xx[3] == cServico}) //Validar ITEM
								if (nPosicao <= 0) 
									Aviso("Atenção","Serviço: "+Trim(cServico)+", Não foi encontrada OP referente a este serviço!",{"Ok"})
									DisarmTransaction()								
									return			
								endIf
							else
								Aviso("Atenção","Produto: "+Trim(cProdu)+", Não encontrado na lista de materiais!",{"Ok"})
								oTFolder:ShowPage(2)
								DisarmTransaction()
								return			
							endif	
							
							SD2->(DbSetOrder(4))
							SD2->(MsSeek(xFilial("SD2") + cIdent))
				
							aItem := {}
							aadd(aItem,{"D1_FILIAL" ,xFilial("SD1")										,NIL})
							aadd(aItem,{"D1_COD"	,SB1->B1_COD										,NIL})			
							aadd(aItem,{"D1_UM"		,SB1->B1_UM      									,NiL})		
							aadd(aItem,{"D1_NFORI"	,SD2->D2_DOC										,NiL})
							aadd(aItem,{"D1_SERIORI",SD2->D2_SERIE										,NiL})
							aadd(aItem,{"D1_ITEMORI",SD2->D2_ITEM										,NiL})
							aadd(aItem,{"D1_IDENTB6",cIdent												,NiL})
							aadd(aItem,{"D1_QUANT"	,nQuant												,NiL})
							aadd(aItem,{"D1_VUNIT"	,Round(nPUnit, TamSx3("D1_VUNIT")[2])				,NiL})	
							aadd(aItem,{"D1_TOTAL"	,Round(nPUnit * nQuant,TamSx3("D1_TOTAL")[2])		,NiL})
							aadd(aItem,{"D1_OP"     ,aColsIts[nPosicao][10]								,NiL})
							aadd(aItem,{"D1_LOCAL"	,SD2->D2_LOCAL										,NiL})
							aadd(aItem,{"D1_TES"    ,cTes												,Nil})
							aadd(aItem,{"D1_TOTAL"	,Round(nPUnit * nQuant,TamSx3("D1_TOTAL")[2])		,NiL})
					
							aadd(aIteMata103,aItem)
							nQtdEst := 0
							Exit
						endif
					endIf				
				endIf
			Next y
		Next x
	Next i

	if nQtdEst > 0
		Aviso("Atenção","Servico: "+Trim(cServico)+", possui quantidade usada menor que da nota!",{"OK"})
		DisarmTransaction()
		return
	Endif
	
	//**** Processamento ****//

	aadd(aCabec,{"F1_FILIAL"   	,xFilial("SF1"),Nil})
	aadd(aCabec,{"F1_DOC"    	,Padr(cNumNf,TamSx3("F1_DOC")[1]),Nil})
	aadd(aCabec,{"F1_SERIE"  	,Padr(cSerieNf,TamSx3("F1_SERIE")[1]),Nil})
	aadd(aCabec,{"F1_FORNECE"	,SA2->A2_COD,Nil})
	aadd(aCabec,{"F1_LOJA"   	,SA2->A2_LOJA,Nil})
	aadd(aCabec,{"F1_TIPO"   	,"N",Nil})
	aadd(aCabec,{"F1_FORMUL" 	,"N",Nil})
	aadd(aCabec,{"F1_EMISSAO"	,ZF1->ZF1_EMISSAO,Nil})
	aadd(aCabec,{"F1_ESPECIE"	,Padr("SPED",TamSx3("F1_ESPECIE")[1]),Nil})
	aadd(aCabec,{"F1_EST"		,SA2->A2_EST,Nil})
	aadd(aCabec,{"F1_COND"		,cCondPgto,Nil})
	aadd(aCabec,{"F1_CHVNFE"	,cChave,".T."})
	
	Private	lMsHelpAuto 	:= .T.
	Private	lMsErroAuto 	:= .F.      
	Private lAutoErrNoFile 	:= .T.
	
	SetKey( VK_F7 , { || A103NFORI() } )
	Mata103(aCabec, aIteMata103, 3, .T.)
//	msExecAuto({|x,Y,z| Mata103(x,y,z)},aCabec, aIteMata103, 3)
	SetKey( VK_F7 , Nil )
	
	If lMsErroAuto
		DisarmTransaction()
		cErro := ""
		aErro := GetAutoGRLog()
		For i := 1 To Len(aErro)
			cErro += aErro[i] + Chr(13)+Chr(10)
		Next i
	
		Alert("Nota fiscal não lançada!")
		ALERT(cErro)
		return 
	EndIf

	SF1->(dbSetOrder(1))
	If !SF1->(dbSeek(xFilial("SF1")+cNumNf+cSerieNf+cFornece+cLojaF))
		Alert("Nota fiscal não lançada!")
		DisarmTransaction()
		return 
	Else
		
		oDlgBen:End()
		MatA103()
	Endif
	
	End Transaction
Return

Static Function fValidTes(cProduto, cTes, lPoder3)
	Local lRet := .T.
	
	SF4->(dbSetOrder(1))
	if (!Empty(Trim(cTes)) .and. SF4->(dbSeek(xFilial("SF4") + cTes))) 
		lRet := (SF4->F4_ESTOQUE == 'S')
		
		if(lPoder3)
			lRet := IIF(!lRet, SF4->F4_ESTOQUE == 'D', lRet)
		endIf
	else
		lRet := .F.
	endif
	
Return lRet
 
Static Function fSetOps(oParent, cServico, nQuantidade, nAbaFolder)
	Local cProd := ""
	Local aColsOp := {}
	Local aEstrut := fGetEstrut(cServico, nQuantidade)
	Local i
	oPnlOp := tPanel():New(0,0,"",oParent,,,,,,40,40)
	oPnlOp:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlSay := tPanel():New(01,01,"",oPnlOp,,,,,,40,40)
	oPnlSay:Align := CONTROL_ALIGN_TOP
	
	TSay():Create(oPnlSay,{|| "Serviço: " + cValToChar(cServico) },05,01,,,,,,.T.,,,200,20)
	TSay():Create(oPnlSay,{|| "Qtde Produzir: " + cValToChar(nQuantidade) },15,01,,,,,,.T.,,,200,20)

	For i := 1 to Len(aEstrut)
		aadd(aColsOp,{aEstrut[i][1], aEstrut[i][3], aEstrut[i][2], 0, .F.})
	Next i
	
	oPnlOpGrd:= tPanel():New(0,0,"",oPnlOp,,,,,,100,100)
	oPnlOpGrd:Align := CONTROL_ALIGN_ALLCLIENT
		
	aadd(aDadosTmp,{,cServico,nQuantidade, nAbaFolder})
	aDadosTmp[Len(aDadosTmp)][1] := MsNewGetDados():New(000,000,100,548,GD_UPDATE,,,,,,,,,,oPnlOpGrd,fHeaderOp(),aColsOp)
	aDadosTmp[Len(aDadosTmp)][1]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
//	aDadosTmp[Len(aDadosTmp)][1]:oBrowse:aColumns[1]:bClrBack := {|| IIf(aDadosTmp[Len(aDadosTmp)][1]:aCols[aDadosTmp[Len(aDadosTmp)][1]:nAt][gdFieldPos("TMP_QTD_EMP",aDadosTmp[Len(aDadosTmp)][1]:aHeader)] < aDadosTmp[Len(aDadosTmp)][1]:aCols[aDadosTmp[Len(aDadosTmp)][1]:nAt][gdFieldPos("TMP_QTD_EST",aDadosTmp[Len(aDadosTmp)][1]:aHeader)],RGB(255,99,71), aDadosTmp[Len(aDadosTmp)][1]:oBrowse:aColumns[1]:bClrBack)}
	
	ASort(aColsOp,,,{|x,y| x[1] < y[1]})
	aDadosTmp[Len(aDadosTmp)][1]:SetArray(aColsOp)
	aDadosTmp[Len(aDadosTmp)][1]:ForceRefresh()
Return .T.


Static Function fGetEstrut(cServico, nQuantidade)
	Local aEstrut := {}
	aExplodiu   := {}
	
	SB1->(dbSetOrder(1))
	if(SB1->(dbSeek(xFilial("SB1") + cServico)))
		if (SB1->B1_TIPO == "BN" .or. SB1->B1_TIPO == "MO") .or. ('-SE'$SB1->B1_COD) 
			SG1->(dbSetOrder(2))
			if SG1->(dbSeek(xFilial("SG1") + cServico))
				cProd := SG1->G1_COD
				SB1->(dbSetOrder(1))
				if SB1->(dbSeek(xFilial("SB1") + cProd ))
					fExplode(cProd, nQuantidade)
					aEstrut := aExplodiu
				Endif
			endif
		Endif
	Else
		Aviso("Atenção","Erro ao buscar componentes! Tente novamente",{"Ok"})
		Return
	Endif

Return aEstrut

Static Function fEditPc()
Return oT1BrwIt:oBrowse:nColPos == 1 .OR. oT1BrwIt:oBrowse:nColPos == 2 .OR. oT1BrwIt:oBrowse:nColPos == 3

Static Function fEditNfr()
Return oT1BrwM:oBrowse:nColPos == 1 .OR. oT1BrwM:oBrowse:nColPos == 2 .OR. oT1BrwM:oBrowse:nColPos == 3 .OR. oT1BrwM:oBrowse:nColPos == 4

Static Function fHeaderS()
	Local aHeaderS 	:= {}
	
	SX3->(DbSetOrder(2))	
	SX3->(dbSeek("D1_COD"))
	aAdd(aHeaderS,{Trim("Cod. Serviço"), SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_DESCPRO"))
	aAdd(aHeaderS,{Trim("Descrição"), SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeaderS,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_TES"))
	aAdd(aHeaderS,{Trim(X3Titulo()) , "TMP_TES" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"ExistCPO('SF4')",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",".T."})
	SX3->(dbSeek("D1_VUNIT"))			
	aAdd(aHeaderS,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_TOTAL"))			
	aAdd(aHeaderS,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_OP"))			
	aAdd(aHeaderS,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
	Aadd(aHeaderS,{Trim(" ") , "TR_RECNO" , "" , 10 , 0,"","","N", "", "", "","", "V", .T.})
	SX3->(dbSeek("D1_ITEM"))
	aAdd(aHeaderS,{Trim(X3Titulo()), SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})	
	
Return aHeaderS

Static Function fHeaderM()
	Local aHeaderM 	:= {}
	
	SX3->(DbSetOrder(2))	
	SX3->(dbSeek("D1_COD"))
	aAdd(aHeaderM,{Trim("Cod. Produto") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_DESCPRO"))
	aAdd(aHeaderM,{Trim("Descrição") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeaderM,{Trim("Qtd.NF") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeaderM,{Trim("Qtd.Ops") , "TMP_QTD_OPS" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN, "V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_TES"))			
	aAdd(aHeaderM,{Trim(X3Titulo()) , "TMP_TES" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"ExistCPO('SF4')",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",".T."})
	SX3->(dbSeek("D1_VUNIT"))			
	aAdd(aHeaderM,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_TOTAL"))			
	aAdd(aHeaderM,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
	Aadd(aHeaderM,{Trim(" ") , "TR_RECNO" , "" , 10 , 0,"","","N", "", "", "","", "V", .T.})
	SX3->(dbSeek("D1_ITEM"))
	aAdd(aHeaderM,{Trim(X3Titulo()), SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})	
		
Return aHeaderM

Static Function fHeaderPc()
	Local aHeader 	:= {}
	
	Aadd(aHeader, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})	
	SX3->(DbSetOrder(2))
	SX3->(dbSeek("C7_NUM"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,"",SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_ITEM"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_PRODUTO"))
	aAdd(aHeader,{Trim("Serviço") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_DESCRI"))
	aAdd(aHeader,{Trim("Descrição Serviço") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_QUANT"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_QUJE"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_QUANT"))
	aAdd(aHeader,{Trim("Saldo") , "TMP_SALDO", SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_PRECO"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_TOTAL"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_TES"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_EMISSAO"))	
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,"",SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_COND"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})	
	Aadd(aHeader,{Trim(" ") , "TR_RECNO" , "" , 10 , 0,"","","N"})
Return aHeader

Static Function fHeaderRm()
	Local aHeader 	:= {}
	
	Aadd(aHeader, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
	SX3->(DbSetOrder(2))
	SX3->(dbSeek("B6_PRODUTO"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,"",SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("B6_IDENT"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("B6_DOC"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("B6_SERIE"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("B6_PRUNIT"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("B6_EMISSAO"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})	
	SX3->(dbSeek("B6_QUANT"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})	
	SX3->(dbSeek("B6_SALDO"))
	aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	Aadd(aHeader,{Trim(" ") , "TREM_RECNO" , "" , 10 , 0,"","","N", "", "", "","", "V", .T.})
Return aHeader

Static Function fHeaderOp()
	Local aHeader 	:= {}
	
	SX3->(DbSetOrder(2))	
	SX3->(dbSeek("D1_COD"))
	aAdd(aHeader,{Trim("Cod. Produto") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_DESCPRO"))
	aAdd(aHeader,{Trim("Descrição") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeader,{Trim("Qtde. Estrutura") , "TMP_QTD_EST" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeader,{Trim("Qtd. NF"), "TMP_QTD_EMP" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})	

Return aHeader

Static Function fGetPC()
	Local cServico 	:= oT1BrwIt:aCols[oT1BrwIt:nAt][gdFieldPos("D1_COD",oT1BrwIt:aHeader)]
	Local nRecnoZd1 := oT1BrwIt:aCols[oT1BrwIt:nAt][gdFieldPos("TR_RECNO",oT1BrwIt:aHeader)]
	Local nUnitario := oT1BrwIt:aCols[oT1BrwIt:nAt][gdFieldPos("D1_VUNIT",oT1BrwIt:aHeader)]	
	Local aHeader 	:= {}
	Local aCols   	:= {}	
	Local cQuery  	:= ""
	Local cLb		:= ""
	Local nOpcEnc 	:= 0
	Local bConfirma := {|| aColPc := oGDPedCom:aCols, nOpcEnc := 1, oPedCom:End()}
	Local bCancel 	:= {|| nOpcEnc := 0, oPedCom:End()}
	Local lRet    	:= .F.
	Local i
	cQuery := "SELECT C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_PRECO, C7_TOTAL, C7_QUJE, C7_TES, C7_OP, C7_EMISSAO, C7_COND, C7_QUANT, SC7.R_E_C_N_O_ AS RECSC7 "
	cQuery += "FROM " + RetSqlName("SC7") + " SC7 "
	cQuery += "JOIN " + RetSqlName("SB1") + " SB1 ON "
	cQuery += "SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "AND SB1.B1_COD = SC7.C7_PRODUTO "
	cQuery += "AND SB1.D_E_L_E_T_ <> '*' "
	cQuery += "WHERE "
	cQuery += "SC7.C7_FILIAL = '" + xFilial("SC7") + "' "
	cQuery += "AND SC7.C7_FORNECE = '" + cFornece + "' "
	cQuery += "AND SC7.C7_LOJA = '" + cLojaF + "' "
	cQuery += "AND SC7.C7_QUANT > SC7.C7_QUJE "
	cQuery += "AND SC7.C7_RESIDUO <> 'S' "
	cQuery += "AND SC7.C7_CONAPRO <> 'B' "
	cQuery += "AND SC7.C7_PRODUTO = '" + cServico + "' "
	cQuery += "AND SC7.D_E_L_E_T_ <> '*' "
	cQuery += "ORDER BY C7_NUM, C7_ITEM "

	if Select("QRYPC") <> 0
		QRYPC->(dbCloseArea())
	Endif
	TCQuery cQuery Alias "QRYPC" New

	While QRYPC->(!EOF())
		nPIt := aScan(aColsIts,{|x| x[7] == QRYPC->RECSC7})
		cLb := IIF(nPIt == 0, "LBNO", "LBOK")
		
		aadd(aCols,{cLb, QRYPC->C7_NUM, QRYPC->C7_ITEM, QRYPC->C7_PRODUTO, QRYPC->C7_DESCRI, QRYPC->C7_QUANT, QRYPC->C7_QUJE, (QRYPC->C7_QUANT - QRYPC->C7_QUJE), QRYPC->C7_PRECO, QRYPC->C7_TOTAL, ;
		 			QRYPC->C7_TES, QRYPC->C7_EMISSAO, QRYPC->C7_COND, QRYPC->RECSC7, .F.})
		 			
		QRYPC->(dbSkip())
	EndDo
	
	if (len(aCols) <= 0)
		Aviso("Atenção","Não existe pedido de compra pendente para este item!",{"Ok"})
		Return
	endIf

	oPedCom := MSDialog():New(oMainWnd:nTop+150,oMainWnd:nLeft+5,oMainWnd:nBottom-100,oMainWnd:nRight-10,"Selecionar pedido de compra",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oPedCom:lEscClose  := .T.

	oPnlPedCom:= tPanel():New(0,0,"",oPedCom,,,,,,100,100)
	oPnlPedCom:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlBtPedCom:= tPanel():New(0,0,"",oPnlPedCom,,,,,,25,25)
	oPnlBtPedCom:Align := CONTROL_ALIGN_BOTTOM

	oGDPedCom := MsNewGetDados():New(000,000,182,248,GD_UPDATE,,,,,,,,,,oPnlPedCom,fHeaderPc(),aCols)
	oGDPedCom:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGDPedCom:oBrowse:BLDBLCLICK :=  {|| IIF(oGDPedCom:oBrowse:nColPos == 1 ,fMarkPc(oGDPedCom),oGDPedCom:EditCell()) }
	
	Activate MSDialog oPedCom On Init EnchoiceBar(oPedCom,bConfirma,bCancel,,) Centered
	
	if nOpcEnc == 1
		aColPc := oGDPedCom:aCols
		For i := 1 to Len(aColPc)
			if AllTrim(aColPc[i][1]) == "LBOK"
				aadd(aColsIts,{aColPc[i][2], aColPc[i][3], aColPc[i][4], aColPc[i][6], aColPc[i][7], aColPc[i][8], aColPc[i][14], nRecnoZd1, nUnitario, '', 0, .F.})//NUM, ITEM, PRODUTO, QUANTIDADE, QUJE, SALDO, RECNO, RecnoZd1, UNITARIO
			Endif
		Next i		
		
	Endif
Return


Static Function fMarkPc(oObjeto)
	******************************
	Local nPosFLAG  := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})
	
	If oObjeto:oBrowse:nColPos == nPosFLAG
		If oObjeto:aCols[oObjeto:nAt][nPosFLAG] == "LBNO"
			oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBOK"  // MARCADO
//			cServ := oObjeto:aCols[oObjeto:nAt][gdFieldPos("C7_PRODUTO",oObjeto:aHeader)]			
		Else
			oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBNO"
		EndIf
		oObjeto:oBrowse:Refresh()
	Endif

Return .T.

Static Function fGetNfRem()
	Local cQuery  	:= ""
	Local aCols		:= {}
	Local i			:= 0
	Local nOpcEnc 	:= 0
	Local nSaldo	:= 0
	Local lAchouChk := .F.
	Local bConfirma := {|| aColRem := oGDRemCom:aCols, nOpcEnc := 1, oRemCom:End()}
	Local bCancel 	:= {|| nOpcEnc := 0, oRemCom:End()}
	Local cProduto 	:= oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("D1_COD",oT1BrwM:aHeader)]
	Local nRecnoZd1	:= oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("TR_RECNO",oT1BrwM:aHeader)]
	Local nUnitario	:= oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("D1_VUNIT",oT1BrwM:aHeader)]
	Local nQuant	:= oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("D1_QUANT",oT1BrwM:aHeader)]
	Local cItem		:= oT1BrwM:aCols[oT1BrwM:nAt][gdFieldPos("D1_ITEM",oT1BrwM:aHeader)]
	Private nQuantNf:= 0
	
	cQuery := "SELECT B6_DOC, B6_IDENT, B6_SERIE, B6_EMISSAO, B6_PRUNIT, B6_QUANT, B6_PRODUTO,  B6_SALDO, R_E_C_N_O_ AS RECSB6 "
	cQuery += "FROM " + RetSqlName("SB6") + " "
	cQuery += "WHERE "
	cQuery += "B6_FILIAL = '" + xFilial("SB6") + "' "
	cQuery += "AND B6_TPCF = 'F' "
	cQuery += "AND B6_CLIFOR = '" + cFornece + "' "
	cQuery += "AND B6_LOJA = '" + cLojaF + "' "
	cQuery += "AND B6_PRODUTO = '" + cProduto + "' "
	cQuery += "AND B6_PODER3 = 'R' "
	cQuery += "AND B6_ESTOQUE = 'S' "
	cQuery += "AND D_E_L_E_T_ <> '*' "
	cQuery += "AND B6_SALDO > 0 "
	
	if Select("QRYREM") <> 0
	QRYREM->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "QRYREM" New
	
	While QRYREM->(!EOF())
		nPIt := aScan(aColsNfs,{|x| x[9] == nRecnoZd1})
		if (nPIt == 0 )
			nSaldo := QRYREM->B6_SALDO
			nPIt := IIF(ROUND(QRYREM->B6_PRUNIT, 4) == Round(nUnitario, 4) .and. nQuant <= nSaldo .and. !lAchouChk, 1, 0)
			if (nPIt)
				lAChouChk := .T.
			endIf
		else
			nPIt := aScan(aColsNfs,{|x| x[9] == nRecnoZd1 .and. x[6] == QRYREM->RECSB6})
			if (nPIt > 0)
				nSaldo := aColsNfs[nPIt][5]
			EndIf
		endIf
		cLb := IIF(nPIt > 0, "LBOK", "LBNO")
		aadd(aCols,{cLb, QRYREM->B6_PRODUTO, QRYREM->B6_IDENT, QRYREM->B6_DOC, QRYREM->B6_SERIE, QRYREM->B6_PRUNIT, QRYREM->B6_EMISSAO, QRYREM->B6_QUANT, nSaldo, QRYREM->RECSB6, .F.})
		QRYREM->(dbSkip())
	EndDo	

	if (len(aCols) <= 0)
		Aviso("Atenção","Não existe nota de remessa pendente para este item!",{"Ok"})
		Return
	endIf
	
	oRemCom := MSDialog():New(oMainWnd:nTop+150,oMainWnd:nLeft+150,oMainWnd:nBottom-100,oMainWnd:nRight-150,"Selecionar nota de remessa",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oRemCom:lEscClose  := .T.

	oPnlRemCom:= tPanel():New(0,0,"",oRemCom,,,,,,100,100)
	oPnlRemCom:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlBtRemCom:= tPanel():New(0,0,"",oPnlRemCom,,,,,,25,25)
	oPnlBtRemCom:Align := CONTROL_ALIGN_BOTTOM
	
	TSay():Create(oPnlBtRemCom,{|| "Valor unitário: " + cValToChar(nUnitario) },05,01,,,,,,.T.,,,200,20)

	oGDRemCom := MsNewGetDados():New(000,000,182,248,GD_UPDATE,,,,,,,,,,oPnlRemCom,fHeaderRm(),aCols)
	oGDRemCom:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGDRemCom:oBrowse:BLDBLCLICK := {|| fMarkNf(oGDRemCom) }
	
	Activate MSDialog oRemCom On Init EnchoiceBar(oRemCom,bConfirma,bCancel,,) Centered
	
	if nOpcEnc == 1
		aColRem := oGDRemCom:aCols
		
		nQuantNf := 0
		For i := 1 to Len(aColRem)
			if AllTrim(aColRem[i][1]) == "LBOK"		
				if(fSetQtdEm(aColRem[i][2], aColRem[i][10], aColRem[i][8], aColRem[i][9], nRecnoZd1, nQuant)) //Produto+RECNO+QUantidade+Saldo+nRecnoZd1
					aadd(aColsNfs, {aColRem[i][2], aColRem[i][4], aColRem[i][5], nQuant, aColRem[i][9], aColRem[i][10], aColRem[i][6], aColRem[i][3], nRecnoZd1, nUnitario, cItem,  0, .F.}) //Produto, DOC, SERIE, QUANT, SALDO, RECNO, UNITARIO, IDENT, RECNOD1, Unitario Grid
				endIf
			Endif
		Next i
	Endif
			
Return

Static Function fSetQtdEm(cProduto, nRecno, nQuantidade, nSaldo, nRecnoZd1, nQuantNf)
	Local nQtdEst := 0
	Local nPos	  := aScan(aColsNfs,{|x| x[6] == nRecno})
	Local nPosMat := 0
	Local nQtdOps := 0
	Local nQtdReg := 0
	Local cProd   := ""
	Local aColOP  := {}
	Local lRet 	  := .T.
	Local i, x 	  := 0
	
	if (nSaldo <= 0)
		fSetValid(.F., "Produto : "+Trim(cProduto)+", saldo deve ser maior que zero!")
		Aviso("Atenção",cMensagem,{"Ok"})	
	EndIf
	
	for i := 1 to Len(aDadosTmp)
		aColOP := aDadosTmp[i][01]:aCols
		aHeadOP:= aDadosTmp[i][01]:aHeader
		
		for x := 1 to Len(aColOp)
			cProd := aColOp[x][gdFieldPos("D1_COD",aHeadOP)]
			if (cProd == cProduto)
				nQtdEst := aColOp[x][gdFieldPos("TMP_QTD_EST",aHeadOP)]
				aColOp[x][gdFieldPos("TMP_QTD_EMP",aHeadOP)] := nQtdEst 

				if (nPos > 0)
					aColsNfs[nPos][5] := nSaldo - nQtdEst
				Endif
				
				nQtdOps  += nQtdEst
//					nPosMat := aScan(aColsMerc,{|x| x[1] == cProduto })
				nPosMat := aScan(aColsMerc,{|x| x[8] == nRecnoZd1 })
				if (nPosMat > 0)											
					oT1BrwM:aCols[nPosMat][gdFieldPos("TMP_QTD_OPS",oT1BrwM:aHeader)] := nQuantNf
					oT1BrwM:Refresh(.F.)
				endIf
			endIf
		Next x
		
		aDadosTmp[i][01]:ForceRefresh()
		
	Next i
	
	if (nQtdOps <= 0 .and. lRet)
		fSetValid(.F., "Produto : "+Trim(cProduto)+", não faz parte da estrutura!")
		Aviso("Atenção",cMensagem,{"Ok"})		
		lRet := .F.
	endif
	
	if (lRet)
		fSetValid(.T., "")
	endif
Return lRet

Static Function fValid()
	Local nQtdEst := 0
	Local nPosMat := 0
	Local nQtdNf := 0
	Local nQtdReg := 0
	Local cProd   := ""
	Local aColOP  := {}
	Local lRet 	  := .T.
	local cDiverg := ''
	Local cNfEstr := ""
	Local cEstruNf:= ""
	Local cSemEstr:= ""
	Local cAlert  := ""
	Local i, x, y := 0
	
	for y := 1 to Len(oT1BrwM:aCols)
		cProduto := oT1BrwM:aCols[y][gdFieldPos("D1_COD",oT1BrwM:aHeader)]
		nQtdNf 	 := oT1BrwM:aCols[y][gdFieldPos("D1_QUANT",oT1BrwM:aHeader)]
		for x := 1 to Len(aDadosTmp) // Ops
			if aScan(aDadosTmp[x][01]:aCols,{|x| x[gdFieldPos("D1_COD", fHeaderOp())] = cProduto})<= 0
				cSemEstr += Alltrim(cProduto) + " - Qtd. Nfe: " + cValToChar(nQtdNf) + Chr(13) + Chr(10)
			Endif
		Next i
	next y		
	
	for i := 1 to Len(aDadosTmp)
		aColOP := aDadosTmp[i][01]:aCols
		aHeadOP:= aDadosTmp[i][01]:aHeader
		
		for x := 1 to Len(aColOp)
			cProd 	:= aColOp[x][gdFieldPos("D1_COD",aHeadOP)]
			nQtdEst := aColOp[x][gdFieldPos("TMP_QTD_EST",aHeadOP)] //Quantidade estrutura
										
			for y := 1 to Len(oT1BrwM:aCols)
				cProduto := oT1BrwM:aCols[y][gdFieldPos("D1_COD",oT1BrwM:aHeader)]
				if (cProd == cProduto)
					nQtdNf += oT1BrwM:aCols[y][gdFieldPos("D1_QUANT",oT1BrwM:aHeader)]
				endIf
			next y		
			
			if (nQtdNf == 0)
				cNfEstr += Alltrim(cProd) + " - Qtd. Nf: " + cValToChar(nQtdNf) + " - Qtd. Estrut. " + cValToChar(nQtdEst) + Chr(13)+Chr(10)
//				aDadosTmp[Len(aDadosTmp)][1]:oBrowse:aColumns[1]:bClrBack := {|| IIf(aDadosTmp[Len(aDadosTmp)][1]:aCols[aDadosTmp[Len(aDadosTmp)][1]:nAt][gdFieldPos("D1_COD",aDadosTmp[Len(aDadosTmp)][1]:aHeader)] == cProd,RGB(255,99,71), aDadosTmp[Len(aDadosTmp)][1]:oBrowse:aColumns[1]:bClrBack)}
				lRet := .F.
			endIf
			
			if ( Round(nQtdNf, 4) < Round(nQtdEst, 4) .and. nQtdNf > 0)
				cEstruNf += Alltrim(cProd) + " - Qtd. Nf: " + cValToChar(Round(nQtdNf, 4)) + " - Qtd. Estrut. " + cValToChar(Round(nQtdEst, 4)) + Chr(13)+Chr(10)
				lRet := .F.	
			endIf
			
			nQtdNf := 0
		Next x

	Next i
	
	if (!lRet)
		if !Empty(cEstruNf) 
			cAlert += "O(s) Produto(s) abaixo, existem divergências Nf x Estrutura! " + Chr(13) + Chr(10) + Chr(13) + Chr(10)+ cEstruNf + Chr(13) + Chr(10)
		endIf
		
		if !Empty(cNfEstr) 
			cAlert += "O(s) Produto(s) abaixo estão na estrutura, porem, não constam na NF! " + Chr(13) + Chr(10) + Chr(13) + Chr(10)+ cNfEstr  + Chr(13)+Chr(10)
		endIf
		
		if !Empty(cSemEstr)
			cAlert += "O(s) Produto(s) abaixo estão na NF, porem, não constam na Estrutura! " + Chr(13) + Chr(10) + Chr(13) + Chr(10)+ cSemEstr 
		endIf
		
		if Aviso("Atenção",cAlert,{"Continuar", "Cancelar"})== 1
			lRet := .T.
		Endif
	endIf
	
Return lRet

Static Function fSetValid(lValido, cMsg)
	lValid := lValido
	cMensagem := cMsg
Return

Static Function fMarkNf(oObjeto)
	******************************
	Local nPosFLAG  := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})	
	
	If oObjeto:aCols[oObjeto:nAt][nPosFLAG] == "LBNO"
		oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBOK"  // MARCADO						
	Else
		oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBNO"
	EndIf
	oObjeto:oBrowse:Refresh()

Return .T.

//--------------------------
// Construção da página - Lancamento de Nota de Beneficiamento
//--------------------------
Static Function fGerBenef(oPanel, cTipNFS, cFornSrv, cLojaSrv)
	**********************************************************
	Local aFolders  := {}
	Local i         := 0
	Local aPaginas  := {}
	Local aHeadG1   := {}
	Local aHeadD1   := {}
	Local aCols     := {}
	Local aColsItNF := {}
	Local a
	cChaveNFB := CriaVar("F2_CHVNFE",.F.)
	oPTela2 := oPanel

	cForNFB := CriaVar("F1_FORNECE",.F.)
	cLojNFB := CriaVar("F1_LOJA",.F.)
	cNumNFB := CriaVar("F1_DOC",.F.)
	cSerNFB := CriaVar("F1_SERIE",.F.)

	if cTipNFS == '3'
		cForNFB := cFornSrv
		cLojNFB := cLojaSrv
	Endif

	SX3->(dbSetOrder(2))
	SX3->(dbSeek("G1_COD"))
	aAdd(aHeadG1,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("B1_DESC"))
	aAdd(aHeadG1,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("G1_QUANT"))
	aAdd(aHeadG1,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("G1_QUANT"))
	aAdd(aHeadG1,{Trim("Qtd.NF")   , "TMP_QTDNF" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("G1_QUANT"))
	aAdd(aHeadG1,{Trim("Qtd.Estoque"), "TMP_QTDEST" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Positivo()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",".T."})


	SX3->(dbSeek("D1_COD"))
	aAdd(aHeadD1,{"Cod.Fornecedor" , "TMP_PRDFORN" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_COD"))
	aAdd(aHeadD1,{"Cod.Plasson" , "TMP_CODPROD" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,iif(cTipNFS<>'3','V','A'),"StaticCall(PLABN001,fVldProdD1)"})
	SX3->(dbSeek("D1_PDESC"))
	aAdd(aHeadD1,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeadD1,{Trim(X3Titulo()) , "TMP_QUANT" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,iif(cTipNFS<>'3','V','A'),"StaticCall(PLABN001,fVldQuantD1)"})	
	SX3->(dbSeek("D1_VUNIT"))
	aAdd(aHeadD1,{Trim(X3Titulo()) , "TMP_VUNIT" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,iif(cTipNFS<>'3','V','A'),"StaticCall(PLABN001,fVldVUnitD1)"})
	SX3->(dbSeek("D1_TOTAL"))
	aAdd(aHeadD1,{Trim(X3Titulo()) , "TMP_TOTAL" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeadD1,{Trim("Qtd.Usada") , "TMP_QTDUSADA" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeadD1,{Trim("Saldo em Terceiro") , "TMP_SLDTER" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_TES"))
	aAdd(aHeadD1,{Trim("TES Benef.") , "TMP_TESBEN" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"ExistCPO('SF4')",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",".T."})
	SX3->(dbSeek("D1_DCIPSC"))
	aAdd(aHeadD1,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",SX3->X3_VLDUSER})
	SX3->(dbSeek("D1_TES"))
	aAdd(aHeadD1,{Trim("Tes Sobra") , "TMP_TESEST" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Vazio() .or. ExistCPO('SF4')",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",".T."})
	Aadd(aHeadD1, {" ","TR_QTDPROC","",1,0,".F.","","N","","V","","","","V"})

	aDGDados := {}

	//Monta tela de beneficiamento
	aadd(aFolders,"Nota Fiscal Materiais")
	aadd(aPaginas,"NF")
	For i := 1 to Len(aServicos)
		aadd(aFolders,"item: " + aServicos[i][1])
		aadd(aPaginas,"SRV" + StrZero(i,2))
	Next i

	oFldBen:= TFolder():New(15,1,aFolders,aPaginas,oPanel,,,,.T.,.F.,1,1)
	oFldBen:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlNFB:= TPanel():New(1,1,,oFldBen:aDialogs[1],,.T.,.F.,,,1,25,,)
	oPnlNFB:Align := CONTROL_ALIGN_TOP
	if cTipNFS <> '3'
		TGet():New( 05,005,bSetGet(cChaveNFB), oPnlNFB,200,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cChaveNFB,,,,, , ,"Chave NF-e:",1 )
		TButton():New(07,220,"Carregar",oPnlNFB,{|| fLoadNFB(cChaveNFB, cTipNFS, cFornSrv, cLojaSrv)},60,17,,,,.T.)
	Else
		TButton():New(07,220,"Atualizar OPs",oPnlNFB,{|| fLoadNFB(cChaveNFB, cTipNFS, cFornSrv, cLojaSrv)},60,17,,,,.T.)
	Endif
	oPnlTNFB:= TPanel():New(1,1,"Itens da Nota",oFldBen:aDialogs[1],,.T.,.F.,,,1,10,,)
	oPnlTNFB:Align := CONTROL_ALIGN_TOP

	oT2BrwIt:= MsNewGetDados():New(000,000,182,248,iif(cTipNFS<>'3',GD_UPDATE,GD_UPDATE+GD_INSERT+GD_DELETE),,,,,,,,,,oFldBen:aDialogs[1],aHeadD1,aCols)
	oT2BrwIt:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT		
	oT2BrwIt:oBrowse:aColumns[1]:bClrBack := {|| IIf(oT2BrwIt:aCols[oT2BrwIt:nAt][gdFieldPos("TMP_SLDTER",oT2BrwIt:aHeader)] < oT2BrwIt:aCols[oT2BrwIt:nAt][gdFieldPos("TMP_QUANT",oT2BrwIt:aHeader)],RGB(255,99,71)  ,oT2BrwIt:oBrowse:aColumns[1]:bClrBack)}

	For i := 2 to Len(oFldBen:aDialogs)
		cPanel1 := "PNLTFLD" + strzero(i,2)
		&(cPanel1):= TPanel():New(1,1,,oFldBen:aDialogs[i],,.T.,.F.,,,1,50,,)
		&(cPanel1):Align := CONTROL_ALIGN_TOP

		cPanel2 := "PNLT2FLD" + strzero(i,2)
		&(cPanel2):= TPanel():New(1,1,"Componentes do produto",oFldBen:aDialogs[i],,.T.,.F.,,,1,10,,)
		&(cPanel2):Align := CONTROL_ALIGN_TOP

		SC2->(dbSetOrder(1))
		SC2->(dbSeek(xFilial("SC2") + aServicos[i-1][5]))

		aExplodiu   := {}
		fExplode(SC2->C2_PRODUTO, aServicos[i-1][4])
		aEstrut := aExplodiu

		aCols := {}
		aSTProc := {}
		SB1->(dbSetOrder(1))
		For a := 1 to Len(aEstrut)
			SB1->(dbSeek(xFilial("SB1") + aEstrut[a][1]))
			if AllTrim(SB1->B1_TIPO) <> 'BN'

				aadd(aCols,{SB1->B1_COD, SB1->B1_DESC, aEstrut[a][2], 0, 0, .F.})

				if cTipNFS == '3'
					nSldTerc := 0
					cQuery := ""

					//aSldSB6 := CalcTerc(aCols[n][nPosCod],cA100For,cLoja,aCols[n][nPosIdentB6],aCols[n][nPosTES],cTipo)
					//nSldTerc := aSldSB6[1]

					cQuery := "SELECT B6_PRODUTO, B6_IDENT, B6_SALDO "
					cQuery += "FROM " + RetSqlName("SB6") + " "
					cQuery += "WHERE "
					cQuery += "B6_FILIAL = '" + xFilial("SB6") + "' "
					cQuery += "AND B6_TPCF = 'F' "
					cQuery += "AND B6_CLIFOR = '" + cFornSrv + "' "
					cQuery += "AND B6_LOJA = '" + cLojaSrv + "' "
					cQuery += "AND B6_PRODUTO = '" + SB1->B1_COD + "' "
					cQuery += "AND B6_PODER3 = 'R' "
					cQuery += "AND B6_ESTOQUE = 'S' "
					cQuery += "AND D_E_L_E_T_ <> '*' "
					cQuery += "AND B6_SALDO > " + cValtoChar(SuperGetMv("PL_MINSB6",,0.01)) + " "

					if Select("QRY") <> 0
						QRY->(dbCloseArea())
					Endif

					TcQuery cQuery Alias "QRY" New

					nSldTerc := 0

					While QRY->(!EOF())
						aRetB6 := CalcTerc(QRY->B6_PRODUTO,cFornSrv,cLojaSrv, QRY->B6_IDENT,'128','N')

						if aRetB6[1] > 0
							nSldTerc += aRetB6[1] 
						Endif

						QRY->(dbSkip())
					EndDo

					if SB1->B1_TIPO <> 'BN'
						nPItnf := aScan(aColsItNF,{|x| x[2] == SB1->B1_COD})

						if nPItnf == 0
							aadd(aColsItNF,{"", SB1->B1_COD, SB1->B1_DESC, aEstrut[a][2], SB1->B1_CUSTD, Round((aEstrut[a][2] * SB1->B1_CUSTD),TamSx3("D1_TOTAL")[2]), 0, nSldTerc, c7TesEnt, "5902", CriaVar("D1_TES",.F.), 0, .F.})
						Else
							aColsItNF[nPItNF][4] += aEstrut[a][2]
							aColsItNF[nPItNF][6] += Round((aColsItNF[nPItNF][4] * aColsItNF[nPItNF][5]),TamSx3("D1_TOTAL")[1])
						Endif
					Endif
				Endif

			Endif
		Next a

		aadd(aDGDados,{,aServicos[i-1][2],aServicos[i-1][3],aServicos[i-1][4],aServicos[i-1][5], SC2->C2_PRODUTO, Posicione("SB1",1,xFilial("SB1") + SC2->C2_PRODUTO,"B1_DESC"), aServicos[i-1][1], aServicos[i-1][6], aServicos[i-1][7]})
		aDGDados[Len(aDGDados)][1] := MsNewGetDados():New(1,1,1,1,GD_UPDATE,,,,,,,,,"StaticCall(PLABN001,fVldQtdEmp,aDGDados[" + cValToChar(Len(aDGDados)) + "][1])",oFldBen:aDialogs[i],aHeadG1,aCols)
		aDGDados[Len(aDGDados)][1]:oBrowse:Align      := CONTROL_ALIGN_ALLCLIENT

		cBloco := "{|| aDGDados[" + cValToChar(Len(aDGDados)) + "][2]}"
		TGet():New( 05,005,&(cBloco),&(cPanel1),060,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,,, , ,"Cod. Serviço",1 )
		cBloco := "{|| aDGDados[" + cValToChar(Len(aDGDados)) + "][3]}"
		TGet():New( 05,070,&(cBloco),&(cPanel1),200,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,,, , ,"Desc.Serviço",1 )
		cBloco := "{|| aDGDados[" + cValToChar(Len(aDGDados)) + "][4]}"
		TGet():New( 05,280,&(cBloco),&(cPanel1),050,009,"@E 999,999,999.999",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,,, , ,"Qtd.Serviço",1 )
		cBloco := "{|| aDGDados[" + cValToChar(Len(aDGDados)) + "][5]}"
		TGet():New( 05,340,&(cBloco),&(cPanel1),060,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,,, , ,"OP",1 )
		cBloco := "{|| aDGDados[" + cValToChar(Len(aDGDados)) + "][6]}"
		TGet():New( 30,005,&(cBloco),&(cPanel1),060,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,,, , ,"Prod.Beneficiado",1 )
		cBloco := "{|| aDGDados[" + cValToChar(Len(aDGDados)) + "][7]}"
		TGet():New( 30,070,&(cBloco),&(cPanel1),200,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,,, , ,"Desc.Beneficiado",1 )

		//Removida opção de adicionar itens da nota na estrutura (itens fora da estrutura)
		//cBloco := "{|| fImpItemNF(" + cValToChar(Len(aDGDados)) + ")}"
		//TButton():New(30,300,"Incluir Item NF",&(cPanel1),&(cBloco),80,17,,,,.T.)

	Next i


	if cTipNFS == '3'
		oT2BrwIt:SetArray(aColsItNF)
		oT2BrwIt:ForceRefresh()
		cForNFB := cFornSrv
		cLojNFB := cLojaSrv
		fLoadNFB("", cTipNFS, cFornSrv, cLojaSrv)
	Endif
Return

Static Function fImpItemNF(nPosDados)
	********************************
	Local nOpcEnc := 0
	Local bConfirma := {|| aColIte := oGDImpIte:aCols, nOpcEnc := 1, oImpIte:End()}
	Local bCancel := {|| nOpcEnc := 0, oImpIte:End()}
	Local aCols := {}
	Local aHeader := {}
	Local i,x
	Local oBrw := aDGDados[nPosDados][1]
	Local aColD1 := oT2BrwIt:aCols
	Local aColIte := {}

	Aadd(aHeader, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
	SX3->(dbSetOrder(2))
	SX3->(dbSeek("D1_QUANT"))
	aAdd(aHeader,{Trim("Qtd.Empenhar") , "TMP_QTDEMP" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})

	For i:= 1 to Len(oT2BrwIt:aHeader)
		aadd(aHeader,aClone(oT2BrwIt:aHeader[i]))
	Next i

	Aadd(aHeader, {"Rec.Col","TR_POSCOL","@!",10,0,".F.","","N","","V","","","","V"})

	For i := 1 to Len(aColD1)

		if !Empty(aColD1[i][gdFieldPos("TMP_CODPROD",oT2BrwIt:aHeader)]) .and. aColD1[i][gdFieldPos("TMP_QTDUSADA",oT2BrwIt:aHeader)] < aColD1[i][gdFieldPos("TMP_QUANT",oT2BrwIt:aHeader)] .and. aColD1[i][gdFieldPos("TMP_SLDTER",oT2BrwIt:aHeader)] >= aColD1[i][gdFieldPos("TMP_QUANT",oT2BrwIt:aHeader)]
			aItem := {}
			aadd(aItem,"LBNO")
			aadd(aItem,0)
			For x := 1 to Len(aColD1[i])-1
				aadd(aItem,aColD1[i][x])
			Next x
			aadd(aItem,i)
			aadd(aItem,.F.)
			aadd(aCols,aItem)
		Endif 
	Next i

	if Len(aCols) > 0
		oImpIte := MSDialog():New(oMainWnd:nTop+150,oMainWnd:nLeft+5,oMainWnd:nBottom-100,oMainWnd:nRight-10,"Importação de item de NF",,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oImpIte:lEscClose  := .T.

		oPnlImpIte:= tPanel():New(0,0,"",oImpIte,,,,,,100,100)
		oPnlImpIte:Align := CONTROL_ALIGN_ALLCLIENT

		oGDImpIte := MsNewGetDados():New(000,000,182,248,GD_UPDATE,,,,,,,,,,oPnlImpIte,aHeader,aCols)
		oGDImpIte:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oGDImpIte:oBrowse:BLDBLCLICK :=  {|| IIF(oGDImpIte:oBrowse:nColPos == 1 ,fMark2(oGDImpIte),oGDImpIte:EditCell()) }

		Activate MSDialog oImpIte On Init EnchoiceBar(oImpIte,bConfirma,bCancel,,) Centered

		if nOpcEnc == 1
			aCols := oBrw:aCols
			For i := 1 to Len(aColIte)
				if AllTrim(aColIte[i][1]) == "LBOK"										
					aadd(aCols,{aColIte[i][gdFieldPos("TMP_CODPROD",aHeader)], aColIte[i][gdFieldPos("D1_PDESC",aHeader)], aColIte[i][gdFieldPos("TMP_QTDEMP",aHeader)], aColIte[i][gdFieldPos("TMP_QTDEMP",aHeader)], 0, .F.})
					aColD1[aColIte[i][gdFieldPos("TR_POSCOL",aHeader)]][gdFieldPos("TMP_QTDUSADA",oT2BrwIt:aHeader)] += aColIte[i][gdFieldPos("TMP_QTDEMP",aHeader)]
				Endif
			Next i

			oT2BrwIt:SetArray(aColD1)
			oT2BrwIt:ForceRefresh()

			oBrw:SetArray(aCols)
			oBrw:ForceRefresh()
		Endif
	Else
		MsgInfo("Todos os itens da nota fiscal já foram comprometidos!")
		Return
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMark     ºAutor  ³Eliandro Cardoso    º Data ³  02/19/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para marcar/desmarcar um item da nota fiscal para    º±±
±±º          ³inclusão nos empenhos de uma OP.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMark2(oObjeto)
	******************************
	Local nPosFLAG  := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPQtdUsada := gdFieldPos("TMP_QTDUSADA",oObjeto:aHeader)
	Local nPQtdNF    := gdFieldPos("TMP_QUANT",oObjeto:aHeader)
	Local nQtd := 0
	If oObjeto:oBrowse:nColPos == nPosFLAG

		If oObjeto:aCols[oObjeto:nAt][nPosFLAG] == "LBNO"
			if fGetQuant(@nQtd, oObjeto:aCols[oObjeto:nAt][nPQtdUsada], oObjeto:aCols[oObjeto:nAt][nPQtdNF])
				oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDEMP",oObjeto:aHeader)] := nQtd
				oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBOK"           // MARCADO
			Endif
		Else
			oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBNO"
			oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDEMP",oObjeto:aHeader)] := 0
		EndIf
		oObjeto:oBrowse:Refresh()
	Endif

Return .T.


Static Function fGerOP(cOP, cProduto, nQtd, cPedCom)
	****************************************************
	Local cOPTmp := CriaVar("C2_NUM",.T.)
	Local cDataIni := DtoS(dDataBase)
	Local cHoraIni := SubStr(TIME(),1,5)
	Local aVetMata := {}
	Local cLocPad := ""	

	ConfirmSx8()

	SB1->(dbSetOrder(1))
	SB1->(dbSeek(xFilial("SB1") + cProduto))

	cLocPad := SB1->B1_LOCPAD

	//Tratamento para produto com controle de qualidade (Está dentro da funcao padrao QIPGNSC2)
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+cProduto))
		If RetFldProd(SB1->B1_COD,"B1_TIPOCQ") == "Q"
			SC2->(DBSetOrder(7))
			If SC2->(dbSeek(xFilial("SC2")+cProduto))
				If cOPTmp < SC2->C2_NUM
					cOPTmp := Soma1(SC2->C2_NUM)
					SC2->(DBSetOrder(1))
					While SC2->(dbSeek(xFilial("SC2")+cOPTmp))
						cOPTmp := Soma1(SC2->C2_NUM)					
					EndDo					
				EndIf
			EndIf
		EndIf
	Else
		Aviso("Atenção", "Produto: " +cProduto+ " não encontrado!")
		return
	EndIf

	aVetMata := {  {'C2_FILIAL'	,xFilial("SC2")		,NIL},;
	{'C2_NUM'	    ,cOPTmp				 	,NIL},;
	{'C2_ITEM'	    ,'01'				 	,NIL},;
	{'C2_SEQUEN'    ,'BEN'				 	,NIL},;
	{'C2_PRODUTO'	,cProduto			 	,NIL},;
	{'C2_LOCAL'	    ,cLocPad			 	,NIL},;
	{'C2_QUANT'		,nQtd                   ,NIL},;
	{'C2_DATPRI'	,dDataBase		 		,".T."},;
	{'C2_DATPRF'	,dDataBase		 		,".T."},;
	{'C2_OBS'		,"OP DE BENEFICIAMENTO" ,NIL},;
	{'C2_EMISSAO'	,dDataBase			 	,NIL},;
	{'C2_BATCH'		,'S'			 		,NIL},;
	{'AUTEXPLODE'	,'N'				 	,NIL} }

	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := .F.

	msExecAuto({|x,Y| Mata650(x,Y)},aVetMata,3)

	If lMsErroAuto
		lRet:=.F.
		MostraErro()
	Else
		SC2->(dbSetOrder(1))
		if SC2->(dbSeek(xFilial("SC2") + cOPTmp))
			cOP := SC2->(C2_NUM + C2_ITEM + C2_SEQUEN)
			lRet := .T.
		Else
			Alert("Não foi possível gerar OP!")
			lRet := .F.
		Endif
	Endif

Return lRet

//Estorna requisições de estoque contra a OP
Static Function fcancReq(cOP, cNFSrv)
	*********************************
	Local cQuery := ""

	cQuery := "SELECT R_E_C_N_O_ AS RECSD3 "
	cQuery += "FROM " + RetSqlName("SD3") + " "
	cQuery += "WHERE "
	cQuery += "D3_FILIAL = '" + xFilial("SD3") + "' "
	cQuery += "AND D3_TM = '505' "
	cQuery += "AND D3_OP = '" + cOP + "' "
	cQuery += "AND D3_DOC = '" +"BN" + cValToChar(Val(cNFSrv)) + "' "
	cQuery += "AND D3_ESTORNO <> 'S' "
	cQuery += "AND D_E_L_E_T_ <> '*' "

	if Select("QRYD3ESTBEN") <> 0
		QRYD3ESTBEN->(dbCloseArea())
	Endif

	TCQuery cQuery Alias "QRYD3ESTBEN" New


	//Sempre estorna quando tiver requisiçaõ da mesma ordem de serviço para a mesma OP.
	//if QRYD3ESTBEN->RECSD3 <>  0
	//	if Aviso("Atenção","Existem requisições de estoque contra OPs desse beneficiamento. Deseja estornar essas requisições?",{"Sim","Não"}) <> 1
	//		Return .F.
	//	Endif
	//Endif

	While QRYD3ESTBEN->(!EOF())
		SD3->(dbSetOrder(8)) //D3_FILIAL+D3_DOC+D3_NUMSEQ
		SD3->(dbGoTo(QRYD3ESTBEN->RECSD3))

		//Se tiver dentro do mesmo mês, eu faço o estorno do movimento manual vinculado a entrada
		If SD3->D3_EMISSAO > GetMv("MV_ULMES")

			dbSelectArea("SD3")

			aDados := {}
			aAdd(aDados,{"D3_FILIAL" , SD3->D3_Filial  , Nil})
			aAdd(aDados,{"D3_DOC"    , SD3->D3_Doc     , Nil})
			aAdd(aDados,{"D3_NUMSEQ" , SD3->D3_NumSeq  , Nil})
			aAdd(aDados,{"D3_CHAVE"  , SD3->D3_Chave   , Nil})
			aAdd(aDados,{"D3_COD"    , SD3->D3_Cod     , Nil})
			aAdd(aDados,{"INDEX"     , 4               , Nil})

			Private lMsErroAuto    := .F.
			Private lMsHelpAuto    := .F.

			msExecAuto({|x,y| Mata240(x,y)},aDados,5)

			If lMsErroAuto
				CursorArrow()
				MostraErro()
				Return .F.
			End

		Else

			//Se a requisição foi feita no mês anterior, vou ter que analisar se preciso devolver o saldo para o estoque, antes de requisitar
			cQuery := "SELECT ISNULL(SUM(CASE WHEN D3_CF = 'RE0' THEN D3_QUANT ELSE 0 END),0) AS QTD_REQ, "
			cQuery += "       ISNULL(SUM(CASE WHEN D3_CF = 'DE0' THEN D3_QUANT ELSE 0 END),0) AS QTD_DEV "
			cQuery += "FROM " + RetSqlName("SD3") + " "
			cQuery += "WHERE "
			cQuery += "D3_FILIAL = '" + xFilial("SD3") + "' "
			cQuery += "AND D3_CF IN ('RE0','DE0') "
			cQuery += "AND D3_TM IN ('505','009') "
			cQuery += "AND D3_OP = '" + cOP + "' "
			cQuery += "AND D3_DOC = '" +"BN" + cValToChar(Val(cNFSrv)) + "' "
			cQuery += "AND D3_COD = '" + SD3->D3_COD + "' "
			cQuery += "AND D3_ESTORNO <> 'S' "
			cQuery += "AND D_E_L_E_T_ <> '*' "

			If Select("QRYDEVBEN") <> 0
				QRYDEVBEN->(dbCloseArea())
			Endif

			TCQuery cQuery Alias "QRYDEVBEN" New

			if QRYDEVBEN->QTD_REQ > QRYDEVBEN->QTD_DEV

				nQtdDev := QRYDEVBEN->QTD_REQ - QRYDEVBEN->QTD_DEV

				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1") + SD3->D3_COD))

				aDados := {}
				aAdd(aDados, {"D3_TM"     	, "022"					, Nil  })
				aAdd(aDados, {"D3_EMISSAO"	, dDataBase 			, Nil  })
				aAdd(aDados, {"D3_OP"  		, SD3->D3_OP			, Nil  })
				aAdd(aDados, {"D3_COD"    	, SD3->D3_COD 			, Nil  })
				aAdd(aDados, {"D3_DOC"    	, "BN" + cValToChar(Val(cNFSrv)) , Nil  })
				aAdd(aDados, {"D3_LOCAL"  	, SB1->B1_LOCPAD		, Nil  })
				aAdd(aDados, {"D3_QUANT"  	, nQtdDev		 		, Nil  })
				aAdd(aDados, {"D3_7HORA"  	, time() 				, Nil  })
				aAdd(aDados, {"D3_7USUARI"	, UsrRetName(__cUserID)	, Nil  })      
				aAdd(aDados, {"D3_OBS"		, "Devolução beneficiamento (pos virada saldos)", Nil })   

				Private lMsErroAuto := .F.
				Private lMostraErro := .T.

				msExecAuto({|x,y| Mata240(x,y)},aDados,3)

				If lMsErroAuto
					CursorArrow()
					MostraErro()
					Return .F.
				Endif
			Endif
		Endif
		QRYD3ESTBEN->(dbSkip())
	EndDo

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLA02A03  ºAutor  ³Microsiga           º Data ³  02/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a tela com o pedido de compra                         º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fChkPC(cNumPC)
	******************************
	Local cFiltraSC7  := ""

	Private aRotina   := {}
	Private cCadastro := "Edição Pedido"
	Private l120Auto  := .F.
	Private nTipoPed  := 1
	Private INCLUI    := .F.
	Private ALTERA    := .F.

	SC7->(DbSetOrder(1))
	If !SC7->(DbSeek(xFilial("SC7")+cNumPC))
		Aviso("Atenção","Pedido de compra não existe!",{"Ok"})
		Return
	EndIf

	CursorWait()

	cFiltraSC7 := ""
	cFiltraSC7 += "       C7_FILIAL  == '" + xFilial("SC7") + "' "
	cFiltraSC7 += " .And. C7_NUM     == '" + cNumPC + "' "

	SC7->(dbSetFilter({|| &cFiltraSC7C},cFiltraSC7C))

	MatA121()

	SC7->(dbClearFilter())

	CursorArrow()

Return

Static Function fProdXForn(aCols, cCodForn, cLojForn, aColsPar, nOpcAmarr)
	***************************************************************************
	Local aHeader := {}
	Local nOpcA := 0
	Local bConfirma := {|| nOpcA := 1, oFornxProd:End()}
	Local bCancel := {|| nOpcA := 0, oFornxProd:End()}
	Local lRet    := .F.
	Local i,y
	SX3->(dbSetOrder(2))
	SX3->(dbSeek("C7_PRODUTO"))
	aAdd(aHeader,{Trim("Codigo") , "TMP_CODPLA", SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Vazio().or. ExistCPO('SB1')",SX3->X3_Usado,SX3->X3_TIPO,"SB1",SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",".T."})
	SX3->(dbSeek("C7_PRODUTO"))
	aAdd(aHeader,{Trim("Cod.Fornecedor") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})
	SX3->(dbSeek("C7_DESCRI"))
	aAdd(aHeader,{Trim("Descrição Fornecedor") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"V",SX3->X3_VLDUSER})

	//Seleção de Pedidos de compra que comporão a nota de serviço
	oFornxProd := MSDialog():New(oMainWnd:nTop+150,oMainWnd:nLeft+5,oMainWnd:nBottom-100,oMainWnd:nRight-10,"Amarração Produto x Fornecedor",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oFornxProd:lEscClose  := .T.

	oPnlForxPrd:= tPanel():New(0,0,"",oFornxProd,,,,,,100,100)
	oPnlForxPrd:Align := CONTROL_ALIGN_ALLCLIENT

	oGDProdxForn := MsNewGetDados():New(000,000,182,248,GD_UPDATE,,,,,,,,,,oPnlForxPrd,aHeader,aCols)
	oGDProdxForn:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	Activate MSDialog oFornxProd On Init EnchoiceBar(oFornxProd,bConfirma,bCancel,,) Centered

	if nOpcA == 1
		if nOpcAmarr == 1
			aCols := oGDProdxForn:aCols
			For i := 1 to Len(aCols)
				if !Empty(aCols[i][gdFieldPos("TMP_CODPLA",aHeader)])
					SA5->(DbSetOrder(1))
					if SA5->(dbSeek(xFilial("SA5") + cCodForn + cLojForn + aCols[i][gdFieldPos("TMP_CODPLA",aHeader)]))
						If Empty(SA5->A5_CODPRF)
							RecLock("SA5",.F.)
							SA5->A5_CODPRF := aCols[i][gdFieldPos("C7_PRODUTO",aHeader)]
							SA5->(MsUnLock())
						Elseif AllTrim(SA5->A5_CODPRF) <> AllTrim(aCols[i][gdFieldPos("C7_PRODUTO",aHeader)])
							Alert("O produto '" + AllTrim(aCols[i][gdFieldPos("TMP_CODPLA",aHeader)]) + "' já está amarrado ao código '" + AllTrim(SA5->A5_CODPRF) + "' desse fornecedor!")
							Return .F.
						Endif
					Else
						RecLock("SA5",.T.)
						SA5->A5_FILIAL := xFilial("SA5")
						SA5->A5_FORNECE:= cCodForn
						SA5->A5_LOJA   := cLojForn
						SA5->A5_NOMEFOR:= Posicione("SA2",1,xFilial("SA2") + cCodForn + cLojForn,"A2_NOME")
						SA5->A5_PRODUTO:= aCols[i][gdFieldPos("TMP_CODPLA",aHeader)]
						SA5->A5_NOMPROD:= aCols[i][gdFieldPos("C7_DESCRI",aHeader)]
						SA5->A5_CODPRF := aCols[i][gdFieldPos("C7_PRODUTO",aHeader)]  
						SA5->(MsUnLock())
					Endif
				Endif
			Next i

			lRet := .T.
			MsgInfo("Clique novamente em carregar, para listar os itens da nota!")

		Else
			lRet := .T.
			aCols := oGDProdxForn:aCols
			For i := 1 to Len(aCols)
				if !Empty(aCols[i][gdFieldPos("TMP_CODPLA",aHeader)])

					//nPosAmr := aScan(aColsPar,{|xx| xx[1] == aCols[i][gdFieldPos("C7_PRODUTO",aHeader)]})
					nPosAmr := 0

					For y := 1 to Len(aColsPar)
						if Empty(aColsPar[y][2]) .and. AllTrim(aColsPar[y][1]) == AllTrim(aCols[i][gdFieldPos("C7_PRODUTO",aHeader)])
							nPosAmr := y
							Exit
						Endif
					Next y

					if nPosAmr > 0
						aColsPar[nPosAmr][2] := aCols[i][gdFieldPos("TMP_CODPLA",aHeader)]
					Endif
				Else
					lRet := .F.
					MsgInfo("Código da VedaMotors não informado para todos os produtos!")
					Exit
				Endif
			Next i
			For i := 1 to Len(aColsPar)
				if Empty(aColsPar[i][2])
					MsgInfo("Código da VedaMotors não informado para todos os produtos!")
					lRet := .F.
					Exit
				Endif
			Next i
		Endif
	Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLA105    ºAutor  ³Fabricio Cargnin    º Data ³  01/24/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a transferência para o CQ                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fTransfCQ(cProduto, nQuant , cFornece, cLoja, cNota, cSerie, cCodNFS, cItemNFS)
	*******************************************************************************************
	Local lRet:=.F.
	Local i,x
	Local aCabAuto      := {}
	Local aItem         := {}
	Local aItens        := {}
	Local cProduto

	//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	SD1->(dbSetOrder(1))
	if SD1->(dbSeek(xFilial("SD1") + cNota+cSerie+cFornece+cLoja+cCodNFS+cItemNFS))
		Private nBN001Pos := SD1->(RECNO()) //Variavel usada no Ponto de Entrada MA260NFQ
	Else
		DisarmTransaction()
		Alert("Item da nota de serviço não encontada!")
		Return .F.
	Endif                                                                                                     

	SA5->(DBSetOrder(1))
	If SA5->(DBSeek(xFilial("SA5")+cFornece+cLoja+cProduto))  
		If Empty(SA5->A5_SITU)  /// Define que produto passa por inspeção (Pré-aprovado)
			Reclock("SA5",.F.)
			SA5->A5_SITU:="C"
			SA5->(MSUnlock())
		Endif
	Endif

	aCabAuto := {}

	cDocumento := GetSX8Num("SD3","D3_DOC")

	While .T.	// Verificando se existe o documento sugerido no SD3
		SD3->(dbSetOrder(2))
		If !SD3->(dbSeek(xFilial("SD3")+cDocumento))// Se não tem o documento, aceita o mesmo
			Exit
		End
		cDocumento := GetSX8Num("SD3","D3_DOC")
		ConfirmSX8()
	End


	aAdd(aCabAuto,{cDocumento,dDataBase})

	SB1->(dBSetOrder(1))
	SB1->(dbSeek(xFilial("SB1")+cProduto))

	///SD1->(dbSetOrder(1))
	///SD1->(dbSeek(xFilial("SD1") + SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA)+cProduto))

	aItem := {}

	aAdd(aItem,SB1->B1_COD)  							//D3_COD
	aAdd(aItem,SB1->B1_DESC)  							//D3_DESCRI
	aAdd(aItem,SB1->B1_UM) 								//D3_UM
	aAdd(aItem,SB1->B1_LOCPAD)	 						//D3_LOCAL
	aAdd(aItem,"")										//D3_LOCALIZ
	aAdd(aItem,SB1->B1_COD) 							//D3_COD
	aAdd(aItem,SB1->B1_DESC)  							//D3_DESCRI
	aAdd(aItem,SB1->B1_UM) 								//D3_UM
	aAdd(aItem,GetMV("MV_CQ"))							//D3_LOCAL 
	aAdd(aItem,"")										//D3_LOCALIZ
	aAdd(aItem,"") 										//D3_NUMSERI
	aAdd(aItem,"")										//D3_LOTECTL //O Lote de todos os itens da nota será o mesmo
	aAdd(aItem," ") 									//D3_NUMLOTE
	aAdd(aItem,cTod(" ")) 								//D3_DTVALID
	aAdd(aItem,0.00) 									//D3_POTENCI
	aAdd(aItem,nQuant)									//D3_QUANT
	aAdd(aItem,0.00)									//D3_QTSEGUM
	aAdd(aItem," ")										//D3_ESTORNO
	aAdd(aItem," ")										//D3_NUMSEQ
	aAdd(aItem,"")										//D3_LOTECTL
	aAdd(aItem,cTod(" ")) 								//D3_DTVALID
	aAdd(aItem," ")										//D3_ITEMGRD
	//aAdd(aItem,CriaVar("D3_IDDCF",.f.))					//D3_IDDCF
	aAdd(aItem," "				)						//D3_OBSERVA

	aAdd(aCabAuto, aItem)

	Private lMsHelpAuto 	:= .T.
	Private lMsErroAuto 	:= .F.

	msExecAuto({|x,y|Mata261(x,y)},aCabAuto,3) //Inclui Transferencia

	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		lRet := .F.
	Else	
		lRet := .T.
	Endif

Return lRet

Static Function fVldVUnitD1()
	*****************************
	Local nVUnit  := &(ReadVar())
	Local lRet := .T.

	oT2BrwIt:aCols[oT2BrwIt:nAt][gdFieldPos("TMP_TOTAL",oT2BrwIt:aHeader)] := Round(nVUnit * oT2BrwIt:aCols[oT2BrwIt:nAt][gdFieldPos("TMP_QUANT",oT2BrwIt:aHeader)],TamSx3("D1_TOTAL")[2]) 

Return .T.

Static Function fVldQuantD1()
	*****************************
	Local nQuant  := &(ReadVar())
	Local lRet := .T.

	oT2BrwIt:aCols[oT2BrwIt:nAt][gdFieldPos("TMP_TOTAL",oT2BrwIt:aHeader)] := Round(nQuant * oT2BrwIt:aCols[oT2BrwIt:nAt][gdFieldPos("TMP_VUNIT",oT2BrwIt:aHeader)],TamSx3("D1_TOTAL")[2]) 

Return .T.


Static Function fGetQuant(nQuant, nQtdUsada, nQtdNF)
	****************************************************
	Local lRet := .F.
	Local nOpcA := 0
	Local nQtdMax := nQtdNF - nQtdUsada
	Local bConfirma := {|| iif(nQuant <= nQtdMax .and. nQuant > 0, nOpcA := 1, nOpcA := 0), iif(nOpcA == 1, oGetQtd:End(),MsgInfo("Quantidade inválida!"))}
	Local bCancel   := {|| nOpcA := 0, oGetQtd:End() }
	nQuant := nQtdMax

	oGetQtd := MSDialog():New(0,0,100,400,"Quantidade Empenhar:",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oGetQtd:lEscClose  := .T.

	oPnlGetQtd:= tPanel():New(0,0,"",oGetQtd,,,,,,100,100)
	oPnlGetQtd:Align := CONTROL_ALIGN_ALLCLIENT

	oTGetQ := TGet():New(05,05,bSetGet(nQuant),oPnlGetQtd,50,08,X3Picture("G1_QUANT"),{|| .T.},,,,,,.T.,,,,,,,,,,,,,,,,,"Quantidade:",1)

	Activate MSDialog oGetQtd On Init EnchoiceBar(oGetQtd,bConfirma,bCancel,,) Centered

	If nOpcA == 1
		lRet := .T.
	Else
		nQuant := 0
		lRet := .F.
	Endif
Return lRet

Static Function fVldQtdEmp(oObjeto)
	***********************************
	Local lRet := .T.

	If oObjeto:aCols[oObjeto:nAt][Len(oObjeto:aHeader)+1]
		if oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDNF", oObjeto:aHeader)] > 0
			nPos := aScan(oT2BrwIt:aCols, {|x| x[gdFieldPos("TMP_CODPROD",oT2BrwIt:aHeader)] == oObjeto:aCols[oObjeto:nAt][gdFieldPos("G1_COD", oObjeto:aHeader)]})
			if nPos > 0
				if (oT2BrwIt:aCols[nPos][gdFieldPos("TMP_QTDUSADA",oT2BrwIt:aHeader)] + oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDNF", oObjeto:aHeader)]) > oT2BrwIt:aCols[nPos][gdFieldPos("TMP_QUANT",oT2BrwIt:aHeader)]
					Alert("Saldo insuficiente para ativar esse item!")
					Return .F.
				Else 
					oT2BrwIt:aCols[nPos][gdFieldPos("TMP_QTDUSADA",oT2BrwIt:aHeader)] += oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDNF", oObjeto:aHeader)]
				Endif  
			Endif
		Endif
	Else
		if oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDNF", oObjeto:aHeader)] > 0
			nPos := aScan(oT2BrwIt:aCols, {|x| x[gdFieldPos("TMP_CODPROD",oT2BrwIt:aHeader)] == oObjeto:aCols[oObjeto:nAt][gdFieldPos("G1_COD", oObjeto:aHeader)]})
			if nPos > 0
				oT2BrwIt:aCols[nPos][gdFieldPos("TMP_QTDUSADA",oT2BrwIt:aHeader)] -= oObjeto:aCols[oObjeto:nAt][gdFieldPos("TMP_QTDNF", oObjeto:aHeader)]  
			Endif
		Endif
	Endif

	oT2BrwIt:ForceRefresh()

Return lRet

//Explode a estrutura do produto
Static function fExplode(cProduto, nQuant)
	**************************************
	Local i
	Local aEstrutura:= {}
	Local aArea 	:= GetArea()
	Local aAreaSB1 	:= SB1->(GetArea())
	Local cRevPai	:= ""
	Local cRevComp	:= ""
	Private nEstru 	:= 0
	aEstrutura := Estrut(cProduto, nQuant,.T.)  /// aEstrutura[i][3]=Componente   , aEstrutura[i][4] Quantidade

	SB1->(dbSetOrder(1))
	SB1->(dbSeek(xFilial("SB1") + cProduto))
	cRevPai:=SB1->B1_REVATU
		
	For i:=1 to len(aEstrutura)
		
		If aEstrutura[i][1]==1
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1") + aEstrutura[i][3]))

//			SG1->(dbSetOrder(1))
///			SG1->(dbSeek(xFilial("SG1") + aEstrutura[i][2]))
			
///			cRevPai := SG1->G1_REVFIM
			
			SG1->(dbSetOrder(2))
			SG1->(dbGoTo(aEstrutura[i][8]))
			cRevComp := SG1->G1_REVFIM
			
			ZD1->(DBSetOrder(3))/// ZD1_FILIAL+ZD1_DOC+ZD1_SERIE+ZD1_FORNEC+ZD1_LOJA+ZD1_COD
			
			if (cRevComp >= cRevPai)
				if (SB1->B1_TIPO <> "BN" .and. SB1->B1_TIPO <> 'MO') .AND. !('-SE'$SB1->B1_COD)
					if SB1->B1_FANTASM == 'S' .or. !ZD1->(DBSeek(ZF1->(ZF1_FILIAL+ZF1_DOC+ZF1_SERIE+ZF1_FORNEC+ZF1_LOJA)+SB1->B1_COD))  /// Caso seja fantasma ou se o produto não estiver na NF
						fExplode(aEstrutura[i][3], aEstrutura[i][4])
					Else
						aadd(aExplodiu,{aEstrutura[i][3], aEstrutura[i][4], SB1->B1_DESC})
					Endif
				Endif
			Else
				LOOP
			Endif
		Endif
	Next i

	RestArea(aAreaSB1)
	RestArea(aArea)

Return 

User Function Ce7Teste()
Local lRet := .T.

Return lRet