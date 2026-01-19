#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMGDANFE

Rotina que recebe por parâmetro NF + Série + Cliente + Loja, cria PDF por parãmetro
e retorna pdf da danfe

@author    Joaquim Novaes Jr
@version   12
@since     20/05/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMGDANFE(cDoc,cSerie,cCliente,cLoja,cDirPDF)

	Local aAreaSF2 := SF2->(GetArea())
    
    SF2->(dbSetOrder(1))
    
    SF2->(dbSeek(xFilial("SF2")+cDoc+cSerie+cCliente+cLoja))

    cFilePDF := "danfe_"+cDoc+AllTrim(cSerie)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"
    
    AMSpedDanfe(,,,,cDirPDF,@cFilePDF)

    cFilePDF := AllTrim(cDirPDF)+cFilePDF

	RestArea(aAreaSF2)

Return(cFilePDF)



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMSpedDanfe

Parametriza a criação do PDF da danfe e executa função padrão PrtNfeSef para gerar a
danfe.

@author    Joaquim Novaes Jr
@version   12
@since     20/05/2021
/*/
//------------------------------------------------------------------------------------------

Static Function AMSpedDanfe(nTipo, lAutomato, cParIdEnt, nPar,cDiretorio,cFile)

Local cIdEnt 		:= ""
Local aIndArq   	:= {}
Local oSetup
Local aDevice  		:= {}
Local cSession  	:= GetPrinterSession()
Local nRet 			:= 0
Local lUsaColab		:= UsaColaboracao("1")
local cBarra		:= ""
local nX 			:= 0

Default nTipo		:= 0
default lAutomato	:= .F.
default cParIdEnt	:= ""
default nPar		:= 0

Private cSel_Local := ""
Private aFilBrw     := {}

If findfunction("U_DANFE_V") .and. if ( lAutomato , nPar == 1, .T.) 
	nRet := U_Danfe_v()
Elseif findfunction("U_DANFE_VI") .and. if ( lAutomato , nPar == 2, .T.) // Incluido esta validação pois o cliente informou que não utiliza o DANFEII
	nRet := U_Danfe_vi()
EndIf

AADD(aDevice,"DISCO") // 1
AADD(aDevice,"SPOOL") // 2
AADD(aDevice,"EMAIL") // 3
AADD(aDevice,"EXCEL") // 4
AADD(aDevice,"HTML" ) // 5
AADD(aDevice,"PDF"  ) // 6

cIdEnt := if( !empty(cParIdEnt) .and. lAutomato , cParIdEnt , cIdEnt := RetIdEnti(lUsaColab) )

nLocal       	:= If(fwGetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
nOrientation 	:= If(fwGetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
cDevice     	:= If(Empty(fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.)),"PDF",fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.))
nPrintType      := aScan(aDevice,{|x| x == cDevice })

cBarra := "\"
if IsSrvUnix()
	cBarra := "/"
endif

If lAutomato .or. IsReady(,,,lUsaColab)
	dbSelectArea("SF2")
	RetIndex("SF2")
	dbClearFilter()
	
	If nRet >= 20100824

		cSel_Local := cDiretorio
		if !empty(cDiretorio) .and. !ExistDir(cDiretorio)
			aDir := StrTokArr(cDiretorio, cBarra)
			cDiretorio := ""
			for nX := 1 to len(aDir)
				cDiretorio += aDir[nX] + cBarra
				if !ExistDir(cDiretorio)
					MakeDir(cDiretorio)
				endif
			next
		endif

		If nTipo <> 1
			lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
			//oDanfe := FWMSPrinter():New(cFilePrint, IMP_PDF, .F., cLocal , .T. , , , , , , .F., )
			oDanfe := FWMSPrinter():New(cFile, IMP_PDF, lAdjustToLegacy, cDiretorio, .T. )

			/*
			if lAutomato
				oDanfe:SetViewPDF(.F.)
				oDanfe:lInJob := .T.
			endif
			*/
			oDanfe:lServer 	:= 	.T.
			oDanfe:lInJob 	:= 	.T.
			oDanfe:lViewPDF	:= 	.F.

			// ----------------------------------------------
			// Cria e exibe tela de Setup Customizavel
			// OBS: Utilizar include "FWPrintSetup.ch"
			// ----------------------------------------------
			//nFlags := PD_ISTOTVSPRINTER+ PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
			nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN

			oDanfe:SetResolution(78) //Tamanho estipulado para a Danfe
			oDanfe:SetPortrait()
			oDanfe:SetPaperSize(DMPAPER_A4)
			oDanfe:SetMargin(60,60,60,60)

			If ( !oDanfe:lInJob )
				oSetup := FWPrintSetup():New(nFlags, "DANFE")
				// ----------------------------------------------
				// Define saida
				// ----------------------------------------------
				oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
				oSetup:SetPropert(PD_ORIENTATION , nOrientation)
				oSetup:SetPropert(PD_DESTINATION , nLocal)
				oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
				oSetup:SetPropert(PD_PAPERSIZE   , 2)

				If ExistBlock( "SPNFESETUP" )
					Execblock( "SPNFESETUP" , .F. , .F. , {oDanfe, oSetup} )
				Endif
			EndIf

			// ----------------------------------------------
			// Pressionado botão OK na tela de Setup
			// ----------------------------------------------
			//If lAutomato .or. oSetup:Activate() == PD_OK // PD_OK =1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Salva os Parametros no Profile             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				fwWriteProfString( cSession, "LOCAL"      , "SERVER"	, .T. )
				fwWriteProfString( cSession, "PRINTTYPE"  , "PDF"		, .T. )
				fwWriteProfString( cSession, "ORIENTATION", "LANDSCAPE"	, .T. )

				// Configura o objeto de impressão com o que foi configurado na interface.
				//oDanfe:setCopies( val( if( lAutomato, "1", oSetup:cQtdCopia )) )
				oDanfe:setCopies( 1 )
				
				u_PrtNfeSef(cIdEnt ,/*cVal1*/ ,/*cVal2*/ ,oDanfe ,oSetup ,cFile ,/*lIsLoja*/, 9, lAutomato )

				
			//Endif
		ElseIf nTipo == 1
	 		iif (findfunction("u_PrtNfeSef"), U_PrtNfeSef(cIdEnt ,/*cVal1*/ ,/*cVal2*/ , oDanfe, , cFile,/*lIsLoja*/, 1, lAutomato ) ,;
		  		if( lAutomato , , Help(NIL, NIL, "RDMAKE", NIL, "Fonte de impressão de DANFE não compilado !", 1, 0, NIL, NIL, NIL, NIL, NIL, {"Acesse o portal do cliente baixe os fontes DANFEII.PRW, DANFEIII.PRW e compile em seu ambiente"})))
		EndIf

	Else
	 	iif (findfunction("u_PrtNfeSef"), u_PrtNfeSef(cIdEnt,/*cVal1*/,/*cVal2*/,,,,/*lIsLoja*/,, lAutomato ) ,;
		  if( lAutomato , , Help(NIL, NIL, "RDMAKE", NIL, "Fonte de impressão de DANFE não compilado !", 1, 0, NIL, NIL, NIL, NIL, NIL, {"Acesse o portal do cliente baixe os fontes DANFEII.PRW, DANFEIII.PRW e compile em seu ambiente"})))
	EndIf

	If !(lAutomato)
		Pergunte("NFSIGW",.F.) 
		if len(aFilBrw) > 0
			bFiltraBrw := {|| FilBrowse(aFilBrw[1],@aIndArq,@aFilBrw[2])}
			Eval(bFiltraBrw)
		endif
	else
		if findfunction("GetParAuto")
			aRetAuto := GetParAuto("AUTONFETestCase")
			aRetAuto[08] := cDiretorio
			aRetAuto[09] := cFile
		endif
	EndIf

