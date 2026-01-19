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
// Objetivo..: API Envia a Roteiro                                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CROTEIRO DESCRIPTION 'Roteiro'
	WSMETHOD POST DESCRIPTION "Roteiro" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CROTEIRO"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CROTEIRO
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId        := ""
	Static cRotina    := "CROTEIRO"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "Roteiro"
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
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  .F.

		oJson:set(aObj)
		oJson:toJson()

		self:SetResponse(oJson)

		Return .F.
	Endif

	If (jPostJson:hasProperty('CodCli')) .AND. (ValType(jPostJson['CodCli']) == 'C' )

		_cCliente  := jPostJson['CodCli']
		_cVendedor := jPostJson['CodVend']
		_cDiaSema  := jPostJson['DiaDaSemana']
		_cSequenc  := jPostJson['SeqVis']
		_cCodRote  := jPostJson['CodRot']
		//_deleta    := val(jPostJson['Deleta'])
		_dia       := ""

		_deleta := 1

		if Empty(_cCliente)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

		endif

		DO CASE
		CASE _cDiaSema == "2"    // Segunda
			If _cCodRote == "0"
				_dia := "0"
			ElseIf _cCodRote == "1"
				_dia := "5"
			ElseIf _cCodrote == "2"
				_dia := "A"
			ElseIf _cCodrote == "3"
				_dia := "F"
			EndIf
		CASE _cDiaSema == "3"    // Terca
			If _cCodRote == "0"
				_dia := "1"
			ElseIf _cCodRote == "1"
				_dia := "6"
			elseIf _cCodrote == "2"
				_dia := "B"
			elseIf _cCodrote == "3"
				_dia := "G"
			EndIf
		CASE _cDiaSema == "4"    // Quarta
			If _cCodRote == "0"
				_dia := "2"
			ElseIf _cCodRote == "1"
				_dia := "7"
			ElseIf _cCodrote == "2"
				_dia := "C"
			ElseIf _cCodrote == "3"
				_dia := "H"
			EndIf
		CASE _cDiaSema == "5"    // Quinta
			If _cCodRote == "0"
				_dia := "3"
			ElseIf _cCodRote == "1"
				_dia := "8"
			ElseIf _cCodrote == "2"
				_dia := "D"
			ElseIf _cCodrote == "3"
				_dia := "I"
			EndIf
		CASE _cDiaSema == "6"    // Sexta
			If _cCodRote == "0"
				_dia := "4"
			ElseIf _cCodRote == "1"
				_dia := "9"
			ElseIf _cCodrote == "2"
				_dia := "E"
			ElseIf _cCodrote == "3"
				_dia := "J"
			EndIf
		ENDCASE

		If _deleta == 1

			// deleta o roteiro atual
			_aAreaTmp := GetArea()
			DbSelectArea("DA7")
			DbSetOrder(1)
			DbSeek(xFilial("DA7")+alltrim(_cVendedor)+_dia)
			Do While !EOF() .And. DA7_FILIAL == xFilial("DA7") .And. ALLTRIM(DA7_PERCUR) == (alltrim(alltrim(_cVendedor)+_dia))

				Reclock("DA7",.F.)
				DbDelete()
				msunlock("DA7")

				DbSelectarea("DA7")
				DbSkip()
			EndDo
			RestArea(_aAreaTmp)

			_deleta := 2

		EndIf

		if !Empty(_dia)

			_aAreaTmp := GetArea()
			DbSelectArea("DA7")
			DbSetOrder(2)
			If DbSeek(xFilial("DA7")+alltrim(_cVendedor)+_dia)
				Reclock("DA7",.T.)
				DA7->DA7_FILIAL := xFilial("DA7")
				DA7->DA7_PERCUR := trim(alltrim(_cVendedor)+_dia)
				DA7->DA7_ROTA   := trim(alltrim(_cVendedor)+_dia)
				DA7->DA7_SEQUEN := strzero(val(_cSequenc), 6)
				DA7->DA7_CLIENT := _cCliente
				DA7->DA7_LOJA   := "01"
				MsUnlock()
			EndIf
			RestArea(_aAreaTmp)

			lRet := .T.

		else

			if Empty(_dia)
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F.

				oJson:set(aObj)
				oJson:toJson()

				self:SetResponse(oJson)

				Return .F.
			endif
			lRet := .F.
		endif

	endif

	jPostJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := _cCliente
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
		cId := _dia
		cObs:= "Json vazio"
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

Return .T.
