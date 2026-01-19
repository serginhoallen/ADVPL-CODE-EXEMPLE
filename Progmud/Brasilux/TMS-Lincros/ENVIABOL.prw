// ------------------------------------------------------------------------------                                                                    
// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 03/03/2025                                                              |      
// Empresa: Progmud                                                              |                     
// Descrição: Post para o TMS e criação da Pré-Nota.                             |                                                                   
// ------------------------------------------------------------------------------
//Bibliotecas
#INCLUDE "totvs.ch"
#INCLUDE "restful.ch"
#include "protheus.ch"
#INCLUDE "TBICONN.CH"
//Função
User Function Enviabol()

	Local aHeader := {}
	Local cJson   := ""
	Local cUrl    := "https://deployment-tms.lincros.com/api/fatura/"     As Character
	Local cUri    := "/pagarFatura" As Character
	Local cPass   := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth   := " Bearer " + cPass
	RpcSetEnv('99','01')
	Private cE1Number,cStatInt,cTMSMSG,cCliente As Character
	Private oRest := FWRest():New(cUrl) As Object
	Private oJson := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	oJson := JsonObject():New()
	oRest:SetPath(cUri)

    cCliente:= Alltrim(SE1->E1_CLIENTE)
    dDatFat := Alltrim(SE1->E1_DTFATUR)
    noIdFat := Alltrim(SE1->E1_OIDTMS)

	cCGCCli := Posicione('SA1',1,FWxFilial('SA1')+cCliente,'A1_CGC')

	cJson += '{'
	cJson += '"oidFatura":'+cValToChar(noIdFat)+','
	cJson += '"numeroFatura":'+cE1Number+','
	cJson += '"serieFatura": "'+cCGCCli+'",'
	cJson += '"cnpjTransportadora": "'+cCGCCli+'",'
	cJson += '"dataPagamento": "'+dDatFat+'"'
	cJson += '}'

	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())
	if oRest:POST(aHeader)
		oJson:=JsonObject():New()
		cRecebe := oRest:GetResult()
		oJson:FromJson(cRecebe)

		FwAlertSuccess(oJson['status'],"TMS - Fatura paga")

	Endif


Return
