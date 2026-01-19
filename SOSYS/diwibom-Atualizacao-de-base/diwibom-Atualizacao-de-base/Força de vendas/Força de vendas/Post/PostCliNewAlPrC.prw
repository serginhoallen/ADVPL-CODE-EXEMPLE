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
// Objetivo..: API Envia Motivos Clientes Novos (Prospectados), Alteração clientes e prospectados já cadastrados ##
//                                                                                                               ##
// --------------------------------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436                                 ##
//                https://jsonformatter.curiousconcept.com/#                                                     ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/                         ##
//                                                                                                               ##
// ################################################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CLINPROP DESCRIPTION 'Clientes Novos (Prospectados)'
	WSMETHOD POST DESCRIPTION "Clientes Novos (Prospectados)" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CLINPROP"
END WSRESTFUL
//=========================================================================================================================================================================================

WSMETHOD POST WSSERVICE CLINPROP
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
	Local aObj     := {}
	Local nAux     := 0
	Local cLogTxt  := ""
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId      := ""
	Static cRotina  := "CLINPROP"
	Static dData    :=  date()
	Static cHora    :=  Time()
	Static cDesc    :=  "Clientes Novos"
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
		cNome     := jPostJson["Nome"]
		cFantasia := jPostJson["Fantasia"]
		cEnder    := jPostJson["Ender"]
		cContato  := jPostJson["Contato"]
		cBairro   := jPostJson["Bairro"]
		cCidade   := jPostJson["Cidade"]
		cUF       := jPostJson["UF"]
		cFone1    := jPostJson["Fone1"]
		cNumInsc  := jPostJson["NumInsc"]
		cNumCNPJ  := jPostJson["NumCNPJ"]
		cIdTab    := jPostJson["IdTab"]
		cLimValor := jPostJson["LimValor"]
		cMail     := jPostJson["Mail"]
		cCEP      := jPostJson["CEP"]
		cCanal    := jPostJson["Canal"]
		cFone2    := jPostJson["Fone2"]
		cFone3    := jPostJson["Fone3"]
		cInscMun  := jPostJson["InscMun"]
		cSocio1   := jPostJson["Socio1"]
		cCpfSoc1  := jPostJson["CPFsocio1"]
		cSocio2   := jPostJson["Socio2"]
		cCpfSoc2  := jPostJson["CPFsocio2"]
		cBanco    := jPostJson["banco"]
		cAgencia  := jPostJson["agencia"]
		cConta    := jPostJson["conta"]
		cFreq     := jPostJson["frequencia"]
		cPrazoEnt := jPostJson["prazodeentr."]
		cCNPJ     := jPostJson["CNPJ"]
		cCpfSocio := jPostJson["CPFsocios"]
		cEstAta   := jPostJson["estatuto_ata"]
		cContSoc  := jPostJson["contratosocial"]
		cRgSocios := jPostJson["RGsocios"]
		cDecFirm  := jPostJson["decfirmind"]
		cCompSoc  := jPostJson["comprressoc"]
		cOutros   := jPostJson["outros"]
		cPotenc   := jPostJson["Potencial"]
		cAniver   := jPostJson["ConAniver"]
		cVend     := jPostJson["Vendedor"]

		_cNumSus := GETSXENUM("SUS", "US_COD")

		DbSelectArea("SUS")
		DbSetOrder(1)
		while dbseek(xFilial("SUS")+_cNumSus)
			_cNumSus := GETSXENUM("SUS", "US_COD")
		EndDo


		if !Empty(cCliente)
			DbSetOrder(4)
			If !(DbSeek(xFilial("SUS")+cNumCNPJ))
				RecLock("SUS",.T.)
				SUS->US_COD     := _cNumSus                         //CODIGO
				SUS->US_LOJA    := "01"                             //LOJA
				SUS->US_TIPO    := "R"                              //TIPO DE CLIENTE
				SUS->US_FILIAL  := xFilial("SUS")                   // FILIAL
				SUS->US_NOME    := ALLTRIM(cNome)                   // NOME
				SUS->US_NREDUZ  := ALLTRIM(cFantasia)               // NOME FANTASIA
				SUS->US_END     := ALLTRIM(cEnder)                  // ENDERECO
				SUS->US_CONTATO := ALLTRIM(cContato)                // NOME DO CONTATO
				SUS->US_BAIRRO  := ALLTRIM(cBairro)                 // BAIRRO
				SUS->US_MUN     := ALLTRIM(cCidade)                 // MUNICIPIO
				SUS->US_EST     := cUF                              // ESTADO
				SUS->US_TEL     := cFone1                           // TELEFONE
				SUS->US_INSCR   := cNumInsc                         // INSCRICAO ESTADUAL
				SUS->US_CGC     := cNumCNPJ                         // CNPJ
				SUS->US_COND    := cIdTab                           // CONDICAO DE PAGAMENTO
				SUS->US_LC      := val(cLimValor)                   // LIMITE DE CREDITO
				SUS->US_EMAIL   := ALLTRIM(cMail)                   // ENDERECO DE E-MAIL
				SUS->US_CEP     := cCEP                             // CEP
				SUS->US_CANAL   := cCanal                           // CANAL DE DISTRIBUICAO
				SUS->US_TEL1    := cFone2                           // TELEFONE 1
				SUS->US_TEL2    := cFone3                           // TELEFONE 2
				SUS->US_INSCRM  := cInscMun                         // INSCRICAO MUNICIPAL
				SUS->US_SOCIO1  := ALLTRIM(cSocio1)                 // NOME DO SOCIO 1
				SUS->US_CPF1    := cCpfSoc1                         // CPF DO SOCIO 1
				SUS->US_SOCIO2  := ALLTRIM(cSocio2)                 // NOME DO SOCIO 2
				SUS->US_CPF2    := cCpfSoc2                         // CPF DO SOCIO 2
				SUS->US_NOMBCO  := ALLTRIM(cBanco)                  // NOME DO BANCO
				SUS->US_NUMAGE  := cAgencia                         // NUMERO DA AGENCIA
				SUS->US_NUMCTA  := cConta                           // NUMERO DA CONTA
				SUS->US_FREQUEN := cFreq                            // FREQUENCIA DE ATENDIMENTO
				SUS->US_PRAZO   := cPrazoEnt                        // PRAZO
				SUS->US_CPCNPJ  := cCNPJ                            // COPIA DO CNPJ
				SUS->US_CPCPF   := cCpfSocio                        // COPIA DO CPF
				SUS->US_CPATA   := cEstAta                          // COPIA DA ATA
				SUS->US_CPCONTR := cContSoc                         // COPIA DO CONTRATO
				SUS->US_CPRG    := cRgSocios                        // COPIA DO RG
				SUS->US_CPIND   := cDecFirm                         // COPIA DA
				SUS->US_CPRES   := cCompSoc                         // COPIA DA
				SUS->US_CPOUTR  := cOutros                          // COPIA DE OUTROS DOCUMENTOS
				SUS->US_POTENCI := cPotenc                          // POTENCIAL
				SUS->US_DTANIVE := STOD(cAniver)                    // DATA DO ANIVERSARIO DO CONTATO
				SUS->US_VEND    := cVend                            // CODIGO DO VENDEDOR

				Msunlock("SUS")

				CONFIRMSX8()

			else
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F.

				oJson:set(aObj)

				oJson:toJson()

				self:SetResponse(oJson)

				Return .F.
			EndIf

		Else
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)

			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.
		Endif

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

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Erro ']   :=  400
		aObj[Len(aObj)]['retorno'] :=  .F.

		oJson:set(aObj)
		oJson:toJson()

		self:SetResponse(oJson)

		Return .F.
	endif

Return .T.

