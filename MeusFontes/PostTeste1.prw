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
// Objetivo..: API Envia a RESPOSTAS DA PESQUISA                                          ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL RESPPESQ DESCRIPTION 'RESPOSTAS DA PESQUISA'
	WSMETHOD POST DESCRIPTION "Resposta da Pesquisa" WSSYNTAX "https://localhost:8400/rest/RESPPESQ"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE RESPPESQ
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
//	Local lRet        := .F.
	Local aObj        := {}
//	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId        := ""
	Static cRotina    := "RESPPESQ"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "Resposta da Pesquisa"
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
		//U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Endif

	If (jPostJson:hasProperty('Cliente')) .AND. (ValType(jPostJson['Cliente']) == 'C' )

		dDataj    := CTOD(jPostJson['Data'])
		cCliente  := jPostJson['Cliente']
		cPesq     := jPostJson['Pesquisa']
		cPerg     := jPostJson['Pergunta']
		cResp     := jPostJson['Resposta']
		cOBS      := jPostJson['Observacao']

		if Empty(cCliente)
			conout("não recebi nada")
		endif

		conout(dDataj  )
		conout(cCliente)
		conout(cPesq   )
		conout(cPerg   )
		conout(cResp   )
		conout(cOBS    )

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno']   := .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)



	endif



Return .T.
