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
//Objetivo..: API Busca de inforamções Indenizações MOTIVOS                              ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL INDMOT DESCRIPTION 'Indenizações MOTIVOS'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "Indenizações MOTIVOS" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/INDMOT?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE INDMOT
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "INDMOT"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Indenizações MOTIVOS"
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
		cQuery  += "SELECT SZ4.Z4_COD, "
		cQuery  += "       SZ4.Z4_DESCRI, "
		cQuery  += "       SZ4.Z4_OBRATIV "
		cQuery  += "  FROM "+RetSqlName("SZ4")+" SZ4 "
		cQuery  += " WHERE SZ4.Z4_FILIAL  = '"+xFilial("SZ4")+"' "
		cQuery  += "   AND SZ4.D_E_L_E_T_ = '' "
		cQuery  += "   AND SZ4.Z4_BLOQ <>  'S' "
		cQuery  += "   AND SZ4.Z4_ENVVEND <>  'N' "
		cQuery  += " ORDER BY SZ4.Z4_COD "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']      := StrZero(VAL((cAliasnew)->Z4_COD),3)
			aObj[Len(aObj)]['Descricao']    :=LEFT((cAliasnew)->Z4_DESCRI,40)
			aObj[Len(aObj)]['ObrigaAtivo'] :=(cAliasnew)->Z4_OBRATIV

			lRet := .T.
			
			dbskip()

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
