#INCLUDE "PROTHEUS.CH"
#Include 'TOTVS.CH'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'topconn.ch'
#include 'parmtype.ch'
#INCLUDE "DBTREE.CH

User Function L4TSRC()
	Local aNFonte := {}
	Local aTamCmp	:=Array(5)
	Local aHeader := Array(5)
	Local nKK := 0
	Private aFontes := {}
	Private lRunDblClick 	:= .T.
	Private oDlgTemp 	as  object
	Private oTCBRWSrc 	as  object
	Private oColDir 	as  object
	Private oColEsq 	as  object
	PRivate oFWLayer    as  object
	PRivate oButtSaida  as  Object
	Private oMGetTxt    as  Object
	PRivate oTBar  as   Object
	PRivate oButtFnt  as    Object
	Private oOk := LoadBitmap(GetResources(), "LBOK")
	Private oNo := LoadBitmap(GetResources(), "LBNO")
	Private oSay := Nil
	Private lAtivoSubF	:= .F.
	Private nNivelLmt		:= 2
	Private bObject     := {|| JsonObject():New()}

	Private cMsgTxt := ''
	// Private aimg1 := GetResArray("*.svg")
	// Private aimg2 := GetResArray("*.png")
	aNFonte:=U_FntCstm()
	If len(aNFonte) > 0
		For nKK:=1 to len(aNFonte)
			if len(aDatSrc:=SrcCodeI(aNFonte[nKK])) > 0
				aadd(aFontes,{.F.,aDatSrc[1],dtoc(aDatSrc[4]),iif(len(aDatSrc)>4,aDatSrc[5],"")})
			endif
		Next
		aHeader[1]:='Marca'
		aHeader[2]:='Fonte'
		aHeader[3]:='Data'
		aHeader[4]:='Hora'
		aTamCmp[1]:= 6
		aTamCmp[2]:= 20
		aTamCmp[3]:= 10
		aTamCmp[4]:= 10
		cbline:=MontBline(aFontes,'aFontes','oTCBRWSrc')
		oDlgTemp := MSDialog():New( 092,132,615,989,"Fontes do RPO Custom",,,.F.,,,,,,.T.,,,.T. )
		oFWLayer := FWLayer():New()
		oFWLayer:Init( oDlgTemp,.T. )

		oFWLayer:addCollumn( "ColEsq", 50, .T.)
		oFWLayer:addCollumn( "ColDir", 50, .T.)

		oColEsq		:= oFWLayer:getColPanel( "ColEsq")
		oColDir		:= oFWLayer:getColPanel( "ColDir" )
		//aCooPD    := FWGetDialogSize(oColDir)

		nAltMGT := (oColEsq:nHeight / 2 ) - 60
		nLagMGT := (oColEsq:nWidth / 2) - 10
		//LfAdMrCl(p_aAMark)

		oTCBRWSrc:= TCBrowse():New(5,5,nLagMGT,nAltMGT,,,aTamCmp,oColEsq,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
		oTCBRWSrc:aHeaders:=aHeader
		oTCBRWSrc:SetArray( aFontes )
		oTCBRWSrc:bLine := {|| &cbLine }
		oTCBRWSrc:bHeaderClick 	:= {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, aEval(aFontes, {|e| e[1] := !e[1]}), LFHeadOrd(@oTCBRWSrc, @aFontes, nCol)),lRunDblClick := !lRunDblClick, oTCBRWSrc:Refresh()}
		oTCBRWSrc:lHScroll   	:= .T.
		oTCBRWSrc:bRClicked 		:= { |o,x,y| MenuPop(o,x,y) }
		oTCBRWSrc:bLDblClick := { || fLDblClick(aFontes) }
		oTCBRWSrc:refresh()
		oTBar := TBar():New( oDlgTemp, 48, 48, .T.,,,, .T. )
		//oButtFnt := TBtnBmp():NewBar( 'data_database_storage_repository_file_icon',,,,'Fontes Custom', {|| U_L4TSRC() },.F., oTBar, .T., { || .T. },'' , .F.,,, 1,"FontesRPO",,,, .T. )
		//oButtFnt:SetHasText( .F. ) // Não terá texto no botão
		//oButtFnt:cToolTip  := "Checar os Fontes do RPO Custom."+CRLF+"Lista as Funções contidas no fonte."+CRLF+"Lista as dependências de cada Função."+CRLF+"As Dependências são as funções chamadas pela Função do Fonte)."+CRLF+"Esta analise vai somente até o primeiro nivel."

		oBTNLEEF := TBtnBmp():NewBar( 'repimg32',,,,'Gera UML', {|| FwMsgRun(NIL, {|oSay| LeefUML(oSay) },'Gerando UML ... ',"Gerando UML") },.F., oTBar, .T., { || .T. },'' , .F.,,, 1,,,,, .T. )
		oButtUML := TBtnBmp():NewBar( 'Pesquisa',,,,'Gera UML', {|| FwMsgRun(NIL, {|oSay| GeraUML(oSay) },'Gerando UML ... ',"Gerando UML") },.F., oTBar, .T., { || .T. },'' , .F.,,, 1,,,,, .T. )
		//oBtnFind := TBtnBmp2():New( 003,140,26,26,'Pesquisa',,,,{||BCFindEmp(@oList,@cGetPesq)},oFind,,,.T. )

		//oButtUML:SetHasText( .f. ) // Não terá texto no botão
		oButtUML:cToolTip  := "Checar os Fontes do RPO Custom."+CRLF+"Lista as Funções contidas no fonte."+CRLF+"Lista as dependências de cada Função."+CRLF+"As Dependências são as funções chamadas pela Função do Fonte)."+CRLF+"Esta analise vai somente até o primeiro nivel."

		oButtSaida := TBtnBmp():NewBar( 'data_database_storage_repository_file_icon',,,,'Sair', {|| oDlgTemp:End() },.F., oTBar, .T., { || .T. },'' , .F.,,, 1,"Sair",,,, .T. )
		oButtSaida:SetHasText( .T. ) // Não terá texto no botão
		oButtSaida:cToolTip  := "Checar os Fontes do RPO Custom."+CRLF+"Lista as Funções contidas no fonte."+CRLF+"Lista as dependências de cada Função."+CRLF+"As Dependências são as funções chamadas pela Função do Fonte)."+CRLF+"Esta analise vai somente até o primeiro nivel."

		nAltMGT := (oColDir:nHeight / 2 ) - 50
		nLagMGT := (oColDir:nWidth / 2) - 10

//		oMGetTxt     := TMultiGet():New( 2,2,{|u| If(PCount()>0,cMsgTxt:=u,cMsgTxt)},oColDir,nLagMGT,nAltMGT,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )



		//@ 2,2 Button oButCanc Prompt "Sair"   Size 32, 12 Pixel Action (oDlgTemp:End() ) ;
			//	Message "Sair da janela" Of oDlgTemp
		Activate MSDialog oDlgTemp Center
	Else
		MsgStop("Nenhum fonte encontrado no RPO Custom.")
	Endif
return


Static Function fLDblClick(aFontes)
	aFontes[oTCBRWSrc:nAt][1] := ( ! aFontes[oTCBRWSrc:nAt][1] )
	oTCBRWSrc:Refresh()
	oTCBRWSrc:DrawSelect()
Return( NIL )

static function Montbline(aArrFnt,cNomeArr,cNomObj)
	Local aCmpBlin:={}
	Local nTT:=0
	Local cbLine := ''
	aeval(aArrFnt[1],{|X| nTT++ , iif(!(valtype(X) == 'A') .and. nTT>1,aadd(aCmpBlin, cNomeArr+'['+cNomObj+':nAt, '+alltrim(cvaltochar(int(nTT)))+']'),Nil)})
	cMArca:= 'IIF('+cNomeArr+'['+cNomObj+':nAt, 1], oOk, oNo),'
	nTT:=0
	cbLine:='{ '+cMArca
	aeval(aCmpBlin,{|X| nTT++ , cbLine += alltrim(cValtochar(X)) + ", "})
	cbLine:= left(cbLine,len(cbLine)-2) + ' }'
return(cbline)

