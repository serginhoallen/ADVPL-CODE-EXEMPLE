#Include 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"

Class LfViewJsn
	data oDlg
	data oTreeView
	data oTreeVie2
	data nCount
	data xJson
	data nCount2
	data xJson2
	method New() CONSTRUCTOR
	method ShowDlg()
	method Show2Dlg()
	method ShwDlgF()
	method TreeVUpd1()
	method TreeVUpd2()
	method TreeVUpdF()
endclass

method New() class LfViewJsn
	Self:nCount := 0
	Self:xJson  :=  ''
	Self:nCount2 := 0
	Self:xJson2 :=  ''
	Self:oTreeView := Nil
	Self:oTreeVie2 := Nil
return

method ShwDlgF(xJson,cTitulo,oObjDlg,lPastaId /*se utiliza campo ID com Folder*/,cNomeTag) class LfViewJsn
	local oSelf := self
	Local aCoors    := {0,0,520,480}
	Local aCorDBT	:= {0,0,220,220} //FWGetDialogSize(Self:oDlg)
	Local oFWLayer  := Nil
	Local oPainelDlg := Nil
	Private oSay := Nil
	Default cTitulo := "View Json"
	Default oObjDlg := Nil
	Self:xJson := xJson
	if !(oObjDlg == Nil )
		Self:oDlg := oObjDlg
		aCoors := FWGetDialogSize(oObjDlg)
	else
		DEFINE DIALOG Self:oDlg TITLE cTitulo FROM aCoors[1], aCoors[2] to aCoors[3], aCoors[4] PIXEL
		aCorDBT:= FWGetDialogSize(Self:oDlg)//	Retorno Array de coordenadas { nTop, nLeft, nBottom, nRight }.
	endif
	oFWLayer:= FWLayer():New()
	oFWLayer:Init( Self:oDlg,.T. )
	oFWLayer:addLine( "LINUP", 100, .T. )
	oFWLayer:addCollumn("COLESQ", 100, .T., "LINUP")
	oPainelDlg	:= oFWLayer:getColPanel( "COLESQ" ,"LINUP" )

	aCrdBotto:=int((oPainelDlg:nBottom/2))
	aCrdRight:=int((oPainelDlg:nright/2))
	//DBTree(): New ( [ nTop], [ nLeft], [ nBottom], [ nRight], [ oWnd], [ bChange], [ bRClick], [ lCargo], [ lDisable], [ oFont], [ cHeaders] )
	//Self:oTreeView := DbTree():New(0,0,aCorDBT[3]-5, aCorDBT[4]-5,self:oDlg,,,.T.,,)
	DEFINE DBTREE Self:oTreeView FROM 1,1 to aCrdBotto-5, aCrdRight-4 OF oPainelDlg PIXEL CARGO
	FwMsgRun(NIL, {|oSay| Self:TreeVUpdF(oSay,lPastaId,cNomeTag)  }, "Waiting...", "Calculing data and Input DbTree.")
	ACTIVATE MSDIALOG oSelf:oDlg CENTERED
	// ON INIT (  EnchoiceBar( oSelf:oDlg,{|| oSelf:DbClick()}, {|| oSelf:oDlg:End() } ) )
return

