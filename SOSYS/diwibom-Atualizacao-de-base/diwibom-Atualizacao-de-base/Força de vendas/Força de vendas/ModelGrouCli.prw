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
// Autor.....: SÈrgio Simıes   - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de inforamÁıes do Descontos por Grupo de Cliente                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL DGROUPCLI DESCRIPTION 'DESCONTO GRUPO CLIENTE'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Descontos por Grupo de Cliente" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/DGROUPCLI?CODVENDEDOR=012"// Devolver se um modelo de vinho j√° existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE DGROUPCLI
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "DGROUPCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Descontos por Grupo de Cliente"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conte√∫do de retorno Json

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

	If !Empty(cVend)   //Se o vendedor n„o tiver vazio


		_sQuery := "	SELECT   SZ3.Z3_FILIAL,"
		_sQuery += " 	SZ3.Z3_CLIENTE,"
		_sQuery += " 	SZ3.Z3_GRPCLI,"
		_sQuery += " 	SZ3.Z3_GRUPO,"
		_sQuery += " 	SZ3.Z3_PARTDT,"
		_sQuery += " 	SZ3.Z3_INICIO,"
		_sQuery += " 	SZ3.Z3_FIM,"
		_sQuery += " 	SZ3.Z3_SUBGPO,"
		_sQuery += " 	SZ3.Z3_PRODUTO"
		_sQuery += "   FROM " + RetSqlName("SZ3")+" SZ3 "
		_sQuery += " 	INNER JOIN SA1010 A1 WITH(NOLOCK) ON"
		_sQuery += " 	A1.A1_COD = SZ3.Z3_CLIENTE"
		_sQuery += " 	AND A1_VEND = '"+cVend+"'"
		_sQuery += " 	WHERE SZ3.Z3_FILIAL  = '' "
		_sQuery += " 	AND SZ3.D_E_L_E_T_ = ''"
		_sQuery += " 	AND SZ3.Z3_CLIENTE <> ''"
		_sQuery += " 	AND Z3_FIM > '20151231' "
		_sQuery += " 	ORDER BY SZ3.Z3_CLIENTE , SZ3.Z3_INICIO,SZ3.Z3_FIM "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasNew ,.F.,.T.)

		//oExec := FWExecStatement():New(_sQuery)
		//oExec:SetString(1,cVend)
		//cAliasnew:=oExec:OpenAlias()

		(cAliasNew)->(DbGotop())
		Do While !(cAliasNew)->(EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodCli']  := STRZERO(VAL((cAliasNew)->Z3_CLIENTE),8)  //Codigo do Cliente
			aObj[Len(aObj)]['CodGrupo']  := STRZERO(VAL((cAliasNew)->Z3_GRPCLI),6)   //Codigo do Grupo do Cliente
			aObj[Len(aObj)]['Percentual']  := IIF((cAliasNew)->Z3_PARTDT>999, STRZERO(((cAliasNew)->Z3_PARTDTd),4),STRZERO(((cAliasNew)->Z3_PARTDT*100),4)) //Percentual de descontos
			aObj[Len(aObj)]['DatIni']  := (cAliasNew)->Z3_INICIO                   //Data de Validade Inicial
			aObj[Len(aObj)]['DatFim']  := (cAliasNew)->Z3_FIM                      //Data de Validade Final

			lRet := .T.
			
			(cAliasNew)->(DbSkip())

		EndDo
		(cAliasNew)->(DbCloseArea())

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

