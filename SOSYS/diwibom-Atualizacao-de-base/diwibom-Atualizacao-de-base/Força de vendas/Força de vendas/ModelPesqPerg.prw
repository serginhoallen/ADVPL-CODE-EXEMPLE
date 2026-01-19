#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ModelRest 1.PRW                                                                 ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                 ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: S�rgio Sim�es   - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de inforamções das Pesquisas X Pergunta                        ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL SPESPERG DESCRIPTION 'PESQUISAS X PERGUNTA'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "PesquisasXPergunta" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/SPESPERG?CODVENDEDOR=012"// Devolver se um modelo de vinho já existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE SPESPERG
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local ZZG:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "SPESPERG"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "PesquisasXPergunta"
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

	If !Empty(cVend)   //Se o vendedor n�o tiver vazio

		_sQuery := " SELECT * FROM "+RetSqlName("ZZG")+" ZZG "
		_sQuery += " WHERE ZZG.D_E_L_E_T_ = ' ' "
		_sQuery += " AND ZZG_FILIAL = '"+xFilial("ZZG")+"' "
		_sQuery += " ORDER BY ZZG_CODPES, ZZG_ORDEM "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZG ,.F.,.T.)

		(ZZG)->(DbGotop())
		Do While !(ZZG)->(EOF())

			If Posicione("ZZD",1,xFilial("ZZD")+(ZZG)->ZZG_CODPES,"ZZD_ATIVO") <> 'I'

				aadd(aObj,JsonObject():new())
				aObj[Len(aObj)]['Pesquisa']  :=	(ZZG)->ZZG_CODPES
				aObj[Len(aObj)]['Pergunta']  :=  (ZZG)->ZZG_CODPER
				aObj[Len(aObj)]['Ordem']            :=  StrZero(VAL((ZZG)->ZZG_ORDEM),5)

				lRet := .T.

			EndIf

			(ZZG)->(DbSkip())

		EndDo
		(ZZG)->(DbCloseArea())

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