method ShowDlg(xJson,cTitulo,oObjDlg,lPastaId,cNomeTag,cNomRaiz) class LfViewJsn
	local oSelf := self
	Local aCoors    := {0,0,520,480}
	Local aCorDBT	:= {0,0,220,220} //FWGetDialogSize(Self:oDlg)
	Local lAtivaDlg	:= .T.
	Private oSay := Nil
	Default cTitulo := "View Json"
	Default oObjDlg := Nil
	Default cNomRais := "JsonLeef"
	Self:xJson := xJson
	if !(oObjDlg == Nil )
		Self:oDlg := oObjDlg
		aCoors := FWGetDialogSize(oObjDlg)
		lAtivaDlg	:= .F.
	else
		DEFINE DIALOG Self:oDlg TITLE cTitulo FROM aCoors[1], aCoors[2] to aCoors[3], aCoors[4] PIXEL
		aCorDBT:= FWGetDialogSize(Self:oDlg)//	Retorno Array de coordenadas { nTop, nLeft, nBottom, nRight }.
	endif
	nCrdBotto:= int((self:oDlg:nBottom/2))
	nCrdRight:= int((self:oDlg:nright/2))
	nAltMGT := (self:oDlg:nHeight / 2 ) - 20
	nLagMGT := (self:oDlg:nWidth / 2) - 10
	//DBTree(): New ( [ nTop], [ nLeft], [ nBottom], [ nRight], [ oWnd], [ bChange], [ bRClick], [ lCargo], [ lDisable], [ oFont], [ cHeaders] )
	//Self:oTreeView := DbTree():New(0,0,aCorDBT[3]-5, aCorDBT[4]-5,self:oDlg,,,.T.,,)
	//DEFINE DBTREE Self:oTreeView FROM 1,1 to aCrdBotto-2, aCrdRight-4 OF Self:oDlg PIXEL CARGO
	DEFINE DBTREE Self:oTreeView FROM  1,1 to nAltMGT, nLagMGT OF Self:oDlg PIXEL CARGO
	FwMsgRun(NIL, {|oSay| Self:TreeVUpd1(oSay,lPastaId,cNomeTag,cNomRaiz)  }, "Waiting...", "Calculing data and Input DbTree.")
	if lAtivaDlg
		ACTIVATE MSDIALOG oSelf:oDlg CENTERED
		// ON INIT (  EnchoiceBar( oSelf:oDlg,{|| oSelf:DbClick()}, {|| oSelf:oDlg:End() } ) )
	endif
return


method Show2Dlg(oJIDWRK, oJIDUPT,cRet) class LfViewJsn
	local oSelf := self
	Local oFWLayer := Nil
	Local cVarFlag:='O valor da propriedade'
	Local nLenVarF:=Len(cVarFlag)
	Local nPosPpd := 0
	Local cPropri := ''
	Private oSay := Nil
	Private oFontSay    := TFont():New('Tahoma', , -10)

	Self:xJson := oJIDWRK
	Self:xJson2 := oJIDUPT

	if len(cRet)>0
		if cVarFlag$cRet
			nPosPpd := 0
			nPosPpd:=(AT(cVarFlag,cRet)+nLenVarF)
			cTH:=Right(cRet,(Len(cRet)-nPosPpd))
			nPosFim:=AT(' ',cTH)
			cPropri:=alltrim(Left(cTH,nPosFim))
		endif
	endif
	DEFINE DIALOG Self:oDlg TITLE "Update" FROM 0,0 TO 600,950 PIXEL

	oFWLayer := FWLayer():New()
	oFWLayer:Init( Self:oDlg,.T. )
	oFWLayer:addCollumn( "ColEsq", 50, .T. )
	oFWLayer:addCollumn( "ColDir", 50, .T. )
// Cria Painel na Coluna da Direita
	oColDir		:= oFWLayer:getColPanel( "ColDir" )
// Cria Painel na Coluna da Esquerda
	oColEsq		:= oFWLayer:getColPanel( "ColEsq" )

	DEFINE DBTREE Self:oTreeView FROM 10,03 TO 220,220 OF oColEsq PIXEL CARGO
	DEFINE DBTREE Self:oTreeVie2 FROM 10,03 TO 220,220 OF oColDir PIXEL CARGO
	Self:oTreeView:BeginUpdate()    // Prepara o objeto para receber os itens
	Self:oTreeVie2:BeginUpdate()    // Prepara o objeto para receber os itens
	oSay1  := TSay():New( C(03),C(02),{||cRet  },Self:oDlg,,oFontSay,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,300,0016)
	FwMsgRun(NIL, {|oSay| Self:TreeVUpd2(oSay,cPropri)  }, "Waiting...", "Calculing data and Input DbTree.")
	Self:oTreeView:EndUpdate() // Finaliza a criação dos itens
	Self:oTreeVie2:EndUpdate() // Finaliza a criação dos itens

	ACTIVATE MSDIALOG oSelf:oDlg CENTERED
	// ON INIT (  EnchoiceBar( oSelf:oDlg,{|| oSelf:DbClick()}, {|| oSelf:oDlg:End() } ) )
