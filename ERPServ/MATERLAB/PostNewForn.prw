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
// Autor.....: Sérgio Simões                                                              ##
// Data......: 13/11/2025                                                                 ##
// Objetivo..: API que realiza um crud no cadastro do fornecedor                          ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CFORNOVALT DESCRIPTION 'Fornecedor Novos ou Alterados'
	WSMETHOD POST DESCRIPTION "Fornecedor Novos ou Alterados" WSSYNTAX "https://rrchpcentro200128.protheus.cloudtotvs.com.br:11153/webapp/"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CFORNOVALT
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local oJson       := JsonObject():new()
	Local cJson       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local aObj        := {}
	Local cAliasnew  :=  GetNextAlias()
	Local cRet       :=  ""
	Local cQuery     :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cJson)

	if ValType(cRet) == 'C'
		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  "Nao foi possivel processar a estrutura JSON."
		oJson:set(aObj)
		oJson:toJson()

		self:SetResponse(oJson)
		Return
	Endif

	If (jPostJson:hasProperty('cgc')) .AND. (ValType(jPostJson['cgc']) == 'C' )


		cA2Nome  := alltrim(jPostJson['nome'])
		cA2Est   := alltrim(jPostJson['estado'])
		cA2CGC   := alltrim(jPostJson['cgc'])
		cA2Loja  := iif(!Empty(jPostJson['loja']), alltrim(jPostJson['loja']), "01")
		cA2End   := iif(!Empty(jPostJson['endereco']), alltrim(jPostJson['endereco']), "...")
		cA2Fant  := iif(!Empty(jPostJson['nFantasia']), alltrim(jPostJson['nFantasia']), "...")
		cA2Muni  := iif(!Empty(jPostJson['municipio']), alltrim(jPostJson['municipio']), "...")
		cA2Tipo  := iif(!Empty(jPostJson['tipo']), alltrim(jPostJson['tipo']), "F")
		cA2tel   := iif(!Empty(jPostJson['telefone']), alltrim(jPostJson['telefone']), "...")

		if !Empty(cA2CGC) .and. !Empty(cA2Nome)  .and. !Empty(cA2Est) .AND. pertence("FLRSX",cA2Tipo)     
			DbSelectArea("SA2")
			DbSetOrder(1)
			cA2Cod := GetSxeNum("SA2","A2_COD")
			while dbseek(xFilial("SA2")+AllTrim(cA2Cod))
				cA2Cod := GetSxeNum("SA2","A2_COD")
			EndDo

			DbSetOrder(3)
            if !DbSeek(xFilial("SA2")+ cA2CGC)
				Reclock("SA2",.T.)
				SA2->A2_COD     := cA2Cod
				SA2->A2_NOME    := cA2Nome
				SA2->A2_LOJA    := cA2Loja
				SA2->A2_END     := cA2End
				SA2->A2_NREDUZ  := cA2Fant
				SA2->A2_TIPO    := cA2Tipo
				SA2->A2_EST     := cA2Est
				SA2->A2_MUN     := cA2Muni
				SA2->A2_CGC     := cA2CGC
				SA2->A2_TEL     := cA2tel
				MsUnlock()
			else
				Reclock("SA2",.F.)
				SA2->A2_COD     := cA2Cod
				SA2->A2_NOME    := cA2Nome
				SA2->A2_LOJA    := cA2Loja
				SA2->A2_END     := cA2End
				SA2->A2_NREDUZ  := cA2Fant
				SA2->A2_TIPO    := cA2Tipo
				SA2->A2_EST     := cA2Est
				SA2->A2_MUN     := cA2Muni
				SA2->A2_CGC     := cA2CGC
				SA2->A2_TEL     := cA2tel
				MsUnlock()
			endif

			lRet  := .T.
		else
			aadd(aObj,JsonObject():new())

			if Empty(cA2CGC)
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo cgc esta vazio"
			endif

			if Empty(cA2Nome)
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo nome esta vazio"
			endif

			if Empty(cA2Est)
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo nome esta vazio"
			endif

            IF !pertence("FLRSX",cA2Tipo)     
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo tipo esta incorreto"
			endif
			oJson:set(aObj)
			oJson:toJson()
			self:SetResponse(oJson)

			Return .F.

		endif

	endif


	if lRet
		jPostJson:toJson()
		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso']   :=  200
		aObj[Len(aObj)]['retorno']   :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	else
		jPostJson:toJson()
		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['erro']     :=  400
		aObj[Len(aObj)]['retorno']  :=  .F.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	endif


Return .T.
