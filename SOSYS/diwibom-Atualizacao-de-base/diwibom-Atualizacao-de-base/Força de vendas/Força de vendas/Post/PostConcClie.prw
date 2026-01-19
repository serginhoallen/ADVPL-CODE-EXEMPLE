#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: PostConcClie.PRW                                                                ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Marcelo Colvero - Sosys Business Insight                                   ##
// Data......: 31/10/2024                                                                 ##
// Objetivo..: API Envia Concorrente x Clientes                                           ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CCONCCLI DESCRIPTION 'CONCORRENTE x CLIENTES'
	WSMETHOD POST DESCRIPTION "Concorrente x Clientes" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CCONCCLI"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE CCONCCLI
	Local cCodVend := ""
	Local cCodCli  := ""
	Local cCpfCnpj := ""
	Local cCodConc := ""
	Local cNomConc := ""
	Local aSA1Auto := {}
	Local nOpcAuto := 4 //Alteração
	Local aAI0Auto := {}
	Local lRet     := .T.
	Local aLogAuto := {}
	Local nAux     := 0
	Local cLogTxt  := ""
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "CCONCCLI"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "CONCORRENTE x CLIENTES"
	Static cObs     :=  ""
	Static cTipo    :=  "POST"
	Static cStatus  :=  "2"
	Static cJson    :=  ""
	Static cRet     :=  ""

	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private jPostJson   := JsonObject():new() // Inicia o objeto json
	Private cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	If ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON.")
		lRet := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		//Função para gravar os logs da API
		U_FELZRS(cId,cRotina,dData,cHora,cDesc,cObs,cTipo,cStatus,cJson)
	Endif

	If jPostJson:hasProperty("CodVend") .and. ValType(jPostJson["CodVend"]) == "C"
		cCodVend := jPostJson["CodVend"]
		cCodCli  := jPostJson["CodCli"]
		cCpfCnpj := jPostJson["CpfCnpj"]
		cCodConc := jPostJson["CodConc"]

		if Empty(cCodCli)
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.
		endif

		//Busca o nome do Concorrente
		DbSelectArea("AC3")
		AC3->(DbSetOrder(1))
		If AC3->(DbSeek(xFilial("AC3")+ PadR(cCodConc,TamSx3("AC3_CODCON")[1],"")))
			cNomConc := Alltrim(AC3->AC3_NOME)
		EndIf

		//Atualiza o cadastro do Cliente via rotina automatica
		aAdd(aSA1Auto,{"A1_COD"     ,Right(cCodCli,6) ,Nil}) //Codigo
		aAdd(aSA1Auto,{"A1_LOJA"    ,"01"             ,Nil}) //Loja
		aAdd(aSA1Auto,{"A1_CODCONC" ,Right(cCodConc,6),Nil}) //Codigo Concorrente
		aAdd(aSA1Auto,{"A1_CONCOR"  ,cNomConc         ,Nil}) //Nome Concorrente

		MSExecAuto({|a,b,c| CRMA980(a,b,c)},aSA1Auto,nOpcAuto,aAI0Auto)

		If lMsErroAuto
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			aLogAuto := GetAutoGRLog()
			For nAux := 1 To Len(aLogAuto)
				cLogTxt += aLogAuto[nAux] + CRLF
			Next
			conout("Log ==> " + cLogTxt)
			DisarmTransaction()
		EndIf

	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := cCodCli
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aResp := {"True"}

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno']   :=  .T.
		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	Else
		cStatus :=  "1"
		cId := cCodCli
		cObs:= "Json vazio"
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

Return .T.