Static function GeraUML(oSay)
	Local nKK := 0
	Local aRetFnt := {}
	Local oRetJUML := Nil
	Local bObject 	:= {|| JsonObject():New()}
	Default oSay := Nil
	For nkk:=1 to len(aFontes)
		if aFontes[nkk,1]
			cNomFnt := aFontes[nKK, 02 ]
			oSay:SetText("Analisando as Funções e Classes do Fonte "+cNomFnt)
			ProcessMessages()
			oRetJUML:= eval(bObject)
			oRetJUML:=LFReqFct(cNomFnt, aFontes[nKK], aFontes)
			aadd(aRetFnt,eval(bObject))
			aRetFnt[Len(aRetFnt)]:=oRetJUML
			FreeObj(oRetJUML)
		endif
	Next
	cUmlWbs := UmlWbs('Projeto Medlive TudoEntregue consumo API',aRetFnt)
	memowrite('C:\leef\Projetoteste.puml',cUmlWbs)
Return

Static function LeefUML(oSay)
	Local nKK := 0
	Local nKT := 0
	Local cSource:= ''
	Local aLinesSrc:= {}
	Local cDiagrama :=''
	Local bObject     := {|| JsonObject():New()}
	Local oJProtDoc := Nil
	Private aFNTVRF := {}
	Private aLnSrcLF := {}
	Private aNmSrcLF := {}
	Private aGetResc := {}
	Private aGResour := {}
	Private aLinhaAll:= {}
	Private aLinSrcAll:= {}
	Private aCombina :={}
	Private aRPOFnts := GetSrcArray("*.*", 3)
	Default oSay := Nil
	For nkk:=1 to len(aFontes)
		if aFontes[nkk,1]
			cSource:=upper(alltrim(aFontes[nKK, 02 ]))
			oSay:SetText("Analisando as Funções e Classes do Fonte "+cSource)

			// Recebe o nome do Fonte
			aLinhaAll:={}
			aLinhaAll:=U_LFGetScr(cSource)
			// Linha toda do Fonte
			For nKT:=1 to len(aLinhaAll)
				aadd(aLinSrcAll,{cSource,aLinhaAll[nKt],nKt})
			next
			// Recebe o nome do Fonte
			aLinesSrc:={}
			aLinesSrc:=U_LFSrcChk(cSource)
			// Tipo-Func-class-
			// Nome da Função
			// Linha da Função no Fonte

			// For next para inserir um elemento em cada item, posicao 1, o nome do fonte.
			// ficando nomedo fonte, nome da funcao e linha do fonte da posicao da função
			For nKT:=1 to len(aLinesSrc)
				nElemLin:= Len( aLinesSrc[ nKT ] ) + 1
				ASize( aLinesSrc[ nKT ], nElemLin )
				AIns( aLinesSrc[ nKT ], 1 )
				aLinesSrc[ nKT, 1 ] := cSource
				nElemLin:= Len( aLinesSrc[ nKT ] ) + 1
				ASize( aLinesSrc[ nKT ], nElemLin )
				AIns( aLinesSrc[ nKT ], nElemLin )
				aLinesSrc[ nKT, nElemLin ] := 'LFCL'+strzero(nKT,6)
				aadd(aNmSrcLF,aLinesSrc[ nKT])
			Next
			//SrcFile Name, Type(FunctionClass), FunctionClass Name, #Line of FunctionClass in SrcFile, Json Protheus Doc
			ProcessMessages()
			aGetResc:=GetDP(cSource)
			For nKT:=1 to len(aGetResc)
				cNomFnchmd:=upper(alltrim(aGetResc[ nKT,3 ]))
				npos:=0
				if (npos:=ascan(aRPOFnts,{|X| upper(alltrim(X))==cNomFnchmd})) > 0
					if !('.PRX' $ cNomFnchmd) .and. !('#'$cNomFnchmd)
						nElemLin:= Len( aGetResc[ nKT ] ) +2
						ASize( aGetResc[ nKT ], nElemLin )
						AIns( aGetResc[ nKT ], 1 )
						aGetResc[ nKT, 1 ] := cSource
						aGetResc[ nKT, 1 ] := cSource
						AIns( aGetResc[ nKT ], nElemLin )
						aGetResc[ nKT,  nElemLin ] := 'GTDP'+strzero(nKT,6)
						aadd(aGResour,aGetResc[ nKT])
					endif
				endif
			Next
			//FileSource Name, FunctionCall Name, CalledFunction Name, FileSource Name CalledFunction, ID
			aadd(aFNTVRF,cSource)

		endif
	Next
	RotinaB(aGResour,aLinSrcAll,aFNTVRF,oSay)
	aCruza:={}
	nTamSrc:=Len(aNmSrcLF)

	For nKt:=1 to nTamSrc
		//1-SrcFile Name
		//2-Type(FunctionClass)
		//3-FunctionClass Name
		//4-#Line of FunctionClass in SrcFile
		oJProtDoc := Eval(bObject)
		oJProtDoc := aNmSrcLF[nKt,5]
		cfuncaoSrc:=alltrim(upper(aNmSrcLF[nKt,3]))
		cNomeSrc:=alltrim(upper(aNmSrcLF[nKt,1]))
		cIdSrc:=alltrim(upper(aNmSrcLF[nKt,6]))

		for nKK:=1 to len(aGResour)
			// FileSource Name,
			// FunctionCall Name,
			// CalledFunction Name,
			// FileSource Name CalledFunction
			cCHAMA:=alltrim(upper(aGResour[nKK,2]))
			cFunChmda:=alltrim(upper(aGResour[nKK,3]))
			cArqFChd:=alltrim(upper(aGResour[nKK,4]))
			cIdchmda:=alltrim(upper(aGResour[nKK,5]))
			if left(cFunChmda,2)== 'U_'
				cFunChmda := StrTran(cFunChmda,'U_','',1,1)
			endif
			if left(cCHAMA,2)== 'U_'
				cCHAMA := StrTran(cCHAMA,'U_','',1,1)
			endif
			nLina:=0
			if cCHAMA == cfuncaoSrc
				if (nInLocFld:=Ascan(aNmSrcLF,{|X| (alltrim(upper(X[3])) == cFunChmda) .and. (alltrim(upper(X[1])) == cArqFChd)}))>0
					nLina:=aNmSrcLF[nInLocFld,4]
				endif
				ntem:=0
				ntem:=Ascan(aCombina,{|X| X[1]==cNomeSrc .and. X[2]==cfuncaoSrc .and. X[3]==cIdSrc .and. X[4]==cArqFChd .and. X[5]==cFunChmda .and. X[6]==cIdchmda})
				if ntem == 0
					aadd(aCombina,{cNomeSrc,cfuncaoSrc,cIdSrc,cArqFChd,cFunChmda,cIdchmda,nLina,oJProtDoc})
				endif
			endif
			nTamSrc:=Len(aGResour)
		next
	next
	//cDiagrama:=FAzDiagr(aCombina,aFNTVRF)
	FwMsgRun(NIL, {|| cDiagrama:=FAzDiagr(aCombina,aFNTVRF) },"Montando o Diagrama","Analisando o fonte")

// 	cUmlWbs := UmlWbs('Projeto Medlive TudoEntregue consumo API',aRetFnt)
	memowrite('C:\leef\LEEFUML.puml',cDiagrama)
Return


Static function FAzDiagr(ARElatFF,aFNTVRF)
	Local cTxtUml:= ''
	Local nJJ:= 0
	Local nyy := 0
	cTxtUml+='@startuml' + CRLF
	cTxtUml+='page 2x2' + CRLF
	cTxtUml+='skinparam pageMargin 10' + CRLF
	cTxtUml+='skinparam pageExternalColor gray' + CRLF
	cTxtUml+='skinparam pageBorderColor black' + CRLF
	cTxtUml+='class BaseClass' + CRLF
	For nJJ:=1 to len(aFNTVRF)
		cFonte:=aFNTVRF[nJJ]
		cTxtUml+='namespace Leef.'+cFonte+' {' + CRLF
		For nyy:=1 to len(ARElatFF)
			if ARElatFF[nyy,1] == cFonte
				cFnChmdo:=ARElatFF[nyy,4]
				cTxtUml+='Leef.'+cFnChmdo+'.'+ARElatFF[nyy,5]+' <|-- '+'Leef.'+cFonte+'.'+ARElatFF[nyy,2] + CRLF
			endif
		next
		cTxtUml+='}' + CRLF+ CRLF
	Next
	cTxtUml+='@enduml' + CRLF
	cTxtUml:=StrTran(cTxtUml,'.PRW','_PRW')
	cTxtUml:=StrTran(cTxtUml,'.PRX','_PRX')
	cTxtUml:=StrTran(cTxtUml,'.PRG','_PRG')
