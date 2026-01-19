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
// Objetivo..: API Busca sobre Qtde máxima x prod x clientes                              ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL QTMAXPROCLI DESCRIPTION 'QTD MAX PROD X CLIENTES'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "QTD MAX PROD X CLIENTES" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/QTMAXPROCLI?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE QTMAXPROCLI
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	Local cAliasTMP  := GetNextAlias()
	Local cAliasTMP1
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "QTMAXPROCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "QTD MAX PROD X CLIENTES"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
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
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVen)
		cQuery := " "
		cQuery += " SELECT * FROM " + RetSQLName("ZZQ") + " "
		cQuery += " WHERE D_E_L_E_T_ = '' "
		//cQuery += "   AND '" + DToS(DDATABASE) + "' BETWEEN ZZQ_DTINI AND ZZQ_DTFIM"
		cQuery += " ORDER BY ZZQ_COD "

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.T.)
		Do While !(cAliasTMP)->(EOF())
			cAliasTMP1 := GetNextAlias()

			//Verifica os produtos a serem vendidos
			cQry := " "
			_cWhere := " "
			_cWhere += "   AND ZZQ_COD = '" + (cAliasTMP)->ZZQ_COD + "' " + CRLF
			_cWhere += "   AND A1_VEND = '" + cCodVen + "' " + CRLF

			If Alltrim( (cAliasTMP)->ZZQ_CODCLI ) != ""
				_cWhere += "   AND A1_COD = '" + (cAliasTMP)->ZZQ_CODCLI + "' " + CRLF
				_cWhere += "   AND A1_LOJA = '" + (cAliasTMP)->ZZQ_LOJCLI + "' " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_SEGMEN ) != ""
				_cWhere += "   AND A1_WTIPNEG = '" + (cAliasTMP)->ZZQ_SEGMEN + "' " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_TPNEG ) != ""
				_cWhere += "   AND A1_CANAL = '" + (cAliasTMP)->ZZQ_TPNEG + "'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_GRPVEN ) != ""
				_cWhere += "   AND A1_GRPVEN = '" + (cAliasTMP)->ZZQ_GRPVEN + "'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_GRPECO ) != ""
				_cWhere += "   AND A1_CODECO = '" + (cAliasTMP)->ZZQ_GRPECO + "' " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_POTEN ) != ""
				_cWhere += "   AND A1_KNVPOTE IN " + FormatIN(AllTrim((cAliasTMP)->ZZQ_POTEN),";") + " " + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_CANAL ) != ""
				_cWhere += "   AND A1_CODCAN = '" + (cAliasTMP)->ZZQ_CANAL + "'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_WCLASV ) != ""
				_cWhere += "   AND A1_WCLASVI = '"+(cAliasTMP)->ZZQ_WCLASV +"'" + CRLF
			Endif
			if Alltrim( (cAliasTMP)->ZZQ_CLIESP ) != ""
				_cWhere += "   AND A1_COD IN " + FormatIN(AllTrim((cAliasTMP)->ZZQ_CLIESP),";") + " " + CRLF
			Endif

			If Alltrim( (cAliasTMP)->ZZQ_SUBGRP ) != "" .OR. Alltrim( (cAliasTMP)->ZZQ_GRUPO ) != "" .OR. Alltrim( (cAliasTMP)->ZZQ_PRODVE ) != ""

				cQry += " SELECT A1_COD 'CLIENTE', B1_COD 'PROD', ZZQ_QTDE 'QTDE' "
				cQry += " FROM " + RetSQLName("ZZQ") + " ZZQ, " + RetSQlName("SA1") + " SA1, " + RetSQLName("SB1") + " SB1 " + CRLF
				cQry += " WHERE ZZQ.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' "
				cQry += _cWhere
				If Alltrim( (cAliasTMP)->ZZQ_SUBGRP ) != ""
					cQry += "   AND B1_SUBGPO = '"+(cAliasTMP)->ZZQ_SUBGRP+"'" + CRLF
				Endif
				If Alltrim( (cAliasTMP)->ZZQ_GRUPO ) != ""
					cQry += "   AND B1_GRUPO = '"+(cAliasTMP)->ZZQ_GRUPO+"'" + CRLF
				Endif
				If Alltrim( (cAliasTMP)->ZZQ_PRODVE ) != ""
					cQry += "   AND B1_COD IN "+formatIN(AllTrim((cAliasTMP)->ZZQ_PRODVE),";")+" " + CRLF
				Endif
				cQry += "   AND B1_MSBLQL <> '1' " + CRLF
			EndIf

			If len(cQry) > 1
				cQry += " UNION ALL " + CRLF
			EndIf

			cQry += " SELECT A1_COD 'CLIENTE', ZZR_CODPRO 'PROD', ZZR_QTDE 'QTDE' FROM " + RetSQLName("ZZQ") + " ZZQ " + CRLF
			cQry += " INNER JOIN " + RetSQLName("ZZR") + " ZZR ON ZZR_COD = ZZQ_COD " + CRLF
			cQry += " INNER JOIN " + RetSQLName("SB1") + " SB1 ON B1_COD = ZZR_CODPRO, " + RetSQLName("SA1") + " SA1 " + CRLF
			cQry += " WHERE ZZQ.D_E_L_E_T_ = '' AND ZZR.D_E_L_E_T_ = '' " + CRLF
			cQry += "   AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' " + CRLF

			cQry += _cWhere
			cQry += "   AND B1_MSBLQL <> '1' " + CRLF

			cQry += " ORDER BY PROD, CLIENTE " + CRLF

			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),cAliasTMP1,.F.,.T.)
			DbSelectArea(cAliasTMP1)

			While !(cAliasTMP1)->(EOF()) // produtos a serem bonificados

				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Cliente']    := StrZero(VAL((cAliasTMP1)->CLIENTE),8)		//Codigo do cliente
				aObj[Len(aObj)]['Produto']   := StrZero(VAL((cAliasTMP1)->PROD),8)	//Qtd de venda para cada bonificacao
				aObj[Len(aObj)]['Maxima']  := StrZero((cAliasTMP1)->QTDE, 8)	//Qtd bonificacao para cada venda	//20180906 - Ajustado o tamanho da linha
				lRet := .T.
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