return


method TreeVUpdF(oSay,lPastaId,cNomeTag) class LfViewJsn
	Local cTMPWKL
	Local nTamCol := 60
	Private nContaC := 1
	nContaC := 1
	if Valtype(Self:xJson) == "J"
		cTMPWKL:= Self:xJson:toJson()
	elseif 	Valtype(Self:xJson) == "C"
		cTMPWKL:=Self:xJson
	endif
	oJsonLF := JsonObject():New()
	oJsonLF:fromJson(cTMPWKL)
	Self:nCount := 0
	Self:nCount++
	DBADDTREE Self:oTreeView PROMPT Left( "View Json" + Space(nTamCol),nTamCol ) RESOURCE "FOLDER5","FOLDER6" CARGO StrZero( Self:nCount,3 ) OPENED
	mntjsn(oJsonLF,Strzero(Self:nCount,3),Self:oTreeView,/*Propri*/,/*cCrgUP*/,nTamCol,oSay,.T. /*Se tem cargo Dependencias deste fonte*/,lPastaId /*se utiliza campo ID com Folder*/,cNomeTag)
	DBENDTREE Self:oTreeView
	Self:oTreeView:TreeSeek("001")
	Self:oTreeView:Refresh()
return self

method TreeVUpd1(oSay,lPastaId,cNomeTag,cNomRaiz) class LfViewJsn
	Local cTMPWKL
	Local nTamCol := 60
	Default lPastaId :=.F.
	Default cNomRaiz := ''
	Private nContaC := 1
	nContaC := 1
	if Valtype(Self:xJson) == "J"
		cTMPWKL:= Self:xJson:toJson()
	elseif 	Valtype(Self:xJson) == "C"
		cTMPWKL:=Self:xJson
	endif
	oJsonLF := JsonObject():New()
	oJsonLF:fromJson(cTMPWKL)
	Self:nCount := 0
	Self:nCount++
	DBADDTREE Self:oTreeView PROMPT Left( cNomRaiz + Space(nTamCol),nTamCol ) RESOURCE "FOLDER5","FOLDER6" CARGO StrZero( Self:nCount,3 ) OPENED
	mntjsn(oJsonLF,Strzero(Self:nCount,3),Self:oTreeView,/*Propri*/,/*cCrgUP*/,nTamCol,oSay,,lPastaId,cNomeTag)
	DBENDTREE Self:oTreeView
	Self:oTreeView:TreeSeek("001")
	Self:oTreeView:Refresh()
return self


// aNames := oJsonLF:GetNames()

method TreeVUpd2(oSay,cPropri) class LfViewJsn
	Private nContaC := 1
	Self:nCount := 0
	DBADDTREE Self:oTreeView PROMPT Left( "Json Original" + Space(50),50 ) RESOURCE "FOLDER5","FOLDER6" CARGO StrZero( nContaC,3 ) OPENED
	mntjsn(Self:xJson,Strzero(Self:nCount,3),Self:oTreeView,cPropri,,50)
	DBENDTREE Self:oTreeView
	Self:oTreeView:TreeSeek("001")
	Self:oTreeView:Refresh()
	Self:oTreeView:TreeSeek("001")
	Self:oTreeView:Refresh()

	Self:nCount := 0
	nContaC := 1
	DBADDTREE Self:oTreeVie2 PROMPT Left( "Json Update" + Space(50),50 ) RESOURCE "FOLDER5","FOLDER6" CARGO StrZero( nContaC,3 ) OPENED
	mntjsn(Self:xJson2,Strzero(Self:nCount,3),Self:oTreeVie2,cPropri,,50)
	DBENDTREE Self:oTreeVie2
	Self:oTreeVie2:TreeSeek("001")
	Self:oTreeVie2:Refresh()
	Self:oTreeVie2:TreeSeek("001")
	Self:oTreeVie2:Refresh()

