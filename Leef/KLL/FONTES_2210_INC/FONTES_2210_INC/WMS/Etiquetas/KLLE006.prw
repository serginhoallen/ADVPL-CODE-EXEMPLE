#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE006
Gera Etiquetas Avulsas para Convocação WMS
@type function
@author Rafael Scheibler
@since 06/05/2019
@version P12.1.17
@return null
/*/

User Function KLLE006()

	Local cRetorno := ""
	Local nRetorno := 0
	Local lOk := .F.

	Local i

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
	oFont10N 	:=  TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
	oFont12N 	:=  TFont():New(_cFonte,09,12,,.T.,,,,,.F.,   ,.F.)
	oFont15N 	:=  TFont():New(_cFonte,09,15,,.T.,,,,,.F.,   ,.F.)

    While !lOk

		cRetorno := FWInputBox("Informe a quantidade de Etiquetas para Impressão:", "")
		lOk := IsNumeric(nRetorno) .and. VAL(cRetorno) > 0

        if !lOk
			MsgAlert("Valor digitado é inválido.","A T E N C A O")
			Return()
        endif

    EndDo

    If MsgYesNo("Deseja imprimir a Etiqueta de identificação de saída do almoxarifado?")

		_aEtiq := {}
        For i:=1 to val(cRetorno)

			_cCodigo := xProxCod() //Pega o proximo código
			aAdd(_aEtiq,_cCodigo)

        Next i

		//Faz a impressão das etiquetas usando TMSPRINTER

        For i:=1 to len(_aEtiq)

			//INICIO DA IMPRESSAO = PAGINA
			oPrinter:StartPage()

			_cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

			nLin := 002 
			nCol := 035

			//IMPRESSAO DO LOGO KLL
			nLL1 := 130
			nAL1 := nLL1 * 0.2427 //ALTURA DA IMAGEM EM PROPORÇÃO

			oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

			nLin := 045
			nCol := 033

			//DADOS PADRÃO
			oPrinter:Say(nLin,nCol,"Etiquetas Avulsas",oFont12N)

			//CODIGO DE BARRAS ID UNICO - PADRÃO PARA TODOS AS ETIQUETAS
			nLin := nLin + 15
			nCol := 048

			//Codigo Unico
			oPrinter:Say(nLin,nCol,_aEtiq[i],oFont15N)

			nLin := nLin + 15
			nCol := 045

			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 120

	  		//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
			oPrinter:Code128( nLin ,nCol , alltrim( _aEtiq[i]) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

			oPrinter:EndPage()

        Next i

		oPrinter:Print() //Imprime a etiqueta

    EndIf

	//ErrorBlock(oError)

Return()


//Proximo código
Static Function xProxCod()

Local cRet := soma1(GETMV('MV_CODCB0'))

	PutMv('MV_CODCB0',cRet)

Return cRet
