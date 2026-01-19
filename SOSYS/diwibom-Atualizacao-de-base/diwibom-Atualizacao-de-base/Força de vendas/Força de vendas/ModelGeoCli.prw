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
// Autor.....: Sérgio Simões - Sosys Business Insight                                     ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de Geolocalização Clientes                                       ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL GEOLOCLI DESCRIPTION 'GEOLOCALIZACAO CLIENTES'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Geolocalização Clientes" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/GEOLOCLI?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE GEOLOCLI
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "GEOLOCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Geolocalização Clientes"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus := "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json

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
		cQuery := " "
		cQuery := "SELECT A1_COD, A1_LATIVEN, A1_LONGVEN "
		cQuery += "FROM " + RetSqlName("SA1") + " "
		cQuery += "WHERE D_E_L_E_T_  = '' "
		cQuery += "  AND A1_MSBLQL = '2' "
		//cQuery += "  AND (A1_LATIVEN = '' AND A1_LONGVEN = '') "
		cQuery += "  AND (A1_LATIVEN  <> '' AND A1_LONGVEN  <> '') "
		cQuery += "  AND A1_VEND = '"+cCodVen+"'"
		cQuery += "ORDER BY A1_COD "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Cliente']    := Alltrim((cAliasnew)->A1_COD)
			aObj[Len(aObj)]['Latitude']   := StrTran(CValtoChar((cAliasnew)->A1_LATIVEN),",","")
			aObj[Len(aObj)]['Longitude']  := StrTran(CValtoChar((cAliasnew)->A1_LONGVEN),",","")

			lRet := .T.
			
			(cAliasnew)->(dbskip())

		enddo

		(cAliasnew)->(DBCLOSEAREA())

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



