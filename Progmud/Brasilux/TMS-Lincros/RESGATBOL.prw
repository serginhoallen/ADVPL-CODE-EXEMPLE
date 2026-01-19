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
User Function Resgatabol()

	Local aVetSE1 := {}
	Local aBolSE1 := {}
	Local aHeader := {}
	Local aLogAuto:= {}
	Local nX      := 1
	Local _nAux   := 1
	Local cJson   := ""
	Local cUrl    := "https://deployment-tms.lincros.com/api/fatura/"     As Character
	Local cUri1   := "/buscarRegistrosParaIntegracao?10" As Character
	Local cUri2   := "/recuperarDados" As Character
	Local cPass   := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth   := " Bearer " + cPass
	RpcSetEnv('99','01')
	Private lMsErroAuto := .F.
	Private	lMsHelpAuto := .T.
	Private cNumero,cStatInt,cTMSMSG,cCliente As Character
	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	oJson := JsonObject():New()
	oRest:SetPath(cUri1)

	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL cFilant MODULO 'FIN' TABLES 'SE1,SE2'

	If oRest:GET(aHeader)

		oJson:FromJson(oRest:GetResult())

		aBolSE1 := aClone(oJson['faturas'])

		For nX := 1 to Len(aBolSE1)

			oRest := FWRest():New(cUrl)
			oJson := JsonObject():New()

			cJson := '{"fatura":'+cValToChar(aBolSE1[nX])+'}'

			oJson:FromJson(cJson)

			oRest:SetPath(cUri2)
			oRest:SetPostParam(oJson:ToJson())
			If oRest:Post(aHeader)

				DBSelectArea("SA1")
				Dbsetorder(3)
				DbSeek(FWxFilial("SA1")+Alltrim(oJson['cnpjDestinatario']))

				cCliente := AllTrim(SA1->A1_COD)
				cLoja    := AllTrim(SA1->A1_LOJA)
				cNomCli  := AllTrim(SA1->A1_NOME)
				cNumero   := cValToChar(oJson['numero'])
				cPrefixo  := ""
				cParcela  := ""
				cTipo     := oJson['tipo']
				cNatureza := "5801"
				dEmissao  := oJson['dataEmissao']
				dVencto   := oJson['dataVencimento']
				dVencReal := oJson['dataVencimento']
				nValor    := oJson['valor']
				nValJuros := oJson['valorJurosDias']
				cHist     := ""

				aAdd(aVetSE1, {"E1_FILIAL",  FWxFilial("SE1"),  Nil})
				aAdd(aVetSE1, {"E1_NUM",     cNumero,           Nil})
				aAdd(aVetSE1, {"E1_PREFIXO", cPrefixo,          Nil})
				aAdd(aVetSE1, {"E1_PARCELA", cParcela,          Nil})
				aAdd(aVetSE1, {"E1_TIPO",    cTipo,             Nil})
				aAdd(aVetSE1, {"E1_CLIENTE", cCliente,          Nil})
				aAdd(aVetSE1, {"E1_LOJA",    cLoja,             Nil})
				aAdd(aVetSE1, {"E1_NOMCLI",  cNomCli,           Nil})
				aAdd(aVetSE1, {"E1_EMISSAO", dEmissao,          Nil})
				aAdd(aVetSE1, {"E1_VENCTO",  dVencto,           Nil})
				aAdd(aVetSE1, {"E1_VENCREA", dVencReal,         Nil})
				aAdd(aVetSE1, {"E1_VALOR",   nValor,            Nil})
				aAdd(aVetSE1, {"E1_VALJUR",  nValJuros,         Nil})
				aAdd(aVetSE1, {"E1_HIST",    cHist,             Nil})
				aAdd(aVetSE1, {"E1_MOEDA",   1,                 Nil})

				Begin Transaction
					lMsErroAuto := .F.
					MSExecAuto({|x,y| FINA040(x,y)}, aVetSE1, 3)

					If lMsErroAuto
						MostraErro()
						DisarmTransaction()
						aLogAuto := GetAutoGRLog()
						For _nAux := 1 To Len(aLogAuto)
							_sLogTxt += aLogAuto[_nAux] + CRLF
							If "< -- INVALIDO" $ upper(aLogAuto[_nAux])
								cTMSMSG := Alltrim(Substr(aLogAuto[_nAux],1,At("-",aLogAuto[_nAux])-1))
							EndIf
						Next
						cStatInt := "5"
						SaveRetFat(cNumero,cStatInt,cTMSMSG,cCliente)
					EndIf

					If !lMsErroAuto
						cStatInt := "0"
						cTMSMSG := "Sucesso na importação da Fatura"
						SaveRetFat(cNumero,cStatInt,cTMSMSG,cCliente)
					endif

				End Transaction

			EndIf

		Next

	endiF

	RESET ENVIRONMENT

