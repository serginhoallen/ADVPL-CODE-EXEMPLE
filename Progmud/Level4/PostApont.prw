#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: PostApont.PRW                                                                   ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada  (x) Função                  ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Sérgio Simões   - TOTVS                                                    ##
// Data......: 30/09/2025                                                                 ##
// Objetivo..: API de Inclusão/Alteração de apontamento                                   ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CADPONT DESCRIPTION 'Inclusão de Apontamento'
	WSMETHOD POST DESCRIPTION "Inclusão de Apontamento " WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CADPONT"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CADPONT

	Local lRet     := .T.
	Local aObj     := {}
	Local oJson    := JsonObject():new()

	Static cJson    :=  ""
	Static cRet     :=  ""

	Private jPostJson   := JsonObject():new() // Inicia o objeto json
	Private cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	oJson:FromJson(cBody)

	If ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON.")

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  .F.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)

		lRet := .F.

		Return .F.
	Endif

	If jPostJson:hasProperty("codRecurso") .and. ValType(jPostJson["codRecurso"]) == "C"

		cFilin     := oJson['filial']
		cCodRec    := oJson['codRecurso']
		cNomeRec   := oJson['nomeRecurso']
		cCodTaf    := oJson['codigoTarefa']
		cProjeto   := oJson['projeto']
		cDescTaf   := oJson['descTarefa']
		cCompet    := oJson['competencia']
		cStatus    := oJson['status']
		cAutHE     := oJson['autorizaHE']
		nHELib     := oJson['HEliberada']
		cLimHor    := oJson['limiteHora']
		cLibPgto   := oJson['libPagto']
		nDesconto  := oJson['desconto']
		nTotHoras  := oJson['totalHoras']
		nHorPagar  := oJson['horasPagar']

		if Empty(cCodRec)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			lRet := .F.

			Return .F.
		else

			dbSelectArea("SZC")
			dbSetOrder(1)
			RecLock("SZC",.T.)
			SZC->ZC_FILIAL  := cFilin
			SZC->ZC_RECURS  := cCodRec
			SZC->ZC_NOMEREC := cNomeRec
			SZC->ZC_TAREFA  := cCodTaf
			SZC->ZC_DESCTAR := cDescTaf
			SZC->ZC_COMPETE := cCompet
			SZC->ZC_STATUS  := cStatus
			SZC->ZC_PROJETO := cProjeto
			SZC->ZC_TOTHTRS := nTotHoras
			SZC->ZC_QTHRPG  := nHorPagar
			SZC->ZC_HEXTLIB := nHELib
			SZC->ZC_MAXHRCO := cLimHor
			SZC->ZC_DESCONT := nDesconto
			SZC->ZC_LIBPAG  := cLibPgto
			SZC->ZC_HORAEXT := cAutHE
			MsUnLock()
			("SZC")->(DbCloseArea())

			dbSelectArea("SZB")
			dbSetOrder(1)
			RecLock("SZB",.T.)

			MsUnLock()
			("SZB")->(DbCloseArea())

		endif


	else
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  .F.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)

		lRet := .F.

		Return .F.
	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := _cVendedor
		cJson := jPostJson:toJson()

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno'] :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)

	endif

Return .T.

