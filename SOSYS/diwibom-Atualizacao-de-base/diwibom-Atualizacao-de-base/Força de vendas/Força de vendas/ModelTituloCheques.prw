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
// Objetivo..: API Busca de inforamções da Titulo/Cheque                                  ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CTITUCHQUE DESCRIPTION 'TITULO E CHEQUE'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Consulta condição de pagamento" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CTITUCHQUE?CODVENDEDOR=012""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CTITUCHQUE
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local cQuery      := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
//	Local cDate    := STOD(self:aquerystring[1][2])	
	Local cAliasNew   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CTITUCHQUE"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta condição de pagamento"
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

	cQuery  := "SELECT E1.E1_CLIENTE, E1.E1_NUM, E1.E1_TIPO, E1.E1_PREFIXO, E1.E1_PARCELA,"
	cQuery  += " E1.E1_EMISSAO, E1.E1_VENCREA, E1.E1_VALOR "
	cQuery  += " FROM "+RetSqlName('SE1')+" E1 "
	cQuery  += " WHERE E1.E1_SALDO <> 0 "
	cQuery  += " AND   E1.E1_TIPO   <> 'NCC' "
	cQuery  += " AND   E1.E1_FILIAL   = '" + xfilial('SE1') + "' "
	cQuery  += " AND   E1.D_E_L_E_T_ = '' "
	cQuery  += " AND   E1_VEND1 ='"+cVend+"'"
	cQuery  += " ORDER BY E1.E1_CLIENTE, E1.E1_NUM, E1.E1_PREFIXO, E1.E1_PARCELA "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	//oExec := FWExecStatement():New(cQuery)
	//oExec:SetString(1,cVend)
	//cAliasnew:=oExec:OpenAlias()

	Do While (cAliasnew)->(!EOF())
		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['CodCli']	    := StrZero(Val((cAliasnew)->E1_CLIENTE),6)
		aObj[Len(aObj)]['TipoDoc']      := Iif(alltrim((cAliasnew)->E1_TIPO)=="CH","1","2")
		aObj[Len(aObj)]['NroDoc']       := Alltrim((cAliasnew)->E1_NUM+(cAliasnew)->E1_PREFIXO+IIF(Empty((cAliasnew)->E1_PARCELA),"0",(cAliasnew)->E1_PARCELA))
		aObj[Len(aObj)]['DtEmiss']      := Alltrim((cAliasnew)->E1_EMISSAO)
		aObj[Len(aObj)]['DtVencimento'] := Alltrim((cAliasnew)->E1_VENCREA)
		aObj[Len(aObj)]['Valor']        := StrZero((cAliasnew)->E1_VALOR,12,2)
		//lRet := .T.
		(cAliasnew)->(dbskip())

	enddo

	(cAliasNew)->(DbCloseArea())

	oJson:set(aObj)

	oJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := cVend
		cJson := oJson:toJson()
	//	U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	else
		cStatus :=  "1"
		cId := cVend
		cObs:= "Json vazio"
		cJson := oJson:toJson()
	//	U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

	self:SetResponse(oJson)

Return .T.
