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
// Objetivo..: API Busca de inforamções das Notas Fiscais Devolvidas                      ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NFDEV DESCRIPTION 'ITENS NF DEVOLVIDAS'
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Consulta as Notas Fiscais  Devolvidas" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NFDEV?CODVENDEDOR=0123456789"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE NFDEV

	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local nQtdLitr := 0
	Local aObj     := {}
	Local cAliasNew  := GetNextAlias()
	Local cQuery   := ""
	Local cCodVen  := self:CODVENDEDOR
	Local cDataIni := self:DATAINI
	Local cDataFim := self:DATAFIM
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NFDEV"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta as Notas Fiscais  Devolvidas"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""
	Private cNota    := ""
	Private nLitragem := 0

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(cCodVen) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVen)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR vazio')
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

		cQuery += " SELECT F1_FORNECE,F1_DOC,F1_TIPO,F1_LOJA,D1_LOJA ,D1_PEDIDO,F1_VALMERC , F1_VALBRUT,F1_DESCONT,F1_EMISSAO,F1_SERIE, SUM(D1_TOTAL) AS TOTAL_D1_TOTAL, D1_DESC, D1_QTSEGUM ,F1_ICMSRET, A1_CGC "
		cQuery += " FROM "+RetSQLName("SD1")+" AS D1 WITH (NOLOCK) "
		cQuery += " INNER JOIN "+RetSQLName("SF1")+" AS F1 WITH (NOLOCK) ON F1_FILIAL = D1_FILIAL "
		cQuery += "     AND F1.F1_DOC = D1.D1_DOC "
		cQuery += "     AND F1.F1_SERIE = D1.D1_SERIE  "
		cQuery += "     AND F1.F1_FORNECE = D1.D1_FORNECE "
		cQuery += "     AND F1.F1_LOJA = D1.D1_LOJA "
		cQuery += "     AND F1.F1_SERIE = '0' "
		cQuery += " 	AND F1.F1_TIPO = 'D' "
		cQuery += "     AND F1.R_E_C_D_E_L_ = 0 "
		cQuery += " INNER JOIN "+RetSQLName("SA1")+" AS A1 WITH (NOLOCK) ON F1_FORNECE = A1_COD "
		cQuery += "     AND F1.F1_LOJA = A1.A1_LOJA   "
		cQuery += " 	AND A1.A1_VEND = '"+cCodVen+"'"
		If Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= " WHERE F1_EMISSAO >= '20240101'"
		endif
		if !Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= " WHERE F1_EMISSAO >= '"+cDataIni+"'"
		endif
		if !Empty(cDataFim) .AND. Empty(cDataIni)
			cQuery+= " WHERE F1_EMISSAO <= '"+cDataFim+"'"
		endif
		if !Empty(cDataIni).AND. !Empty(cDataFim)
			cQuery+= " WHERE F1_EMISSAO   >= '"+cDataIni+"'"
			cQuery+= " AND   F1_EMISSAO   <= '"+cDataFim+"'"
		endif
	endif

	cQuery += " GROUP BY F1_FORNECE,F1_DOC,F1_TIPO,F1_LOJA,D1_LOJA ,D1_PEDIDO,F1_VALMERC , F1_VALBRUT,F1_DESCONT,F1_EMISSAO,F1_SERIE, D1_DESC, D1_QTSEGUM ,F1_ICMSRET, A1_CGC "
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

		cNota := Alltrim((cAliasnew)->F1_DOC)

		nQtdLitr := searchlitr(cNota)

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['CodCli']  := STRZERO(VAL((cAliasnew)->F1_FORNECE),8)   //CODIGO DO CLIENTE
		aObj[Len(aObj)]['NroNF']   := Alltrim((cAliasnew)->F1_DOC)     	     //NUMERO DA NOTA FISCAL
		aObj[Len(aObj)]['NumPed'] := "000000"                                  //PEDIDO DO PDA
		aObj[Len(aObj)]['DtEmis']  := Alltrim((cAliasnew)->F1_EMISSAO)                   //DATA DE EMISSAO
		aObj[Len(aObj)]['NOC']     := "000000000000000"                         //NUMERO DA ORDEM DE COMPRA DO CLIENTE
		aObj[Len(aObj)]['TipoNF']  := "1"                                       //TIPO DA OPERACAO (1=VENDA,2=BONIFICACAO)
		aObj[Len(aObj)]['TotNF']   := STRZERO(((cAliasnew)->F1_VALBRUT)*100,13) //TOTAL DA NOTA
		aObj[Len(aObj)]['TotDesc'] := STRZERO(((cAliasnew)->F1_DESCONT)*100,9)  //TOTAL DE DESCONTOS
		aObj[Len(aObj)]['TotInd']  := "000000000"                               //TOTAL DE INDENIZACOES
		aObj[Len(aObj)]['TotProd'] := STRZERO(((cAliasnew)->F1_VALMERC)*100,13) //TOTAL DOS PRODUTOS
		aObj[Len(aObj)]['Subst']   := "000000000"                               //TOTAL SUBSTITUICAO TRIBUTARIA
		aObj[Len(aObj)]['Obs']     := ""                               //OBSERVACOES COM MOTIVO DA DEVOLUCAO    		 //DATA DE EMISSAO

		If !Empty(nQtdLitr)
			nQtdLitr := nQtdLitr + ROUND((cAliasnew)->D1_QTSEGUM * nQtdLitr,3)
		ELSE
			nQtdLitr := nQtdLitr + (cAliasnew)->D1_QTSEGUM
		EndIf
		aObj[Len(aObj)]['Litrg']    :=  nQtdLitr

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



Return .T.


static Function searchlitr(cDoc)

	Local _sQry       := ""
	Local cAliasTop   := GetNextAlias()
	Local nLitragem := 0 // Retorno da função
	// Não precisa passar o cDoc pra uma variável de scopo interno
	// (antes tu recebe nessa função o cNota e passava pro cDoc, agora tu mantém usando a variável que tu 'nomeou' pra receber)
	_sQry += " SELECT D1_DOC, SUM(B1_DCONV) AS TOTAL_B1_DCONV "
	_sQry += " FROM "+RetSQLName("SD1")+"  D1 "
	_sQry += " INNER JOIN "+RetSQLName("SB1")+" ON D1_COD = B1_COD "
	_sQry += " WHERE D1_DOC = '"+cDoc+"'"
	_sQry += " AND D1.D_E_L_E_T_ = '' " // adicionei o delet aqui
	_sQry += " GROUP BY D1_DOC "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQry),cAliasTop,.T.,.T.)
	//oExec := FWExecStatement():New(_sQry)
	//oExec:SetString(1,cDoc)
	//cAliasTop:=oExec:OpenAlias()

	nLitragem := (cAliasTop)->TOTAL_B1_DCONV

	(cAliasTop)->(DbCloseArea()) // Não me esquece de fechar os alias de query que tu abrir!!!!

Return nLitragem