return

Static Function mntjsn(oJsonLF,cCount,oTreeView,cPropri,cCrgUP,nTamCol,oSay,lCrgDpnF,lPastaId,cNomeTag)
	Local xValue 	:= ''
	Local nI 		:= 0
	Local nZ 		:= 0
	Local aNames 	:= {}
	Local lDestac	:=.F.
	Local lTemPrp	:= .F.
	Local cCargoAtu  := ''
	Local lSay		:= .F.
	Default nTamCol := 50
	Default cPropri := ''
	Default cCrgUP 	:= ''
	Default oSay	:= Nil
	Default lCrgDpnF:=.F.
	lSay	:= !(oSay==Nil)
	cCount:=soma1(cCount,3)
	lTemPrp:= !(empty(cPropri))
	//
	// v v ((FWIsInCallStack("U_LFJIRM2Z"))
	// v v Ver com o procname
	IF valtype(oJsonLF) == 'A'
		nTotArr:= len(oJsonLF)
		if lSay
			ctxt:='Calculing data and Input DbTree, Processing a Array(1/'+alltrim(cvaltoChar(nTotArr))+')'
			oSay:SetText(ctxt)
			ProcessMessages()
		endif
		For nZ := 1 to nTotArr
			if lSay
				if Mod(nZ,5) == 0
					ctxt:='Calculing data and Input DbTree, Processing a Array('+alltrim(cvaltoChar(nZ))+'/'+alltrim(cvaltoChar(nTotArr))+')'
					oSay:SetText(ctxt)
					ProcessMessages()
				endif
			endif
			cNome := ''
			cItem := ''
			xValue := oJsonLF[nZ]
			lIsJson := ( valtype(xValue) == 'J' )
			lIsArray := ( valtype(xValue) == 'A' )
			nContaC++
			cCargoAtu := StrZero( nContaC,3 )
			cNumElem := ''
			lDestac:=.F.
			if lTemPrp
				if lIsJson
					cNome:=alltrim(cValToChar(xValue))
					lDestac:=(upper(cPropri) == upper(cNome))
				endif
			endif
			If lIsArray .or. lIsJson
				//	cItem := alltrim(cValToChar(xValue))
				cItem:=''
				if lPastaId
					if lIsJson
						aNomeTag:=StrTokArr(cNomeTag,'|')
