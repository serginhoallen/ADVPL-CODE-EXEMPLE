#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE013B
Impressao de etiqueta producao  - B1_PCPETI == '3' //EXCLUSIVO MERCEDES BENZ - REIMPRESSAO
ORIGEM: KLLE013B - FWMSPrinter
@type function
@author Rafael Scheibler
@since 27/05/2021
@version P12.1.25
@return null
/*/

User Function KLLE013B(_cCodigo,_cLogo,_cProdCli,_cProd,_cOp,_cEtiq)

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
    oFont08N := TFont():New(_cFonte,09,08,,.T.,,,,,.F.,   ,.F.)
    oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
	

    //IMPRESSÃO ETIQUETA
    _cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

    oPrinter:StartPage()

    nLin  := 005 
    nLin2 := nLin + 2
    nCol  := 012
    nCol2 := nCol + 100

    //Impressão Logo KLL
    nLL1 := 075
    nAL1 := nLL1 * 0.2427
    oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

    //Impressão Logo MERCEDES
    nLL1 := 075
    nAL1 := nLL1 * 0.2190
    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

    cETNum  := "E" + SubStr(_cCodigo, 37, 3)
    _cCodigo := SubStr(_cCodigo, 1, 36)

    nLin := 031

    oPrinter:Say(nLin,nCol2 + 050,alltrim(cETNum),oFont05N)

    n1 := 150
    n2 := 108
    n3 := 036
    oPrinter:DataMatrix(n1,n2,_cCodigo,n3)

    DbSelectArea("SB1")
    DbSetOrder(1)
    DBSeek(xFilial("SB1")+_cProd)

    _cDescP   := Alltrim(SB1->B1_DESC)
    _cDestino := IIF(SB1->B1_LOCPAD == "20", ALLTRIM(POSICIONE("SB5",1,xFilial("SB5")+SB1->B1_COD,"SB5->B5_ENDENT")) ,"")

    IF !EMPTY(_cProdCli)
        oPrinter:Say(nLin,nCol,"PROD. CLI:" + _cProdCli ,oFont08N)
        nLin := nLin + 5

        // Imprime o codigo de barras
        nWidth		:= 3 //Numero da Largura da barra. Default 0.025
        nHeigth		:= 16 //Numero da Altura  da barra. Default 1.5
        nTotalWidth := 120

        //oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
        oPrinter:Code128( nLin ,nCol , alltrim(_cProdCli) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

        nLin := nLin + 27
    ENDIF

    oPrinter:Say(nLin,nCol,"PRODUTO: " + _cProd ,oFont10N)
    nLin := nLin + 8

    oPrinter:Say(nLin,nCol,"DESC.: " + Left(_cDescP,29) ,oFont08N)
    nLin := nLin + 8

    oPrinter:Say(nLin,nCol,ALLTRIM(SubStr(_cDescP,30,len(_cDescP))) ,oFont08N)
    nLin := nLin + 11

    oPrinter:Say(nLin,nCol,"LOTE: " + Substr(_cOp,2,10) ,oFont10N)
    nLin := nLin + 5
    
    //Codigo de barras - CB0 - ID  
    nWidth		:= 3 //Numero da Largura da barra. Default 0.025
    nHeigth		:= 18 //Numero da Altura  da barra. Default 1.5
    nTotalWidth := 120

    //oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
    oPrinter:Code128( nLin ,nCol , alltrim(_cEtiq) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

    nLin := nLin + 25
    oPrinter:Say(nLin,nCol + 40,alltrim(_cEtiq) ,oFont07N)

    nLin := 119
    nCol := 132
    if !Empty(_cDestino)
        oPrinter:Say(nLin -5,nCol, ">>> " + _cDestino ,oFont05N)
    endif
    oPrinter:Say(nLin,nCol,"INDUSTRIA BRASILEIRA" ,oFont05N)

    oPrinter:EndPage()
    oPrinter:Print() //Imprime a etiqueta

    //Grava Data/Hora/User ultima reimpressão
    DBSelectArea("ZZM")
    DBSetOrder(2) //ZZM_FILIAL+ZZM_CODCB0
    DBSeek(xFilial("ZZM")+alltrim(_cEtiq))

    RecLock("ZZM",.F.)
        ZZM->ZZM_UIMPD := DATE()
        ZZM->ZZM_UIMPH := SubStr( TIME(), 1, 5 )
        ZZM->ZZM_USERUI:= RetCodUsr()
    MsUnlock()

Return()
