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
//Autor.....: Sérgio Simões - Sosys Business Insight                                     ##
//Data......: 12/04/2024                                                                 ##
//Objetivo..: API Busca de inforamções Indenizações Situação                             ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL INDENISIT DESCRIPTION 'Indenizações Situação'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "INDENIZACOES SITUACAO" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/INDENISIT?CODVENDEDOR=012"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE INDENISIT
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local aObj     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "INDENISIT"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Indenizações Situação"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(cCodVend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVend)

		_sQuery := "SELECT SX5.X5_CHAVE, "
		_sQuery += "       SX5.X5_DESCRI "
		_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
		_sQuery += "WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
		_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
		_sQuery += "  AND SX5.X5_TABELA  = 'XV' "
		_sQuery += "ORDER BY SX5.X5_CHAVE "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['INDSICod']     :=  ALLTRIM((cAliasnew)->X5_CHAVE)
			aObj[Len(aObj)]['Descricao']    :=  ALLTRIM((cAliasnew)->X5_DESCRI)
			aObj[Len(aObj)]['AbertoPaga']   :=  IIF(ALLTRIM((cAliasnew)->X5_CHAVE) <= "11","A","P")

			lRet := .T.
			
			(cAliasNew)->(dbskip())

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
