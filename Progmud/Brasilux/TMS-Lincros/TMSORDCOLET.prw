// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 20/02/2025                                                              |      
// Empresa: Progmud                                                              |                     
// Descrição: Rotina cadastra de forma automatica as solicitação de coleta       |                                                                   
// exec-auto da TMSA460                                                          |                                                                   
// https://tdn.totvs.com/pages/releaseview.action?pageId=6093087&showLanguage=all|                                                                   
// ------------------------------------------------------------------------------
//Bibliotecas
#Include "Totvs.ch"
#Include "FWMVCDef.ch"

User Function TMSORDCOLET()
	Local aCabec   := {}
	Local aItens := {}
	Local aLinha := {}
	Local aVeic := {}
	Local aLinVeic := {}
	Local aCuba := {}
	Local aLinCuba := {}
	Local aHeader := {}
	Local cJson      := ""
	Local cUrl       := "https://deployment-tms.lincros.com/api/ordemcoleta"     As Character
	Local cUri1      := "/buscarRegistrosParaIntegracao" As Character
	Local cUri2      := "/recuperarDados" As Character
	Local cUri3      := "/salvarRetornoOrdemColeta" As Character
	Local cPass      := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth   := " Bearer " + cPass
	Local nIdOC   := 0

	//RpcSetEnv('99','01')

	Private nOrdColet,nStatInt,cCodMen,cMsgTms
	Private lMsErroAuto := .F.
	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	cColeta := "01"

	oRest:SetPath(cUri1)
	oJson := JsonObject():New()
	oRest:SetPath(cUri1 + cColeta)

	If oRest:GET(aHeader)

		cRes := DecodeUTF8(oRest:GetResult(), "cp1252")
		oJson:FromJson(cRes)

		nIdOC := oJson[1]["oidOrdemColeta"]

		if !Empty(nIdOC)

			cJson += "{" + CRLF
			cJson += "'oidOrdemColeta': "+cValToChar(nIdOC)+" " + CRLF
			cJson += "}" + CRLF

			oRest:SetPath(cUri2)
			oJson := JsonObject():New()
			oJson:FromJson(cJson)
			oRest:SetPostParam(oJson:ToJson())

			if oRest:POST(aHeader)

				oJson := JsonObject():New()
				oJson:FromJson(oRest:GetResult())



			endif
		endif
	endif

Return(.T.)




user function SaveRetOC(nOrdColet,nStatInt,cCodMen,cMsgTms)

	Local cJson     := ""
	Local cUrl      := "https://deployment-tms.lincros.com/api" As Character
	Local cUri      := "/ordemcoleta/salvarRetornoOrdemColeta" As Character
	Local cPass     := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth     := " Bearer " + cPass
	Local aHeader   := {}
	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)


	cJson += '{'
	cJson += '  "oidOrdemColeta":'+nOrdColet+','
	cJson += '  "statusIntegracao":'+nStatInt+','
	cJson += '  "codigoMensagem": "'+cCodMen+'",'
	cJson += '  "mensagem": "'+cMsgTms+'",'
	cJson += '}'

	oRest:SetPath(cUri)
	oJson := JsonObject():New()
	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())

	oJson := JsonObject():New()

	If oRest:Post(aHeader)
		cRes := DecodeUTF8(oRest:GetResult(), "cp1252")
		oJson:FromJson(cRes)
		FWAlertSuccess(oJson['status'], "Retorno da OC para o TMS")
	endif

Return
