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
// Objetivo..: API Busca de inforamções das Contrato por Clientes                         ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CONTCLI DESCRIPTION 'CONTRATO POR CLIENTES'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Contrato por Clientes" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CONTCLI?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CONTCLI
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CONTCLI"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Contrato por Clientes"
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
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVen)

		cQuery += " SELECT ZR_CLIENTE, ZR_CODIGO, ZR_DTINI, ZR_DTFIN, ZR_TOTAL, ZR_SALDO, ZR_META, "
		cQuery += "  ZR_EXCLUS, ZR_COMPR, ZR_ADESAO, ZR_OUTROS "
		cQuery += " FROM "+RetSqlName('SZR') +" ZR  "
		cQuery += " INNER JOIN "+ RetSqlName('SA1') +" A1 WITH (NOLOCK) ON "
		cQuery += "   A1.A1_COD      = ZR.ZR_CLIENTE
		cQuery += "   AND   A1.A1_VEND     = '"+cCodVen+"'"
		cQuery += "   AND   A1.A1_FILIAL   = '' "
		cQuery += "   AND   A1.D_E_L_E_T_ = '' "
		cQuery += " WHERE ZR.ZR_FILIAL   = '' "
		cQuery += "   AND   ZR.D_E_L_E_T_ = '' "
		cQuery += " ORDER BY ZR_CLIENTE "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodCliente']          :=StrZero(VAL((cAliasnew)->ZR_CLIENTE),8)
			aObj[Len(aObj)]['CodTipoContrato']     :=Alltrim((cAliasnew)->ZR_CODIGO)
			aObj[Len(aObj)]['DtInicialContrato']   :=Alltrim((cAliasnew)->ZR_DTINI)
			aObj[Len(aObj)]['DtFinalContrato']     :=Alltrim((cAliasnew)->ZR_DTFIN)
			aObj[Len(aObj)]['ValorBonificacao']    :=STRZERO((cAliasnew)->ZR_TOTAL * 100 ,  9)
			aObj[Len(aObj)]['SaldoBonificacao']    :=STRZERO((cAliasnew)->ZR_SALDO * 100 ,  9)
			aObj[Len(aObj)]['LitrosContrato']      :=STRZERO((cAliasnew)->ZR_META  * 100 , 14)
			aObj[Len(aObj)]['Contrato_Exclusivo']  :=Alltrim((cAliasnew)->ZR_EXCLUS)
			aObj[Len(aObj)]['Compromisso']         :=Alltrim((cAliasnew)->ZR_COMPR)
			aObj[Len(aObj)]['Adesao']              :=Alltrim((cAliasnew)->ZR_ADESAO)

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



