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
//Objetivo..: API Busca de inforamções Grupo de Produto                                  ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL GROUPROD DESCRIPTION 'Grupo de Produto'
	WSDATA CODVENDEDOR AS STRINGS
	//WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "Consulta Grupo de Produto" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/GROUPROD?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE GROUPROD
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local oExec
	Local cCodVend := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "GROUPROD"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta Grupo de Produto"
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
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVend)
		cQuery  += " SELECT DISTINCT BM.BM_GRUPO,BM.BM_DESC "
		cQuery  += "    FROM "+RetSQLName("DA0")+" DA0      "
		cQuery  += "  INNER JOIN "+RetSQLName("SB1")+" AS B1 WITH (NOLOCK) "
		cQuery  += "    ON  B1.B1_FILIAL  = '  '            "
		cQuery  += "    AND B1.R_E_C_D_E_L_=0               "
		cQuery  += "    AND B1.B1_ATIVO   <> 'N'            "
		cQuery  += "    AND B1.B1_MSBLQL <> '1'             "
		cQuery  += "    AND B1.B1_GRUPO    < '10'           "
		cQuery  += "  LEFT JOIN "+RetSQLName("SA1")+" AS A1  WITH (NOLOCK) "
		cQuery  += "    ON A1.A1_TABELA = DA0.DA0_CODTAB    "
		cQuery  += "  INNER JOIN "+RetSQLName("SBM")+" AS BM WITH (NOLOCK) "
		cQuery  += "    ON  B1.B1_GRUPO = BM.BM_GRUPO       "
		cQuery  += "  WHERE A1.A1_VEND   = "+cCodVend+"     "
		cQuery  += "   AND A1.R_E_C_D_E_L_=0                "
		cQuery  += "   AND A1_MSBLQL <> '1'                 "
		cQuery  += "   AND  DA0.DA0_ATIVO = '1'             "
		cQuery  += "   AND  DA0.DA0_FILIAL = '  '           "
		cQuery  += "   AND  DA0.R_E_C_D_E_L_=0              "
		cQuery  += "  ORDER BY BM_GRUPO, BM_DESC            "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVend)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']    :=  StrZero(Val((cAliasnew)->BM_GRUPO),4)
			aObj[Len(aObj)]['Descricao']  :=  Alltrim((cAliasnew)->BM_DESC)
		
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
