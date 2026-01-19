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
	WSMETHOD POST DESCRIPTION "Resposta da Pesquisa" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/RESPPESQ"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE RESPPESQ
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local aObj        := {}
	Local aResp       := {"False"}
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
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Endif

	If (jPostJson:hasProperty('Cliente')) .AND. (ValType(jPostJson['Cliente']) == 'C' )

		dDataj    := CTOD(jPostJson['Data'])
		cCliente  := jPostJson['Cliente']
		cPesq     := jPostJson['Pesquisa']
		cPerg     := jPostJson['Pergunta']
		cResp     := jPostJson['Resposta']
		cOBS      := jPostJson['Observacao']

		if Empty(cCliente)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

		endif


		if !Empty(cCliente)
			If RecLock("ZZJ",.T.)
				ZZJ->ZZJ_DTPESQ := dDataj
				ZZJ->ZZJ_CODCLI := SubStr(cCliente,3,6)+'01'
				ZZJ->ZZJ_CDPESQ := cPesq
				ZZJ->ZZJ_CDPERG := cPerg
				ZZJ->ZZJ_CDRESP := cResp
				ZZJ->ZZJ_OBSRES := cOBS
				MsUnlock()

				//Alimenta e-mail na tabela auxiliar de clientes
				If cPerg = '081' .AND. !EMPTY(cOBS)  //Atualiza email do comodato

					_sCodCli := SubStr(cCliente,3,6)
					_sLojaCli:= '01'

					DbSelectArea("PA1")
					DbSetOrder(1)
					If DbSeek(Xfilial("ZZJ") + _sCodCli + _sLojaCli)
						Reclock("PA1",.F.)
						PA1->PA1_EMAILC := ALLTRIM(cOBS)
						PA1->PA1_DATAE  := dDataj
					Else
						Reclock("PA1",.T.)
						PA1->PA1_FILIAL := Xfilial("ZZJ")
						PA1->PA1_COD    := _sCodCli
						PA1->PA1_LOJA   := _sLojaCli
						PA1->PA1_EMAILC := ALLTRIM(cOBS)
						PA1->PA1_DATAE  := dDataj

						// DWT Luciano Souza - 20230110
						If PA1->(FieldPos("PA1_ROTINA")) > 0

							PA1->PA1_ROTINA := ProcName()
						EndIf
						PA1->PA1_CADOK  := "S"
					EndIf

					MsUnlock()
					PA1->(DbCloseArea())

				ENDIF

				//Alimenta e-mail na tabela auxiliar de clientes
				If cPerg = '071' .AND. !EMPTY(cOBS)  //Atualiza email do comodato

					_sCodCli := SubStr(cCliente,3,6)
					_sLojaCli:= '01'

					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(Xfilial("ZZJ") + _sCodCli + _sLojaCli)
						Reclock("SA1",.F.)
						SA1->A1_EMAIL := ALLTRIM(cOBS)
						MsUnlock()
					ENDIF

				EndIf

			EndIf

			lRet  := .T.

		else

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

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
		self:SetResponse("ERRO: Acionar Suporte")
	endif

Return .T.
