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
// Objetivo..: API Busca de informaçoes da PERGUNTAS X RESPOSTAS                          ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL PERXRES DESCRIPTION 'PERGUNTAS X RESPOSTAS'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Pergunta X Respostas" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/PERXRES?CODVENDEDOR=012"// Devolver se um modelo de vinho ja existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE PERXRES
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "PERXRES"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Pergunta X Respostas"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteudo de retorno Json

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

	If !Empty(cVend)   //Se o vendedor não tiver vazio

		_sQuery := " SELECT * FROM "+RetSqlName("ZZI")+" ZZI "
		_sQuery += " WHERE ZZI.D_E_L_E_T_ = ' ' "
		_sQuery += " AND ZZI_FILIAL = '"+xFilial("ZZI")+"' "
		_sQuery += " ORDER BY ZZI_CDPERG "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasNew ,.F.,.T.)

		(cAliasNew)->(DbGotop())
		Do While !(cAliasNew)->(EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodPergunta']  := (cAliasNew)->ZZI_CDPERG
			aObj[Len(aObj)]['CodResposta']  := (cAliasNew)->ZZI_CDRESP
			aObj[Len(aObj)]['PergSubSeq']   := (cAliasNew)->ZZI_PRPERG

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

