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
// Objetivo..: API Busca de inforamções do vendedor                                       ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL VENDA DESCRIPTION 'VENDA EXPRESSIVA'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Consulta do Vendedor" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/VENDA?CODVENDEDOR=012345"// Devolver se um modelo de vinho já existe na tabela SA1

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE VENDA
	Local oJson := JsonObject():new() // Inicia o objeto json
	Local cNomVend := ""
	Local aObj     := {}
	Local cSem     := ""
	Local nValSem  := 1
	Local lRet     := .F.

	Private cSaiRota := "N"
	Private cLibRota := "N"
	Private cLBROTD  := "N"
	Private cCodVend := self:CODVENDEDOR

	Static cId     := ""
	Static cRotina := "VENDA"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta do Vendedor"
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

		DbSelectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+cCodVend)  //vai buscar o vendedor

		cCodVend := SA3->A3_COD
		cNomVend := SA3->A3_NOME

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Cod']              := Alltrim(cCodVend)
		aObj[Len(aObj)]['Nome']             := Alltrim(cNomVend)
		aObj[Len(aObj)]['Juros']            := "0100"
		aObj[Len(aObj)]['Multa']            := "0200"
		aObj[Len(aObj)]['Data']             := DTOS(dDatabase)
		aObj[Len(aObj)]['Estoque']          := "N"
		aObj[Len(aObj)]['LimCred']          := "B"
		aObj[Len(aObj)]['TitAtrasados']	    := "L"
		aObj[Len(aObj)]['Bonificacao']	    := "S"
		aObj[Len(aObj)]['VlrMin']		    := StrZero(SA3->A3_VLRMIN * 100, 7)	   //"0060000"
		aObj[Len(aObj)]['DtCadClieInicio']  := DTOS(SA3->A3_DTINIC)	       //"20060710"
		aObj[Len(aObj)]['DtCadClieFim']	    := DTOS(SA3->A3_DTFINC)         // "20060729"
		aObj[Len(aObj)]['DtIniNFS']		    := "20230108"
		aObj[Len(aObj)]['DtFinNFS']		    := "20240109"
		aObj[Len(aObj)]['ContaEstoque']	    := "N"
		aObj[Len(aObj)]['SenhaEstoque']	    := Alltrim(SA3->A3_KBSENES)
		aObj[Len(aObj)]['SenhaRoteiro']	    := Alltrim(SA3->A3_KBSENRT)
		nSem:= Val(Left(retSem(dDataBase),2))-IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 0, 1)
		nValSem := IIF((nSem%2 == 0),1,0) // 0
		If DOW(DATE()) == 7 .And. nValSem == 0  //DOW(DDATABASE) == 7 -> SABADO
			cSem += "1"
		ElseIf DOW(DATE()) == 7 .And. nValSem == 1
			cSem += "0"
		Else
			cSem += cValToChar(nValSem)
		EndIf
		aObj[Len(aObj)]['CodeRoteiro']	 := alltrim(cSem)
		saidarota()
		aObj[Len(aObj)]['LiberaRota']	 := cSaiRota
		aObj[Len(aObj)]['SaiDaRota']	 := cSaiRota

		lRet := .T.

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


static function saidarota()

	local nDiaSem := Dow(Date())
	local aDias   := {}
	local cZRUDia := ""
	local nX  := 1

	dbselectarea("ZRU")
	dbsetorder(2)
	if dbseek(xFilial("ZRU")+cCodVend)
		aDias    := StrTokArr(ZRU->ZRU_DIAROT, ";")
		cLibRota := ZRU->ZRU_LBROTA
		cLBROTD  := ZRU->ZRU_LBROTD
	endif


	if cLBROTD == "S" 
		For nX := 1 to Len(aDias)

			cZRUDia := aDias[nX]

			if nDiaSem == Val(cZRUDia)
				cSaiRota := "S"
				cLibRota := "S"
			endif

		Next
	endif

return .T.
