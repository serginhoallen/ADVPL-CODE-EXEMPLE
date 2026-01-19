#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: PostMotNaoAten.PRW                                                              ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada  (x) Função                  ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Marcelo Colvero - Sosys Business Insight                                   ##
// Data......: 04/11/2024                                                                 ##
// Objetivo..: API Recebe Ordem de Serviço Conservadora                                   ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CORDSERCON DESCRIPTION 'ORDEM DE SERVIÇO CONSERVADOR'
	WSMETHOD POST DESCRIPTION "Ordem de Serviço Conservadora" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CORDSERCON"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE CORDSERCON
	Local cCodVend := ""
	Local cCodCli  := ""
	Local cDatAten := ""
	Local cHorAten := ""
	Local cCodMot  := ""
	Local lRet     := .T.
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "CORDSERCON"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Ordem de Serviço Conservadora"
	Static cObs     :=  ""
	Static cTipo    :=  "POST"
	Static cStatus  :=  "2"
	Static cJson    :=  ""
	Static cRet     :=  ""

	Private jPostJson   := JsonObject():new() // Inicia o objeto json
	Private cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	If ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON.")
		lRet := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		//Função para gravar os logs da API
		U_FELZRS(cId,cRotina,dDataj,cHora,cDesc,cObs,cTipo,cStatus,cJson)
	Endif

	If jPostJson:hasProperty("Cliente") .and. ValType(jPostJson["Cliente"]) == "C"

		dDataj       := jPostJson['Data']
		cTampa       := jPostJson['Tampa']
		cVitrine     := jPostJson['Vitrine']
		cLuminoso    := jPostJson['Luminoso']
		cBacklight   := jPostJson['Backlight']
		cRodizio     := jPostJson['Rodizio']
		cMtampa      := jPostJson['Mtampa']
		cMStampa     := jPostJson['MStampa']
		cMItampa     := jPostJson['MItampa']
		cBEquip      := jPostJson['BEquip']
		cGMuito      := jPostJson['GMuito']
		cGPouco      := jPostJson['GPouco']
		cILampada    := jPostJson['ILampada']
		cCForça      := jPostJson['CForça']
		cDBloqueado  := jPostJson['DBloqueado']
		cGCabinete   := jPostJson['GCabinete']
		cFlecha      := jPostJson['Flecha']
		cVAgua       := jPostJson['VAgua']
		cGMotor      := jPostJson['GMotor']
		cFTampa      := jPostJson['FTampa']
		cAdesivar    := jPostJson['Adesivar']
		cRPreventiva := jPostJson['RPreventiva']
		cETampa      := jPostJson['ETampa']
		cGaxeta      := jPostJson['Gaxeta']
		cABlight     := jPostJson['ABlight']
		cFBlight     := jPostJson['FBlight']
		cLBlight     := jPostJson['LBlight']
		cObservacao  := jPostJson['Observacao']
		cSituacao    := jPostJson['Situacao']

		_cCliente := RIGHT(jPostJson['Cliente'],06)
		_cAfixo   := jPostJson['AFixo']
		_cDescri  := ""
		_cCCusto  := ""

		if Empty(_cCliente)
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.
		endif

		_cPrxcodi := GETSXENUM("STJ", "TJ_ORDEM")

		DbSelectArea("STJ")
		DbSetOrder(1)
		while dbseek(xFilial("STJ")+_cPrxcodi)
			_cPrxcodi := GETSXENUM("STJ", "TJ_ORDEM")
		EndDo

		_aAreaTmp := GetArea()
		DbSelectArea("ST9")
		DbSetOrder(1)
		If DbSeek(xFilial("ST9")+_cAfixo)
			_cDescri  := ALLTRIM(ST9->T9_NOME)
			_cCCusto  := ST9->T9_CCUSTO
		ELSE

			_cAfixo := SUBSTR(_cAfixo, 2, 6) //tira o primeiro caracter
			if dbseek(xFilial("ST9")+_cAfixo)
				_cDescri  := ALLTRIM(ST9->T9_NOME)
				_cCCusto  := ST9->T9_CCUSTO
			ENDIF

		EndIf
		RestArea(_aAreaTmp)

		_cCliente := RIGHT(_cCliente,06)
		_cNomCli  := ""
		_cLojCli  := ""

		_aAreaTmp := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+_cCliente+"01")
			_cNomCli := SA1->A1_NOME
			_cLojCli := SA1->A1_LOJA
		EndIf
		RestArea(_aAreaTmp)

		_cObserva := OEMTOANSI(IIf(cTampa      == 'S', 'AS TAMPAS GRUDAM / NAO ABREM '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cVitrine    == 'S', 'LAMPADA VEK VITRINE          '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cLuminoso   == 'S', 'LAMPADA VEK LUMINOSO         '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cBacklight  == 'S', 'LAMPADA BACKLIGHT            '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cRodizio    == 'S', 'RODIZIOS                     '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cMtampa     == 'S', 'MOLDURA DO GABINETE INFERIOR '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cMStampa    == 'S', 'PUXADOR SUPERIOR DA TAMPA    '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cMItampa    == 'S', 'PUXADOR INFERIOR DA TAMPA    '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cBEquip     == 'S', 'BARULHO NO EQUIPAMENTO       '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cGMuito     == 'S', 'GELA MUITO                   '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cGPouco     == 'S', 'GELA POUCO                   '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cILampada   == 'S', 'INTERRUPTOR DA LÂMPADA       '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cCForça     == 'S', 'CABO DE FORÇA                '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cDBloqueado == 'S', 'DEGELO BLOQUEADO             '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cGCabinete  == 'S', 'GELO NO GABINETE             '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cFlecha     == 'S', 'FLECHA                       '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cVAgua      == 'S', 'VAZAMENTO DE AGUA            '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cGMotor     == 'S', 'GRADE DO MOTOR               '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cFTampa     == 'S', 'FECHADURA DAS TAMPAS         '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cAdesivar   == 'S', 'ADESIVAR CONSERVADORA        '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cRPreventiva== 'S', 'REVISAO PREVENTIVA NECESSARIA'+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cETampa     == 'S', 'ESTICADOR DE TAMPA           '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cGaxeta     == 'S', 'GAXETA                       '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cABlight    == 'S', 'ACRILICO DO BACKLIGHT        '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cFBlight    == 'S', 'MOLDURA DO GABINETE SUPERIOR '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(IIf(cLBlight    == 'S', 'LATERAL DO BACKLIGHT         '+CHR(13)+CHR(10), ''))
		_cObserva += OEMTOANSI(   (cObservacao) + CHR(13) + CHR(10))

		_aAreaTmp := GetArea()
		DbSelectArea("STJ")
		RecLock("STJ",.T.)
		STJ->TJ_FILIAL  := xFilial("STJ")
		STJ->TJ_TIPO    := IIf(cRPreventiva  == "S","003","C03")
		STJ->TJ_ORDEM   := _cPrxcodi
		STJ->TJ_DTORIGI := stod(dDataj)
		STJ->TJ_CODBEM  := _cAfixo //(cArqTrb13)->CONS02
		STJ->TJ_CLIENTE := _cCliente
		STJ->TJ_LOJA    := _cLojCli
		STJ->TJ_CCUSTO  := _cCCusto
		STJ->TJ_SITUACA := "L"
		STJ->TJ_TERMINO := "N"
		STJ->TJ_PRIORID := "ZZZ"
		STJ->TJ_PLANO   := IIf(cRPreventiva= "S","000001","000000")
		STJ->TJ_SERVICO := GetMv(IIf(cRPreventiva == "S","ML_OSPREVE","ML_OSCORRE"))
		STJ->TJ_CODAREA := "500000"
		STJ->TJ_HORACO1 := "08:00"
		STJ->TJ_DTMPINI := STOD(dDataj)
		STJ->TJ_HOMPINI := "08:00"
		STJ->TJ_DTMPFIM := STOD(dDataj)
		STJ->TJ_HOMPFIM := "18:00"
		STJ->TJ_OBSERVA := cObservacao
		STJ->TJ_TIPOOS  := "B"
		STJ->TJ_SITPALM := cSituacao
		MsUnlock("STJ")

		CONFIRMSX8()

		RestArea(_aAreaTmp)

		_aAreaTmp := GetArea()
		dbselectarea("SC2")
		RecLock("SC2",.T.)
		SC2->C2_FILIAL  := xFilial("SC2")
		SC2->C2_NUM     := _cPrxcodi
		SC2->C2_ITEM    := "OS"
		SC2->C2_SEQUEN  := "001"
		SC2->C2_PRODUTO := "MANUTENCAO"
		SC2->C2_LOCAL   := "01"
		SC2->C2_CC      := _cCCusto
		SC2->C2_QUANT   := 1.00
		SC2->C2_UM      := "UN"
		SC2->C2_DATPRI  := DDATABASE
		SC2->C2_DATPRF  := STOD(dDataj)
		SC2->C2_OBS     := "PLANO "+IIf(cRPreventiva == "S","000001","000000")
		SC2->C2_EMISSAO := DDATABASE
		SC2->C2_PRIOR   := "500"
		SC2->C2_STATUS  := "U"
		SC2->C2_DESTINA := "E"
		SC2->C2_DATAJI  := DDATABASE
		SC2->C2_DATAJF  := DDATABASE
		SC2->C2_TPOP    := "F"
		SC2->C2_SEQPAI  := "000"
		MsUnlock()
		RestArea(_aAreaTmp)

	EndIf

	jPostJson:toJson()

	If lRet
		cStatus :=  "1"
		cId := _cCliente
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

