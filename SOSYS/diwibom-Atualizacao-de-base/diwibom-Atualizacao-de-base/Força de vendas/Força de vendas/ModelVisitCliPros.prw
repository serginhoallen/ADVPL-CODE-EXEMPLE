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
// Objetivo..: API Busca de inforamções das Visitas clientes prospectados                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL VISCLIPROS DESCRIPTION 'VISITAS CLIENTES PROSPECTADOS'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Visitas clientes prospectados" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/VISCLIPROS?CODVENDEDOR=011"// Devolver se um modelo de vinho já existe na tabela SA1

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE VISCLIPROS
	Local oJson := JsonObject():new() // Inicia o objeto json
	Local cCodVend := self:CODVENDEDOR
	Local _sQuery  := ""
	Local cTmpAlias:= GetNextAlias()
	Local aObj     := {}
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "VISCLIPROS"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Visitas clientes prospectados"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	// Validar se o parâmetro foi passado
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


	If !Empty(cCodVend)   //Se o vendedor não tiver vazio

		_sQuery := ""
		_sQuery += "SELECT ZZ2.ZZ2_DTVISP, "
		_sQuery += "       ZZ2.ZZ2_CODPRP, "
		_sQuery += "       ZZ2.ZZ2_CODSTS, "
		_sQuery += "       ZZ2.ZZ2_OBSPSP "
		_sQuery += "  FROM "+RetSQLName("ZZ2")+" ZZ2 "
		_sQuery += " WHERE ZZ2.D_E_L_E_T_ = '' "
		_sQuery += "   AND ZZ2.ZZ2_FILIAL = '"+xFilial("ZZ2")+"' "
		_sQuery += "   AND ZZ2.ZZ2_CODVEN = '"+cCodVend+"'"
		_sQuery += "   AND ZZ2.ZZ2_CODCLI = '' "
		_sQuery += "   AND ZZ2.ZZ2_LOJCLI = '' "
		_sQuery += "ORDER BY ZZ2_DTVISP "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmpAlias,.T.,.T.)
		//oExec := FWExecStatement():New(_sQuery)
		//oExec:SetString(1,cCodVend)
		//cTmpAlias:=oExec:OpenAlias()

		Do While (cTmpAlias)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Data']       := (cTmpAlias)->ZZ2_DTVISP
			aObj[Len(aObj)]['CodCliente'] := STRZERO(VAL((cTmpAlias)->ZZ2_CODPRP),8)
			aObj[Len(aObj)]['Status']     := STRZERO(VAL((cTmpAlias)->ZZ2_CODSTS),3)
			aObj[Len(aObj)]['Observ']     := LEFT((cTmpAlias)->ZZ2_OBSPSP,120)

			lRet := .T.

			(cTmpAlias)->(dbskip())

		Enddo

		(cTmpAlias)->(DbCloseArea())

		oJson:set(aObj)

		oJson:toJson()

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

		self:SetResponse(oJson)

	Endif

Return .T.
