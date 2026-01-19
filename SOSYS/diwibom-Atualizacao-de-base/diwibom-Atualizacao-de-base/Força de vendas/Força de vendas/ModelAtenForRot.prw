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
// Autor.....: Sérgio Simões   - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de informaçoes do Motivos Atendimento fora Roteiro               ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MOTFOROT DESCRIPTION 'MOTIVO ATENDIMENTO FORA ROTEIRO'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Motivos Atendimento fora Roteiro" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MOTFOROT?CODVENDEDOR=012"// Devolver se um modelo de vinho ja existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE MOTFOROT
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "MOTFOROT"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Motivos Atendimento fora Roteiro"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteudo de retorno Json

	// Validar se o parãmetro foi passado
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

	If !Empty(cVend)   //Se o vendedor não tiver vazio

		_sQuery := " SELECT ZZ5.ZZ5_CODMOT, "
		_sQuery += "        ZZ5.ZZ5_DESMOT "
		_sQuery += "   FROM "+RetSqlName("ZZ5")+" ZZ5 "
		_sQuery += "  WHERE ZZ5.D_E_L_E_T_ = '' "
		_sQuery += "    AND ZZ5.ZZ5_FILIAL = '"+xFilial("ZZ5")+"'"
		_sQuery += " ORDER BY ZZ5.ZZ5_CODMOT "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasNew ,.F.,.T.)

		(cAliasNew)->(DbGotop())
		Do While !(cAliasNew)->(EOF())

			aadd(aObj,JsonObject():new())
			aObj[Len(aObj)]['Codigo']    := (cAliasNew)->zz5_codmot    //CODIGO DO MOTIVO DE ATENDIMENTO FORA DO ROTEIRO
			aObj[Len(aObj)]['Descricao'] := (cAliasNew)->zz5_desmot    //DESCRICAO DO MOTIVO DE ATENDIMENTO FORA DO ROTEIRO

			lRet := .T.

			(cAliasNew)->(DbSkip())

		EndDo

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

	EndIf

Return .T.