//					aEval(aNomeTag,{|X| iif(xValue:HasProperty(X), cItem:=xValue[X], Nil)})
						aEval(aNomeTag,{|X| iif((xValue:HasProperty(X) .and. alltrim(cvaltochar(xValue[X]))==cNome), cItem:=xValue[X], Nil)})
					endif
				endif
				nLenIt:= len(cItem)
				if !(lIsJson)
					cNumElem := iif(nLenIt>0,'('+cValToChar(nLenIt)+')','')
				endif
				cPrntItem:=''
				if lIsJson .and. !Empty(cItem)
					cPrntItem:=Left( '('+cItem+')'+cNumElem + Space(nTamCol),nTamCol )
				endif
				if lDestac
					DBADDTREE oTreeView PROMPT cPrntItem RESOURCE "F5_VERM","F5_VERM" CARGO cCargoAtu OPENED
				else
					DBADDTREE oTreeView PROMPT cPrntItem RESOURCE "FOLDER5","FOLDER6" CARGO cCargoAtu OPENED
				endif
				mntjsn(xValue,cCount,oTreeView,cPropri,cCargoAtu,nTamCol,oSay,,lPastaId,cNomeTag)
				DBENDTREE oTreeView
			ElseIf valtype(xValue) != 'U'
				cItem := alltrim(cvaltochar(xValue))
				if lDestac
					DBADDITEM oTreeView PROMPT cItem RESOURCE "upderror17" CARGO cCargoAtu
					if !(empty(cCrgUP)) .and. val(cCount) > 1
						oTreeView:TreeSeek(cCrgUP)
						oTreeView:SetFocus()
						oTreeView:Refresh()
						// Colocado duas vezes para posicionar na linha onde esta o texto
						// porque se buscar uma vez posiciona no Item pai.
						oTreeView:TreeSeek(cCrgUP)
						oTreeView:SetFocus()
						oTreeView:Refresh()
						oTreeView:ChangeBMP("F5_VERM","F5_VERM")
						oTreeView:Refresh()

						oTreeView:TreeSeek(cCargoAtu)
						oTreeView:SetFocus()
						oTreeView:Refresh()
						// Colocado duas vezes para posicionar na linha onde esta o texto
						// porque se buscar uma vez posiciona no Item pai.
						oTreeView:TreeSeek(cCargoAtu)
						oTreeView:SetFocus()
						oTreeView:Refresh()
					endif
				else
					DBADDITEM oTreeView PROMPT cItem  CARGO cCargoAtu
				endif
			Endif
		Next
	ElseIf valtype(oJsonLF) == 'J'
		aNames := oJsonLF:GetNames()
		nTotArr:=Len(aNames)
		if lSay
			ctxt:='Calculing data and Input DbTree, Processing a Json(1/'+alltrim(cvaltoChar(nTotArr))+')'
			oSay:SetText(ctxt)
			ProcessMessages()
		endif
		cNome := ''
		For nI := 1 to nTotArr
			if lSay
				if Mod(nI,5) == 0
					ctxt:='Calculing data and Input DbTree, Processing a Json('+alltrim(cvaltoChar(nI))+'/'+alltrim(cvaltoChar(nTotArr))+')'
					oSay:SetText(ctxt)
					ProcessMessages()
				endif
			endif
			cItem := ''
			nContaC++
			cCargoAtu := StrZero( nContaC,3 )
			xValue := oJsonLF[aNames[nI]]
			cNome := alltrim(aNames[nI])
			lDestac:=.F.
			if lTemPrp
				lDestac:=(upper(cPropri) == upper(cNome))
			endif
			lIsJson := ( valtype(xValue) = 'J' )
			lIsArray := ( valtype(xValue) == 'A' )
			if valtype(xValue) == 'A'
				nLenIt := Len(xValue)
				cNumElem := '' // iif(nLenIt>0,'('+cValToChar(nLenIt)+')','')
//				cPrntItem:=Left( AllTrim( cNome )+cNumElem + Space(nTamCol),nTamCol )
				cPrntItem:=''
				cItem:=''
				if lPastaId
					if cNome $(cNomeTag)
						cItem := cNome
					endif
				endif
				if lIsJson .and. !Empty(cItem)
					cPrntItem:=Left( '('+cItem+')'+cNumElem + Space(nTamCol),nTamCol )
				endif
				if lDestac
