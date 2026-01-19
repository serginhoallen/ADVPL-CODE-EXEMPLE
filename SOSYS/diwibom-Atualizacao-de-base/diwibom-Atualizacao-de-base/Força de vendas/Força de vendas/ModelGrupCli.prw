#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ModelRest 1.PRW                                                                 ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Fun√ß√£o                 ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: SÈrgio Simıes - Sosys Business Insight                                     ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de Grupo de Cliente                                              ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL GROUPCLI DESCRIPTION 'GRUPOS DE CLIENTES'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Grupos de Clientes" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/GROUPCLI?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE GROUPCLI
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "GROUPCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Grupos de Clientes"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conte√∫do de retorno Json

	if ValType(cCodVen) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVen)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif


	If !Empty(cCodVen)

		cQuery :=  " SELECT DISTINCT ACY.ACY_GRPVEN, "
		cQuery +=  "        ACY.ACY_DESCRI "
		cQuery +=  "   FROM "+RetSQLName("ACY")+" ACY "
		cQuery +=  "   INNER JOIN "+RetSQLName("SA1")+" (NOLOCK) ON ACY_GRPVEN = A1_GRPVEN "
		cQuery +=  "    AND A1_VEND = '"+cCodVen+"'"
		cQuery +=  "    AND A1_MSBLQL <> '1' "
		cQuery +=  "  WHERE ACY.D_E_L_E_T_ = '' "
		cQuery +=  "    AND ACY.ACY_FILIAL = '"+xFilial("ACY")+"' "
		cQuery +=  " ORDER BY ACY.ACY_GRPVEN "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']    := Alltrim((cAliasnew)->ACY_GRPVEN)
			aObj[Len(aObj)]['Descricao'] := Alltrim((cAliasnew)->ACY_DESCRI)

			lRet := .T.
			
			(cAliasNew)->(dbskip())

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



