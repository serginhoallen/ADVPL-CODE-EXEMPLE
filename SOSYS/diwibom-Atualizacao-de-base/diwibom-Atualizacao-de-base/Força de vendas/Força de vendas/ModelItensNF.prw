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
// Objetivo..: API Busca de inforamções dos itens da  Notas Fiscais                       ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL ITENF DESCRIPTION 'ITENS NF'
	//WSDATA CODNOTA AS STRING
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Consulta as Notas fiscais" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/ITENF?CODVENDEDOR=014&DATAINI=01/06/2024&DATAFIM=10/06/2024"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE ITENF
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	//Local cCodDoc  := self:CODNOTA
	Local cCodVend  := self:CODVENDEDOR
	Local cDataIni := self:DATAINI
	Local cDataFim := self:DATAFIM
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "ITENF"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta as ITENS Notas fiscais"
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

		cQuery+= "SELECT D2_DOC,D2_COD,D2_QUANT,D2_PRCVEN,D2_DESC,F2_CLIENT,D2_EMISSAO,A1_LITRAG5,B1_GRUPO "
		cQuery+= "  FROM "+RetSQLName("SD2")+" D2	 "
		cQuery+= " INNER JOIN "+RetSQLName("SA1")+" A1 with (nolock) ON D2_CLIENTE = A1_COD "
		cQuery+= "  AND  D2_LOJA = A1_LOJA "
		cQuery+= "  AND  A1.R_E_C_D_E_L_=0 "
		cQuery+= " INNER JOIN "+RetSQLName("SF2")+" F2 with (nolock) ON D2_DOC = F2_DOC "
		cQuery+= "  AND F2.R_E_C_D_E_L_=0 "
		cQuery+= " INNER JOIN "+RetSQLName("SB1")+" B1 with (nolock) ON D2_COD = B1_COD "
		cQuery+= "   AND B1.R_E_C_D_E_L_=0 "
		cQuery+= " WHERE F2_VEND1 = '"+cCodVend+"'"
		If Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= "     AND F2_EMISSAO >= '20240101'"
		endif
		If !Empty(cDataIni)
			cQuery+= " AND F2_EMISSAO >= '"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			cQuery+= " AND F2_EMISSAO <='"+cDataFim+"'"
		endif
		cQuery+= "  AND D2.D_E_L_E_T_=''"
		cQuery+= " ORDER BY D2_DOC,D2_COD,D2_QUANT,D2_PRCVEN,D2_DESC,F2_CLIENT,D2_EMISSAO,A1_LITRAG5,B1_GRUPO "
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

			aObj[Len(aObj)]['NroNF']   := Alltrim((cAliasnew)->D2_DOC)
			aObj[Len(aObj)]['CodIte']  := Alltrim((cAliasnew)->D2_COD)
			aObj[Len(aObj)]['CodGru']  := Alltrim((cAliasnew)->B1_GRUPO)
			aObj[Len(aObj)]['Qtde']    := Alltrim((cAliasnew)->D2_QUANT)
			aObj[Len(aObj)]['Preco']   := Alltrim((cAliasnew)->D2_PRCVEN)
			aObj[Len(aObj)]['PercDesc']:= Alltrim((cAliasnew)->D2_DESC)
			aObj[Len(aObj)]['Litra']   := Alltrim((cAliasnew)->A1_LITRAG5)
			aObj[Len(aObj)]['CodCli']  := Alltrim((cAliasnew)->F2_CLIENT)
			aObj[Len(aObj)]['Data']    := Alltrim((cAliasnew)->D2_EMISSAO)
			//aObj[Len(aObj)]['NFSI_Estoque'] Quantidade em estoque no dia da venda?????????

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
