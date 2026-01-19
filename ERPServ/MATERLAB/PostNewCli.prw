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
// Objetivo..: API que realiza um crud no cadastro do cliente                             ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CCLINOVALT DESCRIPTION 'Clientes Novos ou Alterados'
	WSMETHOD POST DESCRIPTION "Clientes Novos ou Alterados" WSSYNTAX "https://rrchpcentro200128.protheus.cloudtotvs.com.br:11153/webapp/"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CCLINOVALT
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

		cA1Nome  := alltrim(jPostJson['nome'])
		cA1Est   := alltrim(jPostJson['estado'])
		cA1CGC   := alltrim(jPostJson['cgc'])
		cA1Loja  := iif(!Empty(jPostJson['loja']), alltrim(jPostJson['loja']), "01")
		cA1End   := iif(!Empty(jPostJson['endereco']), alltrim(jPostJson['endereco']), "...")
		cA1Fant  := iif(!Empty(jPostJson['nFantasia']), alltrim(jPostJson['nFantasia']), "...")
		cA1Muni  := iif(!Empty(jPostJson['municipio']), alltrim(jPostJson['municipio']), "...")
		cA1Tipo  := iif(!Empty(jPostJson['tipo']), alltrim(jPostJson['tipo']), "F")
		cA1tel   := iif(!Empty(jPostJson['telefone']), alltrim(jPostJson['telefone']), "...")

		if !Empty(cA1CGC) .and. !Empty(cA1Nome)  .and. !Empty(cA1Est) .AND. pertence("FLRSX",cA1Tipo)     
			DbSelectArea("SA1")
			DbSetOrder(1)
			cA1Cod := GetSxeNum("SA1","A1_COD")
			while dbseek(xFilial("SA1")+AllTrim(cA1Cod))
				cA1Cod := GetSxeNum("SA1","A1_COD")
			EndDo

			DbSetOrder(3)
            if !DbSeek(xFilial("SA1")+ cA1CGC)
				Reclock("SA1",.T.)
				SA1->A1_COD     := cA1Cod
				SA1->A1_NOME    := cA1Nome
				SA1->A1_LOJA    := cA1Loja
				SA1->A1_END     := cA1End
				SA1->A1_NREDUZ  := cA1Fant
				SA1->A1_TIPO    := cA1Tipo
				SA1->A1_EST     := cA1Est
				SA1->A1_MUN     := cA1Muni
				SA1->A1_CGC     := cA1CGC
				SA1->A1_TEL     := cA1tel
				MsUnlock()
			else
				Reclock("SA1",.F.)
				SA1->A1_COD     := cA1Cod
				SA1->A1_NOME    := cA1Nome
				SA1->A1_LOJA    := cA1Loja
				SA1->A1_END     := cA1End
				SA1->A1_NREDUZ  := cA1Fant
				SA1->A1_TIPO    := cA1Tipo
				SA1->A1_EST     := cA1Est
				SA1->A1_MUN     := cA1Muni
				SA1->A1_CGC     := cA1CGC
				SA1->A1_TEL     := cA1tel
				MsUnlock()
			endif

			lRet  := .T.
		else
			aadd(aObj,JsonObject():new())

			if Empty(cA1CGC)
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo cgc esta vazio"
			endif

			if Empty(cA1Nome)
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo nome esta vazio"
			endif

			if Empty(cA1Est)
				aObj[Len(aObj)]['erro']     :=  300
				aObj[Len(aObj)]['retorno']  :=  "campo nome esta vazio"
			endif

            IF !pertence("FLRSX",cA1Tipo)     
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
