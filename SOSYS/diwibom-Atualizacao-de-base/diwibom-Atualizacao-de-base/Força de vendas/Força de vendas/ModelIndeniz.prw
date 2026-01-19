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
//Objetivo..: API Busca de inforamções Indenizações                                      ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL INDENI DESCRIPTION 'Indenizações'
	WSDATA CODVENDEDOR AS STRINGS
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "INDENIZACOES" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/INDENI?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE INDENI
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cDataIni := self:DATAINI
	Local cDataFim := self:DATAFIM
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "INDENI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "INDENIZACOES"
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

	if ValType(self:DATAINI) == 'U'
		cDataIni := ""
	endif

	if ValType(self:DATAFIM) == 'U'
		cDataFim := ""
	endif

	If !Empty(cDataIni)
		cDataIni := CTOD(cDataIni)
		cDataIni := DTOS(cDataIni)
	endif
	If !Empty(cDataFim)
		cDataFim := CTOD(cDataFim)
		cDataFim := DTOS(cDataFim)
	endif

	If !Empty(cCodVend)
		cQuery  := "SELECT SZB.ZB_CLIENTE, "
		cQuery  += "       SZB.ZB_LOJA, "
		cQuery  += "       SZB.ZB_CODIGO, "
		cQuery  += "       SZB.ZB_DATA, "
		cQuery  += "       SA1.A1_VEND, "
		cQuery  += "       SZB.ZB_TOTAL, "
		cQuery  += "       SZB.ZB_SALDO,  "
		cQuery  += "       SZB.ZB_SITUA "
		cQuery  += "  FROM "+RetSqlName("SZB")+" SZB, "
		cQuery  += "       "+RetSqlName("SA1")+" SA1 "
		cQuery  += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
		cQuery  += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
		cQuery  += "   AND SA1.A1_VEND    = '"+cCodVend+"'"
		cQuery  += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
		cQuery  += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
		cQuery  += "   AND SZB.D_E_L_E_T_ = '' "
		cQuery  += "   AND SA1.D_E_L_E_T_ = '' "
		cQuery  += "   AND SZB.ZB_SITUA  <= '12' "// em aberto ou pagas.
		If Empty(cDataIni) .AND. Empty(cDataFim)
			cQuery+= "     AND SZB.ZB_DATA >= '"+DTOS(YearSub(date(),1))+"'"
		endif
		If !Empty(cDataIni)
			cQuery+= " AND SZB.ZB_DATA >='"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			cQuery+= " AND SZB.ZB_DATA <= '"+cDataFim+"'"
		endif
		cQuery  += " ORDER BY SZB.ZB_CODIGO "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodCli']     :=  Alltrim((cAliasnew)->ZB_CLIENTE)
			aObj[Len(aObj)]['IdenCod']    :=  Alltrim((cAliasnew)->ZB_CODIGO)
			aObj[Len(aObj)]['DataIden']   :=  (cAliasnew)->ZB_DATA
			aObj[Len(aObj)]['ValorIden']  :=  (cAliasnew)->ZB_TOTAL * 100
			aObj[Len(aObj)]['SaldoIden']  :=  (cAliasnew)->ZB_SALDO * 100
			aObj[Len(aObj)]['TipoIden']   :=  "V"
			aObj[Len(aObj)]['INDSICod']   :=  (cAliasnew)->ZB_SITUA


			lRet := .T.

			(cAliasnew)->(dbskip())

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
