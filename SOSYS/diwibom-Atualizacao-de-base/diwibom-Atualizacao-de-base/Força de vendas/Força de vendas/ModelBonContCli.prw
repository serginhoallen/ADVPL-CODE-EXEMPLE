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
// Objetivo..: API Busca de inforamções da Bonificações pagas por Contratos por Cliente   ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CBONF DESCRIPTION 'BONIFICAÇÃO PAGA POR CONTRATO DE CLIENTE'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION " Bonificações pagas por Contratos por Cliente" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CBONF?CODVENDEDOR=012""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CBONF
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local oExec
	Local cQuery      := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CBONF"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Bonificações pagas por Contratos por Cliente"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	// Validar se o parâmetro foi passado
	if ValType(cVend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cVend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	cQuery := " SELECT ZS_CLIENTE, ZS_CODIGO, ZS_VALOR, ZS_NUMNF, ZS_LITROS, ZS_DTPGTO "
	cQuery += " FROM "+RetSqlName('SZS')+" ZS  "
	cQuery += " INNER JOIN "+RetSqlName('SA1') +" WITH (NOLOCK) A1 "
	cQuery += " ON A1.A1_COD = ZS.ZS_CLIENTE "
	cQuery += " AND   A1.D_E_L_E_T_ = '' "
	cQuery += " AND   A1.A1_FILIAL   = '' "
	cQuery += " AND   A1.A1_VEND     = '"+cVend+"'"
	cQuery += " WHERE ZS.ZS_FILIAL   = '' "
	cQuery += " AND   ZS.D_E_L_E_T_ = '' "
	cQuery += " ORDER BY ZS_CLIENTE "
	//oExec := FWExecStatement():New(cQuery)
	//oExec:SetString(1,cVend)
	//cAliasnew:=oExec:OpenAlias()
	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasNew ,.F.,.T.)


	Do While (cAliasnew)->(!EOF())
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['CodCliente']        := AllTrim((cAliasnew)->ZS_CLIENTE)
		aObj[Len(aObj)]['CodTipoContrato']   := AllTrim((cAliasnew)->ZS_CODIGO)
		aObj[Len(aObj)]['ValorBonificacao']  := STRZERO((cAliasnew)->ZS_VALOR  * 100 ,  9)
		aObj[Len(aObj)]['LitrosContrato']    := STRZERO((cAliasnew)->ZS_LITROS * 100 , 14)
		aObj[Len(aObj)]['DtPagamento']       := AllTrim((cAliasnew)->ZS_DTPGTO)
		aObj[Len(aObj)]['NotaFiscal']        := Alltrim((cAliasnew)->ZS_NUMNF)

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

Return .T.
