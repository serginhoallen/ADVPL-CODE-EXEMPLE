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
// Objetivo..: API Busca de inforamções das Conservadoras                                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NCONSERVA DESCRIPTION 'CONSERVADORAS'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Consulta das Conservadoras" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NCONSERVA?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE NCONSERVA
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NCONSERVA"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta das Conservadoras"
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
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif



	If !Empty(cCodVen)

		cQuery := ""
		cQuery := "SELECT ST9.T9_CLIENTE, "
		cQuery += "       ST9.T9_FABRICA, "
		cQuery += "       ST9.T9_CODMOD, "
		cQuery += "       ST9.T9_STSKIBN, "
		cQuery += "       ST9.T9_CODIMOB, "
		cQuery += "       ST9.T9_CODBEM, "
		cQuery += "       ST9.T9_SERIE, "
		cQuery += "       ST7.T7_NOME, "
		cQuery += "       ST9.T9_NOME, "
		cQuery += "       SA1.A1_VEND, "
		cQuery += "       ST9.T9_HASTE, "
		cQuery += "       ST9.T9_WLOCALI "
		cQuery += "FROM "+RetSqlName("ST7")+" ST7, "
		cQuery += "     "+RetSqlName("ST9")+" ST9, "
		cQuery += "     "+RetSqlName("SA1")+" SA1 "
		cQuery += "WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
		cQuery += "  AND ST9.T9_CLIENTE = SA1.A1_COD "
		cQuery += "  AND ST9.T9_LOJACLI = SA1.A1_LOJA "
		cQuery += "  AND SA1.A1_VEND      ='"+cCodVen+"'"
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

			aObj[Len(aObj)]['CodCli']    := StrZero(VAL((cAliasnew)->T9_CLIENTE),6)
			aObj[Len(aObj)]['Ativo']	 :=  Alltrim((cAliasnew)->T9_CODBEM) //,6)
			aObj[Len(aObj)]['Gabinete']  :=  Alltrim((cAliasnew)->T9_SERIE)
			aObj[Len(aObj)]['Marca']	 :=  Alltrim((cAliasnew)->T9_FABRICA)
			aObj[Len(aObj)]['Modelo']	 :=  Alltrim((cAliasnew)->T9_CODMOD)
			aObj[Len(aObj)]['Situacao']  :=  Alltrim((cAliasnew)->T9_STSKIBN)
			aObj[Len(aObj)]['Haste']  	 :=  Alltrim((cAliasnew)->T9_HASTE)
			aObj[Len(aObj)]['Localizacao']:= Alltrim((cAliasnew)->T9_WLOCALI)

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



