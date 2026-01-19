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
//Objetivo..: API Busca de Frequencia de visita                                          ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CFREQVIS DESCRIPTION 'Frequencia de visita '
	WSDATA CODVENDEDOR AS STRINGS
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Frequencia de visita" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CFREQVIS?CODVENDEDOR=012"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CFREQVIS
	Local jGetJson := JsonObject():new() // Inicia o objeto json
	Local aObj     := {}
	Local aCod     := {}
	Local aDesc     := {}
	Local cCodVend := self:CODVENDEDOR
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Local nX       := 0
	Static cId     := ""
	Static cRotina := "CFREQVIS"
	Static dData   :=  date()
	Static cHora   :=  Time()
	Static cDesc   :=  "Frequencia de visita"
	Static cObs    :=  ""
	Static cTipo   :=  "GET"
	Static cStatus := "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	//if ValType(cCodVend) == 'U'
	//	cId := 'Nil'
	//	u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	//	SetRestFault(400, 'CODVENDEDOR nulo')
	//	Return .F.
	//elseif  Empty(cCodVend)
	//	cId := 'XXXXXX' // Vendedor Vazio
	//	u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	//	SetRestFault(500, 'CODVENDEDOR vazio')
	//	Return .F.
	//endif

	//Codigo da frequencia + Descricao da frequencia
	aadd(aCod,"001")
	aadd(aCod,"002")
	aadd(aCod,"003")
	aadd(aCod,"004")

	aadd(aDesc,"SEMANAL")
	aadd(aDesc,"BISEMANAL")
	aadd(aDesc,"QUINZENAL 0")
	aadd(aDesc,"QUINZENAL 1")


	If !Empty(cCodVend)

		For nX := 1 to len(aDesc)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']    := aCod[nX]
			aObj[Len(aObj)]['Descricao'] := aDesc[nX]

		Next nX
		lRet := .T.

		jGetJson:set(aObj)

		jGetJson:toJson()

		//	if lRet
		//		cStatus :=  "1"
		//		cId := cCodVend
		//		cJson := oJson:toJson()
		//		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		//	else
		//		cStatus :=  "1"
		//		cId := cCodVend
		//		cObs:= "Json vazio"
		//		cJson := oJson:toJson()
		//		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		//	endif

		self:SetResponse(jGetJson)

	Endif

Return .T.
