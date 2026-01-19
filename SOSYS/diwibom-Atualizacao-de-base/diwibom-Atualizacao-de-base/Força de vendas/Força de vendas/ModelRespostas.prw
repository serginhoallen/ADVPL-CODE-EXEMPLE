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
//Objetivo..: API Busca de RESPOSTAS                                                     ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CRESPOST DESCRIPTION 'Respostas'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "RESPOSTAS" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CRESPOST?CODVENDEDOR=012"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CRESPOST
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local aObj     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CRESPOST"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "RESPOSTAS"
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

		_sQuery := " SELECT * FROM "+RetSqlName("ZZH")+" ZZH "
		_sQuery += " WHERE ZZH.D_E_L_E_T_ = ' ' "
		_sQuery += " AND ZZH_FILIAL = '"+xFilial("ZZH")+"' "
		_sQuery += " ORDER BY ZZH_COD "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodResp']   :=  ALLTRIM((cAliasnew)->ZZH_COD)
			aObj[Len(aObj)]['Descricao'] :=  ALLTRIM((cAliasnew)->ZZH_DESC)
			aObj[Len(aObj)]['MostraCampoLivre']  :=  (cAliasnew)->ZZH_CPLIVR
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
