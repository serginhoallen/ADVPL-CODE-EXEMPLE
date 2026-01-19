#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: PostConcClie.PRW                                                                ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Marcelo Colvero - Sosys Business Insight                                   ##
// Data......: 31/10/2024                                                                 ##
// Objetivo..: API Envia Motivos atendimento fora do roteiro                              ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MOTATFROT DESCRIPTION 'Motivos atendimento fora do roteiro'
	WSMETHOD POST DESCRIPTION "Motivos atendimento fora do roteiro" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MOTATFROT"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE MOTATFROT
	Local cCodVend := ""
	Local cCodCli  := ""
	Local cCpfCnpj := ""
	Local cCodConc := ""
	Local cNomConc := ""
	Local aSA1Auto := {}
	Local nOpcAuto := 4 //Alteração
	Local aAI0Auto := {}
	Local lRet     := .T.
	Local aLogAuto := {}
	Local nAux     := 0
	Local cLogTxt  := ""
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "MOTATFROT"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Motivos atendimento fora do roteiro"
	Static cObs     :=  ""
	Static cTipo    :=  "POST"
	Static cStatus  :=  "2"
	Static cJson    :=  ""
	Static cRet     :=  ""

	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private jPostJson   := JsonObject():new() // Inicia o objeto json
	Private cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	If ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON.")
		lRet := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		//Função para gravar os logs da API
		U_FELZRS(cId,cRotina,cData,cHora,cDesc,cObs,cTipo,cStatus,cJson)
	Endif

	If jPostJson:hasProperty("Cliente") .and. ValType(jPostJson["Cliente"]) == "C"

		_cVendedor := jPostJson["Vendedor"]
		cCliente   := jPostJson["Cliente"]
		cData      := jPostJson["Data"]
		cTime      := jPostJson["Hora"]
		cDescrMot  := jPostJson["DescrMot"]

		if Empty(cCliente)
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)
			Return .F.
		endif

		dbselectarea("SZV")
		RecLock("SZV",.T.)
		SZV->ZV_FILIAL  := xFilial("SZV")
		SZV->ZV_VEND    := _cVendedor
		SZV->ZV_CLIENTE := SubStr(cCliente,3,6)
		SZV->ZV_LOJA    := "01"
		SZV->ZV_DATA    := Ctod(Right(cData,02)+"/"+Subst(cData,05,02)+"/"+Left(cData,04))
		SZV->ZV_HORA    := Left(cTime,02)+":"+Right(cTime,02)
		SZV->ZV_DESCRMV := cDescrMot
		MsUnlock("SZV")

		CONFIRMSX8()

	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := cCliente
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aResp := {"True"}

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno']   :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	Else
		cStatus :=  "1"
		cId := cCodCli
		cObs:= "Json vazio"
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

Return .T.

