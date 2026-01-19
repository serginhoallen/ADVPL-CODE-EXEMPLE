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
// Objetivo..: API Envia os Concorrentes X Clientes Novos ou Alterados                    ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CCLINOVALT DESCRIPTION 'Concorrentes X Clientes Novos ou Alterados'
	WSMETHOD POST DESCRIPTION "Concorrentes X Clientes Novos ou Alterados" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CGEOLOC"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CCLINOVALT
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId        := ""
	Static cRotina    := "CCLINOVALT"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "CCLINOVALT"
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

	If (jPostJson:hasProperty('CodCli')) .AND. (ValType(jPostJson['CodCli']) == 'C' )

		cCliente  := jPostJson['CodCli']
		cCNPJ     := jPostJson['CNPJ']
		cConcorr  := jPostJson['CodConc']
		cNomconc  := ""

		if !Empty(cConcorr) .AND. !Empty(cCNPJ) .AND. !Empty(cCliente)

			dbselectarea("AC3")
			dbsetorder(1)
			if dbseek(xFilial("AC3")+ cConcorr)
				cNomConc := AC3_NOME
			else
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F.

				oJson:set(aObj)
				oJson:toJson()

				self:SetResponse(oJson)

				Return .F.
			endif
			dbselectarea("SA1")
			dbsetorder(1)
			if dbseek(xFilial("SA1")+ cCliente)
				reclock("SA1",.F.)
				SA1->A1_CODCONC  := cConcorr
				SA1->A1_CONCOR   := cNomConc
				msunlock()
			endif

			lRet  := .T.

		else

			if Empty(cCliente)
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F.

				oJson:set(aObj)
				oJson:toJson()

				self:SetResponse(oJson)

				Return .F.
			endif

			if Empty(cConcorr)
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
		aObj[Len(aObj)]['retorno']   :=  .T.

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
