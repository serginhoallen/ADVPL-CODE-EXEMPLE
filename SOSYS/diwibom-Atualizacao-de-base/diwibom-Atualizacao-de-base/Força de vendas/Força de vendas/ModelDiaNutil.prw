#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ModelRest 1.PRW                                                                 ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) FunÃ§Ã£o                 ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Sérgio Simões   - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de inforamções dos Dias não uteis                                ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL DNUTEL DESCRIPTION 'DIAS NAO UTEIS'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Dia nao util" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/DNUTEL?CODVENDEDOR=012"// Devolver se um modelo de vinho jÃ¡ existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE DNUTEL
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cTmpAlias:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "DNUTEL"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Dia nao util"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json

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

		_sQuery := ""
		_sQuery := " SELECT SZG.ZG_DATA "
		_sQuery += "   FROM "+RetSqlName("SZG")+" SZG "
		_sQuery += "  WHERE SZG.ZG_FILIAL  = '"+xFilial("SZG")+"' "
		_sQuery += "    AND SZG.D_E_L_E_T_ = '' "
		_sQuery += "   AND LEFT(SZG.ZG_DATA, 4) = '"+cVend+"'"
		_sQuery += " ORDER BY SZG.ZG_DATA "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

		//oExec := FWExecStatement():New(_sQuery)
		//oExec:SetString(1,ALLTRIM(STR(YEAR(DDATABASE))))
		//cTmpAlias:=oExec:OpenAlias()

		Do While !(cTmpAlias)->(EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['AnoMesDia']  :=	(cTmpAlias)->ZG_DATA

			lRet := .T.

			(cTmpAlias)->(DbSkip())

		EndDo

		(cTmpAlias)->(DbCloseArea())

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

