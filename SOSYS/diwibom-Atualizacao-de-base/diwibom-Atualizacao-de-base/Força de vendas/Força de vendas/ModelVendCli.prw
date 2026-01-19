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
// Autor.....: Sérgio Simões   - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de inforamações das Restriçao de venda CLIENTE                   ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL RESVENCLI DESCRIPTION 'RESTRICAO VENDA CLIENTE'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Restricao de venda CLIENTE" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/RESVENCLI?CODVENDEDOR=012"
END WSRESTFUL

//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE RESVENCLI
	Local oJson      := JsonObject():new() // Inicia o objeto json
	Local _sQuery    := ""
	Local cCliAnt	 := ""
	Local cProdAnt	 := ""
	Local aObj       := {}
	Local cVend      := self:CODVENDEDOR
	Local cAliasTMP	 := GetNextAlias()
	Local cAliasTMP1 := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "RESVENCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Restricao de venda CLIENTE"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json

	if ValType(cVend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cVend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cVend)   //Se o vendedor não tiver vazio
		cQuery := " "
		cQuery += " SELECT * FROM " + RetSQLName("ZZS") + " "
		cQuery += " WHERE D_E_L_E_T_ = '' "
		//	cQuery += "   AND '" + DToS(DDATABASE) + "' BETWEEN ZZS_DTINI AND ZZS_DTFIM"
		cQuery += " ORDER BY ZZS_COD "

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.T.)
		Do While !(cAliasTMP)->(EOF())
			cAliasTMP1 := GetNextAlias()

			//Verifica os produtos a serem vendidos
			cQry := " "
			_cWhere := " "
			_cWhere += "   AND ZZS_COD = '" + (cAliasTMP)->ZZS_COD + "' " + CRLF
			_cWhere += "   AND A1_VEND = '"+cVend+"' " + CRLF

			If Alltrim( (cAliasTMP)->ZZS_CODCLI ) != ""
				_cWhere += "   AND A1_COD = '" + (cAliasTMP)->ZZS_CODCLI + "' " + CRLF
				_cWhere += "   AND A1_LOJA = '" + (cAliasTMP)->ZZS_LOJCLI + "' " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_SEGMEN ) != ""
				_cWhere += "   AND A1_WTIPNEG = '" + (cAliasTMP)->ZZS_SEGMEN + "' " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_TPNEG ) != ""
				_cWhere += "   AND A1_CANAL = '" + (cAliasTMP)->ZZS_TPNEG + "'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_GRPVEN ) != ""
				_cWhere += "   AND A1_GRPVEN = '" + (cAliasTMP)->ZZS_GRPVEN + "'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_GRPECO ) != ""
				_cWhere += "   AND A1_CODECO = '" + (cAliasTMP)->ZZS_GRPECO + "' " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_POTEN ) != ""
				_cWhere += "   AND A1_KNVPOTE IN " + FormatIN(AllTrim((cAliasTMP)->ZZS_POTEN),";") + " " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_CANAL ) != ""
				_cWhere += "   AND A1_CODCAN = '" + (cAliasTMP)->ZZS_CANAL + "'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_WCLASV ) != ""
				_cWhere += "   AND A1_WCLASVI = '"+(cAliasTMP)->ZZS_WCLASV +"'" + CRLF
			Endif
			if Alltrim( (cAliasTMP)->ZZS_CLIESP ) != ""
				_cWhere += "   AND A1_COD IN " + FormatIN(AllTrim((cAliasTMP)->ZZS_CLIESP),";") + " " + CRLF
			Endif

			If Alltrim( (cAliasTMP)->ZZS_SUBGRP ) != "" .OR. Alltrim( (cAliasTMP)->ZZS_GRUPO ) != "" .OR. Alltrim( (cAliasTMP)->ZZS_PRODVE ) != ""

				cQry += " SELECT A1_COD 'CLIENTE'  " + CRLF
				cQry += " FROM " + RetSQLName("ZZS") + " ZZS, " + RetSQlName("SA1") + " SA1, " + RetSQLName("SB1") + " SB1 " + CRLF
				cQry += " WHERE ZZS.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' " + CRLF
				cQry += _cWhere
				If Alltrim( (cAliasTMP)->ZZS_SUBGRP ) != ""
					cQry += "   AND B1_SUBGPO = '"+(cAliasTMP)->ZZS_SUBGRP+"'" + CRLF
				Endif
				If Alltrim( (cAliasTMP)->ZZS_GRUPO ) != ""
					cQry += "   AND B1_GRUPO = '"+(cAliasTMP)->ZZS_GRUPO+"'" + CRLF
				Endif
				If Alltrim( (cAliasTMP)->ZZS_PRODVE ) != ""
					cQry += "   AND B1_COD IN "+formatIN(AllTrim((cAliasTMP)->ZZS_PRODVE),";")+" " + CRLF
				Endif
			EndIf

			If len(cQry) > 1
				cQry += " UNION ALL " + CRLF
			EndIf

			cQry += " SELECT A1_COD 'CLIENTE'  FROM " + RetSQLName("ZZS") + " ZZS " + CRLF
			cQry += " INNER JOIN " + RetSQLName("ZZT") + " ZZT ON ZZT_COD = ZZT_COD " + CRLF
			cQry += " INNER JOIN " + RetSQLName("SB1") + " SB1 ON B1_COD = ZZT_CODPRO, " + RetSQLName("SA1") + " SA1 " + CRLF
			cQry += " WHERE ZZS.D_E_L_E_T_ = '' AND ZZT.D_E_L_E_T_ = '' " + CRLF
			cQry += "   AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' " + CRLF

			cQry += _cWhere
			cQry += "   AND B1_MSBLQL <> '1' " + CRLF

			cQry += " ORDER BY CLIENTE " + CRLF

			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),cAliasTMP1,.F.,.T.)
			DbSelectArea(cAliasTMP1)

			While !(cAliasTMP1)->(EOF()) // produtos a serem restringidos

				If cCliAnt <> (cAliasTMP1)->CLIENTE

					aadd(aObj,JsonObject():new())
					aObj[Len(aObj)]['Restricao']  :=	 StrZero(VAL((cAliasTMP)->ZZS_COD),10)
					aObj[Len(aObj)]['Cliente']    :=   StrZero(VAL((cAliasTMP1)->CLIENTE),8)
					lRet := .T.

				EndIf
				cCliAnt	:= (cAliasTMP1)->CLIENTE

				(cAliasTMP1)->(DbSkip())
			Enddo
			(cAliasTMP1)->(DbCloseArea())

			(cAliasTMP)->(DbSkip())
		EndDo

		(cAliasTMP)->(DbCloseArea())

		oJson:set(aObj)

		oJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := cVend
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

	EndIf

Return .T.

