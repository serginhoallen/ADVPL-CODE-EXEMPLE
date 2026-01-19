#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// ################################################################################################################
// --------------------------------------------------------------------------------------------------------------##
// Fonte: PostConcClie.PRW                                                                                       ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                                          ##
// --------------------------------------------------------------------------------------------------------------##
// Autor.....: Marcelo Colvero - Sosys Business Insight                                                          ##
// Data......: 31/10/2024                                                                                        ##
// Objetivo..: API Envia as Indenizações                                                                         ##
//                                                                                                               ##
// --------------------------------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436                                 ##
//                https://jsonformatter.curiousconcept.com/#                                                     ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/                         ##
//                                                                                                               ##
// ################################################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CINDEN DESCRIPTION 'Indenizações'
	WSMETHOD POST DESCRIPTION "Indenizações" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CINDEN"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE CINDEN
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
	Local nX       := 0
	Local cLogTxt  := ""
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "CINDEN"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Indenizações"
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
		U_FELZRS(cId,cRotina,cData,cHora,cDesc,cObs,cTipo,cStatus,cJson)
	Endif

	If jPostJson:hasProperty("Cliente") .and. ValType(jPostJson["Cliente"]) == "C"

		cTipo     := jPostJson["Tipo"]
		cCliente  := jPostJson["Cliente"]
		dDataPed  := CTOD(jPostJson["DtPed"])
		cNumPed   := jPostJson["NumPed"]
		nValLib   := val(jPostJson["ValLibInde"])


		if Empty(cCliente)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  aResp[1]

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

		endif

		_cCliente := RIGHT(cCliente,06)
		_dDataped := dDataPed


		If _cCliente == "000000"
			return .f.
		EndIf

		_tInden := 0 // total da indenizacao
		_cPrxcodi := GETSXENUM("SZB", "ZB_CODIGO") //PEGA O PROXIMO NUMERO DE INDENIZACAO

		DbSelectArea("SZB")
		DbSetOrder(1)
		while dbseek(xFilial("SZB")+_cPrxcodi)
			_cPrxcodi := GETSXENUM("SZB", "ZB_CODIGO")
		EndDo
		//BUSCA O NOME DO CLIENTE
		_aAreaTmp := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If (DbSeek(xFilial("SA1")+_cCliente+"01"))
			_cNomClie := SA1->A1_NOME
		EndIf
		RestArea(_aAreaTmp)

		_aAreaSZB := GetArea()
		Dbselectarea("SZB")
		DbSetOrder(2)
		If Dbseek(xFilial("SZB")+_cCliente+"01"+DTOS(_dDataped))

			_tInden:=0

			_aAreaTmp := GetArea()

			FOR nX := 1 to Len(jPostJson["Item"])

				_cProd := jPostJson["Item"][nX]["Produto"]
				_nQuant:= jPostJson["Item"][nX]["Quantidade"]
				_nPreco:= jPostJson["Item"][nX]["Preco"]

				DbSelectArea("SB1")
				DbSetOrder(1)
				If (DbSeek(xFilial("SB1")+_cProd))
					_cDescri := SB1->B1_DESC
				EndIf
				RestArea(_aAreaTmp)

				//GRAVA OS ITENS DA INDENIZACAO
				_aAreaSZC := GetArea()

				DbSelectArea("SZC")
				DbSetOrder(1)
				If !(DbSeek(xFilial("SZC")+_cPrxcodi))
					RecLock("SZC",.T.)
					SZC->ZC_FILIAL  := xFilial("SZC")
					SZC->ZC_CODIGO  := _cPrxcodi
					SZC->ZC_CLIENTE := _cCliente
					SZC->ZC_DATAPED := _dDataped
					SZC->ZC_LOJA    := "01"
					SZC->ZC_PRODUTO := _cProd
					SZC->ZC_DESCRI  := _cDescri
					SZC->ZC_QUANT   := VAL(_nQuant)/100
					SZC->ZC_VLRUNI  := VAL(_nPreco)/100
					SZC->ZC_TOTAL   := ROUND((ZC_QUANT*ZC_VLRUNI), 2)

					_tInden += Val(_nQuant)/100 * Val(_nPreco)/100

					MsUnlock("SZC")
				EndIf
				RestArea(_aAreaSZC)
			next

			RecLock("SZB",.T.)
			SZB->ZB_CODIGO  := _cPrxcodi
			SZB->ZB_CLIENTE := _cCliente
			SZB->ZB_LOJA    := "01"
			SZB->ZB_NOMCLI  := _cNomClie
			SZB->ZB_DATA    := _dDataped
			SZB->ZB_LOTE    := jPostJson["NpeCli"]
			SZB->ZB_OBSERV  := jPostJson["Obs"]
			SZB->ZB_LISTA   := jPostJson["CodLP"]
			SZB->ZB_COMNF   := jPostJson["Nota"]
			SZB->ZB_NOTA    := jPostJson["NumeroNota"]
			SZB->ZB_MOTIND  := jPostJson["CodMotivoInd"]
			SZB->ZB_SITUA   := "01" //  1-Aguardando Impressao

			IF SZB->ZB_COMNF == "N"
				SZB->ZB_SITUA  := IIf( (_tInden <= nValLib) .And. (SZB->ZB_MOTIND $ "006/007/008"), "6", "1")

				IF SZB->ZB_SITUA == "6"
					SZB->ZB_VLRLIBE := _tInden
					SZB->ZB_SALDO   := _tInden
					SZB->ZB_TIPO    := "01"
				ENDIF
			ENDIF

			SZB->ZB_TOTAL   := _tInden
			If SZB->ZB_MOTIND == "001" .or. SZB->ZB_MOTIND == "006"
				SZB->ZB_AFIXO   := jPostJson["AtivoFixo"] //"N.ATIVO"
			EndIf
			MsUnlock("SZB")

			CONFIRMSX8() //GRAVA O NUMERO DO REGISTRO UTILIZADO

		Else
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.
		Endif
		RestArea(_aAreaSZB)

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
		aObj[Len(aObj)]['retorno']   := .T.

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

