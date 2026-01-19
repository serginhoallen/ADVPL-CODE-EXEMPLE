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
// Objetivo..: API Busca de inforamções das Litragem                                      ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NLITRAGEM DESCRIPTION 'LITRAGEM'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Consulta das Litragens" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NLITRAGEM?CODVENDEDOR=01234567"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE NLITRAGEM
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NLITRAGEM"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta das Litragens"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	// Validar se o parâmetro foi passado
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

		cQuery :=" SELECT ZY_CLI, ZY_ANO, ZY_MES, "
		cQuery +=  " SUM(ZY_LITROS) AS LITROS, ZY_GRUPO "
		cQuery +=  " FROM "
		cQuery +=    RetSqlName('SZY')+" ZY, "
		cQuery +=    RetSqlName('SA1')+" A1  "
		cQuery +=  " WHERE ZY.ZY_CLI    = A1.A1_COD "
		cQuery +=  " AND ZY.ZY_LOJA     = A1.A1_LOJA "
		cQuery +=  " AND ZY.ZY_ANO = '2024'"
		cQuery +=  " AND A1.A1_VEND     = '"+cCodVen+"'"
		cQuery +=  " AND A1.A1_FILIAL   = '" + xfilial('SA1') + "' "
		cQuery +=  " AND ZY.ZY_FILIAL   = '" + xfilial('SZY') + "' "
		cQuery +=  " AND ZY.D_E_L_E_T_ = '' "
		cQuery +=  " AND A1.D_E_L_E_T_ = '' "
		cQuery +=  " GROUP BY ZY_CLI, ZY_GRUPO, ZY_ANO, ZY_MES "
		cQuery +=  " ORDER BY ZY_CLI, ZY_GRUPO, ZY_ANO, ZY_MES "
		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//cAliasnew:=oExec:OpenAlias()

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodCli']     :=Alltrim((cAliasnew)->ZY_CLI)
			aObj[Len(aObj)]['Ano']        :=Alltrim((cAliasnew)->ZY_ANO)
			aObj[Len(aObj)]['CodGrupo']   :=Alltrim((cAliasnew)->ZY_GRUPO)
			aObj[Len(aObj)]['Janeiro']    :=IIF((cAliasnew)->ZY_MES =="01", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Fevereiro']  :=IIF((cAliasnew)->ZY_MES =="02", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Marco']      :=IIF((cAliasnew)->ZY_MES =="03", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Abril']      :=IIF((cAliasnew)->ZY_MES =="04", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Maio']       :=IIF((cAliasnew)->ZY_MES =="05", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Junho']      :=IIF((cAliasnew)->ZY_MES =="06", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Julho']      :=IIF((cAliasnew)->ZY_MES =="07", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Agosto']     :=IIF((cAliasnew)->ZY_MES =="08", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Setembro']   :=IIF((cAliasnew)->ZY_MES =="09", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Outubro']    :=IIF((cAliasnew)->ZY_MES =="10", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Novembro']   :=IIF((cAliasnew)->ZY_MES =="11", (cAliasnew)->LITROS,0)
			aObj[Len(aObj)]['Dezembro']   :=IIF((cAliasnew)->ZY_MES =="12", (cAliasnew)->LITROS,0)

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



