#Include 'protheus.ch'
#Include "TopConn.ch"
#include "tbiconn.ch"
#Include 'parmtype.ch'
#Include 'RestFul.ch'
#Include 'FWMVCDEF.ch'
#include 'Totvs.ch'
#include "rwmake.ch"

// ===================================================================================
// |  Desenvolvido por: Sérgio Ortória Simões                                        |
// |  Data: 23/04/2025                                                               |
// |  "Think Different"                                                              |
// |  Linkedin: http://shre.ink/sergiosimoes                                         | 
// ===================================================================================
User function IntegrateApData(dDataDe,dDataAt)
	RpcSetEnv("00","01010")
	//RpcSetEnv("99","01")

	Local cEmp    := SM0->M0_CODIGO
	Local cFil    := SM0->M0_CODFIL
	Local _lMenu    := .F.

	Static cPass   := ""
	Static lRet    := .F.


	//If Select("SE2") <> 0
	//	_lMenu := .t.
	//Endif
//
	//If !_lMenu
	//	RPCSetType(3)
	//	PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFil TABLES 'SE1,SE2,SC5,SC6,SA3' MODULO 'FIN'
	//EndIf

	lRet := ApDataAuth()

	if lRet
		u_WsFina050(cPass)
	else
		Conout("Erro na autenticação , token invalido")
	endif

Return

static function ApDataAuth()

	Local aHeadStr   := {}
	Local cPostParms := ""
	Local cUrl       := "https://api-hml.apdata.com.br:34607/REST/API.APDATA.V1/AUTH"     As Character

	Private oRest   := FWRest():New(cUrl) As Object

	aAdd(aHeadStr, "Accept-Encoding: UTF-8")
	Aadd(aHeadStr, "Content-Type: application/x-www-form-urlencoded")

	cPostParms += "client_id=326CFEE0-6020-412D-9F3C-29C9B3B08B19&client_secret=t73C9UY4VDfCCzJnH8tP5Lm4AyjyVgDT&grant_type=Password"

	oRest:SetPath("")
	oRest:SetPostParams(cPostParms)
	oRest:nTimeOut := 30
	If oRest:Post(aHeadStr)
		oJson := JsonObject():New()
		oJson:FromJson(oRest:GetResult())
		cPass := oJson['access_token']
		lRet := .T.
	endif

Return lRet
User function WsFina050(cPass)

	Local aHeader := {}
	Local aValues := {}
	Local aCampos := {}
	Local aArray  := {}
	Local cJson   := ""
	Local cUri    := "QUERYS"
	Local nX      := 0
	Local cUrl    := "https://api-hml.apdata.com.br:34607/REST/API.APDATA.V1/"     As Character
	Local cAuth   := " Bearer " + cPass

	Static cLog     := ""
	Static cDetalhe := ""

	Private lMsErroAuto    := .F.
	//Private lMsHelpAuto    := .T.
	//Private lAutoErrNoFile := .T.
	Private oRest := FWRest():New(cUrl) As Object
	Private oJson := JsonObject():New() As Object


	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, "Authorization:" +cAuth)

	cJson += '{' + CRLF
	cJson += ' "integrationMode": "10002",' + CRLF
	cJson += ' "queryId": 10000375, ' + CRLF
	cJson += ' "languageId": 0, ' + CRLF
	cJson += ' "item":[ ' + CRLF
	//cJson += '{' + CRLF
	//cJson += ' "clientFieldName": "Dt_emissao",' + CRLF
	//cJson += ' "value": "2025-04-01"' + CRLF
	//cJson += '}' + CRLF
	cJson += ']' + CRLF
	cJson += '}' + CRLF

	oJson:FromJson(cJson)
	oRest:SetPath(cUri)
	oRest:SetPostParam(oJson:ToJson())
	oRest:nTimeOut := 30

	if oRest:POST(aHeader)
		oJson := JsonObject():New()
		oJson:FromJson(oRest:GetResult())
