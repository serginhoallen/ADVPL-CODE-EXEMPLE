// ------------------------------------------------------------------------------                                                                    
// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 05/02/2025                                                              |      
// Empresa: Progmud                                                              |                     
// Descrição: Post para o TMS e criação da Pré-Nota.                             |                                                                   
// ------------------------------------------------------------------------------

//Bibliotecas
#INCLUDE "totvs.ch"
#INCLUDE "restful.ch"
#include "protheus.ch"

User Function POSTTMS()
	Local cBody  := '' As Character
	Local cJson  := '' As Character
	Local cUrl    := "http://localhost:8400/rest" As Character
	Local cUri    := "/RESPPESQ" As Character
	Local cUser   := "s" As Character
	Local cPass   := "s" As Character
	RpcSetEnv('99','01')
	Local oRest  := FWRest():New(cUrl) As Object
	Local oJson  := JsonObject():New() As Object
	Local cAuth := " Basic " + Encode64(cUser + ":" + cPass)
	Local cRes   := '' As Character
	Local cToken := "" As Character
	Local aHeader := {}


	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization: '+cAuth)
	//aadd(aHeader,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

	cJson += '{' + CRLF
	cJson += '    "Data": "",' + CRLF
	cJson += '    "Cliente": "",' + CRLF
	cJson += '    "Pesquisa":"",' + CRLF
	cJson += '    "Pergunta":"",' + CRLF
	cJson += '    "Resposta":"",' + CRLF
	cJson += '    "Observacao": "" ' + CRLF
	cJson += '}'

	oRest:SetPath(cUri)
	oJson := JsonObject():New()
	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())

	// Instancia novo Json para tratamento dos retornos
	oJson := JsonObject():New()
	// Faz a chamada do Post da API
	If oRest:Post(aHeader)
		cRes := oJson:FromJson(oRest:cResult)
		cToken := oJson["access_token"]
		ConOut("Resposta: " + oRest:GetResult())
	Else
		// Com o erro, devemos retornar o resultado do erro para detalhar o problema
		cRes := oJson:FromJson(oRest:cResult)
		cToken := ""
	EndIf
Return
