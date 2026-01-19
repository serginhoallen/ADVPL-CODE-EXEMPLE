#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ModelRest 1.PRW                                                                 ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Sérgio Simões - Sosys Business Insight                                     ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Envia a Geolocalizacao                                                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CGEOLOC DESCRIPTION 'GEOLOCALIZACAO'
	WSMETHOD POST DESCRIPTION "Geolocalizacao" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CGEOLOC"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CGEOLOC
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId        := ""
	Static cRotina    := "CGEOLOC"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "Geolocalizacao"
	Static cObs       :=  ""
	Static cTipo      :=  "POST"
	Static cStatus    :=  "2"
	Static cJson      :=  ""
	Static cRet       :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	if ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON." )
		lOk := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		self:SetResponse("Nao foi possivel processar a estrutura JSON.")
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Endif

	If (jPostJson:hasProperty('Codigo')) .AND. (ValType(jPostJson['Codigo']) == 'C' )

		cCliente   := jPostJson['Codigo']
		nLatitude  := Val(StrTran(jPostJson['Latitude'],",","."))
		nLongtude  := Val(StrTran(jPostJson['Longitude'],",","."))

		if !Empty(nLatitude) .AND. !Empty(nLongtude)

			DbSelectArea('SA1')
			dbsetorder(1)
			if Dbseek(xFilial('SA1')+cCliente)
				recLock("SA1", .F.)
				SA1->A1_LATIVEN  := nLatitude
				SA1->A1_LONGVEN  := nLongtude
				msunlock()
			endif

			lRet  := .T.

		else

			if Empty(nLatitude)
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F.

				oJson:set(aObj)
				oJson:toJson()

				self:SetResponse(oJson)

				Return .F.
			endif

			if Empty(nLongtude)
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F. 

				oJson:set(aObj)
				oJson:toJson()

				self:SetResponse(oJson)

				Return .F.
			endif

		endif

	endif

	jPostJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := cCliente
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aResp := {"True"}

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno'] :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	else
		cStatus :=  "1"
		cId := cCliente
		cObs:= "Json vazio"
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

Return .T.
