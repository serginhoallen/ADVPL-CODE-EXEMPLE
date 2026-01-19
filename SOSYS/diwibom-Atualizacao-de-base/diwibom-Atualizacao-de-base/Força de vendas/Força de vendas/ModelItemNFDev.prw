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
// Objetivo..: API Busca de inforamções dos itens da devolução da Notas Fiscais           ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL ITENFDEV DESCRIPTION 'ITENS NF DEVOLVIDAS'
	//WSDATA CODNOTA AS STRING
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Consulta os Itens das Notas Fiscais  Devolvidas" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/ITENFDEV?CODVENDEDOR=014&DATAINI=01/06/2024&DATAFIM=10/06/2024"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE ITENFDEV
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local nQtdLitr := 0
	Local aObj     := {}
	//Local cCodDoc  := self:CODNOTA
	Local cCodVend := self:CODVENDEDOR
	Local cDataIni := self:DATAINI
	Local cDataFim := self:DATAFIM
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "ITENS NF DEVOLVIDAS"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta os Itens das Notas Fiscais  Devolvidas"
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

	If !Empty(cCodVend)

		cQuery+= " SELECT SD1.D1_COD, "
		cQuery+= "        SD1.D1_DOC, "
		cQuery+= "        SD1.D1_FORNECE, "
		cQuery+= "        SD1.D1_GRUPO, "
		cQuery+= "        SD1.D1_QUANT, "
		cQuery+= "            B1_DCONV, "
		cQuery+= "        SD1.D1_EMISSAO, "
		cQuery+= "        SD1.D1_VUNIT, "
		cQuery+= "        SD1.D1_DESC, "
		cQuery+= "        SD1.D1_QTSEGUM "
		cQuery+= "   FROM "+RetSQLName("SD1")+" SD1 "
		cQuery+= "  INNER JOIN "+RetSQLName("SB1")+" ON D1_COD = B1_COD  "
		cQuery+= "  INNER JOIN "+RetSQLName("SF1")+" ON D1_DOC = F1_DOC AND F1_LOJA = D1_LOJA  "
		cQuery+= "  INNER JOIN "+RetSQLName("SA1")+" A1 ON A1_COD = F1_FORNECE  "
		cQuery+= "  AND A1_VEND = '"+cCodVend+"'  "
		cQuery+= "  WHERE SD1.D_E_L_E_T_ = '' "
		cQuery+= "    AND SD1.D1_FILIAL  = '"+xFilial("SD1")+"' "
		If Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= "     AND D1_EMISSAO >= '20240101'"
		endif
		If !Empty(cDataIni)
			cQuery+= " AND D1_EMISSAO >='"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			cQuery+= " AND D1_EMISSAO <= '"+cDataFim+"'"
		endif
		cQuery+= "  AND SD1.D_E_L_E_T_=''"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodDoc)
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

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['NroNF']    :=  Alltrim((cAliasnew)->D1_DOC)   	          //NUMERO DA NOTA FISCAL
			aObj[Len(aObj)]['CodProd']  :=  alltrim((cAliasnew)->D1_COD) 	          //CODIGO DO PRODUTO
			aObj[Len(aObj)]['Qtde']     :=  STRZERO(((cAliasnew)->D1_QUANT)*100,13)   //QUANTIDADE
			aObj[Len(aObj)]['Preco']    :=  STRZERO(((cAliasnew)->D1_VUNIT)*100,7)    //PRECO DE VENDA
			aObj[Len(aObj)]['Desconto'] :=  STRZERO(((cAliasnew)->D1_DESC)*100,4)     //PERCENTUAL DE DESCONTO
			aObj[Len(aObj)]['CodCli']   :=  STRZERO(VAL((cAliasnew)->D1_FORNECE),8)   //CODIGO DO CLIENTE
			aObj[Len(aObj)]['DtEmis']   :=  Alltrim((cAliasnew)->D1_EMISSAO)           		 //DATA DE EMISSAO

			IF !EMPTY((cAliasnew)->B1_DCONV)
				nQtdLitr := nQtdLitr + ROUND((cAliasnew)->D1_QTSEGUM * (cAliasnew)->B1_DCONV,3)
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