Return

Static Function SaveRetFat(cNumero,cStatInt,cTMSMSG,cCliente)

	Local aHeader := {}
	Local cJson   := ""
	Local cUrl    := "https://deployment-tms.lincros.com/api/fatura/"
	Local cUri    := "/salvarRetornoFatura"
	Local cPass   := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth   := " Bearer " + cPass

	Private oRest := FWRest():New(cUrl) As Object
	Private oJson := JsonObject():New() As Object

	oRest:SetPath(cUri)

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	cCGCCli := Posicione('SA1',1,FWxFilial('SA1')+cCliente,'A1_CGC')

	cJson +='{'
	cJson +='"codigoMensagem": "01",'
	cJson +='"statusIntegracao": '+cStatInt+','
	cJson +='"serieFatura": null,'
	cJson +='"cnpjEmissor": "'+cCGCCli+'",'
	cJson +='"mensagem": "'+cTMSMSG+'",'
	cJson +='"numeroFatura": '+cNumero+''
	cJson +='}'

	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())

	If oRest:Post(aHeader)

		oJson := JsonObject():New()
		oJson:FromJson(oRest:GetResult())

		DbSelectArea("SE1")
		DbSetOrder(1)
		if DbSeek(FWxFilial("SE1")+cNumero)
			RecLock("SE1",.F.)
			SE1->E1_TMSLOG := oJson['status']
			MsUnlock()
		EndIf

	EndIf

Return




user function Payfat()

	Local aHeader := {}
	Local cJson   := ""
	Local cQuery  := ""
	Local cAliasnew   := GetNextAlias()
	Local cUrl    := "https://deployment-tms.lincros.com/api/fatura/"     As Character
	Local cUri1   := "/pagarFatura" As Character
	Local cPass   := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth   := " Bearer " + cPass
	RpcSetEnv('99','01')
	Private cNumero,cStatInt,cTMSMSG,cCliente As Character
	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	oJson := JsonObject():New()
	oRest:SetPath(cUri1)

	cNumero := SE1->E1_NUM
	cC5Num  := SE1->E1_PEDIDO
	cDatFat := DTOS(SE1->E1_DTFATUR)

	cQuery += " SELECT A4_CGC "
	cQuery += " FROM "+RetSqlName("SC5")+" C5
	cQuery += " INNER JOIN "+RetSqlName("SA4")+" C5_TRANSP = A4_COD "
	cQuery += " WHERE C5_NUM = cC5Num"
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
	cA4CGC := (cAliasnew)->A4_CGC
	(cAliasnew)->(dbclosearea())

	cJson +='{'
	cJson +='"numeroFatura": '+cNumero+','
	cJson +='"cnpjTransportadora": '+cA4CGC+','
	cJson +='"dataPagamento": '+cDatFat+''
	cJson +='}'

	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())

	if oRest:Post(aHeader)
		cResult := oRest:GetResult()

		oJson := JsonObject():New()
		oJson:FromJson(cResult)

		FWAlertInfo(oJson['status'],"Aviso")

	endif

return
