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
// Objetivo..: API Envia a Conservadora para prospectado                                  ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CONVSPORS DESCRIPTION 'Conservadora para prospectado'
	WSMETHOD POST DESCRIPTION "Conservadora para prospectado" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CONVSPORS"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CONVSPORS
	Local oJson       := JsonObject():new() /// Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local aObj        := {}
	Local aResp       := {"False"}
	//Local oJson       := JsonObject():new()

	Static cId        := ""
	Static cRotina    := "CONVSPORS"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "Conservadora para prospectado"
	Static cObs       :=  ""
	Static cTipo      :=  "POST"
	Static cStatus    :=  "2"
	Static cJson      :=  ""
	Static cRet       :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := oJson:FromJson(cBody)

	if ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON." )
		lOk := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		self:SetResponse("Nao foi possivel processar a estrutura JSON.")
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Endif

	If (oJson:hasProperty('CodCli')) .AND. (ValType(oJson['CodCli']) == 'C' )

		cCliente  := oJson['CodCli']
		cMarca    := oJson['Marca']
		cModelo   := oJson['Modelo']
		cHaste    := oJson['Haste']
		cNU       := oJson['NU']
		cOBS      := oJson['Obs']

		if !Empty(cCliente)

			dbselectarea("ST9")
			dbsetorder(12)
			if dbseek(xfilial('ST9')+cCliente+"01")
				recLock('ST9',.F.)
				ST9->T9_CLIENTE:= cCliente
				ST9->T9_FABRICA:= cMarca
				ST9->T9_CODMOD := cModelo
				ST9->T9_HASTE  := cHaste
				//ST9->T9_:= cNU   ?
				//ST9->T9_:= cOBS  ?

				msunlock()

			endif

			lRet  := .T.

		else

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)

			oJson:toJson()

			self:SetResponse(oJson)

		endif

	endif

	if lRet
		cStatus :=  "1"
		cId := cCliente
		cJson := oJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aResp := {"True"}

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno']   :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	else
		cStatus :=  "1"
		cId := ""
		cObs:= "Json vazio"
		cJson := oJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif



Return .T.
