#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE019L                                                  NOVO
Impressao de etiqueta producao  - 40/30
ORIGEM: KLLE019L - FWMSPrinter
@type function
@author Rafael Scheibler
@since 09/06/2020
@version P12.1.25
/*/

USER FUNCTION KLLETQt  // fonte para fazer os testes em tela.
	Private nLin 	:= 012
	Private nCol 	:= 003
	Private nCol2 	:= 020
	Private nLinBar := 4.2
	Private nColBar := 1
	Private nBarPulo:= 8.108
	Private nLinLog := 013
	Private nColLog	:= 3
	Private nTLin 	:= nLin
	Private nTCol 	:= nCol
	Private nTCol2	:= nCol2
	Private nTLinBar:= nLinBar
	Private nTColBar:= nColBar
	Private nTLinLog:= nLinLog
	Private nTColLog:= nColLog
	private Lcontinua 	:= .T.
	Private nGetLinBar 	:= 0.00
	Private nGetLinI   	:= 0.00
	Private nGetLinLg  	:= 0.00
	Private nGetBarPul 	:= 0.00
	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oGetLinI","oGetLinLg","oGetLinBar","oBtn1","oBtn2","oGeBarPul")
	nGetLinBar := nLinBar
	nGetLinI   := nLin
	nGetLinLg  := nLinLog
	nGetBarPul := nBarPulo
	While lContinua
		oDlg1      	:= MSDialog():New( 378,232,537,474,"oDlg1",,,.F.,,,,,,.T.,,,.T. )
		oSay1      	:= TSay():New( 004,004,{||"Linha Inicial"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
		oSay2      	:= TSay():New( 017,003,{||"Linha Logo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
		oSay3      	:= TSay():New( 031,004,{||"Linha Barra"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
		oSay4      	:= TSay():New( 044,004,{||"Pulo  Barra"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
		oGetLinI   	:= TGet():New( 004,044,{|u| If(PCount()>0,nGetLinI:=u,nGetLinI)},oDlg1,060,008,"@E 999.999",,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nGetLinI",,)
		oGetLinLg  	:= TGet():New( 017,044,{|u| If(PCount()>0,nGetLinLg:=u,nGetLinLg)},oDlg1,060,008,"@E 999.999",,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nGetLinLg",,)
		oGetLinBar 	:= TGet():New( 030,044,{|u| If(PCount()>0,nGetLinBar:=u,nGetLinBar)},oDlg1,060,008,"@E 999.999",,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nGetLinBar",,)
		oGeBarPul 	:= TGet():New( 043,044,{|u| If(PCount()>0,nGetBarPul:=u,nGetBarPul)},oDlg1,060,008,"@E 999.999",,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nGetBarPul",,)
		oBtn1      	:= TButton():New( 052,004,"Etiqueta",oDlg1,{||oDlg1:End()},032,012,,,,.T.,,"",,,,.F. )
		oBtn2      	:= TButton():New( 052,068,"Sai ",oDlg1,{||lContinua:=.F.,oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
		oDlg1:Activate(,,,.T.)
		nTLin 		:= nGetLinI
		nTLinBar	:= nGetLinBar
		nTLinLog	:= nGetLinLg
		nBarPulo	:= nGetBarPul

		if lContinua
			u_KLLE019L('P01522201001' , '0865110401' ,'A9603205935' , '01' , 1,   ,  2)
		endif
	enddo
reTURN


User Function KLLE019L(_cOp , _cProd , _cProdCli , _cOperac , _nQtd,  _cLogo ,  _nQtdImp)
	Local _x
	Local _i
	Local _nCount
	local lTeste:=.f.

	Private cFilePrint		:= "etiq_op_"+alltrim(_cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private aDevice			:= {}

	Private oPrinter	  	:= Nil
	Private oSetup  		:= Nil

	Private lAdjustToLegacy := .F.
	Private lDisableSetup  	:= .T.

	Private oFont10c := TFont():New("Arial",,10,,.F.,,,,,.F.,.F.)
	Private oFont05N := TFont():New("Arial",09,05,,.T.,,,,,.F.,   ,.F.)
	Private oFont07N := TFont():New("Arial",09,07,,.T.,,,,,.F.,   ,.F.)
	Private oFont10N := TFont():New("Arial",12,-10,,.T.,,,,,.F.,   ,.F.)
	Private oFont09N := TFont():New("Arial",12,-12,,.T.,,,,,.F.,   ,.F.)
	Private oFont14N := TFont():New("Arial",14,-14,,.T.,,,,,.F.,   ,.F.)
	Private oFont16N := TFont():New("Arial",14,-16,,.T.,,,,,.F.,   ,.F.)
	private oFontBar := TFont():New('Courier new',,-6)  // -7 machado

	Private cSession		:= GetPrinterSession()
	Private cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	Private nLin 	:= 002  //012 machado
	Private nCol 	:= 003
	Private nCol2 	:= 020
	Private nLinBar := 3.6  //4.2 machado
	Private nColBar := 1
	Private nBarPulo:= 8.108
	Private nLinLog := 003  //013 machado
	Private nColLog	:= 3
	oFontBar:nWidth := 6  // 7 machado
	if  len(alltrim(_cProdCli))==13
		_cProdCli:=alltrim(TRANSFORM(ALLTRIM(_cProdCli),"@R ### ### ### ## ##"))
	elseif len(alltrim(_cProdCli))==11
		_cProdCli:=alltrim(TRANSFORM(ALLTRIM(_cProdCli),"@R # ### ### ## ##"))
	endif

	aAdd(aDevice,"DISCO") // 1
	aAdd(aDevice,"SPOOL") // 2
	aAdd(aDevice,"EMAIL") // 3
	aAdd(aDevice,"EXCEL") // 4
	aAdd(aDevice,"HTML" ) // 5
	aAdd(aDevice,"PDF"  ) // 6

	nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
	nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
	cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	if ("leef"$UsrRetName(RetCodUsr())) .or. ("admin"$lower(UsrRetName(RetCodUsr())))
		nFlags := PD_ISTOTVSPRINTER + PD_DISABLEMARGIN  + PD_DISABLEPAPERSIZE
	endif
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.


	if ("leef"$UsrRetName(RetCodUsr())) .or. ("admin"$lower(UsrRetName(RetCodUsr()))) .or. lteste
		cPathPDF		:= GetTempPath()
		oSetup:SetPropert(PD_PRINTTYPE   , IMP_PDF)
		oPrinter:=FWMSPrinter():New(cFilePrint,IMP_PDF,lAdjustToLegacy    ,cPathPDF         ,lDisableSetup   ,            , oSetup        ,            ,         ,lPdfAsPng    ,       ,.T.)
		oPrinter:cPathPDF :=GetTempPath()
		oPrinter:SetLandscape()
		oPrinter:SetResolution(72)
	else
		oPrinter := FWMSPrinter():New( cFilePrint , IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )
		fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
		oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]
		oPrinter:SetLandscape()
	endif
	//Fontes etiqueta de fracionamento

	//IMPRESSÃO ETIQUETA
	_cBMPKLL :="\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL
	_cPNGMB := '\logos\logoMB.png'
	_cPNGMB := '\logos\logoMB.png'
	_cPNGKLL:= '\logos\logokll.png'

	//Tratamento para Quant. Etiquetas
	if _nQtdImp == 0
		Alert("Quantidade inválida...")
		RETURN
	endif

	_nCount := 0

	//_nQtdImp := _nQtdImp / 3
	//_nQtdImp := Ceiling(_nQtdImp)

	oldnLin   :=nLin
	oldnLinLog:=NlinLog
	oldnLinBar:=nLinBar

	For _x:=1 to _nQtdImp
		nLin   :=oldnLin
		nLinLog:=oldNlinLog
		nLinBar:=oldnLinBar

		oPrinter:StartPage()
		For _i:=1 to 3
			_nCount ++
			if _nCount>_nQtdImp
				exit
			endif
			//Impressão Logo MERCEDES

			oPrinter:SayBitmap(nLinLog,nColLog,_cPNGMB,12.7,12.359)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
			nLin += 10 //salto para informacoes
			if !EMPTY(_cProdCli)
				oPrinter:Say(nLin+0.5,nCol2,_cProdCli,oFont14N)
			endif
			nLin += 13

			oPrinter:SayBitmap(nLinLog+25.5,nColLog,_cPNGKLL,15.43,9.581 )//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
			nLin += 13
			oPrinter:Say(nLin,nCol2,"PN: "+_cProd ,oFont10N)
			nLin += 13.5
			//                                                                                   0.0164
			_cProd:=alltrim(_cProd)

			//oPrinter:FwMsBar("CODE128", nLinBar  ,0.3   ,_cProd  ,oPrinter  ,.F.    ,     , .t. , 0.02  , 0.28  ,       ,oFontBar,     , .F.  ,2       ,2        ,.T. )
			oPrinter:FwMsBar("CODE128", nLinBar  ,0.34  ,_cProd  ,oPrinter  ,.F.    ,     ,     ,       ,0.28   ,       ,       ,      , .F. )
			//       FWMsBar(cTypeBar , nRow     ,nCol  ,cCode   ,oPrint    ,lCheck ,Color,lHorz, nWidth,nHeigth,lBanner,cFont   ,cMode,lPrint,nPFWidth,nPFHeigth,lCmtr2Pix)
			nLin += 10.5
			oPrinter:Say(nLin,nCol,"LOTE: " + Substr(_cOp,2,10) ,oFont10N)
			nLin += 14
			cICod25 := Substr(_cOp,2,10)
			oPrinter:FwMsBar("CODE128", nLinBar+2, 0.34	,cICod25 ,oPrinter  ,.F.     ,     ,     ,       ,0.28   ,       ,       ,      , .F. )
			nLin +=6.8
			oPrinter:Say(nLin,030+5,"INDUSTRIA BRASILEIRA" ,oFont05N)
			//nLin +=14
			//nLinLog:=Nlin+2.3
			//nLinBar+=nBarPulo  (8.108)

			nLin   :=nLin   +13
			nLinLog:=Nlin   +2.3
			nLinBar:=nLinBar+7.9

		Next
		oPrinter:EndPage()

		if _nCount>_nQtdImp
			exit
		endif
	Next _x
	_nCount := 0
	If _cProd $ "0875015301/0820211401" //Leef - Douglas - CH62887 
		For _x:=1 to _nQtdImp
			nLin   :=oldnLin
			oPrinter:StartPage()
			For _i:=1 to 3
				_nCount ++
				if _nCount>_nQtdImp
					exit
				endif

				nLin += 040
				nCol := 003
				oPrinter:Say(nLin,nCol,"Este lado para cima" ,oFont16N)
				nLin := nLin +10
				oPrinter:Say(nLin,nCol,"Lado eixo" ,oFont16N)
		
				nLin   :=nLin   +56.8
			Next
			oPrinter:EndPage()

			if _nCount>_nQtdImp
				exit
			endif
		Next _x
	Endif


	if ("leef"$UsrRetName(RetCodUsr()))  .or. ("admin"$lower(UsrRetName(RetCodUsr()))) .or. lteste
		// visualiza antes de imprimir
		oPrinter:Preview()
		//oPrinter:Print()
	Else
		// envia direto para a impressora sem preview
		oPrinter:Print()
	EndIf
	FreeObj(oPrinter)


Return()
