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
	Private cMsgTxt := ''
	Private aimg1 := GetResArray("*.svg")
	Private aimg2 := GetResArray("*.pngg")
	aNFonte:=U_FntCstm()
	If len(aNFonte) > 0
		For nKK:=1 to len(aNFonte)
			if len(aDatSrc:=SrcCodeI(aNFonte[nKK])) > 0
				aadd(aFontes,{aDatSrc[1],dtoc(aDatSrc[4]),iif(len(aDatSrc)>4,aDatSrc[5],"")})
			endif
		Next
		aHeader[1]:='Fonte'
		aHeader[4]:='Data'
		aHeader[5]:='Hora'
		aTamCmp[1]:= 20
		aTamCmp[4]:= 10
		aTamCmp[5]:= 10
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

		oTCBRWSrc:= TCBrowse():New(5,5,nLagMGT,nAltMGT,,,aTamCmp,oColEsq,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
		oTCBRWSrc:aHeaders:=aHeader
		oTCBRWSrc:SetArray( aFontes )
		oTCBRWSrc:bLine := {|| &cbLine }
		oTCBRWSrc:bHeaderClick 	:= {|oObj,nCol| LFHeadOrd(@oTCBRWSrc, @aFontes, nCol), oTCBRWSrc:Refresh()}
		oTCBRWSrc:lHScroll   	:= .T.
		oTCBRWSrc:bRClicked 		:= { |o,x,y| MenuPop(o,x,y) }
		oTCBRWSrc:refresh()
		oTBar := TBar():New( oDlgTemp, 48, 48, .T.,,,, .T. )
		//oButtFnt := TBtnBmp():NewBar( 'data_database_storage_repository_file_icon',,,,'Fontes Custom', {|| U_L4TSRC() },.F., oTBar, .T., { || .T. },'' , .F.,,, 1,"FontesRPO",,,, .T. )
		//oButtFnt:SetHasText( .F. ) // Não terá texto no botão
		//oButtFnt:cToolTip  := "Checar os Fontes do RPO Custom."+CRLF+"Lista as Funções contidas no fonte."+CRLF+"Lista as dependências de cada Função."+CRLF+"As Dependências são as funções chamadas pela Função do Fonte)."+CRLF+"Esta analise vai somente até o primeiro nivel."
		oButtSaida := TBtnBmp():NewBar( 'data_database_storage_repository_file_icon',,,,'Sair', {|| oDlgTemp:End() },.F., oTBar, .T., { || .T. },'' , .F.,,, 1,"Sair",,,, .T. )
		oButtSaida:SetHasText( .T. ) // Não terá texto no botão
		oButtSaida:cToolTip  := "Checar os Fontes do RPO Custom."+CRLF+"Lista as Funções contidas no fonte."+CRLF+"Lista as dependências de cada Função."+CRLF+"As Dependências são as funções chamadas pela Função do Fonte)."+CRLF+"Esta analise vai somente até o primeiro nivel."

		nAltMGT := (oColDir:nHeight / 2 ) - 50
		nLagMGT := (oColDir:nWidth / 2) - 10

		oMGetTxt     := TMultiGet():New( 2,2,{|u| If(PCount()>0,cMsgTxt:=u,cMsgTxt)},oColDir,nLagMGT,nAltMGT,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )



		//@ 2,2 Button oButCanc Prompt "Sair"   Size 32, 12 Pixel Action (oDlgTemp:End() ) ;
			//	Message "Sair da janela" Of oDlgTemp
		Activate MSDialog oDlgTemp Center
	Else
		MsgStop("Nenhum fonte encontrado no RPO Custom.")
	Endif
return


static function Montbline(aArrFnt,cNomeArr,cNomObj)
	Local aCmpBlin:={}
	Local nTT:=0
	Local cbLine := ''
	aeval(aArrFnt[1],{|X| nTT++ , iif(!(valtype(X) == 'A'),aadd(aCmpBlin, cNomeArr+'['+cNomObj+':nAt, '+alltrim(cvaltochar(int(nTT)))+']'),Nil)})
	nTT:=0
	cbLine:='{ '
	aeval(aCmpBlin,{|X| nTT++ , cbLine += alltrim(cValtochar(X)) + ", "})
	cbLine:= left(cbLine,len(cbLine)-2) + ' }'
return(cbline)

Static Function MenuPop(o,x,y)
	Local oMenu as object
	Local oMenuItem := {}
	Local cNomFnt := aFontes[oTCBRWSrc:nAT, 01 ]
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

static Function LFReqFct(cFonte,aLinTCb,aFonRPO)
	Local oObjJSFNT := Nil
	// Local oViewJsn	:= Nil
	// Local cRaiz		:= aLinTCb[1]
	Local bObject 	:= {|| JsonObject():New()}
	Local oJsRetorno:= eVAL(bObject)
	Local cFntNOExt := StrTran(cFonte,'.','_')
	Private nNivel := 0
	Private aChkLoop := {}  // evitar analise de recursivas
	oJsRetorno['sourceFile'] := aLinTCb[1]
//	oJsRetorno['language'] := aLinTCb[2]
	oJsRetorno['date'] := aLinTCb[2]
	oJsRetorno['time'] := aLinTCb[3]
	cMsgTxt +='sourceFile: '+ aLinTCb[1] + CRLF
//	cMsgTxt +='language: '+ aLinTCb[2] + CRLF
	cMsgTxt +='date: '+ aLinTCb[2] + CRLF
	cMsgTxt +='time: '+ aLinTCb[3] + CRLF
	cMsgTxt +='#############################################'+ CRLF
	cMsgTxt +='#### Iniciando checagem de dependências ####'+ CRLF
	cMsgTxt +='#############################################'+ CRLF
	oMGetTxt:Refresh()
	FwMsgRun(NIL, {|| oObjJSFNT :=CheckCF(cFonte,aFonRPO)},"Procurando Funções e Classe dependecias do Fonte "+cFonte,"Analisando o fonte")
	oJsRetorno['dependence'] := oObjJSFNT
	FreeObj(oObjJSFNT)
	if Valtype(oJsRetorno) == "J"
		cJsonDep  := oJsRetorno:toJson()
		ctxtuni:=strtran(cJsonDep,",","," + CHR(13)+ chr(10))
		cUMLJson:= "@startjson"+ CHR(13)+ chr(10)+ctxtuni+ CHR(13)+ chr(10)+"@endjson"
		cPastaUML:= 'c:\leef\'
		cExtUml	:='.puml'
		cArqUML := cFntNOExt+ cExtUml
		//CopytoClipboard(ctxtuni)
		MemoWrite(cPastaUML+cArqUML,cUMLJson)
		if file(cPastaUML+cArqUML)
			// winget install graphviz
			cJavaUML:='java -jar plantuml-1.2024.8.jar '
			wrun := cJavaUML+cArqUML+' -TSVG'
			MemoWrite(cPastaUML+cFntNOExt+'.BAT',wrun)
			WaitRunSrv( wrun  , .T. , cPastaUML)
			cNewArq:=cPastaUML+cFntNOExt+'.svg'
			if file(cNewArq)
				cSVGTXT:=''
				oFile := FWFileReader():New(cNewArq)
				if (oFile:Open())
					while (oFile:hasLine())
						cSVGTXT+=oFile:GetLine()
					end
					oFile:Close()
				endif
				Freeobj(oFile)
				DEFINE DIALOG oDlg TITLE "IMAGEM VETORIAL - SVG" FROM 10,10 TO 600,600 PIXEL
				oSVG := TSVG():New(01,01,oDlg,450,450,cSVGTXT,.T.)
				oMenu := TMenu():New(0,0,0,0,.T.)
				oTMenuIte1 := TMenuItem():New(oDlg,"Salvar Imagem",,,,{|| savesvg(cSVGTXT) },,,,,,,,,.T.)
				oMenu:Add(oTMenuIte1)
				oSVG:SetPopup(oMenu)
				oSVG:lHScroll   	:= .T.
				ACTIVATE MSDIALOG oDlg CENTERED
			endif
		endif
		//	oViewJsn  := LfViewJsn():New()
		//	oViewJsn:ShowDlg(oObjJSFNT,'Dependências das Funções do Fonte '+cFonte,oColDir,.T.,'Funcao',cRaiz)
		FreeObj(oJsRetorno)
	endif
Return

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
 

static function CheckCF(cCodFonte,aFonRPO)
	Local aACDDEp 	:= {}
	Local bObject 	:= {|| JsonObject():New()}
	Local oJsRetChk:= eVAL(bObject)
	aACDDEp := GetDependency(cCodFonte)
	oJsRetChk := MntDep(aACDDEp,aFonRPO,cCodFonte)
return(oJsRetChk)

Static Function MntDep(aACDDEp,aFonRPO,cCodFonte)
	Local aDepDen := {}
	Local bObject 	:= {|| JsonObject():New()}
	Local nKK		:= 0
	Local cFncDoArq	:= ''
	Local oJsonTmp  as  Object
	Local oJsonObj 	:= eVAL(bObject)
	//Local oDepDen	:=eVAL(bObject)
	nNivel ++
	For nKK:=1 to Len(aACDDEp)
		if cFncDoArq <> aACDDEp[nKK,1]
			if nKK>1
				oJsonTmp := eVAL(bObject)
				oJsonTmp['Function']:=cFncDoArq
				//oJsonTmp['dependence']:=oDepDen
				oJsonTmp['dependence']:=aDepDen
				oJsonObj[cFncDoArq]:=oJsonTmp
				FreeObj(oJsonTmp)
				// FreeObj(oDepDen)
			endif
			//oDepDen	:=eVAL(bObject)
			aDepDen:={}
			cFncDoArq	:= aACDDEp[nKK,1]
			cMsgTxt +=space((nNivel ** 2))+'Function :'+cFncDoArq
			cMsgTxt +=space((nNivel ** 2))+'dependence'
			oMGetTxt:refresh()
		endif
		cArqFFchmd:=aACDDEp[nKK,3]
		if 	(aACDDEp[nKK,2] != aACDDEp[nKK,1] )  .and. (cCodFonte != cArqFFchmd)

			//oFuncCall := eVAL(bObject)
			//oFuncCall['sourceFile']  := aACDDEp[nKK,3]

			Aadd(aDepDen,eVAL(bObject))
			aDepDen[len(aDepDen)]['functionCalled'] := aACDDEp[nKK,2]
			aDepDen[len(aDepDen)]['sourceFile']  := aACDDEp[nKK,3]

			cMsgTxt +=space((nNivel ** 2))+'   Funcao :'+ aACDDEp[nKK,2] + CRLF
			cMsgTxt +=space((nNivel ** 2))+'   Fonte  :'+ cArqFFchmd  + CRLF

			if ((NPosCF:=ascan(aFonRPO,{|X|upper(cArqFFchmd) == Upper(X[1])} )) > 0) .and. nNivel <=2
				cMsgTxt +=space((nNivel ** 2))+'   Dependencias' + CRLF
				oRetRec:= eVAL(bObject)
				oRetRec:=CheckCF(cArqFFchmd,aFonRPO)
				aDepDen[len(aDepDen)]['sourceFileDependence']:=oRetRec
				//oFuncCall['sourceFileDependence']:= oRetRec
				FreeObj(oRetRec)
			endif
			//oDepDen[aACDDEp[nKK,2]]:=oFuncCall
			//FreeObj(oFuncCall)
		endif
		oMGetTxt:refresh()
	Next
	if len(aACDDEp)
		if !(oJsonObj:HasProperty(cFncDoArq))
			oJsonTmp := eVAL(bObject)
			oJsonTmp['Function']:=cFncDoArq
			oJsonTmp['dependence']:=aDepDen
			//oJsonTmp['dependence']:=oDepDen
			oJsonObj[cFncDoArq]:=oJsonTmp
			FreeObj(oJsonTmp)
			// FreeObj(oDepDen)
		endif
	endif
	nNivel --
return(oJsonObj)




User Function FntCstm()
	Local aFontes := GetSrcArray("*.PRW", 3)
	If len(aFontes) == 0
		aFontes:={"NOT EXIST SOURCES CODE IN CUSTOM RPO"}
	Endif
Return(aFontes)

Static Function MdCmpltn(nMod)
	Local aModCmp := {}
	aadd(aModCmp,{1,'BUILD_FULL Usuário tem permissão para compilar qualquer tipo de fonte'})
	aadd(aModCmp,{2,'BUILD_PARTNER Permissão de compilação da Fábrica de Software TOTVS'})
	aadd(aModCmp,{3,'BUILD_PATCH Aplicação de Patch'})
	aadd(aModCmp,{4,'BUILD_USER Usuário só pode compilar User Functions'})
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