return(cTxtUml)


static function LfAdMrCl(p_aAMark)
	Local nIndex := 1
	For nIndex := 1 To Len( p_aAMark )
		ASize( p_aAMark[ nIndex ], Len( p_aAMark[ nIndex ] ) + 1 )
		AIns( p_aAMark[ nIndex ], 1 )
		p_aAMark[ nIndex, 1 ] := .F.
	Next
Return(p_aAMark)


Static Function MenuPop(o,x,y)
	Local oMenu as object
	Local oMenuItem := {}
	Local cNomFnt := aFontes[oTCBRWSrc:nAT, 02 ]
	MENU oMenu POPUP
	aAdd( oMenuItem, MenuAddItem('Checar Dependências('+cNomFnt+')?' ,,, .T.,,,, oMenu,{ || LFReqFct(cNomFnt, aFontes[oTCBRWSrc:nAt], aFontes) },,,,,{|| .T.} ) )
	ENDMENU
	oMenu:Activate(x, y , o)
Return( Nil )

static function LFHeadOrd(oList, aArray, nColClick)
	Static nColAnt
	Static lInvOd1:=.F.
	Static lInvOd2:=.F.
	Static lInvOd3:=.F.
	Static lInvOd4:=.F.
	Static lInvOd5:=.F.
	Local  lInv:=.F.
	Local nColHead:=len(oList:aHeaders)
	if nColAnt == nil
		nColAnt := 0
	endif
	if (nColClick == 0) //.or. (nColClick == 1)
		return
	endif
	if nColHead>2
		if (nColAnt == nColClick)
			if nColClick == 1
				lInvOd1 := !(lInvOd1)
				lInv:=lInvOd1
			elseif nColClick == 2
				lInvOd2 := !(lInvOd2)
				lInv:=lInvOd2
			elseif nColClick == 5
				lInvOd5 := !(lInvOd5)
				lInv:=lInvOd5
			elseif nColClick == 4
				lInvOd4 := !(lInvOd4)
				lInv:=lInvOd4
			elseif nColClick == 3
				lInvOd3 := !(lInvOd3)
				lInv:=lInvOd3
			endif
		else
			lInv:=.F.
			if nColClick == 1
				lInvOd1 := .F.
			elseif nColClick == 2
				lInvOd2 := .F.
			elseif nColClick == 3
				lInvOd3 := .F.
			elseif nColClick == 4
				lInvOd4 := .F.
			elseif nColClick == 5
				lInvOd5 := .F.
			endif
		endif
		if !(lInv)
			Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] }) //Ordena o array
		else
			Asort(aArray,,, { |x,y| x[nColClick] > y[nColClick] }) //Ordena o array
		endif
		oList:Refresh()
		nColAnt := nColClick
	endif
Return

static Function LFReqFct(cFonte,aLinTCb,aFonRPO,lShowJS)
	//Local oObjJSFNT := Nil
	// Local oViewJsn	:= Nil
	// Local cRaiz		:= aLinTCb[1]
	Local bObject 	:= {|| JsonObject():New()}
	Local oJsRetorno:= eVAL(bObject)
	Local oFntRet		:= eVAL(bObject)
	Local oViewJsn := Nil
	Local aRetorno  := {}
	Local lTemSVGUml := .F.
	Default lShowJS := .F.
	Private nNivel := 0
	Private aChkLoop := {}  // evitar analise de recursivas
	Private aRetGeral := {}
	Private aObjJSFNT := {}


	aRetorno:=U_LFSrcChk(cFonte)



	oJsRetorno['Fonte'] := aLinTCb[2]
	oJsRetorno['Data'] := aLinTCb[3]
	oJsRetorno['Hora'] := aLinTCb[4]
	FwMsgRun(NIL, {|| aObjJSFNT :=CheckCF(cFonte,aFonRPO,aRetorno)},"Procurando Funções e Classe dependecias do Fonte "+cFonte,"Analisando o fonte")
	oJsRetorno['Conteudo'] := aObjJSFNT[1]
	oFntRet:=oJsRetorno
	lTemSVGUml:=MakeUml(oJsRetorno,cFonte)
	if Valtype(oJsRetorno) == "J" .and. lShowJS
		oViewJsn := Nil
		oViewJsn  := LfViewJsn():New()
		oViewJsn:ShowDlg(oJsRetorno,'Dependências das Funções do Fonte '+cFonte,oColDir,.T.,'Function|functionCalled|Class|dependence|UserFunction|StaticFunction',cFonte)
		FreeObj(oViewJsn)
	endif
	FreeObj(oJsRetorno)
Return(oFntRet)



static function MakeUml(oJson2UML,cFonte,lGerSVG)
	Local lExistSVG:=.f.
	Local lBaixou := .T.
	Local lSegue := .T.
	Local cPastaUML := '\UMLFONTES'
	Local cFntNOExt := StrTran(cFonte,'.','_')
	Local cJsonDep  := oJson2UML:toJson()
	Local cPrmTSCG	:=' -TSVG'
//	Local ctxtuni 	:= ''
	Local cUMLJson	:= ''
	//Local cUmlWbs := ''
