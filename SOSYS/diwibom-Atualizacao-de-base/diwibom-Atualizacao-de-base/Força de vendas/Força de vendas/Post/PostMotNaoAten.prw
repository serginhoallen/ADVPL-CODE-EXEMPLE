#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: PostMotNaoAten.PRW                                                              ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada  (x) Função                  ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Marcelo Colvero - Sosys Business Insight                                   ##
// Data......: 04/11/2024                                                                 ##
// Objetivo..: API Recebe Motivos Não Atendimento                                         ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CMOTNATEND DESCRIPTION 'MOTIVOS NAO ATENDIMENTO'
	WSMETHOD POST DESCRIPTION "Motivos de nao atendimento" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CMOTNATEND"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE CMOTNATEND
	Local cCodVend := ""
	Local cCodCli  := ""
	Local cDatAten := ""
	Local cHorAten := ""
	Local cCodMot  := ""
	Local lRet     := .T.
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "CMOTNATEND"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Motivos de nao atendimento"
	Static cObs     :=  ""
	Static cTipo    :=  "POST"
	Static cStatus  :=  "2"
	Static cJson    :=  ""
	Static cRet     :=  ""

	Private jPostJson   := JsonObject():new() // Inicia o objeto json
	Private cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	If ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON.")
		lRet := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		//Função para gravar os logs da API
		U_FELZRS(cId,cRotina,dData,cHora,cDesc,cObs,cTipo,cStatus,cJson)
	Endif

	If jPostJson:hasProperty("CodVend") .and. ValType(jPostJson["CodVend"]) == "C"
		cCodVend  := jPostJson["CodVend"]
		cCodCli   := jPostJson["CodCli"]
		cDatAten  := jPostJson["DatAten"]
		cHorAten  := jPostJson["HorAten"]
		cCodMot   := jPostJson["CodMot"]
		cDatGeo   := jPostJson["DatGeo"]
		cHorGeo   := jPostJson["HorGeo"]
		cLatitude := jPostJson["Latitude"]
		cLongitud := jPostJson["Longitud"]
		cTipGps   := jPostJson["TipoGps"]

		DbSelectArea("SZT")
		RecLock("SZT",.T.)
		SZT->ZT_FILIAL  := xFilial("SZT")
		SZT->ZT_VEND    := cCodVend
		SZT->ZT_CLIENTE := RIGHT(cCodCli,6)
		SZT->ZT_LOJA    := "01"
		SZT->ZT_DATA    := STOD(cDatAten)
		SZT->ZT_HORA    := cHorAten
		SZT->ZT_MOTIVO  := cCodMot
		SZT->ZT_GEODATA := STOD(cDatGeo)
		SZT->ZT_GEOHORA := cHorGeo
		SZT->ZT_GEOLATI := Val(cLatitude)
		SZT->ZT_GEOLONG	:= Val(cLongitud)
		SZT->ZT_GEOGPS  := cTipGps
		SZT->(MsUnlock())

	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := cCodCli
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

