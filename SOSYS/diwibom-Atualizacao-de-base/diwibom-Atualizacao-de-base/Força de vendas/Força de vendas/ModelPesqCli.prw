#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ModelRest 1.PRW                                                                 ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                 ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Sérgio Simões - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de inforamções das Pesquisas X Cliente                         ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL SPESCLI DESCRIPTION 'PESQUISAS X CLIENTE'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "PesquisasXPergunta" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/SPESCLI?CODVENDEDOR=012"// Devolver se um modelo de vinho já existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE SPESCLI
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local _aLinha  := {}
	Local _aPesq   := {}
	Local _lAll    := .T.
	Local _nC      := 1
	Local cVend    := self:CODVENDEDOR
	Local ZZE:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "SPESCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "PesquisasXPergunta"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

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
		_sQuery := " SELECT * FROM "+RetSqlName("ZZE")+ " ZZE"
		_sQuery += " WHERE ZZE.D_E_L_E_T_ = ' ' "
		_sQuery += " AND ZZE_FILIAL = '"+xFilial("ZZE")+"' "
		_sQuery += " ORDER BY ZZE_CDPESQ,ZZE_GRPVEN, ZZE_WTIPNE, ZZE_KPOTEN, ZZE_CODECO, ZZE_CODCAN, ZZE_CANAL "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZE ,.F.,.T.)

		(ZZE)->(DbGotop())
		Do While !(ZZE)->(EOF())
			If Posicione ("ZZD",1,xFilial("ZZD")+(ZZE)->ZZE_CDPESQ, "ZZD_ATIVO") <> 'I'

				_lAll := .T.

				_sQuery := " SELECT A1_COD, A1_LOJA FROM "+RetSqlName("SA1")+ " SA1 "
				_sQuery += " WHERE D_E_L_E_T_ =	'' "
				_sQuery += " AND A1_FILIAL = '"+xFilial("SA1")+"' "
				_sQuery += " AND A1_VEND  = '"+cVend+"' "

				If ! Empty( (ZZE)->ZZE_CODCLI ) // Filtro cliente
					_sQuery += " AND A1_COD = '"+(ZZE)->ZZE_CODCLI+"'"
					_sQuery += " AND A1_LOJA = '"+(ZZE)->ZZE_LOJCLI+"'"
					_lAll := .F.
				EndIf

				If ! Empty( (ZZE)->ZZE_GRPVEN ) // Filtro grupo
					_sQuery += " AND A1_GRPVEN = '"+(ZZE)->ZZE_GRPVEN+"'"
					_lAll := .F.
				EndIf
				If ! Empty( (ZZE)->ZZE_WTIPNE ) // Filtro Segmento
					_sQuery += " AND A1_WTIPNEG = '"+(ZZE)->ZZE_WTIPNE+"'"
					_lAll := .F.
				EndIf
				If ! Empty( (ZZE)->ZZE_KPOTEN ) // Filtro Potencial
					_sQuery += " AND A1_KNVPOTE IN "+FormatIN(AllTrim((ZZE)->ZZE_KPOTEN),";")+" "
					_lAll := .F.
				EndIf
				If ! Empty( (ZZE)->ZZE_CODECO ) // Filtro Grupo Econom
					_sQuery += " AND A1_CODECO = '"+(ZZE)->ZZE_CODECO+"'"
					_lAll := .F.
				EndIf
				If ! Empty( (ZZE)->ZZE_CODCAN ) // Filtro Canal
					_sQuery += " AND A1_CODCAN = '"+(ZZE)->ZZE_CODCAN+"'"
					_lAll := .F.
				EndIf
				If ! Empty( (ZZE)->ZZE_CANAL ) // Filtro Tipo Negocio
					_sQuery += " AND A1_CANAL = '"+(ZZE)->ZZE_CANAL+"'"
					_lAll := .F.
				EndIf

				//20150611 - teste para não considerar clientes que já tenhan respondido
				If ZZD->ZZD_REENVI <> '1' // se não for para reenviar, deve considerar os clientes que já responderam
					_sQuery += " AND NOT EXISTS ( SELECT * FROM "+RetSqlName("ZZJ")+" ZZJ WHERE ZZJ.D_E_L_E_T_ = '' "
					_sQuery += " 	 AND ZZJ_FILIAL = '"+xFilial("ZZJ")+"' "
					_sQuery += " 	 AND SUBSTRING(ZZJ_CODCLI, 1, 6)= A1_COD AND ZZJ_CDPESQ = '"+(ZZE)->ZZE_CDPESQ+"' ) "
				Endif
				_sQuery += " ORDER BY A1_COD "
				_aRet := U_Qry2Array(_sQuery)

				_nC := 1

				If _lAll  .and. AScan(_aPesq,(ZZE)->ZZE_CDPESQ,1) = 0
					AAdd(_aPesq, (ZZE)->ZZE_CDPESQ )
					aadd(aObj,JsonObject():new())
					aObj[Len(aObj)]['CodigoPesquisa']  :=(ZZE)->ZZE_CDPESQ
					aObj[Len(aObj)]['CodigoPergunta']  :=  Space(8)
					AAdd(_aLinha,(ZZE)->ZZE_CDPESQ + Space(8))
					lRet := .T.
				ElseIf Len(_aRet) > 0
					If AScan(_aLinha,(ZZE)->ZZE_CDPESQ+_aRet[_nC,1] + '01' , 1) = 0  .and. AScan(_aPesq,(ZZE)->ZZE_CDPESQ,1) = 0
						For _nC := 1 To Len(_aRet)
							aadd(aObj,JsonObject():new())
							aObj[Len(aObj)]['CodigoPesquisa']  :=	(ZZE)->ZZE_CDPESQ
							aObj[Len(aObj)]['CodigoCliente']  :=  '00'+_aRet[_nC,1]
							lRet := .T.
						Next
					EndIf
				EndIf

			EndIf

			(ZZE)->(DbSkip())
		EndDo
		(ZZE)->(DbCloseArea())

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

