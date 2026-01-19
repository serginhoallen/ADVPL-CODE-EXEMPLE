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
//Autor.....: Sérgio Simões - Sosys Business Insight                                     ##
//Data......: 12/04/2024                                                                 ##
//Objetivo..: API Busca de inforamções Indenizações PRODUTO                              ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL INDPROD DESCRIPTION 'Indenizações PRODUTO'
	WSDATA CODVENDEDOR AS STRINGS
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Indenizações PRODUTO" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/INDPROD?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE INDPROD
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cDataIni := self:DATAINI
	Local cDataFim := self:DATAFIM
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "INDPROD"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Indenizações PRODUTO"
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

	If !Empty(cCodVend)
		cQuery  += "SELECT SZB.ZB_CLIENTE, "
		cQuery  += "       SZB.ZB_LOJA, "
		cQuery  += "       SZB.ZB_CODIGO, "
		cQuery  += "       SZB.ZB_DATA, "
		cQuery  += "       SA1.A1_VEND, "
		cQuery  += "       SZC.ZC_PRODUTO, "
		cQuery  += "       SZC.ZC_QUANT, "
		cQuery  += "       SZC.ZC_TOTAL, "
		cQuery  += "       SZC.ZC_VLRUNI, SZC.ZC_SBMOTIN ,SZC.ZC_MOTIND "
		cQuery  += "  FROM "+RetSqlName("SZB")+" SZB, "
		cQuery  += "       "+RetSqlName("SZC")+" SZC, "
		cQuery  += "       "+RetSqlName("SZ4")+" SZ4, "
		cQuery  += "       "+RetSqlName("SA1")+" SA1 "
		cQuery  += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
		cQuery  += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
		cQuery  += "   AND SZC.ZC_CODIGO    = SZB.ZB_CODIGO "
		cQuery  += "   AND SA1.A1_VEND    = '"+cCodVend+"'"
		cQuery  += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
		cQuery  += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
		cQuery  += "   AND SZC.ZC_FILIAL  = '"+xfilial("SZC")+"' "
		cQuery  += "   AND SZ4.Z4_FILIAL  = '"+xfilial("SZ4")+"' "
		cQuery  += "   AND SZB.D_E_L_E_T_ = '' "
		cQuery  += "   AND SA1.D_E_L_E_T_ = '' "
		cQuery  += "   AND SZC.D_E_L_E_T_ = '' "
		cQuery  += "   AND SZ4.D_E_L_E_T_ = '' "
		cQuery  += "   AND SZB.ZB_SITUA  <= '12' "// em aberto ou pagas.
		If Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= "     AND SZB.ZB_DATA >= '"+DTOS(YearSub(date(),1))+"'"
		endif
		If !Empty(cDataIni)
			cQuery+= " AND SZB.ZB_DATA >= '"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			cQuery+= " AND SZB.ZB_DATA <=  '"+cDataFim+"'"
		endif
		cQuery  += "   AND SZ4.Z4_COD = SZC.ZC_MOTIND
		cQuery  += " ORDER BY SZB.ZB_CODIGO "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVend)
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
//
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']     := StrZero(Val((cAliasnew)->ZB_CODIGO),6)
			aObj[Len(aObj)]['CodProd']    := alltrim((cAliasnew)->ZC_PRODUTO)
			aObj[Len(aObj)]['Quantidade'] := (cAliasnew)->ZC_QUANT * 100
			aObj[Len(aObj)]['Preco']      := (cAliasnew)->ZC_VLRUNI * 100
			aObj[Len(aObj)]['INDMOCod']   := (cAliasnew)->ZC_MOTIND
			aObj[Len(aObj)]['INDMSCod']   := alltrim((cAliasnew)->ZC_SBMOTIN)

			lRet := .T.

			(cAliasNew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())

		jGetJson:set(aObj)

		jGetJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := cCodVend
			cJson := jGetJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		else
			cStatus :=  "1"
			cId := cCodVend
			cObs:= "Json vazio"
			cJson := jGetJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		endif

		self:SetResponse(jGetJson)

	Endif

Return .T.