//					cNome :='<b><font color="#FF0000">'+cNome+'</font></b>'
					DBADDTREE oTreeView PROMPT cPrntItem RESOURCE "F5_VERM","F5_VERM" CARGO cCargoAtu OPENED
				else
					DBADDTREE oTreeView PROMPT cPrntItem RESOURCE "FOLDER5","FOLDER6" CARGO cCargoAtu OPENED
				endif
				mntjsn(xValue,cCount,oTreeView,cPropri,cCargoAtu,nTamCol,oSay,,lPastaId,cNomeTag)
				DBENDTREE oTreeView
			elseif valtype(xValue) == 'J'
				cPrntItem:=''
				nLenIt := Len(xValue)
				cNumElem := iif(nLenIt>1,'('+cValToChar(nLenIt)+')','')
				cPrntItem:=Left( AllTrim( cNome ) +cNumElem + Space(nTamCol),nTamCol )
				cItem:=''
				if lPastaId
					aNomeTag:=StrTokArr(cNomeTag,'|')
					aEval(aNomeTag,{|X| iif((xValue:HasProperty(X) .and. alltrim(cvaltochar(xValue[X]))==cNome), cItem:=xValue[X], Nil)})
				endif
				if lIsJson .and. !Empty(cItem)
					cPrntItem:=Left( '('+cItem+')'+cNumElem + Space(nTamCol),nTamCol )
				endif
				if lDestac
					//cNome :='<b><font color="#FF0000">'+cNome+'</font></b>'
					DBADDTREE oTreeView PROMPT cPrntItem RESOURCE "F5_VERM","F5_VERM" CARGO cCargoAtu OPENED
				else
					DBADDTREE oTreeView PROMPT cPrntItem RESOURCE "FOLDER5","FOLDER6" CARGO cCargoAtu OPENED
				endif
				mntjsn(xValue,cCount,oTreeView,cPropri,cCargoAtu,nTamCol,oSay,,lPastaId,cNomeTag)
				DBENDTREE oTreeView
			ElseIf valtype(xValue) != 'U'
				cItem := cNome + ' : '+ alltrim(cvaltochar(xValue))
				if lDestac
					// cItem :='<b><font color="#FF0000">'+cItem+'</font></b>'
					// upderror17.png
					DBADDITEM oTreeView PROMPT cItem RESOURCE "upderror17" CARGO cCargoAtu
					if !(empty(cCrgUP)) .and. val(cCount) > 1
						if oTreeView:TreeSeek(cCrgUP)
							oTreeView:SetFocus()
							oTreeView:TreeSeek(cCrgUP)
							oTreeView:SetFocus()
							oTreeView:Refresh()
							oTreeView:ChangeBMP("F5_VERM","F5_VERM")
							oTreeView:Refresh()
						endif
						oTreeView:TreeSeek(cCargoAtu)
						oTreeView:SetFocus()
						oTreeView:Refresh()
						// Colocado duas vezes para posicionar na linha onde esta o texto
						// porque se buscar uma vez posiciona no Item pai.
						oTreeView:TreeSeek(cCargoAtu)
						oTreeView:SetFocus()
						oTreeView:Refresh()
					endif

				else
					DBADDITEM oTreeView PROMPT cItem CARGO cCargoAtu  // adiciona o item
				endif
			Endif
		Next
	else
		//Alert("TEcle para Continuar")
		nContaC++
		cCargoAtu := StrZero( nContaC,3 )

		//TESTE DE ENTRA AQUI
		cItem := alltrim(cvaltochar(xValue))
		lDestac:=.F.
		if lTemPrp
			lDestac:=(upper(cPropri) == upper(cItem))
		endif
		cItem += "FORA"
		if lDestac
			DBADDITEM oTreeView PROMPT cItem RESOURCE "upderror17" CARGO cCargoAtu
			if !(empty(cCrgUP))
				oTreeView:TreeSeek(cCrgUP)
				oTreeView:Refresh()
				// Colocado duas vezes para posicionar na linha onde esta o texto
				// porque se buscar uma vez posiciona no Item pai.
				if oTreeView:TreeSeek(cCrgUP)
					oTreeView:Refresh()
					oTreeView:SetFocus()
					oTreeView:Refresh()
					oTreeView:ChangeBMP("F5_VERM","F5_VERM")
					oTreeView:Refresh()
				endif

				oTreeView:TreeSeek(cCargoAtu)
				oTreeView:Refresh()
				// Colocado duas vezes para posicionar na linha onde esta o texto
				// porque se buscar uma vez posiciona no Item pai.
				oTreeView:TreeSeek(cCargoAtu)
				oTreeView:Refresh()
				oTreeView:SetFocus()
				oTreeView:Refresh()
			endif
		else
			DBADDITEM oTreeView PROMPT cItem CARGO cCargoAtu
		endif
	Endif
return

//	DbSelectarea(oTreeView:cArqTree)
//	DbSetorder(4)
//	(oTreeView:cArqTree)->T_CARGO


USer Function GETIMG()
	Local aArquivos := GetResArray("*.png")
	Local nTotal := Len(aArquivos)
	Local nArqAtu := 0
	Local cPasta	:= 'c:\leef\pngrpo\'
	ProcRegua(nTotal)
	//Percorre todos os arquivos
	For nArqAtu := 1 To nTotal
		//Incrementa a régua
		IncProc("Extraindo arquivo " + cValToChar(nArqAtu) + " de " + cValToChar(nTotal) + "...")

		//Pega o nome do arquivo atual
		cArqui := aArquivos[nArqAtu]

		//Extrai o arquivo dentro da pasta selecionada
		Resource2File(cArqui, cPasta + cArqui)
	Next

