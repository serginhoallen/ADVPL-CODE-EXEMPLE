#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE019
Impressao de etiqueta com QRCode

@type function
@author Rafael Scheibler
@since 22/04/2021
@version P12.1.25
@return null
/*/

User Function KLLE019()

Local cPerg := PADR("KLLE019",10)

If Pergunte(cPerg,.T.)
	Processa({|| ProcCubo(.f.)}, "Carregando dados ... " ) //passo falso pq não é Schedule
ENDIF



//Rotina que fará a impressão de 
Local oPrinter
Local cTeste := "112345678901523200000010010000000000"

oPrinter      := FWMSPrinter():New('teste',6,.F.,,.T.,,,,,.F.)
oPrinter:Setup()
oPrinter:setDevice(IMP_PDF)
oPrinter:cPathPDF :="C:\"
oPrinter:Say(180,0,"Teste para DataMatrix")
oPrinter:DataMatrix(0,300,cTeste, 100)
oPrinter:EndPage()
oPrinter:Preview()
FreeObj(oPrinter)
oPrinter := Nil


Return

Static Function PrintX()

	Local _x
    Local nLL1 := 022
    Local nAL1 := 022

	Private cFilePrint		:= "etiq_op_"+alltrim(_cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private aDevice			:= {}

	Private oPrinter	  	:= Nil
	Private oSetup  		:= Nil
    Private oQrCode         := NIL
    Private oDlg            := Nil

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
	

    //IMPRESSÃO ETIQUETA
    _cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

	
		oPrinter:StartPage()

			nLin := 005 
			nCol := 012

			//Gera o QRCode
   			DEFINE MSDIALOG oDlg TITLE "RDMAKE classe FwQrCode" FROM 0,0 TO 400,800 PIXEL
			oQrCode := FwQrCode():New({25,25,200,200},odlg,"A12345678901234567890123456789012345")
    		_cPathQR := oQrCode:OQRCODE:CBMPFILE //Caminho do QRCode (imagem PNG)
			
			oPrinter:SayBitmap(nLin,nCol,_cPathQR,nLL1,nAL1)

		oPrinter:EndPage()

    oPrinter:Print() //Imprime a etiqueta

Return()
