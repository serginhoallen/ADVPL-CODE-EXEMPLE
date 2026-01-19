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
// Objetivo..: API Busca de inforamções do Mix Gold                                       ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MGOLD DESCRIPTION 'MIX GOLD'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Mix Gold" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MGOLD?CODVENDEDOR=012""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE MGOLD
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local cQuery      := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "MGOLD"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Mix Gold"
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

		aObj[Len(aObj)]['Codigo']     := StrZero(VAL((cAliasnew)->ZZ8_KCODPR),03)
		aObj[Len(aObj)]['Lancamento'] := StrZero((cAliasnew)->ZZ8_KQTDEL,03)
		aObj[Len(aObj)]['Mix']        := StrZero((cAliasnew)->ZZ8_KQTDEB,03)
		aObj[Len(aObj)]['Quantidade'] := StrZero((cAliasnew)->ZZ8_KQTDEB,03)
		aObj[Len(aObj)]['Prioridade'] := StrZero(VAL((cAliasnew)->ZZ8_KPRIOP),03)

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