EndIf
oDanfe := Nil
oSetup := Nil

//Limpa arquivos temporarios .rel da pasta MV_RELT
SpedCleRelt()

Return()



Static Function IsReady(cURL,nTipo,lHelp,lUsaColab)

//Local nX       := 0
Local cHelp    := ""
local cError	:= ""
//Local oWS
Local lRetorno := .F.
DEFAULT nTipo := 1
DEFAULT lHelp := .F.
DEFAULT lUsaColab := .F.
if !lUsaColab
   If FunName() <> "LOJA701"
   		If !Empty(cURL) .And. !PutMV("MV_SPEDURL",cURL)
			// RecLock("SX6",.T.)
			// SX6->X6_FIL     := xFilial( "SX6" )
			// SX6->X6_VAR     := "MV_SPEDURL"
			// SX6->X6_TIPO    := "C"
			// SX6->X6_DESCRIC := "URL SPED NFe"
			// MsUnLock()
			PutMV("MV_SPEDURL",cURL)
		EndIf
		SuperGetMv() //Limpa o cache de parametros - nao retirar
		DEFAULT cURL      := PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Else
		If !Empty(cURL) .And. !PutMV("MV_NFCEURL",cURL)
			// RecLock("SX6",.T.)
			// SX6->X6_FIL     := xFilial( "SX6" )
			// SX6->X6_VAR     := "MV_NFCEURL"
			// SX6->X6_TIPO    := "C"
			// SX6->X6_DESCRIC := "URL de comunicação com TSS"
			// MsUnLock()
			PutMV("MV_NFCEURL",cURL)
		EndIf
		SuperGetMv() //Limpa o cache de parametros - nao retirar
		DEFAULT cURL      := PadR(GetNewPar("MV_NFCEURL","http://"),250)
	EndIf
	//Verifica se o servidor da Totvs esta no ar
	if(isConnTSS(@cError))
		lRetorno := .T.
	Else
		If lHelp
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
		EndIf
		lRetorno := .F.
	EndIf


	//Verifica se Há Certificado configurado
	If nTipo <> 1 .And. lRetorno

		if( isCfgReady(, @cError) )
			lRetorno := .T.
		else
			If nTipo == 3
				cHelp := cError

				If lHelp .And. !"003" $ cHelp
					Aviso("SPED",cHelp,{"Ok"},3)
					lRetorno := .F.

				EndIf

			Else
				lRetorno := .F.

			EndIf
		endif

	EndIf

	//Verifica Validade do Certificado
	If nTipo == 2 .And. lRetorno
		isValidCert(, @cError)
	EndIf
else
	lRetorno := ColCheckUpd()
	if lHelp .And. !lRetorno .And. !lAuto
		MsgInfo("UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 2.0")
	endif
endif

Return(lRetorno)


//-----------------------------------------------------------------------
/*/{Protheus.doc} SpedCleRelt
Limpa arquivos temporarios .rel da pasta MV_RELT

@author Bruno Seiji
@since 04.12.2017
@version 12.1.17

@param	Null

/*/
//-----------------------------------------------------------------------
Static Function SpedCleRelt()
Local cPath		:= SuperGetMV('MV_RELT',,"\SPOOL\")
Local aArquivos := {}
Local nX		:= 0
Local cNome		:= ""

aArquivos := Directory(cPath + "*.rel", "D")

For nX := 1 to Len(aArquivos)
	cNome := LOWER(aArquivos[nX,1])
	If AT("danfe", cNome) > 0
		FERASE(cPath + cNome)
	EndIf
Next nX

Return
