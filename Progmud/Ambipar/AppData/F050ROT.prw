#Include 'protheus.ch'
#Include "TopConn.ch"
#include "tbiconn.ch"
#include 'Totvs.ch'
#include "rwmake.ch"


User function F050ROT()

	Local aRotina := ParamIxb
	aAdd( aRotina, { "IntegrateApData", "u_ApRangeMenu()", 0, 8,, .F. } )

Return aRotina

user function ApRangeMenu()

	Local aPergs   := {}
	Static dDataDe := FirstDate(Date())
	Static dDataAt := LastDate(Date())

	aAdd(aPergs, {1, "Data De",  dDataDe,  "", ".T.", "", ".T.", 80,  .F.})
	aAdd(aPergs, {1, "Data Até", dDataAt,  "", ".T.", "", ".T.", 80,  .T.})

	If ParamBox(aPergs, "Informe as datas dos Titulos")
		u_IntegrateApData(MV_PAR01,MV_PAR02)
	EndIf
Return

User Function FA070TIT()//FA080TIT() // Baixa de Titulo

	local cNumPed   := Alltrim(SE1->E1_PEDIDO)
	local cNumFil   := Alltrim(SE1->E1_FILIAL)
	local lRet      := .T.
	local cQuery    := ""
	local cAliasNew := GetNextAlias()

	Private cIDSIGR := ""

	cQuery += " SELECT ZD_IDSISGR "
	cQuery += " FROM  "+ RetSqlName("SZD")+ " ZD  " // SZD É o cabeçalho dos pedidos de venda quem do SISGR 
	cQuery += " WHERE ZD_NUM =   '" +cNumPed+ "' "  // ZD_NUM é o campo que diz qual é o numero do pedido no protheus
	cQuery += " AND ZD_FILIAL =  '" +cNumFil+ "' "  // Filial do pedido SISGR
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	cIDSIGR := alltrim((cAliasNew)->ZD_IDSISGR)

	if !Empty(cIDSIGR)
		baixasisgr(cIDSIGR)
	ENDIF

Return(lRet)


Static function baixasisgr(cIDSIGR)
	Local aHeader := {}                               As Array
	Local cJson   := ""                               As Character
	Local cUrl    := "https://ambipardemo.sisgr.com/api/v1"  As Character
	Local cUri    := "/financial/debit/"+cIDSIGR      As Character
	Local cAuth   := " Bearer "+cPass                 As Character

	Static cPass := "$2a$12$jlvPpzoROBQRGUymSbJOluSkUsTLS3RFF/GUaKOtESHRGJWFhMB.K"   As Character

	Private lMsErroAuto := .F.          As Logical 
	Private oRest := FWRest():New(cUrl) As Object
	Private oJson := JsonObject():New() As Object
	Private cCRLF       := CRLF

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, "Authorization:" +cAuth)

	cE1EMI  := SE1->E1_BAIXA
	nE1VALO := SE1->E1_VALOR
	cE1PARC := iif(EMPTY(SE1->E1_PARCELA),"0",SE1->E1_PARCELA)
	nE1Pago := SE1->E1_VALLIQ
	cE1DOC  := SE1->E1_NUM
	cE1VENC := substr(DTOS(SE1->E1_VENCREA),1,4)+"-"+substr(DTOS(SE1->E1_VENCREA),5,2)+"-"+substr(DTOS(SE1->E1_VENCREA),7,2)

	cJson += '{' + cCRLF
	cJson += '"id":'+cIDSIGR+' ,' + cCRLF
	cJson += '"installment": '+cE1PARC +','+ cCRLF
	cJson += '"due_date": "'+cE1VENC+'",' + cCRLF
	cJson += '"amount": '+cValToChar(nE1VALO)+',' + cCRLF
	cJson += '"paid_amount": '+cValToChar(nE1Pago)+',' + cCRLF
	cJson += '"documen_number": "'+cE1DOC+'"' + cCRLF
	cJson += '}' + cCRLF

	oJson:FromJson(cJson)
	oRest:SetPath(cUri)
	if oRest:PUT(aHeader,cJson)
		oJson := JsonObject():New()
		oJson:FromJson(oRest:GetResult())
	endif

Return

Static function baixapdata()
	Local aHeader := {}
	Local aValues := {}
	Local cJson   := "" As Character
	Local cUri    := "" As Character
	Local nX      := 0  As Number
	Local cUrl    := "" As Character
	Local cAuth   := "" As Character

	Static cPass := ""
	Static lRet  := .F.

	Private lMsErroAuto := .F.
	Private oRest := FWRest():New(cUrl) As Object
	Private oJson := JsonObject():New() As Object

	//Busca Token
	ApDataAuth()

	cUri  := "TRANSACTIONS"
	cUrl  := "https://api-hml.apdata.com.br:34607/REST/API.APDATA.V1/"
	cAuth := " Bearer " + cPass

	oRest := FWRest():New(cUrl)
	oRest:SetPath(cUri)

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, "Authorization:" +cAuth)

	cJson := '{' + CRLF
	cJson += ' "editionType": 0, ' + CRLF
	cJson += ' "languageId": 0, ' + CRLF
	cJson += ' "integrationMode": "10003",' + CRLF
	cJson += ' "items":[ ' + CRLF
	cJson += ' { ' + CRLF
	cJson += ' "clientFieldName": "Controle",' + CRLF
	cJson += ' "value": "'+aValues[nX]["record"][12]['value']+'"' + CRLF
	cJson += ' } ' + CRLF
	cJson += ' ], ' + CRLF
	cJson += ' "transactionId": "76252"' + CRLF
	cJson += '}' + CRLF

	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())

	if oRest:POST(aHeader)
		oJson := JsonObject():New()
		oJson:FromJson(oRest:GetResult())
		if oJson['result']
			FwAlertInfo("Enviado para o ApData", "Informação")
		endif
	endif


Return(lRet)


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
