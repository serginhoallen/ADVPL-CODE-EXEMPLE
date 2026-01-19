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
//Objetivo..: API Busca de inforamções descontos por cliente e grupo de produtos         ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL DESGRUPROD DESCRIPTION 'Descontos por cliente e grupo de produtos'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "Descontos por cliente e grupo de produtos " WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/DESGRUPROD?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE DESGRUPROD


	Private jGetJson   := JsonObject():new() // Inicia o objeto json
	Private cCodVend   := self:CODVENDEDOR

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	// Validar se o parâmetro foi passado
	if ValType(cCodVend) == 'U' .OR. Empty(cCodVend)
		SetRestFault(400, 'Cod cliente vazio ou nulo')
		Return .F.
	endif

	if !Empty(cCodVend)
		jGetJson := u_prodORcli(cCodVend)
		self:SetResponse(jGetJson)
	endif

Return .T.
//=========================================================================================================================================================================================
	WSRESTFUL DESUBGROUP DESCRIPTION 'descontos por cliente e sub-grupo'
		WSDATA CODVENDEDOR AS STRINGS
		WSMETHOD GET DESCRIPTION "Consulta descontos por cliente e sub-grupo" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/DESUBGROUP?CODVENDEDOR=0123456789"
	END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE DESUBGROUP

	Private jGetJson   := JsonObject():new() // Inicia o objeto json
	Private cCodVend   := self:CODVENDEDOR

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

	if !Empty(cCodVend)
		jGetJson := u_prodORcli(cCodVend)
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
	endif

Return .T.


user function prodORcli(cCodVend)

	Local jGetObj    := JsonObject():new() // Inicia o objeto json
	Local cQuery     := ""
	Local aObj       := {}
	Local cAliasNew  := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "DESUBGROUP"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta descontos por cliente e sub-grupo/grupo de produtos"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	If !Empty(cCodVend)

		cQuery +=  " SELECT SZ3.Z3_CLIENTE, SZ3.Z3_GRUPO, SZ3.Z3_PARTDT, SZ3.Z3_INICIO,SZ3.Z3_FIM, SZ3.Z3_SUBGPO "
		cQuery +=  " FROM "+RetSQLName("SZ3")+" SZ3  "
		cQuery +=  " INNER JOIN "+RetSQLName("SA1")+" AS A1 WITH (NOLOCK) "
		cQuery +=  " ON SZ3.Z3_CLIENTE = A1.A1_COD "
		cQuery +=  " AND A1_VEND = '"+cCodVend+"'"
		cQuery +=  " AND   A1.D_E_L_E_T_ = '' "
		cQuery +=  " WHERE SZ3.Z3_FILIAL = '' "
		cQuery +=  " AND   SZ3.D_E_L_E_T_ = '' "
		cQuery +=  " AND   SZ3.Z3_SUBGPO <> '' "
		cQuery +=  " ORDER BY SZ3.Z3_CLIENTE, SZ3.Z3_GRUPO, SZ3.Z3_PARTDT, SZ3.Z3_INICIO,SZ3.Z3_FIM, SZ3.Z3_SUBGPO "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVend)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodCli']       :=  Alltrim((cAliasnew)->Z3_CLIENTE)
			aObj[Len(aObj)]['CodGrupo']     :=  Alltrim((cAliasnew)->Z3_GRUPO)
			aObj[Len(aObj)]['CodSubGrupo']  :=  Alltrim((cAliasnew)->Z3_SUBGPO)
			aObj[Len(aObj)]['Perc']         :=  STRZERO((cAliasnew)->Z3_PARTDT , 4)
			aObj[Len(aObj)]['DtIni']        :=  Alltrim((cAliasnew)->Z3_INICIO)
			aObj[Len(aObj)]['DtFim']        :=  Alltrim((cAliasnew)->Z3_FIM)

			lRet := .T.
			
			(cAliasnew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())

		jGetObj:set(aObj)

	Endif

return jGetObj:toJson()
