#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE008
//Impressao de ettiquetas CB0 - chamado na rotina KLLTW01 - 7/4.5
@author Celso Rene
@since 28/06/2019
@version 1.0
@type function
/*/
User Function KLLE008(_aCB0)

	Local _cDesc   := ""	

	Private cFilePrint		:= "etiq_avu_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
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
	oFont09N 	:=  TFont():New(_cFonte,09,09,,.T.,,,,,.F.,   ,.F.)
	oFont10N 	:=  TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
	oFont12N 	:=  TFont():New(_cFonte,09,12,,.T.,,,,,.F.,   ,.F.)
	oFont15N 	:=  TFont():New(_cFonte,09,15,,.T.,,,,,.F.,   ,.F.)
	
	//_aCB0  := {"0000000009","8001A08G20",2,"000346372","20","MONTGERAL","RECURSO","LT001"}
	_cDesc := Alltrim(POSICIONE("SB1",1,xFilial("SB1") + _aCB0[2] ,"B1_DESC"))

		//INICIO DA IMPRESSAO = PAGINA
		oPrinter:StartPage()

			_cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

			nLin := 005
			nCol := 012

			//IMPRESSAO DO LOGO KLL
			nLL1 := 077
			nAL1 := nLL1 * 0.2427 //ALTURA DA IMAGEM EM PROPORÇÃO

			oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

			nLin := 015
			nCol := 095

			//PRODUTO
			oPrinter:Say(nLin,nCol , _aCB0[2],oFont15N)

			nLin += 015
			nCol := 012

			//DESCRICAO PRODUTO 1
			oPrinter:Say(nLin,nCol,SubStr(AllTrim(_cDesc),1,30),oFont10N)
			nLin += 10

			//DESCRICAO PRODUTO 2
			oPrinter:Say(nLin,nCol,SubStr(AllTrim(_cDesc),31,30),oFont10N)
			nLin += 15
			
			//ARMAZEM + ENDERECO
			oPrinter:Say(nLin,nCol,"END.: " + _aCB0[5] + "-" + Alltrim(_aCB0[6])  ,oFont09N)
			nLin += 15
			
			//LOTE
			oPrinter:Say(nLin,nCol,"LOTE: " + _aCB0[4] + " - DOC.: " + Alltrim(_aCB0[8])  ,oFont09N)
			nLin += 15

			//CODIGO UNICO
			nCol := 040
			oPrinter:Say(nLin,nCol+015,_aCB0[1],oFont15N)
			nLin += 3

			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

			//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol , alltrim( _aCB0[1]) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

			//FIM DA IMPRESSAO = PAGINA
			oPrinter:EndPage()	


	//PRE-VISUALIZACAO DA IMPRESSAO
	oPrinter:Print()

	FreeObj( oPrinter ) 
	FreeObj( oSetup )
	oPrint   := Nil
	oSetup   := Nil

Return