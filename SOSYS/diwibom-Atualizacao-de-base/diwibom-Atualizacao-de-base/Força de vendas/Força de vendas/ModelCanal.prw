#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

//#########################################################################################
//-------------------------------------------------------------------------------------- ##
//Fonte: ModelRest 1.PRW                                                                 ##
//Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
//-------------------------------------------------------------------------------------- ##
//Autor.....: Sérgio Simões   - Sosys Business Insight                                   ##
//Data......: 12/04/2024                                                                 ##
//Objetivo..: API Busca de inforamções do Canal                                          ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CCANAL DESCRIPTION 'Canal'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "Consulta Grupo de Produto" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CCANAL?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CCANAL
	Local jGetJson  := JsonObject():new() // Inicia o objeto json
	Local cQuery    := ""
	Local aObj      := {}
	Local cCodvend  := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CCANAL"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta Grupo de Produto"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json

	if ValType(cCodVend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodvend)

		cQuery := " SELECT X5_CHAVE, X5_DESCRI"
		cQuery += " FROM " + RetSqlName('SX5') + " SX5"
		cQuery += " WHERE X5_TABELA = 'ZE'"
		//cQuery += " AND X5_CHAVE = '"+cCodvend+"'"
		cQuery += " AND SX5.D_E_L_E_T_ = '' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto

			aObj[Len(aObj)]['Codigo']    :=  Alltrim((cAliasnew)->X5_CHAVE)
			aObj[Len(aObj)]['Descricao']  :=  Alltrim((cAliasnew)->X5_DESCRI)

			lRet := .T.
			
			dbskip()

		enddo

		(cAliasNew)->(DbCloseArea())

		jGetJson:set(aObj)

		jGetJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := cCodVend
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		else
			cStatus :=  "1"
			cId := cCodVend
			cObs:= "Json vazio"
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		endif

		self:SetResponse(jGetJson)

	Endif

Return .T.
