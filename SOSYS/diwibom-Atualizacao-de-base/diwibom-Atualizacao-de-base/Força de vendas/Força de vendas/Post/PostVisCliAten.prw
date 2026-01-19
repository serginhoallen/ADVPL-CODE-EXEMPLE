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
// Objetivo..: API Recebe Clientes visitados e atendidos                                   ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CLIVISATEN DESCRIPTION 'CLIENTES VISITADO ATENDIDO'
	WSMETHOD POST DESCRIPTION "Clientes visitados e atendidos " WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CLIVISATEN"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE CLIVISATEN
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
	Static cRotina  := "CLIVISATEN"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Clientes visitados e atendidos"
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
		U_FELZRS(cId,cRotina,dDataj,cHora,cDesc,cObs,cTipo,cStatus,cJson)

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  .F.

		oJson:set(aObj)
		oJson:toJson()

		self:SetResponse(oJson)

		Return .F.
	Endif

	If jPostJson:hasProperty("Vendedor") .and. ValType(jPostJson["Vendedor"]) == "C"

		_data      := CTOD(jPostJson['Data'])
		nVisit     := Val(jPostJson['Visitados'])
		nAtend     := Val(jPostJson['Atendidos'])
		_cVendedor := jPostJson['Vendedor']

		if Empty(_cVendedor)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

		endif

		DbSelectArea("SA3")
		DbSetOrder(1)
		IF !DbSeek(xFilial("SA3")+_cVendedor)
			Conout("Vendedor não encontrado!")
			self:SetResponse("Vendedor não encontrado!")
		ENDIF

		DbSelectArea("SZX")
		DbSetOrder(1)
		If DbSeek(xFilial("SZX")+_cVendedor+DTOS(_data))
			reclock("SZX",.F.)
		Else
			reclock("SZX",.T.)
		EndIf
		SZX->ZX_FILIAL := xFilial("SZX")
		SZX->ZX_VEND   := _cVendedor
		SZX->ZX_DATA   := _data
		SZX->ZX_CLIVIS := nVisit
		SZX->ZX_CLIATE := nAtend
		msunlock()

	else
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  .F.

		oJson:set(aObj)
		oJson:toJson()

		self:SetResponse(oJson)

		Return .F.
	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := _cVendedor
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

