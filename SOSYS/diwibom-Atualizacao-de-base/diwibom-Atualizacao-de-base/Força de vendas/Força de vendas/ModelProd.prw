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
//Autor.....: Sérgio Simões   - Sosys Business Insight                                   ##
//Data......: 12/04/2024                                                                 ##
//Objetivo..: API Busca de inforamções do Produto                                          ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CPRODUTO DESCRIPTION 'Produto'
	WSDATA CODVENDEDOR AS STRINGS
	WSMETHOD GET DESCRIPTION "Consulta Grupo de Produto" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CPRODUTO?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CPRODUTO
	Local jGetJson  := JsonObject():new() // Inicia o objeto json
	Local cQuery    := ""
	Local aObj      := {}
	Local cCodvend  := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CPRODUTO"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta Grupo de Produto"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json

	if ValType(cCodvend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodvend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodvend)

		cQuery += " SELECT B1.B1_COD, B1.B1_DESC, B1.B1_UM, B1.B1_ATIVO, B1.B1_GRUPO, B1.B1_QE, B1.B1_SUBGPO, B1.B1_DCONV, B1.B1_CODBAR,B2.B2_QATU "
		cQuery += "  FROM " + RetSqlName("SD2") + " D2 (nolock) "
		cQuery += " INNER JOIN "+ RetSqlName("SB1") + " B1 (nolock) ON "
		cQuery += "  D2.D2_COD = B1.B1_COD "
		cQuery += "  AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
		cQuery += "  AND B1.D_E_L_E_T_ = '' "
		cQuery += " INNER JOIN SB2010 B2 (nolock) "
		cQuery += "  ON B1.B1_COD = B2.B2_COD "
		cQuery += " INNER JOIN "+ RetSqlName("SA1") + " A1 (nolock) "
		cQuery += "  ON D2.D2_CLIENTE = A1.A1_COD"
		cQuery += "  AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
		cQuery += "  AND A1.D_E_L_E_T_ = ''"
		cQuery += " INNER JOIN "+  RetSqlName("SF2") + " F2 (nolock) "
		cQuery += "  ON F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
		cQuery += "  AND F2.F2_VEND1 = '"+cCodvend+"'"
		cQuery += "  AND D2.D2_CLIENTE = F2.F2_CLIENTE "
		cQuery += "  AND D2.D2_LOJA = F2.F2_LOJA "
		cQuery += "  AND D2.D2_DOC = F2.F2_DOC "
		cQuery += "  AND D2.D2_SERIE = F2.F2_SERIE "
		cQuery += " WHERE D2.D_E_L_E_T_ = '' "
		cQuery += "  AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
		cQuery += "  AND D2.D2_EMISSAO >= '20231125'"
		cQuery += " GROUP BY B1.B1_COD, B1.B1_DESC, B1.B1_UM, B1.B1_ATIVO, B1.B1_GRUPO, B1.B1_QE, B1.B1_SUBGPO, B1.B1_DCONV, B1.B1_CODBAR, B2.B2_QATU "
		cQuery += " ORDER BY B1.B1_COD, B1.B1_DESC, B1.B1_UM, B1.B1_ATIVO, B1.B1_GRUPO, B1.B1_QE, B1.B1_SUBGPO, B1.B1_DCONV, B1.B1_CODBAR, B2.B2_QATU "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto

			aObj[Len(aObj)]['Codigo']    := Alltrim((cAliasnew)->B1_COD)
			aObj[Len(aObj)]['Descricao'] := Alltrim((cAliasnew)->B1_DESC)
			aObj[Len(aObj)]['Unidade']   := Alltrim((cAliasnew)->B1_UM)
			aObj[Len(aObj)]['CodGrupo']  := StrZero(Val((cAliasnew)->B1_GRUPO),4)
			aObj[Len(aObj)]['SubGrupo']  := StrZero(Val((cAliasnew)->B1_SUBGPO),2)
			aObj[Len(aObj)]['Embalagem'] := StrZero((cAliasnew)->B1_QE,3)
			aObj[Len(aObj)]['QtdEst']    := Alltrim((cAliasnew)->B2_QATU)
			aObj[Len(aObj)]['Litragem']  := StrZero((cAliasnew)->B1_DCONV * 100 , 14)
			aObj[Len(aObj)]['AtivoInativo'] := IIF((cAliasnew)->B1_ATIVO=="S","A","I")
			aObj[Len(aObj)]['CodigoBarras'] := Alltrim((cAliasnew)->B1_CODBAR) //B1_CODBAR

			lRet := .T.
			
			(cAliasnew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())

		jGetJson:set(aObj)

		jGetJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := cCodvend
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		else
			cStatus :=  "1"
			cId := cCodvend
			cObs:= "Json vazio"
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		endif

		self:SetResponse(jGetJson)

	Endif

Return .T.
