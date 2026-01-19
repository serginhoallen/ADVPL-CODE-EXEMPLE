#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE014B
Impressao de etiqueta producao  - 40/30 Exclusivo VW
ORIGEM: KLLE014 - FWMSPrinter
@type function
@author Rafael Scheibler
@since 09/06/2020
@version P12.1.25
@return null
/*/

User Function KLLE014B(_cOp,_cProd,_cProdCli,_nQtd,cLogo,_nQtdImp)

	Local a := 0
	Local b := 0

	Private cFilePrint		:= "etiq_vw_"+alltrim(_cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private aDevice			:= {}

	Private oPrinter	  	:= Nil
	Private oSetup  		:= Nil

	Private lAdjustToLegacy := .F.
	Private lDisableSetup  	:= .T.

	Private cSession		:= GetPrinterSession()
	Private cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )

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
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

	oPrinter := FWMSPrinter():New( cFilePrint , IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

	fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
	oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]

	_cFonte := "Courier" //Fonte padrão das etiquetas

	//Fontes etiqueta de fracionamento
	oFont05N := TFont():New(_cFonte,09,05,,.T.,,,,,.F.,   ,.F.)
	oFont08N := TFont():New(_cFonte,09,08,,.T.,,,,,.F.,   ,.F.)
	oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)

	oFont12N := TFont():New(_cFonte,09,12,,.T.,,,,,.F.,   ,.F.)
	oFont16N := TFont():New("Arial",14,-16,,.T.,,,,,.F.,   ,.F.)
	oFont18N := TFont():New(_cFonte,09,18,,.T.,,,,,.F.,   ,.F.)

	//Tratamento para Quant. Etiquetas
	if _nQtdImp == 0
		Alert("Quantidade inválida...")
		RETURN
	endif

	oPrinter:SetLandscape()
	_nCount := 0

	_nQtdImp := _nQtdImp / 3
	_nQtdImp := Ceiling(_nQtdImp)

	for a:= 1 to _nQtdImp

		oPrinter:StartPage()

		nLin := 011
		nCol := 020

		For b := 1 to 3

			_nCount ++

			//Impressão Logo VW mantém proporcao sempre
			nLL1 := 020
			nAL1 := nLL1

			oPrinter:SayBitmap(nLin,nCol,cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
			nLin := nLin + 14
			oPrinter:Say(nLin,nCol + nLL1 + 5  ,"2KP",oFont18N) //codigo 2KP para VW

			nLin := nLin + 15
			if !EMPTY(_cProdCli)
				oPrinter:Say(nLin,nCol,alltrim(_cProdCli),oFont10N)
			endif

			nLin := nLin + 8
			oPrinter:Say(nLin,nCol,_cProd,oFont08N)

			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 10 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 85

			oPrinter:Code128(   nLin +3 ,nCol   , alltrim(_cProd) , nWidth  , nHeigth  ,.F.    ,oFont08N,  nTotalWidth)

			nLin := nLin + 21
			cLote := SubStr(alltrim(_cOp), 2, len(_cOP))
			oPrinter:Say(nLin,nCol,cLote,oFont08N)

			oPrinter:Code128(   nLin +3 ,nCol   , alltrim(cLote) , nWidth  , nHeigth  ,.F.    ,oFont08N,  nTotalWidth)

			nLin := nLin + 21
			neSP := 020
			oPrinter:Say(nLin,nCol+neSP,"INDUSTRIA BRASILEIRA",oFont05N)

			if _nCount == MV_PAR02
				Exit
			endif

			nLin := nLin + 12
		Next b

	Next a
	If _cProd $ "0875015301/0820211401" //Leef - Douglas - CH62887 
		For a:=1 to _nQtdImp
			nLin   :=oldnLin
			nLinLog:=oldNlinLog
			nLinBar:=oldnLinBar

			oPrinter:StartPage()
			For b:=1 to 3
				_nCount ++
				if _nCount>_nQtdImp
					exit
				endif

				nLin := 040
				nCol := 003
				oPrinter:Say(nLin,nCol,"Este lado para cima" ,oFont16N)
				nLin := nLin +10
				oPrinter:Say(nLin,nCol,"Lado eixo" ,oFont16N)
		
				nLin   :=nLin   +13
				nLinLog:=Nlin   +2.3
				nLinBar:=nLinBar+7.9

			Next b
			oPrinter:EndPage()

			if _nCount>_nQtdImp
				exit
			endif
		Next a
	Endif

	oPrinter:Print() //Imprime a etiqueta

Return()
