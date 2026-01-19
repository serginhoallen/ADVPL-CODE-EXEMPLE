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
// Objetivo..: API Busca de inforamções das Notas Fiscais                                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NFISCAL DESCRIPTION 'NOTAS FISCAIS'
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Consulta as Notas fiscais" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NFISCAL?CODVENDEDOR=01234567"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE NFISCAL
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	Local cDataIni := self:DATAINI
	Local cDataFim := self:DATAFIM
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NFISCAL"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta as Notas fiscais"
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
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	if valtype(self:DATAINI) == 'U'
		cDataIni := ""
	endif

	if valtype(self:DATAFIM) == 'U'
		cDataFim := ""
	endif

	if !Empty(cDataIni)
		cDataIni:=ctod(cDataIni)
		cDataIni:=dtos(cDataIni)
	endif

	if !Empty(cDataFim)
		cDataFim:=ctod(cDataFim)
		cDataFim:=dtos(cDataFim)
	endif

	If !Empty(cCodVen)

		cQuery+= " SELECT F2_CLIENTE,F2_DOC,F2_TIPO,D2_PEDIDO,F2_VALMERC ,F2_DESCCAB,F2_DESCONT,F2_EMISSAO,F2_SERIE, SUM(D2_TOTAL) AS TOTAL_D2_TOTAL, D2_DESC, D2_QTSEGUM ,F2_ICMSRET, A1_CGC "
		cQuery+= " FROM "+RetSQLName("SD2")+" AS D2 WITH (NOLOCK) "
		cQuery+= " INNER JOIN "+RetSQLName("SF2")+" AS F2 WITH (NOLOCK) ON F2_FILIAL = D2_FILIAL "
		cQuery+= "     AND F2_DOC = D2_DOC "
		cQuery+= "     AND F2_SERIE = D2_SERIE "
		cQuery+= "     AND F2_CLIENTE = D2_CLIENTE "
		cQuery+= "     AND F2_LOJA = D2_LOJA "
		cQuery+= "     AND F2.F2_SERIE = '0' "
		cQuery+= "     AND F2.R_E_C_D_E_L_ = 0 "
		cQuery+= " INNER JOIN "+RetSQLName("SA1")+" AS A1 WITH (NOLOCK) ON F2_CLIENTE = A1_COD "
		cQuery+= "     AND F2.F2_LOJA = A1.A1_LOJA   "
		cQuery+= " WHERE F2_VEND1 = '"+cCodVen+"'"
		If Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= "     AND F2_EMISSAO >= '20240101'"
		endif
		If !Empty(cDataIni)
			cQuery+= " AND F2_EMISSAO >= '"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			cQuery+= " AND F2_EMISSAO <='"+cDataFim+"'"
		endif
		cQuery+= "     AND D2.R_E_C_D_E_L_ = 0"
		cQuery+= " GROUP BY F2_CLIENTE,F2_DOC,F2_TIPO,D2_PEDIDO,F2_VALMERC ,F2_DESCCAB,F2_DESCONT,F2_EMISSAO,F2_SERIE,D2_DESC,D2_QTSEGUM,F2_ICMSRET,A1_CGC"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//if !Empty(cDataIni) .AND. Empty(cDataFim)
		//	oExec:SetString(2,cDataIni)
		//endif
		//if !Empty(cDataFim) .AND. Empty(cDataIni)
		//	oExec:SetString(2,cDataFim)
		//endif
		//if !Empty(cDataIni).AND. !Empty(cDataFim)
		//	oExec:SetString(2,cDataIni)
		//	oExec:SetString(3,cDataFim)
		//endif
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto

			aObj[Len(aObj)]['CodCli']     := Alltrim((cAliasnew)->F2_CLIENTE)
			aObj[Len(aObj)]['NroNF']      := Alltrim((cAliasnew)->F2_DOC)
			aObj[Len(aObj)]['NroPed']     := Alltrim((cAliasnew)->D2_PEDIDO)
			aObj[Len(aObj)]['Dtemis']     := Alltrim((cAliasnew)->F2_EMISSAO)
			aObj[Len(aObj)]['OrdComp']    := "000000000000000"
			aObj[Len(aObj)]['Oper']       := (cAliasnew)->F2_TIPO
			aObj[Len(aObj)]['TotNF']     := cValToChar((cAliasnew)->TOTAL_D2_TOTAL)
			aObj[Len(aObj)]['TotDesc']   := STRZERO(((cAliasnew)->F2_DESCONT)*100,9)
			aObj[Len(aObj)]['TotInd']    := STRZERO(((cAliasnew)->F2_DESCCAB)*100,9)
			aObj[Len(aObj)]['TotProd']   := STRZERO(((cAliasnew)->F2_VALMERC)*100,13)
			aObj[Len(aObj)]['TotProd']   := cValToChar((cAliasnew)->TOTAL_D2_TOTAL)
			aObj[Len(aObj)]['TotSubs']   := cValToChar((cAliasnew)->F2_ICMSRET)
			aObj[Len(aObj)]['Litra']      := STRZERO(((cAliasnew)->D2_QTSEGUM)*100,9)
			aObj[Len(aObj)]['FatCPF']    := Iif(ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasnew)->F2_CLIENTE+"01","A1_PESSOA"))=="F","S","N")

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



