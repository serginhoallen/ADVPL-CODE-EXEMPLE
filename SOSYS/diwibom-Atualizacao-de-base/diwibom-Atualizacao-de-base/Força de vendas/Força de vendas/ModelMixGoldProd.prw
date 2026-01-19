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
// Objetivo..: API Busca de inforamções do Mix Gold Prod                                  ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MGOLDPROD DESCRIPTION 'MIX GOLD PROD'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Mix Gold Prod" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MGOLDPROD?CODVENDEDOR=012"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE MGOLDPROD
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local cQuery      := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "MGOLDPROD"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Mix Gold Prod"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(cVend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cVend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	cQuery := "SELECT ZZ8.ZZ8_KCODPR, "
	cQuery += "       ZZ8.ZZ8_KDTINI, "
	cQuery += "       ZZ8.ZZ8_KDTFIM, "
	cQuery += "       ZZ8.ZZ8_KQTDEL, "
	cQuery += "       ZZ8.ZZ8_KQTDEM, "
	cQuery += "       ZZ8.ZZ8_KQTDEB, "
	cQuery += "       ZZ8.ZZ8_KPRIOP, "
	cQuery += "       ZZ8.ZZ8_KCODGR, "
	cQuery += "       ZZ8.ZZ8_KCDSUB, "
	cQuery += "       ZZ8.ZZ8_KCDPRD, "
	cQuery += "       ZZ8.ZZ8_KQTBON "
	cQuery += "  FROM "+RetSqlName("ZZ8")+" ZZ8 "
	cQuery += " WHERE ZZ8.ZZ8_FILIAL  = '"+xFilial("ZZ8")+"' "
	cQuery += "   AND ZZ8.D_E_L_E_T_ = '' "
	cQuery += "ORDER BY ZZ8.ZZ8_KCODPR "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	Do While (cAliasnew)->(!EOF())

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Codigo']     := (cAliasnew)->ZZ8_KCODPR
		aObj[Len(aObj)]['Grupo']      := (cAliasnew)->ZZ8_KCODGR
		aObj[Len(aObj)]['SubGrupo']   := (cAliasnew)->ZZ8_KCDSUB
		aObj[Len(aObj)]['Produto']    := Alltrim((cAliasnew)->ZZ8_KCDPRD)
		aObj[Len(aObj)]['Quantidade'] := StrZero((cAliasnew)->ZZ8_KQTDEB,03)

		lRet := .T.

		(cAliasnew)->(dbskip())

	enddo

	(cAliasNew)->(DbCloseArea())

	oJson:set(aObj)

	oJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := cVend
		cJson := oJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	else
		cStatus :=  "1"
		cId := cVend
		cObs:= "Json vazio"
		cJson := oJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

	self:SetResponse(oJson)

Return .T.
