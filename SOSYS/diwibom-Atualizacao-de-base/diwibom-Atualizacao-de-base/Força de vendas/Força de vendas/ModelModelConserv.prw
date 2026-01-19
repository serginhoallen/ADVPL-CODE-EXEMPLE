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
// Objetivo..: API Busca de inforamções Modelos das Conservadoras                          ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MODCONSERVA DESCRIPTION 'MODELO CONSERVADORAS'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Consulta das Modelos das Conservadoras" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MODCONSERVA?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE MODCONSERVA
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "MODCONSERVA"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta das Modelos das Conservadoras"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(v) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVen)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif


	If !Empty(cCodVen)

		cQuery := ""
		cQuery := "SELECT SX5.X5_CHAVE, "
		cQuery += "       SX5.X5_DESCRI "
		cQuery += " FROM "+RetSqlName("SX5")+" SX5 "
		cQuery += "WHERE SX5.X5_FILIAL  = '"+xFilial("SX5")+"' "
		cQuery += "  AND SX5.D_E_L_E_T_ = '' "
		cQuery += "  AND SX5.X5_TABELA  = 'ZC' "
		cQuery += "ORDER BY SX5.X5_CHAVE "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']    :=  Alltrim((cAliasnew)->X5_CHAVE)
			aObj[Len(aObj)]['Descricao'] :=  Alltrim((cAliasnew)->X5_DESCRI)

			lRet := .T.
			
			dbskip()

		enddo

		(cAliasNew)->(DbCloseArea())

		oJson:set(aObj)

		oJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := cCodVen
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		else
			cStatus :=  "1"
			cId := cCodVen
			cObs:= "Json vazio"
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		endif

		self:SetResponse(oJson)
	Endif

Return .T.



