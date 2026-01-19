#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE008B
//Impressao de ettiquetas CB0 - chamado na rotina KLLTW01 - 7/4.5
@author Celso Rene
@since 28/06/2019
@version 1.0
@type function
/*/
User Function KLLE008B(aProd)

	Local _cProd    
    Local _cDescri  
    Local _cLoteCTL 
    Local _cLocDES  
    Local _cEndDES  
    Local _cDOC     
    Local _nQuant   

    DEFAULT aProd      := {"8045504301","TAMBOR DE FREIO DE TESTE DA DESCRICAO NA ETIQUETA DO ALMOXARIFADO","000026508","20","MONTGERAL","023485660",1}

    _cProd    := aProd[1]
    _cDescri  := aProd[2]
    _cLoteCTL := aProd[3]
    _cLocDES  := aProd[4]
    _cEndDES  := aProd[5]
    _cDOC     := aProd[6]
    _nQuant   := aProd[7]	

	Private cFilePrint		:= "etiq_almox_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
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
    oFont08N    :=  TFont():New(_cFonte,09,08,,.T.,,,,,.F.,   ,.F.)
	oFont09N 	:=  TFont():New(_cFonte,09,09,,.T.,,,,,.F.,   ,.F.)
	oFont10N 	:=  TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
	oFont12N 	:=  TFont():New(_cFonte,09,12,,.T.,,,,,.F.,   ,.F.)
	oFont15N 	:=  TFont():New(_cFonte,09,15,,.T.,,,,,.F.,   ,.F.)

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
			oPrinter:Say(nLin,nCol , _cProd,oFont15N)

			nLin += 015
			nCol := 012

			//DESCRICAO PRODUTO 1
			oPrinter:Say(nLin,nCol,SubStr(AllTrim(_cDescri),1,30),oFont10N)
			nLin += 10

			//DESCRICAO PRODUTO 2
			oPrinter:Say(nLin,nCol,SubStr(AllTrim(_cDescri),31,30),oFont10N)
			nLin += 13
			
			//ARMAZEM + ENDERECO
			oPrinter:Say(nLin,nCol,"END.: " + _cLocDES + "-" + Alltrim(_cEndDES) ,oFont08N)
			nLin += 10
			
			//PRODUTO
			oPrinter:Say(nLin,nCol,"PROD: " + alltrim(_cProd) + " - DOC.: " + Alltrim(_cDOC) ,oFont09N)
			nLin += 4

            // Imprime o codigo de barras
			nWidth		:= 0.5 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 20 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

			//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol + 3 , alltrim( _cProd ) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

            nLin := nLin + 30
            oPrinter:Say(nLin,nCol,"LOTE: " + alltrim(_cLoteCTL) ,oFont09N)
            nLin += 6

            // Imprime o codigo de barras
			nWidth		:= 0.5 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 20 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

			//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol +3 , alltrim( _cLoteCTL ) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

            /*

			//CODIGO UNICO
			nCol := 040
			oPrinter:Say(nLin,nCol+015,_cProd,oFont15N)
			nLin += 3

			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

			//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol , alltrim( _cProd ) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

            */
			//FIM DA IMPRESSAO = PAGINA
			oPrinter:EndPage()	


	//PRE-VISUALIZACAO DA IMPRESSAO
	oPrinter:Print()

	FreeObj( oPrinter ) 
	FreeObj( oSetup )
	oPrint   := Nil
	oSetup   := Nil

Return