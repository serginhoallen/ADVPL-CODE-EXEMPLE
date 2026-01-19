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
// Objetivo..: API Busca de inforamções da Localização das Conservadoras                  ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL LOCONS DESCRIPTION 'LOCALIZACAO CONSERVADORAS'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Localização das Conservadoras" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/LOCONS?CODVENDEDOR=012""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE LOCONS
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local cQuery      := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "LOCONS"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Localização das Conservadoras"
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

	cQuery := "SELECT DISTINCT ZZ9_COD, ZZ9_DESCRI "
	cQuery += " FROM "+RetSqlName("ZZ9")+" ZZ9 "
	cQuery += " WHERE ZZ9.ZZ9_FILIAL   = '"+xfilial("ZZ9")+"' "
	cQuery += " AND ZZ9.D_E_L_E_T_  = '' "
	cQuery += " ORDER BY ZZ9.ZZ9_COD "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	Do While (cAliasnew)->(!EOF())
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Conservadoras'] := AllTrim((cAliasnew)->ZZ9_COD)
		aObj[Len(aObj)]['Descricao']     := AllTrim((cAliasnew)->ZZ9_DESCRI)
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
