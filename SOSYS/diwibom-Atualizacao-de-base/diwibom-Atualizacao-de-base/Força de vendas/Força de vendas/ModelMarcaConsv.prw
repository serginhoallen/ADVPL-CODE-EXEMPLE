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
// Objetivo..: API Busca de inforamções Marcas das Conservadoras                          ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NMARCONSERVA DESCRIPTION 'MARCAS CONSERVADORAS'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Consulta das Marcas das Conservadoras" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NMARCONSERVA?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE NMARCONSERVA
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NMARCONSERVA"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta das Marcas das Conservadoras"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(cCodVen) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVen)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVen)

		cQuery := ""
		cQuery := "SELECT ST7.T7_FABRICA, "
		cQuery += "       ST7.T7_NOME     "
		cQuery += "FROM "+RetSqlName("ST7")+" ST7, "
		cQuery += "     "+RetSqlName("ST9")+" ST9, "
		cQuery += "     "+RetSqlName("SA1")+" SA1 "
		cQuery += "WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
		cQuery += "  AND ST9.T9_CLIENTE = SA1.A1_COD "
		cQuery += "  AND ST9.T9_LOJACLI = SA1.A1_LOJA "
		cQuery += "  AND SA1.A1_VEND      = '"+cCodVen+"'"
		cQuery += "  AND SA1.A1_FILIAL   = '"+xfilial("SA1")+"' "
		cQuery += "  AND ST9.T9_FILIAL   = '"+xfilial("ST9")+"' "
		cQuery += "  AND ST7.T7_FILIAL   = '"+xfilial("ST7")+"' "
		cQuery += "  AND ST9.D_E_L_E_T_  = '' "
		cQuery += "  AND ST7.D_E_L_E_T_  = '' "
		cQuery += "  AND SA1.D_E_L_E_T_  = '' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']    :=  Alltrim((cAliasnew)->T7_FABRICA)
			aObj[Len(aObj)]['Descricao'] :=  Alltrim((cAliasnew)->T7_NOME)

			lRet := .T.

			(cAliasnew)->(dbskip())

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