//	Local aLinFnt	:= {}
	Default lGerSVG := .F.
	// ctxtuni := strtran(cJsonDep,",","," + CHR(13)+ chr(10))

	// aadd(aLinFnt, oJson2UML['Fonte'])
	// aadd(aLinFnt, oJson2UML['Data'] )
	// aadd(aLinFnt, oJson2UML['Hora'] )
	// aadd(aLinFnt, oJson2UML['Conteudo'] )

	//Fica uma organização dentro de um container, tipo tabela Dinamica.
	cUMLJson:= "@startuml"+ CRLF + 'Json SourceCode {'+CRLF + cJsonDep + CRLF +'}'+CRLF + "@enduml"

	// Fica como modelagem de diagrama.
	//cUMLJson:= "@startjson"+ CRLF +cJsonDep+ CRLF + "@endjson"


	If !ExistDir( cPastaUML )
		MakeDir( cPastaUML )
		MakeDir( cPastaUML + "\")
	endif
	// cPastaUML+='c:\leef\'
	cPastaUML:='c:\leef\'
	cExtUml	:='.puml'
	cArqUML := cFntNOExt+ cExtUml
	MemoWrite(cPastaUML+cArqUML,cUMLJson)
	if file(cPastaUML+cArqUML)
		if !File(cPastaUML+'plantuml-1.2024.8.jar')
			FwMsgRun(NIL, {|| lBaixou:=WaitDown(cPastaUML+'plantuml-1.2024.8.jar')},"Download do PluntUML","Aguarde o Download")
			lSegue := lBaixou
			if !(lBaixou)
				FWAlertWarning("PRoblemas com o Download, não será gerado o diagrama UML")
			endif
		endif
		if lSegue
			cJavaUML:='java -jar plantuml-1.2024.8.jar '

			wrun := cJavaUML+cArqUML
			if lGerSVG
				wrun += cPrmTSCG
			endif
			MemoWrite(cPastaUML+cFntNOExt+'.BAT',wrun)
			WaitRunSrv( wrun  , .T. , cPastaUML)
			cNewArq:=cPastaUML+cFntNOExt+'.svg'
			if file(cNewArq) .and. lGerSVG
				cSVGTXT:=''
				oFile := FWFileReader():New(cNewArq)
				if (oFile:Open())
					while (oFile:hasLine())
						cSVGTXT+=oFile:GetLine()
					end
					oFile:Close()
				endif
				Freeobj(oFile)

				//tWebShow(cSVGTXT)
//				DEFINE DIALOG oDlg TITLE "IMAGEM VETORIAL - SVG" FROM 10,10 TO 600,600 PIXEL
//				oSVG := TSVG():New(01,01,oDlg,oDlg:nWidth /*450*/, oDlg:nHeight /*450*/,cSVGTXT,.T.)
//				oMenu := TMenu():New(0,0,0,0,.T.)
//				oTMenuIte1 := TMenuItem():New(oDlg,"Salvar Imagem",,,,{|| savesvg(cSVGTXT) },,,,,,,,,.T.)
//				oMenu:Add(oTMenuIte1)
//				oSVG:SetPopup(oMenu)
//				//oSVG:lHScroll   	:= .T.
//				ACTIVATE MSDIALOG oDlg CENTERED
				lExistSVG:=.t.
			endif
		endif
	endif
return(lExistSVG)

Static Function savesvg(cTxt)
	Local cDirinicial := nil
	Local lSalvar := .T.
	Local nOpcoes :=  GETF_LOCALHARD + GETF_LOCALFLOPPY
	Local cDirTXT
	cDirTxt := tFileDialog(' Todos Arquivos Texto (*.SVG)',"Salvar Arquivo", 0,  cDirinicial,  lSalvar,nOpcoes)
	MemoWrite(cDirTxt,cTxt)
	if File(cDirTxt)
		FWAlertSuccess("Arquivo salvo com Sucesso !", cDirTxt)
	endif
Return

Static function GetDP(cFonteCod)
	Local aArrRet := {}
	Local nNO		:= 0
	Local aNewOrd 	:= {}
	conout("### Executando o StartJob('GetDependency',GetEnvServer(),.T.,cCodFonte) - Conteudo do cCodFonte: "+cFonteCod + ' ###')
	aArrRet:=StartJob("GetDependency",GetEnvServer(),.T.,cFonteCod)
	conout("### Final de execução  do StartJob ###")
	For nNO := len(aArrRet) to 1  step -1
		aAdd(aNewOrd,aArrRet[nNo])
	Next
	aArrRet:=aNewOrd
return(aArrRet)

static function CheckCF(cCodFonte,aFonRPO,aRetDoc)
	// Local bObject 	:= {|| JsonObject():New()}
	Local aJsRetChk :={}
	Private aACDDEp := {}
	conout("### Executando o StartJob('GetDependency',GetEnvServer(),.T.,cCodFonte) - Conteudo do cCodFonte: "+cCodFonte + ' ###')
	aACDDEp:=GetDP(cCodFonte)
	conout("### Final de execução  do StartJob ###")
	aJsRetChk := MntDep(aACDDEp,aFonRPO,cCodFonte,aRetDoc)
	//oJsRetChk := MntDep(aACDDEp,aFonRPO,cCodFonte,aRetDoc)
return(aJsRetChk)

Static Function MntDep(aFunDep,aFonRPO,cCodFonte,aRetDoc)
	Local aDepDen := {}
	Local bObject 	:= {|| JsonObject():New()}
	Local nKK		:= 0
	Local cFncDoArq	:= ''
	Local nPosFntSrc:=0
	Local oJsonTmp  as  Object
	Local oJsonObj 	:= eVAL(bObject)
	Local oDepDen	:= eVAL(bObject)
	//Local oDepDen	:=eVAL(bObject)
	nNivel ++
	For nKK:=1 to Len(aFunDep)
		if cFncDoArq <> alltrim(upper(aFunDep[nKK,1]))
			if nKK>1
				nFuncDep := len(aDepDen)
				oJsonTmp := eVAL(bObject)
				cTipoCodigo:='Function'
				lClasse:=.F.
				if FindClass( aFunDep[nKK,2] )
					cTipoCodigo:='Class'
					lClasse:=.T.
				endif
				if upper(left(aFunDep[nKK,2],2)) == "U_"
					cTipoCodigo:='UserFunction'
				endif
				if (upper(left(aFunDep[nKK,2],2)) != "U_") .and. !(lClasse)
					if (nPos:=asCan(aACDDEp,{|X| alltrim(upper(X[1])) == alltrim(upper(aFunDep[nKK,2]))})) > 0
						cTipoCodigo:='StaticFunction'
					endif
				endif
				cFlimpo:= StrTran(cFncDoArq,"U_",'')
				oJsonTmp['name']:= cFlimpo
				if (nPos:=Ascan(aRetDoc,{|X| upper(X[2]) == cFlimpo })) > 0
					oJsonTmp['type']:=aRetDoc[nPos,1]
					if len(aRetDoc[nPos,4]:getnames()) > 0
						oJsonTmp['note'] := aRetDoc[nPos,4]
					endif
				else
					oJsonTmp['type']:=cTipoCodigo
				endif

				if nFuncDep >0
					if lAtivoSubF
						oJsonTmp['dependence']:=oDepDen
					endif
				endif
				aadd(aRetGeral,oJsonTmp)
				oJsonObj[cFncDoArq]:=oJsonTmp
				FreeObj(oJsonTmp)
				FreeObj(oDepDen)
			endif
			oDepDen	:= eVAL(bObject)
			aDepDen:={}
			cFncDoArq	:= alltrim(upper(aFunDep[nKK,1]))  // Função contida no Fonte
		endif
		cArqFFchmd:=alltrim(upper(aFunDep[nKK,3]))   // Nome do Fonte da Dependencia (função chamada pela função contida no fonte analisado)
		nPosFntSrc :=ascan(aChkLoop,{|X| (  cFncDoArq == X[1] .and.  cArqFFchmd == X[2] .and. upper(alltrim(aFunDep[nKK,2])) == upper(alltrim(X[3]))) } )
		lPrx:= !('.PRX' $ Upper(aFunDep[nKK,3]))
		aadd(aChkLoop,{cFncDoArq,alltrim(upper(aFunDep[nKK,3])), upper(alltrim(aFunDep[nKK,2]))})
		if 	(aFunDep[nKK,2] != aFunDep[nKK,1] )  .and. (cCodFonte != cArqFFchmd)
			//oFuncCall := eVAL(bObject)
			//oFuncCall['sourceFile']  := aFunDep[nKK,3]
			Aadd(aDepDen,eVAL(bObject))
			cTipoCodigo:='Function'
			lClasse:=.F.
			if FindClass( aFunDep[nKK,2] )
				cTipoCodigo:='Class'
				lClasse:=.T.
			endif
			if upper(left(aFunDep[nKK,2],2)) == "U_"
				cTipoCodigo:='UserFunction'
			endif
			if (upper(left(aFunDep[nKK,2],2)) != "U_") .and. !(lClasse)
				if (nPos:=asCan(aACDDEp,{|X| alltrim(upper(X[1])) == alltrim(upper(aFunDep[nKK,2]))})) > 0
					cTipoCodigo:='StaticFunction'
				endif
			endif
			aDepDen[len(aDepDen)]['name'] := aFunDep[nKK,2]
			aDepDen[len(aDepDen)]['type'] := cTipoCodigo
			aDepDen[len(aDepDen)]['sourceFile']  := aFunDep[nKK,3]

			oDepDen['name'] := aFunDep[nKK,2]
			oDepDen['type'] := cTipoCodigo
			oDepDen['sourceFile']  := aFunDep[nKK,3]
			if ((NPosCF:=ascan(aFonRPO,{|X| upper(cArqFFchmd) == Upper(X[2])} )) > 0) .and. nNivel <=nNivelLmt
				//if  nNivel <=nNivelLmt
				oRetRec:= eVAL(bObject)
				aRetRec:=CheckCF(cArqFFchmd,aFonRPO,aRetDoc)
				oRetRec:=aRetRec[2]
				aDepDen[len(aDepDen)]['dependence']:=oRetRec
				oDepDen['dependence']:=oRetRec
				//oFuncCall['sourceFileDependence']:= oRetRec
				FreeObj(oRetRec)
			endif
			//oDepDen[aFunDep[nKK,2]]:=oFuncCall
			//FreeObj(oFuncCall)
		endif
	Next
	if len(aFunDep) >0
		nFuncDep := len(aDepDen)
		oJsonTmp := eVAL(bObject)

		cTipoCodigo:='Function'
		lClasse:=.F.
		if FindClass( aFunDep[len(aFunDep),2] )
			cTipoCodigo:='Class'
			lClasse:=.T.
		endif
		if upper(left(aFunDep[len(aFunDep),2],2)) == "U_"
			cTipoCodigo:='UserFunction'
		endif
		if (upper(left(aFunDep[len(aFunDep),2],2)) != "U_") .and. !(lClasse)
			if (nPos:=asCan(aACDDEp,{|X| alltrim(upper(X[1])) == alltrim(upper(aFunDep[len(aFunDep),2]))})) > 0
				cTipoCodigo:='StaticFunction'
			endif
		endif
		cFlimpo:= StrTran(cFncDoArq,"U_",'')
		oJsonTmp['name']:= cFlimpo
		if (nPos:=Ascan(aRetDoc,{|X| upper(X[2]) == cFlimpo })) > 0
			oJsonTmp['type']:=aRetDoc[nPos,1]
			if len(aRetDoc[nPos,4]:getnames()) > 0
				oJsonTmp['note'] := aRetDoc[nPos,4]
			endif
		else
			oJsonTmp['type']:=cTipoCodigo
		endif
		if nFuncDep >0
			if lAtivoSubF
				oJsonTmp['dependence']:=oDepDen
			endif
			//oJsonTmp['dependence']:=aDepDen
		endif
		aadd(aRetGeral,oJsonTmp)
		oJsonObj[cFncDoArq]:=oJsonTmp
		FreeObj(oJsonTmp)
	endif
	nNivel --
return({oJsonObj,aRetGeral})




User Function FntCstm()
	Local aFontes := GetSrcArray("*.PRW", 3)
	If len(aFontes) == 0
		aFontes:={"NOT EXIST SOURCES CODE IN CUSTOM RPO"}
	Endif
Return(aFontes)

Static Function MdCmpltn(nMod)
	Local aModCmp := {}
	aadd(aModCmp,{1,'BUILD_FULL',' Usuário tem permissão para compilar qualquer tipo de fonte'})
	aadd(aModCmp,{2,'BUILD_PARTNER','Permissão de compilação da Fábrica de Software TOTVS'})
	aadd(aModCmp,{3,'BUILD_PATCH','Aplicação de Patch'})
	aadd(aModCmp,{4,'BUILD_USER','Usuário só pode compilar User Functions'})
Return(aModCmp[(nMod+1),2])

Static Function SrcCodeI(cSrvCode)
	Local aData := GetAPOInfo(cSrvCode)
	if len(aData) > 0
		nMod:=val(cValToChar(aData[3]))
		aData[3]:=MdCmpltn(nMod)
	endif
Return(aData)




Static function LFSEditor(cTEXTO,CTITULO)
	local oDlg := nil, oEdit := nil
	DEFINE DIALOG oDlg TITLE CTITULO FROM 180, 180 TO 550, 700 PIXEL
	oEdit := tSimpleEditor():New(0, 0, oDlg, 260, 184)
	oEdit:Load(cTEXTO)
	ACTIVATE DIALOG oDlg CENTERED
return


// GetLinesProg
// Tempo aproximado para leitura: 1 minuto
// Retorna o numero de linhas executáveis do fonte onde ela foi chamada, ou GetLinesProg("fonte.extensao") para retornar de um outro fonte.
// 
// Sintaxe
// GetLinesProg( < cFile > )





//  UML JSON 
//  
//  
//  
//  @startjson
//  !theme spacelab
//  <style>
//  .h1 {
//  BackGroundColor green
//  FontColor white
//  FontStyle italic
//  }
//  .h2 {
//  BackGroundColor red
//  FontColor white
//  FontStyle bold
//  }
//  </style>
//  #highlight "function"
//  #highlight "dependence" / * / "Function" <<h1>>
//  #highlight "dependence" / * / "dependence" / * /  "functionCalled" <<h2>>
//  {"sourceFile":"LFCLASS.PRW",
//  "language":"ADVPL",
//  "date":"08/12/2024",
//  "time":"07:52:36",
//  "dependence":{"MNTJSN":{"Function":"MNTJSN",
//  "dependence":[{"functionCalled":"SOMA1",
//  "sourceFile":"SOMA1.PRG"}]},
//  "U_GETIMG":{"Function":"U_GETIMG",
//  "dependence":[{"functionCalled":"PROCREGUA",
//  "sourceFile":"MSPROCES.PRW"},
//  {"functionCalled":"INCPROC",
//  "sourceFile":"MSPROCES.PRW"}]},
//  "SHOW2DLG":{"Function":"SHOW2DLG",
//  "dependence":[{"functionCalled":"C",
//  "sourceFile":"FRTA273A.PRW"},
//  {"functionCalled":"C",
//  "sourceFile":"FRTA273A.PRW"},
//  {"functionCalled":"FWMSGRUN",
//  "sourceFile":"FWMSGRUN.PRW"},
//  {"functionCalled":"TFONT",
//  "sourceFile":"#NOTFOUND#"},
//  {"functionCalled":"TDIALOG",
//  "sourceFile":"#NOTFOUND#"},
//  {"functionCalled":"FWLAYER",
//  "sourceFile":"FWLAYER.PRW"},
//  {"functionCalled":"DBTREE",
//  "sourceFile":"DBTREE.PRW"},
//  {"functionCalled":"DBTREE",
//  "sourceFile":"DBTREE.PRW"},
//  {"functionCalled":"TSAY",
//  "sourceFile":"#NOTFOUND#"}]},
//  "SHOWDLG":{"Function":"SHOWDLG",
//  "dependence":[{"functionCalled":"FWGETDIALOGSIZE",
//  "sourceFile":"FWGETDIALOGSIZE.PRW"},
//  {"functionCalled":"FWGETDIALOGSIZE",
//  "sourceFile":"FWGETDIALOGSIZE.PRW"},
//  {"functionCalled":"FWMSGRUN",
//  "sourceFile":"FWMSGRUN.PRW"},
//  {"functionCalled":"TDIALOG",
//  "sourceFile":"#NOTFOUND#"},
//  {"functionCalled":"DBTREE",
//  "sourceFile":"DBTREE.PRW"}]},
//  "SHWDLGF":{"Function":"SHWDLGF",
//  "dependence":[{"functionCalled":"FWGETDIALOGSIZE",
//  "sourceFile":"FWGETDIALOGSIZE.PRW"},
//  {"functionCalled":"FWGETDIALOGSIZE",
//  "sourceFile":"FWGETDIALOGSIZE.PRW"},
//  {"functionCalled":"FWMSGRUN",
//  "sourceFile":"FWMSGRUN.PRW"},
//  {"functionCalled":"TDIALOG",
//  "sourceFile":"#NOTFOUND#"},
//  {"functionCalled":"FWLAYER",
//  "sourceFile":"FWLAYER.PRW"},
//  {"functionCalled":"DBTREE",
//  "sourceFile":"DBTREE.PRW"}]},
//  "TREEVUPD1":{"Function":"TREEVUPD1",
//  "dependence":[]},
//  "TREEVUPD2":{"Function":"TREEVUPD2",
//  "dependence":[]},
//  "TREEVUPDF":{"Function":"TREEVUPDF",
//  "dependence":[]}}}
//  @endjson


Static Function  tWebShow(cWebScript)
	Local aSize       := MsAdvSize()
	Local nPort       := 0
	Local cPastaTmp   := GetTempPath(.T., .F.)
	Local cArqHtml       := ''
	Local oModal
	Local oWebEngine
	//Local cBaseUrl := "https://www.w3schools.com/html/"
	// Local cConteudo:= ''
	Local cNomeHtm := ''
	Local oWriter := Nil
	Private oWebChannel := Nil
	cConteudo   :=cWebScript
	cNomeHtm    := "TWB"+fWTIMESTAMP(1)+".html"
	cArqHtml :=  cPastaTmp + cNomeHtm
	oWriter := FWFileWriter():New( cArqHtml, .T.)
	If oWriter:Exists()
		oWriter:Erase()
	EndIf
	If !oWriter:Create()
		MsgAlert('Erro ao criar o arquivo, problema de escrita', "")
		Return
	Endif
	If !oWriter:Write(cConteudo)
		MsgAlert('Erro ao criar o arquivo, problema de escrita', "")
		Return
	Endif
	oWriter:Close()
	If ! File(cArqHtml)
		MemoWrite(cArqHtml, "<h1>Arquivo não foi gerado, verificar Log!</h1>")
	EndIf
	// ShellExecute('open',cArqHtml,"","",SW_NORMAL)
	oModal := MSDialog():New(aSize[7],0,aSize[6],aSize[5]-20, "Lendo "+cArqHtml,,,,,,,,,.T./*lPixel*/)
	oWebChannel := TWebChannel():New()
	nPort := oWebChannel:connect()
	oWebEngine := TWebEngine():New(oModal, 1, 1, oModal:nWidth-5, oModal:nHeight-5,/*cUrl*/, nPort)
	oWebEngine:ClearCache()
//	oWebEngine:bJsConMsg := {|self, cLevel, cMessage, cLine, cSource| conout("Level: " + cLevel + " Message: " + cMessage + " Line: " + cLine + " Source: " + cSource) }
//	oWebEngine:bLoadFinished := {|self, url| FWAlertWarning("Fim do carregamento da pagina " + url,"Msg retorno Tweb JS  ") }
	oWebEngine:navigate(cArqHtml)
	oWebEngine:Align := CONTROL_ALIGN_ALLCLIENT
	oModal:Activate()
	oWebChannel:disconnect()
	FreeObj(oWebEngine)
	FreeObj(oWebChannel)
return


Static Function WaitDown(cOndeGRava)
	Local aHeaderStr   :={}
	Local cHeadRet     :=''
	Local nTimeOut := 120
	Local cPostRet :=''
	Local lGRavouOK:= .F.
	Local lSaida:=.F.
	Local nTam := 0
	Local nConf:= 5
	Local nVarLoop:=0
	Local cArqDown:='https://github.com/plantuml/plantuml/releases/download/v1.2024.8/plantuml-1.2024.8.jar'
	cPostRet := HttpGet(cArqDown, "", nTimeOut, aHeaderStr, @cHeadRet)
	ninicio:=seconds()
	do while !(lSaida)
		if !Empty(cPostRet)
			if nTam == len(cPostRet)
				if nVarLoop == nConf
					lGRavouOK:= .F.
					if memowrite(cOndeGRava,cPostRet)
						if File(cOndeGRava)
							lGRavouOK:= .T.
						endif
					endif
					lSaida := .T.
				endif
			else
				nTam 	:= len(cPostRet)
			endif
			sleep(1500)
			nVarloop ++
		endif
		if (seconds() - ninicio) > 80
			lSaida := .T.
		endif
	enddo
return(lGRavouOK)


// WebEngine:bDlStatus := {|self,nStatus,sPath| conout( "Status do download: " + Str(nStatus) + " (" + sPAth + ")" )}
// // cArqDown:='https://github.com/plantuml/plantuml/releases/download/v1.2024.8/plantuml-1.2024.8.jar'
// 	// INSTANCIA O CLIENTE REST
// 	oRest := FwRest():New(cURL)
// 	// INFORMA O RECURSO E O BODY
// 	oRest:SetPath(cPath)
// 
// 	// ENVIA A REQUISIÇÃO E VALIDA O RESULTADO
// 	If (oRest:Get(aHeader))
// 		// CRIA O NOME DO ARQUIVO (FUNÇÕES UTILIZADAS PARA EVITAR CONFLITO DE NOME)
// 		nHandle := FCreate("\UMLFONTES\plantuml-1.2024.8.jar")
// 		FWrite(nHandle, oRest:GetResult())
// 		FClose(nHandle)
// 		// VERIFICA SE O ARQUIVO FOI CRIADO CORRETAMENTE
// 		If (!File("\UMLFONTES\plantuml-1.2024.8.jar"))
// 			ConOut("@ADVPL: Couldn't generate *.PDF file")
// 		EndIf
// 	Else
// 		ConOut("@ADVPL: Couldn't consume API")
// 	EndIf


Static function UmlWbs(cNomPrjt,oJPAR2UML)
	Local cUmlStr 	:= ''
	Local lIsJson	:= .F.
	Local ni 		:= 0
	Local nOI		:= 0
	Local aNomFnt := {}
	Local nNf:=0
	Local bObject 	:= {|| JsonObject():New()}
	Local oJson2UML	:= eval(bObject)
	Local cPastaUML := '\UMLFONTES'
	Local cNomFilPrj	:= ''
	Local cArqUML	:= ''
	Local cArqJs1	:= ''
	Local cJsonProj := ''

	If !ExistDir( cPastaUML )
		MakeDir( cPastaUML )
		MakeDir( cPastaUML + "\")
	endif
	// cPastaUML+='c:\leef\'
	cPastaUML:='c:\leef\'
	cExtUml	:='.puml'
	Default cNomPrjt:=  'LeefDesenvolvimento'
	cNomPrjt:=  'Leef Desenvolvimento'
	cNomFilPrj:= StrTran(cNomPrjt,' ','_')
	cNomFilPrj:= StrTran(cNomFilPrj,'-','_')
	cNomFilPrj:= StrTran(cNomFilPrj,'.','')
	cArqUML := cPastaUML + cNomFilPrj +'_WBS'+cExtUml
	cArqJs1 := cPastaUML + cNomFilPrj +'_JSN'+cExtUml

	if Valtype(oJPAR2UML) == 'J'
		aadd(aNomFnt,oJPAR2UML)
		cJsonCont:= oJPAR2UML:toJson()
	else
		oJsonProj:= eval(bObject)
		oJsonProj[cNomFilPrj]:=oJPAR2UML
		cJsonCont:= oJsonProj:toJson()
		FreeObj(oJsonProj)
		aNomFnt:=oJPAR2UML
	endif
	cJsonProj:= "@startjson"+ CRLF +StyBas()+cJsonCont+ CRLF + "@endjson"
	cJsonPr1:= "@startuml"+ CRLF +StyBas()+ cJsonCont +CRLF+"@enduml"

	cUmlStr:='@startwbs' + CRLF
	cUmlStr+='* '+ cNomPrjt + CRLF
	For nNf:=1 to len (aNomFnt)
		oJson2UML	:= eval(bObject)
		oJson2UML	:= aNomFnt[nNf]
		cUmlStr+='**:'+oJson2UML['Fonte'] + CRLF
		cUmlStr+='Data :'+oJson2UML['Data'] + CRLF
		cUmlStr+='Hora :'+oJson2UML['Hora'] + CRLF
		cUmlStr+='----' + CRLF
		cUmlStr+='**Funcoes/Classes**' + CRLF
		aNames := oJson2UML['Conteudo']:GetNames()
		For nI := 1 to len(aNames)
			lIsJson:= .f.
			oValue := oJson2UML['Conteudo'][aNames[nI]]
			if (lIsJson := ( valtype(oValue) = 'J' ))
				if oValue:hasProperty('name')
					cUmlStr+='--**'+ oValue['name'] +'**--'+ CRLF
				endif
				if oValue:hasProperty('type')
					cUmlStr+='Tipo :' + oValue['type'] + CRLF
				endif
				if oValue:hasProperty('note')
					cUmlTmp:=''
					if Valtype(oValue['note']) == 'J'
						aNNote := {}
						if len(aNNote := oValue['note']:GetNames()) > 0
							For nOI:=1 to len(aNNote)
								if valtype(xValRec := oValue['note'][aNNote[nOI]]) != ("J" .or. "A")
									axValRec:= StrTokArr(xValRec,'|')
									cTxtNew:=''
									Aeval(axValRec,{|X| cTxtNew += X + CRLF})
									cUmlTmp += aNNote[nOI] +': '+  cTxtNew
								endif
							Next
						endif
					endif
					if len(cUmlTmp) > 0
						// cUmlStr+='json {Anotacao :' + oValue['note'] + CRLF
						cUmlStr+='Anotacao:' + CRLF
						cUmlStr+=cUmlTmp + CRLF
					endif
				endif
			endif
			FreeObj(oValue)
		next
		cUmlStr+=';' + CRLF
		FreeObj( oJson2UML)
	Next
	cUmlStr+='@endwbs'
	MemoWrite(cArqUML,cUmlStr)
	MemoWrite(cArqJs1,cJsonPr1)

return(cJsonProj)







Static function tema()
	Local cThema:=''
	cThema += temahck() + CRLF
	cThema +='<style>' + CRLF
	cThema +='node {' + CRLF
	cThema +='MaximumWidth 130' + CRLF
	cThema +='}' + CRLF
	cThema +='</style>' + CRLF
return(cthema)

Static function reddress()
Return('!theme reddress-darkgreen')

Static function temaHck()
return('!theme hacker')

Static function cerulean()
return('!theme cerulean')


Static Function StyBas
	cStyBas:='allowmixing' + CRLF
	cStyBas+='<style>' + CRLF
	cStyBas+='node {' + CRLF
	cStyBas+='RoundCorner 30' + CRLF
	cStyBas+='Shadowing 0.0' + CRLF
	cStyBas+='MaximumWidth 400' + CRLF
	cStyBas+='}' + CRLF
	cStyBas+='rootNode {' + CRLF
	cStyBas+='RoundCorner 30' + CRLF
	cStyBas+='Shadowing 0.0' + CRLF
	cStyBas+='MaximumWidth 400' + CRLF
	cStyBas+='}' + CRLF
	cStyBas+='leafNode {' + CRLF
	cStyBas+='RoundCorner 30' + CRLF
	cStyBas+='MaximumWidth 400' + CRLF
	cStyBas+='}' + CRLF
	cStyBas+='</style>' + CRLF
return(cStyBas)



//8.1 Declaring element
//@startuml
//actor actor
//actor/ "actor/"
//agent agent
//artifact artifact
//boundary boundary
//card card
//circle circle
//cloud cloud
//collections collections
//component component
//control control
//database database
//entity entity
//file file
//folder folder
//frame frame
//hexagon hexagon
//interface interface
//label label
//node node
//package package
//person person
//queue queue
//rectangle rectangle
//stack stack
//storage storage
//usecase usecase
//usecase/ "usecase/"
//@enduml





//  startuml
//  start
//  :init;
//  -> test of color;
//  if (color?) is (<color:red>red) then
//  	:print red;
//  else
	//  :print not red;
//  	note right: no color
//  endif
//  partition End {
		//  :end;
		//  }
//  -> this is the end;
//  end
//  @enduml



Static Function RotinaB(aGResour,aLinSrcAll,aFNTVRF,oSay)
	Local nKt
	Local aClsFcld  := {}  // array para armazenar cada chama feita na função (cFncSlave) no fonte, pega a linha
	Local nTamSrc:=Len(aGResour)
	Local cArqFMestre  := ''
	Local cFncMaster   := ''
	Local cFncSlave    := ''
	Local cArqSlave    := ''
	Local cLinha		:= ''
	Local cLFncCld		:= ''
	Local aFiltro	:= {}
	local nLCT :=0
	Local cDiagrama:=''
	Local lApto2Save	:= .F.
	Local bObject     := {|| JsonObject():New()}
	Local oJProtDoc := eVal(bObject)

	Default oSay := Nil
	oSay:SetText("Rodando Rotina B - (who called & who was called)")
	ProcessMessages()
	aSort(aGResour ,,, { |x,y| ( x[1] < y[1] ) .OR. ;
		( x[1] == y[1] .AND. x[2] < y[2] ) } )

	For nKt:=1 to nTamSrc
		cArqFMestre  := aGResour[nKt,1]  // Arquivo onde a FncOwner chama a FncCld
		cFncMaster   := aGResour[nKt,2]  // Função que Chama
		cFncSlave    := aGResour[nKt,3]  // função chamada
		cArqSlave    := aGResour[nKt,4]  // Arquivo onde a a Slave está
		cCHAMA :=upper(alltrim(cFncMaster))
		if left(cCHAMA,2)== 'U_'
			cCHAMA := StrTran(cCHAMA,'U_','',1,1)
		endif
		oJProtDoc := eVal(bObject)
		nLinini:=0
		nLinFim:=0
		aRLinhas:=LFStEdLine(cCHAMA)  // Busca a linha inicial e linha final da função dentro do fonte.
		nLinini:= aRLinhas[1]
		nLinFim:= aRLinhas[2]
		oJProtDoc:=aRLinhas[3]
		aFiltro:={}
		aeval(aLinSrcAll,{|X| iif(X[1] == cArqFMestre,aadd(aFiltro,X),Nil) })
		For nLCT:=1 to len(aFiltro)
			cLinha:=strtran(alltrim(Upper(aFiltro[nLCT,2])),chr(9),chr(32))
			cLinha:=alltrim(cLinha)  // Linha inteira do Fonte
			nLinha := aFiltro[nLCT,3]
			cLFncCld:= strzero(nLinha,5)  // numero da Linha no arquivo Master que a função slave foi chamada
			lApto2Save	:= .F.
			if !(left(cLinha,1) == '/') .and. Len(cLinha) >0
				if cFncSlave$cLinha
					lApto2Save:=VldIsCFnc(cLinha,nLinha,cFncSlave,nLinini,nLinFim)
				endif
			endif
			if lApto2Save
				aadd(aClsFcld,{cArqFMestre,cFncMaster,cArqSlave,cFncSlave,cLFncCld,oJProtDoc})
			endif
		Next
		FreeObj(oJProtDoc)
	NExt
	aSort(aClsFcld ,,, { |x,y| ( x[1] < y[1] ) .OR. ;
		( x[1] == y[1] .AND. x[5] < y[5] ) } )
	nTamSrc:=Len(aClsFcld)
	For nKt:=1 to nTamSrc
		oJProtDoc:= eval(bObject)
		cNomeSrc:=alltrim(upper(aClsFcld[nKt,1]))
		cfuncaoSrc:=alltrim(upper(aClsFcld[nKt,2]))
		cFunChmda:=alltrim(upper(aClsFcld[nKt,4]))
		cArqFChd:=alltrim(upper(aClsFcld[nKt,3]))
		cIdSrc:=alltrim(upper(aClsFcld[nKt,5]))
		oJProtDoc:=aClsFcld[nKt,6]
		cCHAMA:=alltrim(upper(cfuncaoSrc))
		cLina:='00000'
		ntem:=0
		if left(cFunChmda,2)== 'U_'
			cFunChmda := StrTran(cFunChmda,'U_','',1,1)
		endif
		if left(cCHAMA,2)== 'U_'
			cCHAMA := StrTran(cCHAMA,'U_','',1,1)
		endif
		ntem:=Ascan(aCombina,{|X| X[1]==cNomeSrc .and. X[2]==cCHAMA .and. X[3]==cArqFChd .and. X[4]==cFunChmda .and. X[5]=cIdSrc})
		if ntem == 0
			if (cNomeSrc !=cArqFChd)
				aadd(aCombina,{cNomeSrc,cCHAMA,cArqFChd,cFunChmda,cIdSrc,oJProtDoc})
			endif
		endif
		FreeObj(oJProtDoc)
	next
	FwMsgRun(NIL, {|| cDiagrama:=UMLclassO(aCombina,aFNTVRF) },"Montando o Diagrama","Analisando o fonte")
	memowrite('C:\leef\Classobject.puml',cDiagrama)
	FwMsgRun(NIL, {|| cDiagrama:=UMLSTATE(aCombina,aFNTVRF) },"Montando o Diagrama","Analisando o fonte")
	memowrite('C:\leef\StateObject.puml',cDiagrama)
	FwMsgRun(NIL, {|| cDiagrama:=ConectFnct(aCombina,aFNTVRF) },"Montando o Diagrama","Analisando o fonte")
	memowrite('C:\leef\ComponenteObject.puml',cDiagrama)
return


static function LFStEdLine(cCHAMA)
	Local nLinini:=0
	Local nLinFim:=0
	Local  nPos:=0
	Local oJProtDoc:= Eval(bObject)
	if (nPos:= ascan(aNmSrcLF,{|Z| Z[3] == cCHAMA})) > 0
		oJProtDoc := aNmSrcLF[nPos,5]
		nLinini:=aNmSrcLF[nPos,4]
		if len(aNmSrcLF)>nPos
			nLinFim:=aNmSrcLF[nPos+1,4]
		else
			nLinFim:=len(aNmSrcLF)
		endif
	endif
return({nLinini,nLinFim,oJProtDoc})

static function VldIsCFnc(cLinha,nLinha,cFncSlave,nLinini,nLinFim)
	Local lApto2Save:=((nLinha > nLinini) .and. (nLinha < nLinFim))
	Local nKK := 0
	Local nXX := 0
	Local bObject     := {|| JsonObject():New()}
	Local oJsonKEy 		:= eVAL(bObject)
	Local aKeyPrw   := U_LFChvSrc()

	For nKK:=1 to len(aKeyPrw)
		oJsonKEy:= eVAL(bObject)
		oJsonKEy:=aKeyPrw[nKK,2]
		if oJsonKEy:hasProperty("begin")
			aSearch := StrTokArr(oJsonKEy["begin"],'|')
			for nXX:= 1 to len(aSearch)
				cSearch := upper(Alltrim(aSearch[nXX]))
				nSearch := len(alltrim(cSearch))
				if (left(upper(alltrim(cLinha)),nSearch) == cSearch)
					lApto2Save:=.F.
				endif
			next
		endif
		FreeObj(oJsonKEy)
	next
return(lApto2Save)





Static function ConectFnct(ARElatFF,aFNTVRF)
	Local cTxtUml:= ''
	Local nJJ:= 0
	Local nyy := 0
	cTxtUml+='@startuml' + CRLF
	cTxtUml+='page 2x2' + CRLF
	cTxtUml+='skinparam pageMargin 10' + CRLF
	cTxtUml+='skinparam pageExternalColor gray' + CRLF
	cTxtUml+='skinparam pageBorderColor black' + CRLF
	//cTxtUml+='class BaseClass' + CRLF
	For nJJ:=1 to len(aFNTVRF)
		cFonte:=aFNTVRF[nJJ]
		cTxtUml+='namespace Leef.'+cFonte+' {' + CRLF
		For nyy:=1 to len(ARElatFF)
			if ARElatFF[nyy,1] == cFonte
				cFnChmdo:=ARElatFF[nyy,3]
				cTxtUml+='Leef.'+cFonte+'.'+ARElatFF[nyy,2] +' "da linha '+ARElatFF[nyy,5]+'" --|> '+'Leef.'+cFnChmdo+'.'+ARElatFF[nyy,4] + CRLF
			endif
		next
		cTxtUml+= '}' + CRLF+ CRLF
	Next
	cTxtUml+='@enduml' + CRLF
	cTxtUml:=StrTran(cTxtUml,'.PRW','_PRW')
	cTxtUml:=StrTran(cTxtUml,'.PRX','_PRX')
	cTxtUml:=StrTran(cTxtUml,'.PRG','_PRG')
return(cTxtUml)


Static function UMLclassO(ARElatFF,aFNTVRF)
	Local cTxtUml:= ''
	Local nJJ:= 0
	Local nyy := 0
	cTxtUml+='@startuml' + CRLF
	For nJJ:=1 to len(aFNTVRF)
		cFonte:=aFNTVRF[nJJ]
		cTxtUml+='class '+cFonte+' {' + CRLF
		cnomfunca:=''
		For nyy:=1 to len(ARElatFF)
			if ARElatFF[nyy,1] == cFonte
				if !(cnomfunca==ARElatFF[nyy,2])
					cnomfunca:=ARElatFF[nyy,2]
					cTxtUml+='+ '+ cnomfunca + CRLF
				endif
			endif
		next
		cTxtUml+= '}' + CRLF
		cTxtUml+= 'note top of '+cFonte+ CRLF
		cTxtUml+= 'Neste Fontes, teste de <size:18>Tamanho</size> <u>Underline</u>' + CRLF
		cTxtUml+= '<b>BOLD</b>' + CRLF
		cTxtUml+= '<i>italico</i> one.' + CRLF
		cTxtUml+= 'end note' + CRLF
	Next
	For nJJ:=1 to len(aFNTVRF)
		cFonte:=aFNTVRF[nJJ]
		For nyy:=1 to len(ARElatFF)
			if ARElatFF[nyy,1] == cFonte
				cArqMaster:=ARElatFF[nyy,1]
				cSrcMaster:=ARElatFF[nyy,2]
				cSrcSlave :=ARElatFF[nyy,3]
				cArqSlave :=ARElatFF[nyy,4]
				cTxtUml+=cArqMaster+'::'+cSrcMaster+' --> '+cArqSlave+'::'+cSrcSlave+' :  L_' + ARElatFF[nyy,5] + CRLF
			Endif
		Next
	Next
	cTxtUml+='@enduml' + CRLF
	cTxtUml:=StrTran(cTxtUml,'.PRW','_PRW')
	cTxtUml:=StrTran(cTxtUml,'.PRX','_PRX')
	cTxtUml:=StrTran(cTxtUml,'.PRG','_PRG')
return(cTxtUml)

//  @startuml
//  state A {
//  		state X {
//  		}
//  		state Y {
//  		}
//  }
//  state B {
//  		state Z {
//  		}
//  }
//  
//  X --> Z
//  Z --> Y
//  
//  @enduml
//  
//  state NotShooting {
//  [*] --> Idle
//  Idle --> Configuring : EvConfig
//  Configuring --> Idle : EvConfig
//  }

Static function UMLSTATE(ARElatFF,aFNTVRF)
	Local cTxtUml:= ''
	Local nJJ:= 0
	Local nyy := 0
	Local nOI
	Local bObject     := {|| JsonObject():New()}
	Local oJProthDoc := Eval(bObject)

	cTxtUml+='@startuml' + CRLF
	For nJJ:=1 to len(aFNTVRF)
		cFonte:=aFNTVRF[nJJ]
		cTxtUml+='state '+cFonte+' {' + CRLF
		cnomfunca:=''
		For nyy:=1 to len(ARElatFF)
			if ARElatFF[nyy,1] == cFonte
				if !(cnomfunca==ARElatFF[nyy,2])
					cnomfunca:=ARElatFF[nyy,2]
					cnomfunca:=ARElatFF[nyy,5]
					oJProthDoc := Eval(bObject)
					oJProthDoc := ARElatFF[nyy,5]
					cTxtUml+='state '+ cnomfunca + ' {'+CRLF
					if valtype(oJProthDoc) == 'J'
						cUmlTmp:=''
						if len(aGetNome:=oJProthDoc:GetNames() )> 0
							For nOI:=1 to len(aGetNome)
								if valtype(xValRec := oJProthDoc[aGetNome[nOI]]) != ("J" .or. "A")
									cUmlTmp += aGetNome[nOI]+' : '+alltrim(cvaltochar(xValRec) ) + CRLF
								endif
							Next
							if len(alltrim(cUmlTmp)) > 0
								cTxtUml+= cUmlTmp +CRLF
							endif
						endif
					endif
					cTxtUml+='}'+CRLF
				endif
			endif
		next
		cTxtUml+= '}' + CRLF
	Next
	For nJJ:=1 to len(aFNTVRF)
		cFonte:=aFNTVRF[nJJ]
		For nyy:=1 to len(ARElatFF)
			if ARElatFF[nyy,1] == cFonte
				cArqMaster:=ARElatFF[nyy,1]
				cSrcMaster:=ARElatFF[nyy,2]
				cArqSlave :=ARElatFF[nyy,3]
				cSrcSlave:=ARElatFF[nyy,4]
				cTxtUml+=cSrcMaster+' --> '+cSrcSlave + ' : '+ ARElatFF[nyy,5] +CRLF
				cTxtUml+=cSrcSlave+' --> '+cSrcMaster + CRLF
				// +' :  L_' + ARElatFF[nyy,5] + CRLF
			Endif
		Next
	Next
	cTxtUml+='@enduml' + CRLF
	cTxtUml:=StrTran(cTxtUml,'.PRW','_PRW')
	cTxtUml:=StrTran(cTxtUml,'.PRX','_PRX')
	cTxtUml:=StrTran(cTxtUml,'.PRG','_PRG')
return(cTxtUml)
