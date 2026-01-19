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
// Objetivo..: API Busca de inforamções das Pesquisas                                     ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL SPESQUISA DESCRIPTION 'PESQUISAS'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Pesquisas" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/SPESQUISA?CODVENDEDOR=012"// Devolver se um modelo de vinho já existe na tabela SA1

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE SPESQUISA
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery   := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "SPESQUISA"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Pesquisas"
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

	If !Empty(cVend)   //Se o vendedor não tiver vazio

		_sQuery := " SELECT * FROM "+RetSqlName("ZZD")+" ZZD "
		_sQuery += " WHERE ZZD.D_E_L_E_T_ = ' ' "
		_sQuery += " AND ZZD_FILIAL = '"+xFilial("ZZD")+"' "
		_sQuery += " AND ZZD_ATIVO <> 'I' " // Não gera as pesquisas Inativas
		_sQuery += " ORDER BY ZZD_COD "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasnew ,.F.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']     := (cAliasnew)->ZZD_COD
			aObj[Len(aObj)]['Descricao']  := (cAliasnew)->ZZD_DESC
			aObj[Len(aObj)]['DataIni']    := (cAliasnew)->ZZD_DTINI
			aObj[Len(aObj)]['DataFim']    := (cAliasnew)->ZZD_DTFIM
			aObj[Len(aObj)]['Ordem']      := StrZero(0,5)

			lRet := .T.
			
			dbskip()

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

	Endif

Return .T.

