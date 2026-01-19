#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE010A
Impressao de etiqueta producao - Empty(B1_XPCPETI) OU  B1_XPCPETI == "0" //NORMAL
ORIGEM: KLLE010 - FWMSPrinter
@type function
@author Rafael Scheibler
@since 09/06/2020
@version P12.1.25
@return null
/*/

User Function KLLE010A(_cOp,_cProd,_cOperac , _nQtd , _nQtdImp, _lGran,cDestino)

	Local _x

	Private cFilePrint		:= "etiq_op_"+alltrim(_cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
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
    oFont07N := TFont():New(_cFonte,09,07,,.T.,,,,,.F.,   ,.F.)
    oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
	oFont11N := TFont():New(_cFonte,09,11,,.T.,,,,,.F.,   ,.F.)
	

    //IMPRESSÃO ETIQUETA
    _cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

	//Tratamento para Quant. Etiquetas - C2_QUJE
    if _nQtdImp == 0
        Alert("Não há apontamento desta Op ... ")
        RETURN
    endif

	For _x:=1 to _nQtdImp

		oPrinter:StartPage()

			nLin := 005 
			nCol := 012

			//Impressão Logo
			nLL1 := 075
			nAL1 := nLL1 * 0.2427 //ALTURA DA IMAGEM EM PROPORÇÃO

			oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

			_cDescP := Posicione("SB1",1,xFilial("SB1") + _cProd , "B1_DESC") //MÁXIMO 70
			
			nLin := 030

			oPrinter:Say(nLin,nCol, alltrim(Substr(_cDescP,1,30)) ,oFont10N)
			nLin := nLin + 10
			oPrinter:Say(nLin,nCol, alltrim(Substr(_cDescP,31,60)) ,oFont10N)

			nLin := nLin + 12
			oPrinter:Say(nLin,nCol,"PRODUTO: " + _cProd ,oFont11N)

			nLin := nLin + 5
			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 18 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

			//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol , alltrim(_cProd) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

			nLin := nLin + 30
			oPrinter:Say(nLin,nCol,"LOTE: " + Substr(_cOp,2,10) ,oFont11N)

			nLin := nLin + 5
			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 18 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

			//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol , alltrim(Substr(_cOp,2,10)) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

			nLin := 119
			if !Empty(cDestino)
				oPrinter:Say(nLin,nCol, ">>> " + cDestino ,oFont05N)
			endif

			nCol := 132
			oPrinter:Say(nLin,nCol,"INDUSTRIA BRASILEIRA" ,oFont05N)

		oPrinter:EndPage()
	
	Next _x

    oPrinter:Print() //Imprime a etiqueta

Return()
