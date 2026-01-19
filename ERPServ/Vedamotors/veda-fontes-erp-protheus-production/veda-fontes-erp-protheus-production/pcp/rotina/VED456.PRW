#include "protheus.ch"
#include "topconn.ch"
#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"
#DEFINE IMP_SPOOL 2

User Function VED456()
    Local cPerg:="VED456"

    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)

		If(AllTrim(mv_par01)=='' .or. Empty(AllTrim(mv_par01)))

			Aviso("Imp. DANF-e","O campo nota início está vazio. Por favor, verifique.")
			U_VED456()
			
		ElseIf(AllTrim(mv_par02)=='' .or. Empty(AllTrim(mv_par02)))
		
			Aviso("Imp. DANF-e","O campo nota fim está vazio. Por favor, verifique.")
			U_VED456()

		ElseIf(AllTrim(mv_par03)=='' .or. Empty(AllTrim(mv_par03)))
		
			Aviso("Imp. DANF-e","O campo série está vazio. Por favor, verifique.")
			U_VED456()
		Else
			fPrintDanfe(mv_par01,mv_par02,mv_par03,)
		EndIf
	    
    Endif

Return

Static function fAjusSX1(cPerg)
    *******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Nota Inicio","","","mv_ch1","C",09,0,1,"G","","SF202","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o número da nota"},{""},{""})
	U_XPutSx1(cPerg,"02","Nota Fim","","","mv_ch2","C",09,0,1,"G","","SF202","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o número da nota"},{""},{""})
    U_XPutSx1(cPerg,"03","Série","","","mv_ch3","C",03,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a série da nota"},{""},{""})

    RestArea(aArea)

Return


Static Function fPrintDanfe(cNotaIni,cNotaFim,cSerie,aSequen)
************************************************
	Local cIdEnt   	:= U_fGetIDEnt()
	Local cPathArq 	:= "C:\smartclient\"
	//Local cPathSrv 	:= "\saida\"
	Local cChvNfe  	:= ""
	//Local aAreaSX1 	:= SX1->(GetArea())
	//Local lGerou
	//Local cArqNfe
	Local __RelDir  := cPathArq
	Local oDanfe1
	Local oSetup
	Local nFlags
	//Local cAlias  :=	 "SF2"

	//Local cFilNfe:=xFilial("SF2")
	//Local cEmissao:=DTos(dDatabase)
	//Local nTipo:=2
	//Local nTpArq:=2
	//Local nEnvMail:=2
	//Local cPerg := "VED315"

	//Default aNfe:={}
	Default aSequen:={}
	Private lEnd  := .F.

	Private a_172_Seq:=aSequen

		Pergunte("NFSIGW",.F.)
		
		MV_PAR01:=cNotaIni
		MV_PAR02:=cNotaFim
		MV_PAR03:=cSerie
	
	cFilePrint       := cChvNfe
	cArqPdf		   := 'nfe' + cFilePrint + '-procnfe'
	lAdjustToLegacy  := .F.
	__RelDir         := cPathArq
	///			IMP_PDF          := 2
	oDanfe1 := FWMSPrinter():New("oDanfeI", IMP_SPOOL , lAdjustToLegacy,"c:\smartclient\",.F.) //:New("oDanfeI", 6 , lAdjustToLegacy,"c:\smartclient\",.F.)
	///			oDanfe1:lInJob   := .T.
	If !isBlind()
		oDanfe1:cPathPDF := cPathArq
		oDanfe1:lServer  := .F.
	Else
		oDanfe1:cPathPDF := cPathArq
		oDanfe1:lServer  := .T.
	EndIf
	///			oDanfe1:lViewPdf := .F.
	nFlags           := PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	////nFlags           := PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEMARGIN

	oSetup           := FWPrintSetup():New(nFlags, "DANFE")
	u_DANFE_P1(cIdEnt,,,oDanfe1,oSetup) ////,cArqPdf , .f.)

Return
