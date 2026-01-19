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
// Objetivo..: API Busca de inforamções da Lista de Preço                                 ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL LISTPRICE DESCRIPTION 'LISTA DE PREÇO'
	WSDATA CODVENDEDOR  AS STRING
	WSDATA LISTPROD AS STRING
	WSMETHOD GET DESCRIPTION "Consulta a Lista de Preço" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/listprice?CODVENDEDOR=012&LISTPROD=123"// Devolver se um modelo de vinho já existe na tabela SA1

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR , LISTPROD WSSERVICE LISTPRICE
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cTab     := self:LISTPROD
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "LISTPRICE"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta a Lista de Preço"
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

	if ValType(self:LISTPROD) == 'U'
		cTab := ""
	endif

	If !Empty(cVend)   //Se o vendedor não tiver vazio

		cQuery+= "SELECT DISTINCT DA1.DA1_CODTAB, DA1.DA1_CODPRO, DA1.DA1_PRCVEN, B1.B1_DESC, B1.B1_UM, B1.B1_ATIVO, B1.B1_GRUPO, B1.B1_QE, A1.A1_VEND "
		cQuery+= " FROM "+RetSQLName("DA1")+" DA1 "
		cQuery+= " INNER JOIN DA0010 AS DA0 WITH (NOLOCK) "
		cQuery+= "  ON   DA0.DA0_CODTAB = DA1.DA1_CODTAB  "
		cQuery+= "  AND  DA0.DA0_CODTAB = DA1.DA1_CODTAB "
		cQuery+= "  AND  DA0.DA0_ATIVO = '1'   "
		cQuery+= "  AND  DA0.DA0_FILIAL = '  ' "
		cQuery+= "  AND  DA0.R_E_C_D_E_L_=0    "
		cQuery+= " INNER JOIN "+RetSQLName("SB1")+" AS B1 WITH (NOLOCK) "
		cQuery+= "  ON DA1.DA1_CODPRO = B1.B1_COD "
		cQuery+= "  AND DA1.DA1_FILIAL = '  ' "
		cQuery+= "  AND DA1.DA1_CODPRO = B1.B1_COD "
		cQuery+= "  AND B1.B1_FILIAL  = '  ' "
		cQuery+= "  AND B1.R_E_C_D_E_L_=0 "
		cQuery+= "  AND B1.B1_ATIVO   <> 'N' "
		cQuery+= "  AND B1.B1_MSBLQL <> '1'  "
		cQuery+= "  AND B1.B1_GRUPO    < '10'"
		cQuery+= " LEFT JOIN "+RetSQLName("SA1")+" AS A1  WITH (NOLOCK) "
		cQuery+= "  ON A1.A1_TABELA = DA1.DA1_CODTAB "
		cQuery+= " WHERE  DA1.R_E_C_D_E_L_=0 "
		cQuery+= "  AND A1.A1_VEND   = '"+cVend+"'"
		cQuery+= "  AND A1.R_E_C_D_E_L_=0 "
		cQuery+= "  AND A1_MSBLQL <> '1' "

		if !Empty(cTab)
			cQuery+="AND   DA1.DA1_CODTAB = '"+cTab+"'"
		endif
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cVend)
		//if !Empty(cTab)
		//	oExec:SetString(2,cTab)
		//endif
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodLis']         := Alltrim((cAliasnew)->DA1_CODTAB)
			aObj[Len(aObj)]['CodProd']        := Alltrim((cAliasnew)->DA1_CODPRO)
			aObj[Len(aObj)]['Preco']          := cValToChar((cAliasnew)->DA1_PRCVEN)
			aObj[Len(aObj)]['VlrBaseSubst']   := STRZERO(0 * 100 , 7)

			lRet := .T.

			(cAliasnew)->(dbskip())

		enddo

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

	Endif

Return .T.

