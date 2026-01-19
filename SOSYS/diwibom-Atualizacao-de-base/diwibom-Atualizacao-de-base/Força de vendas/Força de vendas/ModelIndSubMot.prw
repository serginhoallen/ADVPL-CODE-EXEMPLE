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
//Objetivo..: API Busca de inforamções Indenizações SUBMOTIVO                            ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL INDSUBMOT DESCRIPTION 'Indenizações SUBMOTIVO'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "INDENIZACAO SUBMOTIVO" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/INDSUBMOT?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE INDSUBMOT
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "INDSUBMOT"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "INDENIZACAO SUBMOTIVO"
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
		cQuery  += "SELECT ZZO.ZZO_CODMOT, "
		cQuery  += "       ZZO.ZZO_SUBMOT, "
		cQuery  += "       ZZO.ZZO_DESCRI "
		cQuery  += "  FROM "+RetSqlName("ZZO")+" ZZO "
		cQuery  += " WHERE ZZO.ZZO_FILIAL  = '"+xFilial("ZZO")+"' "
		cQuery  += "   AND ZZO.D_E_L_E_T_ = '' "
		cQuery  += " ORDER BY ZZO.ZZO_CODMOT,ZZO.ZZO_SUBMOT "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['INDMOCod']   := (cAliasnew)->ZZO_CODMOT
			aObj[Len(aObj)]['INDMSCod']   := (cAliasnew)->ZZO_SUBMOT
			aObj[Len(aObj)]['Descricao'] := Alltrim((cAliasnew)->ZZO_DESCRI)

			(cAliasnew)->(dbskip())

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