//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------        
		if oJson['result']
			//oJson["message"]["values"]
			// [1]  - Prefixo /  [2] - Titulo /  [3] - Parcela / [4] - Tipo  /  [5] - Natureza
			// [6]  - Fornecedor  /  [7] - Loja  /  [8] - Dt_emissao  /  [9] - Dt_vencimento / [10] - ValorTitulo
			// [11] - Historico  /  [12] - Controle

			aValues := aclone(oJson['message']['values'])

			For nX := 1 to Len(aValues)
				oJson := JsonObject():New()
				oJson:FromJson(oRest:GetResult())

				aCampos := aClone(oJson['message']['values'][nX]['record'])

				cEmis   :=  SUBSTR(aCampos[8]['value'],1,4)+SUBSTR(aCampos[8]['value'],6,2)+SUBSTR(aCampos[8]['value'],9,2)
				cVenc   :=  SUBSTR(aCampos[8]['value'],1,4)+SUBSTR(aCampos[8]['value'],6,2)+SUBSTR(aCampos[8]['value'],9,2)

				DbSelectArea("SA2")
				DbSetOrder(1)
				if DbSeek(xFilial("SA2") + aCampos[6]['value']+ aCampos[7]['value'])

					cNomforE2 :=  SA2->A2_NOME

					DbSelectArea("SE2")
					DbSetOrder(1)
					cNumTit := GetSxeNum("SE2","E2_NUM")
					while dbseek(xFilial("SE2")+AllTrim(aCampos[1]['value'])+cNumTit)
						cNumTit := GetSxeNum("SE2","E2_NUM")
					EndDo

					aAdd(aArray, { "E2_FILIAL"   , xFilial("SE2")            , Nil})
					aAdd(aArray, { "E2_PREFIXO"  , aCampos[1]['value']       , Nil})
					aAdd(aArray, { "E2_NUM"      , cNumTit                   , Nil})
					aAdd(aArray, { "E2_PARCELA"  , aCampos[3]['value']       , Nil})
					aAdd(aArray, { "E2_TIPO"     , aCampos[4]['value']       , Nil})
					aAdd(aArray, { "E2_NATUREZ"  , aCampos[5]['value']       , Nil})
					aAdd(aArray, { "E2_FORNECE"  , aCampos[6]['value']       , Nil})
					aAdd(aArray, { "E2_LOJA"     , aCampos[7]['value']       , Nil})
					aAdd(aArray, { "E2_NOMFOR"   , cNomforE2                 , Nil})
					aAdd(aArray, { "E2_EMISSAO"  , StoD(cEmis)               , Nil})
					aAdd(aArray, { "E2_VENCTO"   , StoD(cVenc)               , Nil})
					aAdd(aArray, { "E2_VENCREA"  , StoD(cVenc)               , Nil})
					aAdd(aArray, { "E2_VALOR"    , val(aCampos[10]['value']) , Nil})
					aAdd(aArray, { "E2_BCOPAG"   , oJson['']                 , Nil})
					aAdd(aArray, { "E2_HIST"     , aCampos[11]['value']      , Nil})
					aAdd(aArray, { "E2_VENCORI"  , StoD(cVenc)               , Nil})
					aAdd(aArray, { "E2_MOEDA"    ,   1                       , Nil})

					//Inicia o controle de transação
					MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

					If !lMsErroAuto
						cJson := '{' + CRLF
						cJson += '"OK": "Inclusao Executada",'
						cJson += '"E2_FILIAL":" ' + AllTrim(SE2->E2_FILIAL ) + '",'+ CRLF
						cJson += '"E2_PREFIXO":"' + AllTrim(SE2->E2_PREFIXO) + '",'+ CRLF
						cJson += '"E2_NUM":"    ' + AllTrim(SE2->E2_NUM    ) + '",'+ CRLF
						cJson += '"E2_PARCELA":"' + AllTrim(SE2->E2_PARCELA) + '",'+ CRLF
						cJson += '"E2_TIPO":"   ' + AllTrim(SE2->E2_TIPO   ) + '",'+ CRLF
						cJson += '"E2_FORNECE":"' + AllTrim(SE2->E2_FORNECE) + '",'+ CRLF
						cJson += '"E2_LOJA":"   ' + AllTrim(SE2->E2_LOJA   ) + '",'+ CRLF
						cJson += '}'
						Alert(cJson)
						//DbSelectArea("SE2")
						//DbSetOrder(1)
						//DbSeek(xFilial("SE2")+aCampos[1]['value'] +cNumTit)
						//Reclock("SE2",.F.)
						//SE2->E2_APPLOG := cJson
						//MsUnlock("SE2",.F.)
						//("SE2")->(dbclosearea())
					Else
						cLog:= "Erro ao cadastrar Titulo " + cNumTit  + "-" + ": " + CRLF
						aEval(GetAutoGrLog(), {|x| cDetalhe+= x + CRLF })
						//EnvLogMail(cLog,cDetalhe)
						MostraErro()
						alert("passei")
					EndIf
				else
					conout("Fornecedor não cadastrado")
				endif
				("SA2")->(dbclosearea())

			Next
		else
			Alert("Sem resultados")
		EndIf
