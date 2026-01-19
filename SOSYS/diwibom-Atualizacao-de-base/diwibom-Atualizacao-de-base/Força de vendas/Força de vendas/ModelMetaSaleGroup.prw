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
// Objetivo..: API Busca de inforamções Metas de Venda por GRUPO                          ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CMETAVENDGRUP DESCRIPTION 'META VENDA GRUPO'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Metas de Venda por GRUPO" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CMETAVENDGRUP?CODVENDEDOR=004"

END WSRESTFUL
//===============================================================================================///////////////////////////////////////////////////////////////////////////////////////////////////////==========================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CMETAVENDGRUP
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local cEdit4   := alltrim(str(IIF(Month(DDatabase)=1, Year(DDataBase) -1 , Year(DDataBase)))) + "/" + PADL(alltrim(str(IIF(Month(DDataBase)=1,12,Month(DDataBase)-1))),2,"0")
	Local cEdit5   := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CMETAVENDGRUP"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Metas de Venda por GRUPO"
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
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVen)


		cQuery := " SELECT SZN.ZN_MESANO, "
		cQuery += "        SZN.ZN_VENDE, "
		cQuery += "        SZN.ZN_GRUPO, "
		cQuery += "        SZN.ZN_TOTAL, "
		cQuery += "        SZN.ZN_ATING "
		cQuery += "   FROM "+RetSqlName("SZN")+" SZN "
		cQuery += "  WHERE SZN.D_E_L_E_T_ = '' "
		cQuery += "    AND SZN.ZN_VENDE = '"+cCodVen+"'"
		cQuery += "    AND RIGHT(SZN.ZN_MESANO,4) + LEFT(SZN.ZN_MESANO,2) BETWEEN ? AND ? "
		cQuery += " ORDER BY SZN.ZN_MESANO "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//oExec:SetString(2,STRTRAN(cEdit4,"/",""))
		//oExec:SetString(3,STRTRAN(cEdit5,"/",""))

		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['AnoMes']    :=  RIGHT((cAliasnew)->ZN_MESANO,4) + LEFT((cAliasnew)->ZN_MESANO,2) //Ano e Mes
			aObj[Len(aObj)]['Grupo']     :=  alltrim((cAliasnew)->ZN_GRUPO)                                   //Codigo do Grupo
			aObj[Len(aObj)]['Meta']      :=  STRZERO((cAliasnew)->ZN_TOTAL * 1000, 13)                        //Meta Litragem
			aObj[Len(aObj)]['Atingido']  :=  STRZERO((cAliasnew)->ZN_ATING * 1000, 13)                        //Meta Atingida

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



