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
// Objetivo..: API Busca de inforamções das Metas de venda por Produto                    ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL METVENPROD DESCRIPTION 'META VENDA PRODUTO'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Metas de venda por Produto" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/METVENPROD?CODVENDEDOR=012345"// Devolver se um modelo de vinho já existe na tabela SA1

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE METVENPROD
	Local oJson := JsonObject():new() // Inicia o objeto json
	Local cCodVend := self:CODVENDEDOR
//Local cEdit11  := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
	Local _sQuery  := ""
	Local cTmpAlias:= GetNextAlias()
	Local aObj     := {}
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "METVENPROD"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Metas de venda por Produto"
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

	If !Empty(cCodVend)   //Se o vendedor não tiver vazio

		_sQuery := ""
		_sQuery := "SELECT SZM.ZM_VEND, "
		_sQuery += "       SZM.ZM_ANOMES, "
		_sQuery += "       SZM.ZM_COD, "
		_sQuery += "       SZM.ZM_ESTCXS, "
		_sQuery += "       SZM.ZM_ATICXS "
		_sQuery += "  FROM "+RetSqlName("SZM")+" SZM,"
		_sQuery += "       "+RetSqlName("SB1")+" SB1 "
		_sQuery += " WHERE SZM.ZM_FILIAL  = '"+xFilial("SZM")+"' "
		_sQuery += "   AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
		_sQuery += "   AND SZM.ZM_VEND    = '"+cCodVend+"'"
		_sQuery += "   AND SB1.B1_COD     = SZM.ZM_COD "
		//_sQuery += "   AND SZM.ZM_ANOMES  = '"+STRTRAN(cEdit11,"/","")+"' "
		_sQuery += "   AND SZM.D_E_L_E_T_ = '' "
		_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
		_sQuery += " ORDER BY SZM.ZM_VEND "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQuery),cTmpAlias,.T.,.T.)

		if (cTmpAlias)->(!EOF())
			Do While (cTmpAlias)->(!EOF())

				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['AnoMes']    := alltrim((cTmpAlias)->ZM_ANOMES)
				aObj[Len(aObj)]['Produto']   := alltrim((cTmpAlias)->ZM_COD)
				aObj[Len(aObj)]['Meta']      := STRZERO((cTmpAlias)->ZM_ESTCXS, 13)
				aObj[Len(aObj)]['Atingido']  := STRZERO((cTmpAlias)->ZM_ATICXS, 13)

				lRet := .T.

				(cTmpAlias)->(dbskip())

			Enddo
		else

			aObj[Len(aObj)]['AnoMes']    := DTOS(Date())
			aObj[Len(aObj)]['Produto']   := "Não possui produtos para meta" 
			aObj[Len(aObj)]['Meta']      := "0"
			aObj[Len(aObj)]['Atingido']  := "0"

			lRet := .T.

		endif
		(cTmpAlias)->(DbCloseArea())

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
