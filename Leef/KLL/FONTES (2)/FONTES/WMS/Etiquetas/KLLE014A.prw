#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE014A
Impressao de etiqueta producao  - 40/30
ORIGEM: KLLE014 - FWMSPrinter
@type function
@author Rafael Scheibler
@since 09/06/2020
@version P12.1.25
@return null
/*/

User Function KLLE014A(_cOp , _cProd , _cProdCli , _cOperac , _nQtd,  _cLogo ,  _nQtdImp)

	Local _x
    Local _i
    Local _nCount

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

    oPrinter:SetLandscape()
						
	_cFonte := "Courier" //Fonte padrão das etiquetas

	//Fontes etiqueta de fracionamento
    oFont05N := TFont():New(_cFonte,09,05,,.T.,,,,,.F.,   ,.F.)
    oFont07N := TFont():New(_cFonte,09,07,,.T.,,,,,.F.,   ,.F.)
    oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
    oFont15N := TFont():New(_cFonte,18,15,,.T.,,,,,.F.,   ,.F.)

    //IMPRESSÃO ETIQUETA
    _cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

	//Tratamento para Quant. Etiquetas
    if _nQtdImp == 0
        Alert("Quantidade inválida...")
        RETURN
    endif

    _nCount := 0

    _nQtdImp := _nQtdImp / 3
    _nQtdImp := Ceiling(_nQtdImp)

	For _x:=1 to _nQtdImp

		oPrinter:StartPage()

            nLin := 006 
			nCol := 005

            For _i:=1 to 3

                _nCount ++

                do case

                    case ("agrale" $ _cLogo)

                        //Impressão Logo AGRALE
                        nLL1 := 075
                        nAL1 := nLL1 * 0.1918
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("mercedes" $ _cLogo)

                        //Impressão Logo MERCEDES
                        nLL1 := 080
                        nAL1 := nLL1 * 0.2190
                        nCol2 := 010
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("iveco" $ _cLogo)

                        //Impressão Logo IVECO
                        nLL1 := 070
                        nAL1 := nLL1 * 0.2633
                        nCol2 := 015
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("librelato" $ _cLogo)

                        //Impressão Logo LIBRELATO
                        nLL1 := 075
                        nAL1 := nLL1 * 0.2208
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
                    
                    case ("scania" $ _cLogo)

                        //Impressão Logo SCANIA
                        nLL1 := 075
                        nAL1 := nLL1 * 0.2933
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("man" $ _cLogo)

                        //Impressão Logo MAN
                        nLL1 := 075
                        nAL1 := nLL1 * 0.3133
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("vw" $ _cLogo)

                        //Impressão Logo MAN
                        nLL1 := 020
                        nAL1 := nLL1 //* 0.3133
                        nCol2 := 042
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
                        oPrinter:Say(nLin + 28,nCol2,"2KP",oFont10N) //codigo 2KP para VW
                    case ("marcopolo" $ _cLogo)  // Incluido por assis em 24/08/23 
                        //Impressão Logo MARCO
                       nLL1 := 075
                        nAL1 := nLL1 * 0.1918
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    otherwise

                        //Impressão Logo KLL
                        nLL1 := 070
                        nAL1 := nLL1 * 0.2427
                        nCol2 := 020
                        oPrinter:SayBitmap(nLin,nCol2,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                end case

                nLin := nLin + 38 //salto para informacoes

                if !EMPTY(_cProdCli)
                    oPrinter:Say(nLin,nCol,_cProdCli,oFont10N)
                endif

                nLin := nLin + 14

                oPrinter:Say(nLin,nCol,_cProd ,oFont15N)
                nLin := nLin + 12

                oPrinter:Say(nLin,nCol,"LOTE " + Substr(_cOp,2,10) ,oFont10N)
                nLin := nLin + 8

                oPrinter:Say(nLin,nCol2+5,"INDUSTRIA BRASILEIRA" ,oFont05N)

                if _nCount == MV_PAR02
                    Exit
                endif

                nLin := nLin + 19

            Next

		oPrinter:EndPage()
	
	Next _x

    oPrinter:Print() //Imprime a etiqueta

Return()
