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
// Objetivo..: API Envia Movimentacao Conservadora                                        ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MOVCOND DESCRIPTION 'Movimentacao Conservadora'
	WSMETHOD POST DESCRIPTION "Movimentacao Conservadora" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MOVCOND"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE MOVCOND
	Local cCodVend := ""
	Local cCodCli  := ""
	Local lRet     := .T.
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "MOVCOND"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Movimentacao Conservadora "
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

	If jPostJson:hasProperty("Cliente") .and. ValType(jPostJson["Cliente"]) == "C"

		cCliente    := jPostJson["Cliente"]
		cmov        := jPostJson["mov"]
		csub        := jPostJson["sub"]
		ctro        := jPostJson["tro"]
		cref        := jPostJson["ref"]
		cmec        := jPostJson["mec"]
		cou1        := jPostJson["ou1"]
		cini        := jPostJson["ini"]
		cabe        := jPostJson["abe"]
		ccon        := jPostJson["con"]
		cdiv        := jPostJson["div"]
		cexc        := jPostJson["exc"]
		cou2        := jPostJson["ou2"]
		cadi        := jPostJson["adi"]
		cret        := jPostJson["ret"]
		cred        := jPostJson["red"]
		crto        := jPostJson["rto"]
		cenc        := jPostJson["enc"]
		cper        := jPostJson["per"]
		cpar        := jPostJson["par"]
		cden        := jPostJson["den"]
		clit        := jPostJson["lit"]
		cina        := jPostJson["ina"]
		cmel        := jPostJson["mel"]
		ctra        := jPostJson["tra"]
		cou3        := jPostJson["ou3"]
		cenvia      := jPostJson["envia"]
		cretira     := jPostJson["retira"]
		cCodMarca   := jPostJson["CodMarca"]
		cCodMod     := jPostJson["CodMod"]
		cnu         := jPostJson["nu"]
		cloc        := jPostJson["loc"]
		cvis        := jPostJson["vis"]
		ccol        := jPostJson["col"]
		clocal      := jPostJson["local"]
		cAtFix      := jPostJson["AtFix"]
		ccie        := jPostJson["cie"]
		cina        := jPostJson["ina"]
		cpre        := jPostJson["pre"]
		cobs        := jPostJson["obs"]
		cCodAF      := jPostJson["CodAF"]

		if Empty(cCliente)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

		endif

		DbSelectArea("SZK")
		RecLock("SZK",.T.)

		_cPrxcodi := GETSXENUM("SZK", "ZK_NUMERO")

		SZK->ZK_FILIAL  := xFilial("SZK")
		SZK->ZK_NUMERO  := _cPrxCodi
		SZK->ZK_STATUS  := "1"
		SZK->ZK_CLIENTE := RIGHT(cCliente,06)
		SZK->ZK_LOJACLI := "01"
		SZK->ZK_NOMECLI := ALLTRIM(fBuscaCPO("SA1",1,xFilial("SA1")+RIGHT(cCliente,06)+"01","A1_NOME"))
		SZK->ZK_SUBST   := csub
		SZK->ZK_TROCA   := ctro
		SZK->ZK_CONDREF := cref
		SZK->ZK_MECANIC := cmec
		SZK->ZK_OUTROS1 := cou1
		SZK->ZK_INICIO  := cini
		SZK->ZK_ABERTUR := cabe
		SZK->ZK_CONQUIS := ccon
		SZK->ZK_DIVISAO := cdiv
		SZK->ZK_EXCLUSI := cexc
		SZK->ZK_OUTROS2 := cou2
		SZK->ZK_ADICAO  := cadi
		SZK->ZK_RETIRAD := cret
		SZK->ZK_REDUCAO := cred
		SZK->ZK_CONCERT := crto
		SZK->ZK_ENCERRA := cenc
		SZK->ZK_PERDA   := cper
		SZK->ZK_PAROU   := cpar
		SZK->ZK_CONDENA := cden
		SZK->ZK_LITRAGE := clit
		SZK->ZK_INADIMP := cina
		SZK->ZK_MELEQUI := cmel
		SZK->ZK_TRANSF  := ctra
		SZK->ZK_OUTROS3 := cou3
		SZK->ZK_ENVIA   := cenvia
		SZK->ZK_RETIRA  := cretira
		SZK->ZK_CODMARC := cCodMarca
		SZK->ZK_DESMARC := fBuscaCPO("ST7",1,XFILIAL("ST7")+cCodMarca,"T7_NOME")
		SZK->ZK_CODMODE := cCodMod
		SZK->ZK_DESMODE := fBuscaCPO("SX5",1,XFILIAL("SX5")+"ZC"+cCodMod,"X5_DESCRI")
		SZK->ZK_ESTCONS := cnu
		SZK->ZK_LOCALIZ := cloc
		SZK->ZK_VISIBIL := cvis
		SZK->ZK_MATPROM := ccol
		SZK->ZK_NUMAFIX := cAtFix
		SZK->ZK_CIENCIA := ccie
		SZK->ZK_INATIVA := cina
		SZK->ZK_DTPREVI := STOD(cpre)
		SZK->ZK_CODAFIX := cCodAF
		SZK->ZK_DTIMPOR := DDATABASE

		//20141204 - grava se a movimentação foi feita por importação ou pelo sistema
		SZK->ZK_INCLUSA := "V" //incluido pelo vendedor

		MsUnlock("SZK")

		CONFIRMSX8()

	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := cCliente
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