return


// BACKUP DA FUNCAO 
//  Static Function mntjsn(oJsonLF,nCount,oTreeView,cPropri,nCargArr,cCrgUP)
//  	Local xValue 	:= ''
//  	Local nI 		:= 0
//  	Local nZ 		:= 0
//  	Local aNames 	:= {}
//  	Local lDestac	:=.F.
//  	Local lTemPrp	:= .F.
//  	Local cCargoAtu  := ''
//  	Default cPropri := ''
//  	Default nCargArr:= 1
//  	Default cCrgUP 	:= ''
//  	lTemPrp:= !(empty(cPropri))
//  	IF valtype(oJsonLF) == 'A'
//  		For nZ := 1 to len(oJsonLF)
//  			xValue := oJsonLF[nZ]
//  			lIsJson := ( valtype(xValue) == 'J' )
//  			lIsArray := ( valtype(xValue) == 'A' )
//  			nCount++
//  			lDestac:=.F.
//  			if lTemPrp
//  				cNome:=alltrim(cValToChar(xValue))
//  				lDestac:=(upper(cPropri) == upper(cNome))
//  			endif
//  			If lIsArray .or. lIsJson
//  				cCargoAtu:=strzero(nCargArr,3)+StrZero( nCount,3 )
//  				if lDestac
//  					cItem :=alltrim(cValToChar(xValue))
//  					DBADDTREE oTreeView PROMPT Left( '('+cItem+')' + Space(50),50 ) RESOURCE "F5_VERM","F5_VERM" CARGO cCargoAtu OPENED
//  				else
//  					DBADDTREE oTreeView PROMPT Left( '('+cValToChar(xValue)+')' + Space(50),50 ) RESOURCE "FOLDER5","FOLDER6" CARGO cCargoAtu OPENED
//  				endif
//  				nCargArr++
//  				mntjsn(xValue,nCount,oTreeView,cPropri,@nCargArr,cCargoAtu)
//  				DBENDTREE oTreeView
//  			ElseIf valtype(xValue) != 'U'
//  				cItem := alltrim(cvaltochar(xValue))
//  				if lDestac
//  					DBADDITEM oTreeView PROMPT cItem RESOURCE "upderror17" CARGO StrZero( nCount,3 )
//  					if !(empty(cCrgUP))
//  						cCargoAtu  :=oTreeView:GetCargo()
//  						oTreeView:TreeSeek(cCrgUP)
//  						oTreeView:Refresh()
//  						// Colocado duas vezes para posicionar na linha onde esta o texto
//  						// porque se buscar uma vez posiciona no Item pai.                
//  						oTreeView:TreeSeek(cCrgUP)
//  						oTreeView:Refresh()
//  						oTreeView:ChangeBMP("F5_VERM","F5_VERM")
//  						oTreeView:Refresh()
//  
//  						oTreeView:TreeSeek(cCargoAtu)
//  						oTreeView:Refresh()
//  						// Colocado duas vezes para posicionar na linha onde esta o texto
//  						// porque se buscar uma vez posiciona no Item pai.                
//  						oTreeView:TreeSeek(cCargoAtu)
//  						oTreeView:Refresh()
//  					endif
//  				else
//  					DBADDITEM oTreeView PROMPT cItem RESOURCE "Checked" CARGO StrZero( nCount,3 )
//  				endif
//  			Endif
//  		Next
//  	ElseIf valtype(oJsonLF) == 'J'
//  		aNames := oJsonLF:GetNames()
//  		For nI := 1 to len(aNames)
//  			xValue := oJsonLF[aNames[nI]]
//  			cNome := alltrim(aNames[nI])
//  			lDestac:=.F.
//  			if lTemPrp
//  				lDestac:=(upper(cPropri) == upper(cNome))
//  			endif
//  			lIsJson := ( valtype(xValue) = 'J' )
//  			nCount++
//  			if valtype(xValue) == 'A'
//  				cCargoAtu:=strzero(nCargArr,3)+StrZero( nCount,3 )
//  				if lDestac
//  //					cNome :='<b><font color="#FF0000">'+cNome+'</font></b>'
//  					DBADDTREE oTreeView PROMPT Left( AllTrim( cNome )+'('+cValToChar(len(xValue))+')' + Space(50),50 ) RESOURCE "F5_VERM","F5_VERM" CARGO cCargoAtu OPENED
//  				else
//  					DBADDTREE oTreeView PROMPT Left( AllTrim( cNome )+'('+cValToChar(len(xValue))+')' + Space(50),50 ) RESOURCE "FOLDER5","FOLDER6" CARGO cCargoAtu OPENED
//  				endif
//  				nCargArr++
//  				mntjsn(xValue,nCount,oTreeView,cPropri,@nCargArr,cCargoAtu)
//  				DBENDTREE oTreeView
//  			elseif valtype(xValue) == 'J'
//  				cCargoAtu:=strzero(nCargArr,3)+StrZero( nCount,3 )
//  				if lDestac
//  					//cNome :='<b><font color="#FF0000">'+cNome+'</font></b>'
//  					DBADDTREE oTreeView PROMPT Left( AllTrim( cNome ) + Space(50),50 ) RESOURCE "F5_VERM","F5_VERM" CARGO cCargoAtu OPENED
//  				else
//  					DBADDTREE oTreeView PROMPT Left( AllTrim( cNome ) + Space(50),50 ) RESOURCE "FOLDER5","FOLDER6" CARGO cCargoAtu OPENED
//  				endif
//  				nCargArr++
//  				mntjsn(xValue,nCount,oTreeView,cPropri,@nCargArr,cCargoAtu)
//  				DBENDTREE oTreeView
//  			ElseIf valtype(xValue) != 'U'
//  				cItem := cNome + ' : '+ alltrim(cvaltochar(xValue))
//  				if lDestac
//  					// cItem :='<b><font color="#FF0000">'+cItem+'</font></b>'
//  					// upderror17.png
//  					DBADDITEM oTreeView PROMPT cItem RESOURCE "upderror17" CARGO StrZero( nCount,3 )
//  					if !(empty(cCrgUP))
//  						cCargoAtu  :=oTreeView:GetCargo()
//  						oTreeView:TreeSeek(cCrgUP)
//  						oTreeView:Refresh()
//  						// Colocado duas vezes para posicionar na linha onde esta o texto
//  						// porque se buscar uma vez posiciona no Item pai.                
//  						oTreeView:TreeSeek(cCrgUP)
//  						oTreeView:Refresh()
//  						oTreeView:ChangeBMP("F5_VERM","F5_VERM")
//  						oTreeView:Refresh()
//  
//  						oTreeView:TreeSeek(cCargoAtu)
//  						oTreeView:Refresh()
//  						// Colocado duas vezes para posicionar na linha onde esta o texto
//  						// porque se buscar uma vez posiciona no Item pai.                
//  						oTreeView:TreeSeek(cCargoAtu)
//  						oTreeView:Refresh()
//  					endif
//  
//  				else
//  					DBADDITEM oTreeView PROMPT cItem RESOURCE "Checked" CARGO StrZero( nCount,3 )
//  				endif
//  			Endif
//  		Next
//  	else
//  		nCount++
//  		cItem := alltrim(cvaltochar(xValue))
//  		lDestac:=.F.
//  		if lTemPrp
//  			lDestac:=(upper(cPropri) == upper(cItem))
//  		endif
//  		if lDestac
//  			DBADDITEM oTreeView PROMPT cItem RESOURCE "upderror17" CARGO StrZero( nCount,3 )
//  		else
//  			DBADDITEM oTreeView PROMPT cItem RESOURCE "Checked" CARGO StrZero( nCount,3 )
//  		endif
//  	Endif
//  return
