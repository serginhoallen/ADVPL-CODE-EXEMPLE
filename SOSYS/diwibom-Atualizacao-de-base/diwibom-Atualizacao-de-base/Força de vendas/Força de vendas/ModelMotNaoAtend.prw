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
// Autor.....: Sérgio Simões   - Sosys Business Insight                                   ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de informaçoes do Motivos De Não Atendimento                     ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MOTNATEN DESCRIPTION 'MOTIVO NAO ATENDIMENTO'
	WSDATA CODVENDEDOR  AS STRING
	WSMETHOD GET DESCRIPTION "Motivos De Não Atendimento" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MOTNATEN?CODVENDEDOR=012"// Devolver se um modelo de vinho ja existe na tabela SA1
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR  WSSERVICE MOTNATEN
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local _sQuery  := ""
	Local aObj     := {}
	Local cVend    := self:CODVENDEDOR
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "MOTNATEN"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Motivos De Não Atendimento"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteudo de retorno Json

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

	If !Empty(cVend)   //Se o vendedor não tiver vazio

		_sQuery := ""
		_sQuery := " SELECT SX5.X5_CHAVE, "
		_sQuery += "       SX5.X5_DESCRI "
		_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
		_sQuery += " WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
		_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
		_sQuery += "  AND SX5.X5_TABELA  = 'A5' "
		_sQuery += "ORDER BY SX5.X5_CHAVE "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasNew ,.F.,.T.)

		(cAliasNew)->(DbGotop())
		Do While !(cAliasNew)->(EOF())

			aadd(aObj,JsonObject():new())
			aObj[Len(aObj)]['CodMotivo']  :=	StrZero(Val((cAliasNew)->X5_CHAVE),2)
			aObj[Len(aObj)]['Indice']  := LEFT((cAliasNew)->X5_DESCRI,40)
			If  Alltrim((cAliasNew)->X5_CHAVE) $ "01/08/11/12"                        //Descricao do motivo
				aObj[Len(aObj)]['Inventario'] := "N" //Obriga inventario (S=Sim,N=Nao)
			Else
				aObj[Len(aObj)]['Inventario'] := "S" //Obriga inventario (S=Sim,N=Nao)
			Endif

			lRet := .T.
			
			(cAliasNew)->(DbSkip())

		EndDo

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

	EndIf

Return .T.

