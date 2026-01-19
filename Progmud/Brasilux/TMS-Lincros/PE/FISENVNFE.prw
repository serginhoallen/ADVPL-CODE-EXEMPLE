#INCLUDE "RWMAKE.CH"
#include "totvs.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#Include "XMLXFUN.CH"
#INCLUDE "TOPCONN.CH"
//#INCLUDE "XMLCSVCS.CH"

User Function FISENVNFE()

	Local aIdNfe    := PARAMIXB[1]
	Local cUrl      := "https://deployment-tms.lincros.com/api" As Character
	Local cUri      := "/importacaoXML/upload" As Character
	Local cPass     := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth     := " Bearer " + cPass
	Local aHeader   := {}
	Local cBody     := ""
	Local cFile     := ""
	Local cArquivo := Alltrim(F2_DOC)+".xml"
	Local cBoundary := '----WebKitFormBoundaryFbmu0bODj7UvfQEV'
	Local cPasta    := "\xml\"
	Local oFile     as object
	Local oFileXML  as object
	Local nTimeOut  := 500
	Local cHeadRet  := ""
	Local sPostRet  := ""
	Local cURLTss   := PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local oWebServ
	Local cIdEnt    := RetIdEnti()


	Private cTextoXML   := ""
	Private oRestClient := FWRest():New(cUrl) As Object
	Private oJson := JsonObject():New() As Object
	Private cDocumento := F2_DOC
	Private cSerie     := F2_SERIE

	Default cArqXML    := "\arquivo_"+cDocumento+".xml"

	If !Empty(cDocumento)
		cDocumento := PadR(F2_DOC, TamSX3('F2_DOC')[1])
		cSerie     := PadR(cSerie, TamSX3('F2_SERIE')[1])

		//Instancia a conexão com o WebService do TSS
		oWebServ:= WSNFeSBRA():New()
		oWebServ:cUSERTOKEN        := "TOTVS"
		oWebServ:cID_ENT           := cIdEnt
		oWebServ:oWSNFEID          := NFESBRA_NFES2():New()
		oWebServ:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
		aAdd(oWebServ:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
		aTail(oWebServ:oWSNFEID:oWSNotas:oWSNFESID2):cID := (cSerie+cDocumento)
		oWebServ:nDIASPARAEXCLUSAO := 0
		oWebServ:_URL              := AllTrim(cURLTss)+"/NFeSBRA.apw"

		//Se tiver notas
		If oWebServ:RetornaNotas()
			//Se tiver dados
			If Len(oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
				//Se tiver sido cancelada
				If oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA != Nil
					cTextoXML := oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML
				Else
					cTextoXML := '<?xml version="1.0" encoding="UTF-8"?>'
					cTextoXML += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
					cTextoXML += oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
					cTextoXML += oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXMLPROT
					cTextoXML += '</nfeProc>'
				EndIf
			EndIf
		EndIf
	EndIf

	cArquivo := alltrim(cDocumento)+".xml"

	cLocalXml := cPasta+cArquivo

	oFileXML := FWFileWriter():New(cLocalXml, .T.)
	oFileXML:SetEncodeUTF8(.T.)
	oFileXML:Create()
	oFileXML:Write(cTextoXML)
	oFileXML:Close()

	oFile := FwFileReader():New(cLocalXml)
	If oFile:Open()
		cFile := oFile:fullread()
		oFile:Close()
		//
		cFile:=EncodeUTF8(cFile)
		oFileXML := FWFileWriter():New(cLocalXml, .T.)
		//
		oFileXML:SetEncodeUTF8(.T.)
		oFileXML:Create()
		oFileXML:Write(cFile)
		oFileXML:Close()

		cBody += '--'+cBoundary + CRLF
		cBody += 'Content-Disposition: form-data; name= "arquivo"; filename="'+cLocalXml+'"'+  CRLF
		cBody += 'Content-Type: text/plain'+ CRLF + CRLF
		cBody += cFile +  CRLF
		cBody += '--'+cBoundary+'--'

		aAdd(aHeader, 'Authorization: '+cAuth)
		aAdd(aHeader, "Accept-Encoding: UTF-8")
		aAdd(aHeader, 'Content-Type: multipart/form-data; boundary='+cBoundary)

		sPostRet := HttpPost( cUrl+cUri, "", cBody, nTimeOut, aHeader, @cHeadRet )

		oJson:FromJson(sPostRet)

		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSeek(FWxFilial("SF2")+Alltrim(cDocumento))
		if "CONFIRMADO" $ oJson['status']
			if !SF2->F2_TMSENV
				RecLock("SF2",.F.)
				SF2->F2_TMSPROT := cValToChar(oJson['protocolo'])
				SF2->F2_TMSENV  := .T.
				MsUnlock()
				FWAlertSuccess(oJson['status']+" - Enviado ao TMS","Enviado ao TMS")
			else
				FWAlertWarning("Nota ja enviada ao TMS","Envio ao TMS")
			endif
		else
			FWAlertError(oJson['status'],"Erro no Envio para o TMS")
		endif


	EndIf


Return Nil

User Function FISCANNFE()
	Local cNFeSef := PARAMIXB[1]
	Local aNotas  := PARAMIXB[2]
	Local cJson     := ""
	Local cNFSaida  := ""
	Local cF2Doc    := ""
	Local cUrl      := "https://deployment-tms.lincros.com/api" As Character
	Local cUri      := "/nota/cancelar" As Character
	Local cPass     := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth     := " Bearer " + cPass
	Local aHeader   := {}
	Local nX        := 0

	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	cNFSaida  := Alltrim(aNotas[2])
	cF2Doc    := Alltrim(aNotas[3])

	if cNFSaida == '1'

		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSeek(FWxFilial("SF2")+cF2Doc)

		cJson += '{'
		cJson += '"chave": "'+SF2->F2_CHVNFE+'"'
		cJson += '}'

		oRest:SetPath(cUri)
		oJson := JsonObject():New()
		oJson:FromJson(cJson)
		oRest:SetPostParam(oJson:ToJson())

		oJson := JsonObject():New()

		If oRest:Post(aHeader)
			cRes := DecodeUTF8(oRest:GetResult(), "cp1252")
			oJson:FromJson(cRes)

			IF 'ERRO' $ oJson['status']
				FWAlertError(oJson['mensagem'],"TMS - Erro no cancelamento")
			EndIf

			IF 'CANCELADO' $ oJson['status']
				FWAlertSuccess(oJson['mensagem'],"TMS - Sucesso no cancelamento")
			EndIf

		endif

	endif

Return (cNFeSef)
