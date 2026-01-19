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
// Objetivo..: API Busca de inforamções da Bonificacao por quantidade                     ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL BONFQUANT DESCRIPTION 'BONIFICAÇÃO POR QUANTIDADE'
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Bonificacao por quantidade" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/BONFQUANT?CODVENDEDOR=012&DATAINI=01/06/2024&DATAFIM=30/06/2024"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE BONFQUANT
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local _sQuery      := ""
	Local aObj        := {}
	Local aBonPagas   := {}
	Local nx          := 0
	Local oExec
	Local oOpen
	Local cVend       := self:CODVENDEDOR
	Local cDataIni    := self:DATAINI
	Local cDataFim    := self:DATAFIM
	Local cAliasNew   := GetNextAlias()
	Local cAliasTop   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "BONFQUANT"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Bonificacao por quantidade"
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
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	if !empty(cDataIni)
		cDataIni := CTOD(cDataIni)
		cDataIni := DTOS(cDataIni)
	endif
	if !empty(cDataFim)
		cDataFim := CTOD(cDataFim)
		cDataFim := DTOS(cDataFim)
	endif


	_sQuery += " SELECT DISTINCT SZI.*, "
	_sQuery += " SZI.R_E_C_N_O_ "
	_sQuery += " FROM " +RETSQLNAME("SZI")+ " SZI  "
	_sQuery += " INNER JOIN  " +RETSQLNAME("SZR")+ " SZR ON ZR_CONTRAT  = ZI_CONTRAT AND ZR_SITUA = '1' "
	_sQuery += " WHERE SZI.D_E_L_E_T_ = '' "
	If Empty(cDataIni) .AND. Empty(cDataFim)
		_sQuery += " AND SZI.ZI_DTINI >= '20240101'"
	endif
	If !Empty(cDataIni)
		_sQuery += " AND SZI.ZI_DTINI >= '"+cDataIni+"'"
	endif
	If !Empty(cDataFim)
		_sQuery += " AND SZI.ZI_DTFIM <= '"+cDataFim+"'"
	endif
	_sQuery += " ORDER BY SZI.ZI_CODIGO "

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQuery),cAliasnew,.T.,.T.)

	Do While (cAliasnew)->(!EOF())


		//Verifica os produtos a serem vendidos
		_sQuery := " "
		_sQuery += " select ZI_CODIGO, ZI_GRPVEN, A1_GRPVEN, A1_COD, A1_NOME, ZI_GRUPO, ZI_SUBGRP, ZI_PRODVEN, ZI_OBRIGA,  "
		_sQuery += " ZI_QTVEN, ZI_GRPBON, ZI_SGRPBON,ZI_CODPRO , ZI_QTBON , SZI.ZI_MULTIPL, ZI_DTINI, ZI_DTFIM, "
		_sQuery += " SB1_2.B1_COD as IT_BONIF , SB1_2.B1_GRUPO as GRUPOBONIF,  SB1_2.B1_SUBGPO as SUBGRBONIF, ZI_VLMIN,  "
		_sQuery += " SZI.ZI_CLIESP ,"
		_sQuery += " SZI.ZI_PVENESP ,"
		_sQuery += " SZI.ZI_PBONESP, "
		_sQuery += " SZI.ZI_PEDATU, "
		_sQuery += " SZI.ZI_QTDMIX, SZI.ZI_QTDLAN, SZI.ZI_QTDFLEX, ZI_DULTCOM  "
		_sQuery += " from " +RetSqlName("SZI")+ " SZI , " +RetSqlName("SA1")+ " SA1, "+RetSqlName("SB1")+ " SB1_2"
		_sQuery += " where SZI.D_E_L_E_T_ = ' '"
		_sQuery += " AND A1_VEND ='"+cVend+"'"
		If Empty(cDataIni) .AND. Empty(cDataFim)
			_sQuery += " AND SZI.ZI_DTINI >= '20240101'"
		endif
		If !Empty(cDataIni)
			_sQuery += " AND SZI.ZI_DTINI >= '"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			_sQuery += " AND SZI.ZI_DTFIM <= '"+cDataFim+"'"
		endif
		_sQuery += " and SA1.D_E_L_E_T_ = ' '"
		_sQuery += " and SB1_2.D_E_L_E_T_ = ' '"// SB1_2 - produto bonificad

		if Alltrim((cAliasNew)->ZI_GRPVEN ) != ""
			_sQuery += " and SA1.A1_GRPVEN = '"+(cAliasNew)->ZI_GRPVEN +"'"
		Endif
		if Alltrim( (cAliasNew)->ZI_CODCLI ) != ""
			_sQuery += " and SA1.A1_COD = '"+(cAliasNew)->ZI_CODCLI+"'"
			_sQuery += " and SA1.A1_LOJA = '"+(cAliasNew)->ZI_LJCLI+"'"
		Endif
		if Alltrim( (cAliasNew)->ZI_SEGUIM ) != ""
			_sQuery += " and SA1.A1_WTIPNEG = '"+(cAliasNew)->ZI_SEGUIM+"'"
		Endif
		if Alltrim( (cAliasNew)->ZI_TPNEGOC ) != ""
			_sQuery += " and SA1.A1_CANAL = '"+(cAliasNew)->ZI_TPNEGOC+"'"
		Endif
		if Alltrim( (cAliasNew)->ZI_POTENCI ) != ""
			_sQuery += " and SA1.A1_KNVPOTE IN "+FormatIN(alltrim((cAliasNew)->ZI_POTENCI),";")+" "
		Endif
		if Alltrim( (cAliasNew)->ZI_GRPECO ) != ""
			_sQuery += " and SA1.A1_CODECO = '"+(cAliasNew)->ZI_GRPECO +"'"
		Endif
		if Alltrim( (cAliasNew)->ZI_CANAL ) != ""
			//20221222 - _sQuery += " and SA1.A1_CODCAN = '"+(cAliasNew)->ZI_CANAL +"'"

			// DWT Luciano Souza 20230112
			_sQuery += " and SA1.A1_CODCAN IN " + FormatIN( alltrim((cAliasNew)->ZI_CANAL), ";" ) + " "
		Endif
		if Alltrim( (cAliasNew)->ZI_WCLASVI ) != ""
			_sQuery += " and SA1.A1_WCLASVI = '"+(cAliasNew)->ZI_WCLASVI +"'"
		Endif
		if Alltrim( (cAliasNew)->ZI_CLIESP ) != ""
			_sQuery += " and SA1.A1_COD IN "+FormatIN(alltrim((cAliasNew)->ZI_CLIESP),";")+" "
		Endif

		//20171005 - filtra clientes por quantidade de dias sem compra
		if  (cAliasNew)->ZI_DULTCOM   > 0
			_sQuery += " and SA1.A1_ULTCOM <= '"+ DTOS((STOD((cAliasNew)->ZI_DTINI) - (cAliasNew)->ZI_DULTCOM ))  + "'"
		Endif

		//20160721 -- verificar se o cliente já possue uma bonificaçao paga neste periodo. Não manda mais neste caso
		If Len(aBonPagas) > 0
			cBonPagas := ""
			For nx:=1 to len(aBonPagas)
				IF aBonPagas[nx][2] == StrZero(VAL((cAliasNew)->ZI_CODIGO),08) //se for o mesmo código, desconsidera
					cBonPagas += aBonPagas[nx][1] + IIF(nx == Len(aBonPagas),"",";")
				Endif
			Next

			_sQuery += " AND SA1.A1_COD NOT IN "+formatIN(cBonPagas,";")+" "
		Endif


		//filtro nos produtos bonificados
		If Alltrim( (cAliasNew)->ZI_CODPRO ) != ""
			_sQuery += " AND SB1_2.B1_COD = '"+(cAliasNew)->ZI_CODPRO +"'"
		Endif

		If Alltrim( (cAliasNew)->ZI_SGRPBON ) != ""
			_sQuery += " AND SB1_2.B1_SUBGPO = '"+(cAliasNew)->ZI_SGRPBON+"'"
		Endif

		If Alltrim( (cAliasNew)->ZI_GRPBON ) != ""
			_sQuery += " AND SB1_2.B1_GRUPO = '"+(cAliasNew)->ZI_GRPBON+"'"
		Endif

		If Alltrim( (cAliasNew)->ZI_PBONESP ) != ""
			_sQuery += " AND SB1_2.B1_COD IN "+formatIN(alltrim((cAliasNew)->ZI_PBONESP),";")+" "
		Endif

		_sQuery += " and SB1_2.B1_MSBLQL <> '1'
		_sQuery += " and SZI.R_E_C_N_O_ = "+CVALTOCHAR((cAliasNew)->R_E_C_N_O_)
		_sQuery += " order by ZI_CODIGO ,A1_COD, IT_BONIF"

		cAliasTop := GetNextAlias()

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cAliasTop,.F.,.T.)

		DbSelectArea((cAliasTop))

		Do While (cAliasTop)->(!EOF()) // produtos a serem bonificadosadmin

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Grupo']        := Alltrim((cAliasTop)->GRUPOBONIF)
			aObj[Len(aObj)]['QtdaVenda']    := StrZero((cAliasTop)->ZI_QTVEN * 100 , 14)
			aObj[Len(aObj)]['QtdaBonif']    := StrZero((cAliasTop)->ZI_QTBON * 100 , 14)
			aObj[Len(aObj)]['CodBonificado']:= Alltrim((cAliasTop)->IT_BONIF)
			aObj[Len(aObj)]['SubGrupo']     := Alltrim(SUBSTR((cAliasTop)->ZI_SUBGRP,1,2))
			aObj[Len(aObj)]['Obrigatoria']  := Alltrim((cAliasTop)->ZI_OBRIGA)
			aObj[Len(aObj)]['Multiplo']     := StrZero((cAliasTop)->ZI_MULTIPL * 100,4)
			aObj[Len(aObj)]['CodCli']       := StrZero(VAL((cAliasTop)->A1_COD),8)
			aObj[Len(aObj)]['ValIni']       := Alltrim((cAliasTop)->ZI_DTINI)
			aObj[Len(aObj)]['ValFim']       := Alltrim((cAliasTop)->ZI_DTFIM)
			aObj[Len(aObj)]['CodProd']      := Alltrim((cAliasTop)->IT_BONIF)
			aObj[Len(aObj)]['Id']           := StrZero(VAL((cAliasTop)->ZI_CODIGO),8)
			aObj[Len(aObj)]['VlrMin']       := StrZero((cAliasTop)->ZI_VLMIN * 100,14)
			aObj[Len(aObj)]['SoPedido']     := IIF(Empty((cAliasTop)->ZI_PEDATU),"N",(cAliasTop)->ZI_PEDATU)

			lRet := .T.

			(cAliasTop)->(dbskip())

		enddo

		(cAliasnew)->(dbskip())

	enddo

	(cAliasnew)->(dbclosearea())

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

Return .T.
