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
// Objetivo..: API Busca de inforamções da CondPag                                        ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CPAG DESCRIPTION 'CONDICAO DE PAGAMENTO'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Consulta condição de pagamento" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CPAG?CODVENDEDOR=012""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CPAG
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local cQuery      := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
//	Local cDate    := STOD(self:aquerystring[1][2])	
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CPAG"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta condição de pagamento"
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
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	cQuery += " SELECT DISTINCT E4_CODIGO, E4_DESCRI,E4_COND,E4_ACRSFIN "
	cQuery += " FROM "+RetSQLName("SE4")+" E4"
	cQuery += " INNER JOIN "+RetSQLName("SF1")+" F1 (NOLOCK) ON E4_CODIGO = F1_COND "
	cQuery += " INNER JOIN "+RetSQLName("SF2")+" F2 (NOLOCK) ON E4_CODIGO = F2_COND "
	cQuery += " AND F2.F2_VEND1 = '"+cVend+"'"
	cQuery += " ORDER BY E4_CODIGO, E4_DESCRI,E4_COND,E4_ACRSFIN "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	//oExec := FWExecStatement():New(cQuery)
	//oExec:SetString(1,cVend)
	//cAliasnew:=oExec:OpenAlias()

	Do While (cAliasnew)->(!EOF())
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Codigo']    := AllTrim((cAliasnew)->E4_CODIGO)
		aObj[Len(aObj)]['Descricao'] := AllTrim((cAliasnew)->E4_DESCRI)
		aObj[Len(aObj)]['Dias']      := AllTrim((cAliasnew)->E4_COND)
		aObj[Len(aObj)]['Acrescimo'] := AllTrim(Str((cAliasnew)->E4_ACRSFIN))
		aObj[Len(aObj)]['Formapagto']:= "000000000000000"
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