//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		if oJson["Exclusão"]

			aAdd(aArray, { "E2_FILIAL"   , oJson['']  , Nil}) 
			aAdd(aArray, { "E2_PREFIXO"  , oJson['']  , Nil})
			aAdd(aArray, { "E2_NUM"      , oJson['']  , Nil})
			aAdd(aArray, { "E2_PARCELA"  , oJson['']  , Nil})

			cE2_FILIAL  :=  Pad( AllTrim(oJson['']), TamSX3("E2_FILIAL" )[1] )
			cE2_PREFIXO :=  Pad( AllTrim(oJson['']), TamSX3("E2_PREFIXO")[1] )
			cE2_NUM     :=  Pad( AllTrim(oJson['']), TamSX3("E2_NUM"    )[1] )
			cE2_PARCELA :=  Pad( AllTrim(oJson['']), TamSX3("E2_PARCELA")[1] )

			DbSelectArea("SE2")
			SE2->(DbSetOrder(1))
			If SE2->(DbSeek( cE2_FILIAL + cE2_PREFIXO +  cE2_NUM + cE2_PARCELA)) //Exclusão deve ter o registro SE2 posicionado

				aArray := { { "E2_FILIAL" , SE2->E2_FILIAL , NIL },	{ "E2_PREFIXO" , SE2->E2_PREFIXO , NIL },{ "E2_PARCELA" , SE2->E2_PARCELA , NIL },{ "E2_NUM"     , SE2->E2_NUM     , NIL } }

				//Inicia o controle de transação
				cLog:= "Filial: " + SE2->E2_FILIAL  + " Prefixo" + SE2->E2_PREFIXO  + " Titulo " + SE2->E2_NUM  + " Parcela: " + SE2->E2_PARCELA
				MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

				If !lMsErroAuto
					cJson := '{'
					cJson += '"OK": "Exclusao Executada",'
					cJson += '"ID": "'+ cLog +'",'
					cJson += '}'
					ConOut(cJson)
					cDetalhe := cLog
					cLog := "Exclusao Executada"
					EnvLogMail(cLog,cDetalhe)
					Return(.T.)
				Else
					cLog:= "Erro ao cadastrar Titulo " + oJson['']  + "-" + oJson['']    + ": " + CRLF
					aEval(GetAutoGrLog(), {|x| cDetalhe+= x + CRLF })
					lRet:= .F.
					cLog += cDetalhe
					cJson := '{'
					cJson += '"ERRO": "Exclusao Nao Executada",'
					cJson += '"MSGErro": "'+ cLog +'",'
					cJson += '}'
					ConOut(cJson)

					EnvLogMail(cLog,cDetalhe)

					Return(.F.)
				EndIf

			Else
				cLog:= "Filial: " + oJson['']  + " Prefixo" + oJson['']  + " Titulo " + oJson[''] + " Parcela: " + oJson[''] + CRLF
				cJson := '{'
				cJson += '"Erro": "Titulo nao encontrado",'
				cJson += '"ID": "'+ cLog +'",'
				cJson += '}'

				cDetalhe := cLog
				cLog := "Titulo nao encontrado"
				EnvLogMail(cLog,cDetalhe)
			EndIf
		Endif

	EndIf

Return lRet

Static function EnvLogMail(cLog,cDetalhe)

	//Local cPara      := SuperGetMV("MV_MAIL", .F., "juliano.bariceli@grupoambitec.onmicrosoft.com")
	Local cPara      := "sergio.simoes@progmud.com.br"
	Local cAssunto   := ""
	Local cCorpo     := ""
	Local aAnexos    := {}
	Local lExibeHelp := .T.

	//Monta o assunto do e-Mail
	cAssunto := Alltrim(cLog)

	//Monta o corpo do e-Mail
	cCorpo := '<P1>'+cAssunto+'</P1>'
	cCorpo += '<Br>'
	cCorpo += '<p>'+cDetalhe+'</p>'
	cCorpo += '<p></p>'
	cCorpo += '<Br>'
	cCorpo += '<p>Data <em>' + dToC(Date()) + '</em> às <em>' +Time() + '</em>.</p>'

	//Faz o disparo via GPEMail
	lEnvio   := GPEMail(cAssunto, cCorpo, cPara, aAnexos, lExibeHelp)

	If lEnvio
		Conout("---------- Sucesso no disparo do e-Mail ----------")
	Else
		Conout("---------- Falha no disparo do e-Mail ----------")
	EndIf


Return

