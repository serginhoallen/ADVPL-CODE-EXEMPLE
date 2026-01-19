#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #####################################################################################################
// --------------------------------------------------------------------------------------             ##
// Fonte: ModelRest 1.PRW                                                                             ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                               ##
// --------------------------------------------------------------------------------------             ##
// Autor.....: Sérgio Simões - Sosys Business Insight                                                 ##
// Data......: 12/04/2024                                                                             ##
// Objetivo..: API Envia Clientes exclusivos concorrência Novos, Alterados, convertidos, prospectados ##
//                                                                                                    ##
// ---------------------------------------------------------------------------------------            ##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436                      ##
//                https://jsonformatter.curiousconcept.com/#                                          ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/              ##
//                                                                                                    ##
// #####################################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CLICNACP DESCRIPTION 'Clientes Concorrencia novos, alt, convert, prospect'
	WSMETHOD POST DESCRIPTION "Clientes Concorrencia novos, alt, convert, prospect" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CLICNACP"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CLICNACP
	Local jPostJson   := JsonObject():new() // Inicia o objeto json
	Local cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Local lRet        := .F.
	Local _lImpConc   := .F.
	Local lTroca      := .F.
	Local _tmpCod     := ""
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()

	Static cId        := ""
	Static cRotina    := "CLICNACP"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "Clientes Concorrencia novos, alt, convert, prospect"
	Static cObs       :=  ""
	Static cTipo      :=  "POST"
	Static cStatus    :=  "2"
	Static cJson      :=  ""
	Static cRet       :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	if ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON." )
		lOk := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		self:SetResponse("Nao foi possivel processar a estrutura JSON.")
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Endif

	If (jPostJson:hasProperty('Codigo')) .AND. (ValType(jPostJson['Codigo']) == 'C' )

		cTipo     := jPostJson['Tipo']
		cCliente  := jPostJson['Codigo']
		cVendedor := jPostJson['Vendedor']
		cNome     := jPostJson['Nome']
		cFant     := jPostJson['Fantasia']
		cEnder    := jPostJson['Ender']
		cContato  := jPostJson['Contato']
		cBairro   := jPostJson['Bairro']
		cCidade   := jPostJson['Cidade']
		cUF       := jPostJson['UF']
		cFone1    := jPostJson['Fone1']
		cNumInsc  := jPostJson['NumInsc']
		cNumCNPJ  := jPostJson['NumCNPJ']
		cIdTab    := jPostJson['IdTab']
		cLimValor := val(jPostJson['LimValor'])
		cMail     := jPostJson['Mail']
		cCEP      := jPostJson['CEP']
		cCanal    := jPostJson['Canal']
		cFone2    := jPostJson['Fone2']
		cFone3    := jPostJson['Fone3']
		cInscMun  := jPostJson['InscMun']
		cSocio1   := jPostJson['Socio1']
		cCPFsoc1  := jPostJson['CPFsocio1']
		cSocio2   := jPostJson['Socio2']
		cCPFsoc2  := jPostJson['CPFsocio2']
		cBanco    := jPostJson['banco']
		cAgencia  := jPostJson['agencia']
		cConta    := jPostJson['conta']
		cFreq     := jPostJson['frequencia']
		dPrazo    := jPostJson['PrazoDeEntr']
		cCNPJ     := jPostJson['CNPJ']
		cCPFsoc   := jPostJson['CPFsocios']
		cEstAta   := jPostJson['estatuto_ata']
		cContrSoc := jPostJson['contratosocial']
		cRGsocios := jPostJson['RGsocios']
		cDecFirIn := jPostJson['decfirmind']
		cCmpRessC := jPostJson['comprressoc']
		cOutros   := jPostJson['outros']
		cPotenc   := jPostJson['Potencial']
		cConAniv  := jPostJson['ConAniver']
		cPoss     := jPostJson['Poss']
		cAcao     := jPostJson['Acao']
		cConquis  := jPostJson['Conquista']
		cFaixa    := jPostJson['Faixa']
		cImp      := jPostJson['Imprime']

		if Empty(cCliente)

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)

			oJson:toJson()

			self:SetResponse(oJson)

			Return .F.

		endif

		DO CASE

		CASE cTipo == "C"

			if !Empty(cCliente)

				DbSelectArea("SZH")
				DbSetOrder(3)
				If !(DbSeek(xFilial("SZH")+cNumCNPJ))
					Dbselectarea("SZH")
					RecLock("SZH",.T.)
					SZH->ZH_FILIAL  := xFilial("SZH")
					SZH->ZH_CODIGO  := GETSXENUM("SZH", "ZH_CODIGO")
					_tmpCod := SZH->ZH_CODIGO
					If !Empty(cNome)
						SZH->ZH_NOME    := cNome
					EndIf
					If !Empty(cFant)
						SZH->ZH_NREDUZ  := cFant
					EndIf
					If !Empty(cEnder)
						SZH->ZH_END     := cEnder
					EndIf
					If !Empty(cContato)
						SZH->ZH_CONTATO := cContato
					EndIf
					If !Empty(cBairro)
						SZH->ZH_BAIRRO  := cBairro
					EndIf
					If !Empty(cCidade)
						SZH->ZH_MUN     := cCidade
					EndIf
					If !Empty(cUF)
						SZH->ZH_UF      := cUF
					EndIf
					If !Empty(cFone1)
						SZH->ZH_TEL     := cFone1
					EndIf
					If !Empty(cInscMun)
						SZH->ZH_INSCR   := cInscMun
					EndIf
					If !Empty(cNumCNPJ)
						SZH->ZH_CGC     := cNumCNPJ
					EndIf
					If !Empty(cIdTab)
						SZH->ZH_COND    := cIdTab
					EndIf
					If !Empty(cLimValor)
						SZH->ZH_LC      := cLimValor
					EndIf
					If !Empty(cMail)
						SZH->ZH_EMAIL   := cMail
					EndIf
					If !Empty(cCEP) .And. cCEP != "00000000"
						SZH->ZH_CEP     := cCEP
					EndIf
					If !Empty(cCanal)
						SZH->ZH_CANAL   := cCanal
					EndIf
					If !Empty(cFone2)
						SZH->ZH_TEL1    := cFone2
					EndIf
					If !Empty(cFone3)
						SZH->ZH_TEL2    := cFone3
					EndIf
					If !Empty(cInscMun)
						SZH->zh_inscrm  := cInscMun
					EndIf
					If !Empty(cSocio1)
						SZH->zh_socio1  := cSocio1
					EndIf
					If !Empty(cCPFsoc1)
						SZH->zh_cpfsoc1 := cCPFsoc1
					EndIf
					If !Empty(cSocio2)
						SZH->zh_socio2  := cSocio2
					EndIf
					If !Empty(cCPFsoc2)
						SZH->zh_cpfsoc2 := cCPFsoc2
					EndIf
					If !Empty(cBanco)
						SZH->zh_nombco  := cBanco
					EndIf
					If !Empty(cAgencia)
						SZH->zh_numage  := cAgencia
					EndIf
					If !Empty(cConta)
						SZH->zh_numcta  := cConta
					EndIf
					If !Empty(cFreq)
						SZH->zh_frequen := right(cFreq, 1)
					EndIf
					If !Empty(dPrazo)
						SZH->zh_prazo   := strzero(val(dPrazo) , 6)
					EndIf
					If !Empty(cCNPJ)
						SZH->zh_cpcnpj  := cCNPJ
					EndIf
					If !Empty(cCPFsoc)
						SZH->zh_cpcpf   := cCPFsoc
					EndIf
					If !Empty(cEstAta)
						SZH->zh_cpata   := cEstAta
					EndIf
					If !Empty(cContrSoc)
						SZH->zh_cpcontr := cContrSoc
					EndIf
					If !Empty(cRGsocios)
						SZH->zh_cprg    := cRGsocios
					EndIf
					If !Empty(cDecFirIn)
						SZH->zh_cpind   := cDecFirIn
					EndIf
					If !Empty(cCmpRessC)
						SZH->zh_cpres   := cCmpRessC
					EndIf
					If !Empty(cOutros)
						SZH->zh_cpoutr  := cOutros
					EndIf
					If !Empty(cPotenc)
						SZH->zh_potenci  := cPotenc
					EndIf
					If !Empty(cConAniv)
						SZH->zh_aniver   := STOD(cConAniv)
					EndIf
					If !Empty(cPoss)
						SZH->zh_posscnq  := cPoss
					EndIf
					If !Empty(cAcao)
						SZH->zh_actvend  := cAcao
					EndIf
					If !Empty(cConquis)
						SZH->zh_vlctrcq  := cConquis
					EndIf
					If !Empty(cFaixa)
						SZH->zh_faixavl  := cFaixa
					EndIf
					SZH->ZH_VEND         := cVendedor
					MsUnlock("SZH")
					lTroca := .T.
					CONFIRMSX8()

					//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
					if lTroca
						cImp := _tmpCod+SPACE(1)+"C"
					Endif

				Else
					//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
					cImp := _tmpCod+SPACE(1)+"V"
				End If

			End If

		CASE cTipo == "A" //ALTERACAO DE CADASTRO DE CLIENTE DA CONCORRENCIA

			If alltrim(cNumCNPJ) == "87831020000192"
				ConOut("CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO")
				self:SetResponse("CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO")
				Return
			End If

			_aAreaTmp := GetArea()
			Dbselectarea("SZH")
			Dbsetorder(3)
			If DbSeek(xFilial("SZH")+cNumCNPJ)
				RecLock("SZH",.F.)
				_tmpCod := SZH->ZH_CODIGO
				If !Empty(cNome)
					SZH->ZH_NOME    := cNome
				End If
				If !Empty(cFant)
					SZH->ZH_NREDUZ  := cFant
				End If
				If !Empty(cEnder)
					SZH->ZH_END     := cEnder
				End If
				If !Empty(cContato)
					SZH->ZH_CONTATO := cContato
				End If
				If !Empty(cBairro)
					SZH->ZH_BAIRRO  := cBairro
				End If
				If !Empty(cCidade)
					SZH->ZH_MUN     := cCidade
				End If
				If !Empty(cUF)
					SZH->ZH_UF      := cUF
				End If
				If !Empty(cFone1)
					SZH->ZH_TEL     := cFone1
				End If
				If !Empty(cIdTab)
					SZH->ZH_COND    := cIdTab
				End If
				If !Empty(cLimValor)
					SZH->ZH_LC      := cLimValor
				End If
				If !Empty(cMail)
					SZH->ZH_EMAIL   := cMail
				End If
				If !Empty(cCEP) .And. cCEP != "00000000"
					SZH->ZH_CEP     := cCEP
				End If
				If !Empty(cCanal)
					SZH->ZH_CANAL   := cCanal
				End If
				If !Empty(cFone2)
					SZH->ZH_TEL1    := cFone2
				End If
				If !Empty(cFone3)
					SZH->ZH_TEL2    := cFone3
				End If
				If !Empty(cInscMun)
					SZH->ZH_INSCRM  := cInscMun
				End If
				If !Empty(cSocio1)
					SZH->ZH_SOCIO1  := cSocio1
				End If
				If !Empty(cCPFsoc1)
					SZH->ZH_CPFSOC1 := cCPFsoc1
				End If
				If !Empty(cSocio2)
					SZH->ZH_SOCIO2  := cSocio2
				End If
				If !Empty(cCPFsoc2)
					SZH->ZH_CPFSOC2 := cCPFsoc2
				End If
				If !Empty(cBanco)
					SZH->ZH_NOMBCO  := cBanco
				End If
				If !Empty(cAgencia)
					SZH->ZH_NUMAGE  := cAgencia
				End If
				If !Empty(cConta)
					SZH->ZH_NUMCTA  := cConta
				End If
				If !Empty(cFreq)
					SZH->ZH_FREQUEN := right(cFreq, 1)
				End If
				If !Empty(dPrazo)
					SZH->ZH_PRAZO   := strzero(val(dPrazo) , 6)
				End If
				If !Empty(cCNPJ)
					SZH->ZH_CPCNPJ  := cCNPJ
				End If
				If !Empty(cCPFsoc)
					SZH->ZH_CPCPF   := cCPFsoc
				End If
				If !Empty(cEstAta)
					SZH->ZH_CPATA   := cEstAta
				End If
				If !Empty(cContrSoc)
					SZH->ZH_CPCONTR := cContrSoc
				End If
				If !Empty(cRGsocios)
					SZH->ZH_CPRG    := cRGsocios
				End If
				If !Empty(cDecFirIn)
					SZH->ZH_CPIND   := cDecFirIn
				End If
				If !Empty(cCmpRessC)
					SZH->ZH_CPRES   := cCmpRessC
				End If
				If !Empty(cOutros)
					SZH->ZH_CPOUTR  := cOutros
				End If
				If !Empty(cPotenc)
					SZH->ZH_POTENCI  := cPotenc
				End If
				If !Empty(cConAniv)
					SZH->ZH_ANIVER   := STOD(cConAniv)
				End If
				If !Empty(cPoss)
					SZH->ZH_POSSCNQ  := cPoss
				End If
				If !Empty(cAcao)
					SZH->ZH_ACTVEND  := cAcao
				End If
				If !Empty(cConquis)
					SZH->ZH_VLCTCRQ  := cConquis
				End If
				If !Empty(cFaixa)
					SZH->ZH_FAIXAVL  := cFaixa
				End If
				SZH->ZH_VEND       := cVendedor
				lTroca := .T.
				Msunlock("SZH")


				CONFIRMSX8()

				//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
				if lTroca
					cImp := _tmpCod+SPACE(1)+"C"
				Endif

			End If

			RestArea(_aAreaTmp)

		CASE cTipo == "K" //CONCORRENTE CONVERTIDO PARA A KIBON

			//CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO
			If alltrim(cNumCNPJ) == "87831020000192"
				//	DbSkip()
				ConOut("CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO")
				self:SetResponse("CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO")
				return
			End If

			//QUANDO CONVERTER CLIENTE RETIRAR DO CADASTRO
			//DE CLIENTES DA CONCORRENCIA
			_aAreaTmp2 := GetArea()
			Dbselectarea("SZH")
			Dbsetorder(1)
			If DbSeek(xFilial("SZH")+cCliente)
				RecLock("SZH",.F.)
				DbDelete()
				MsUnlock("SZH")
			End If
			RestArea(_aAreaTmp2)

			// CONCORRENTE CONVERTIDO PARA KIBON (INCLUIR NO CADASTRO DE PROSPECT)
			_aAreaTmp := GetArea()
			DbSelectArea("SUS")
			DbSetOrder(4)
			If !(DbSeek(xFilial("SUS")+cNumCNPJ))
				RecLock("SUS",.T.)
				SUS->US_FILIAL  := xFilial("SUS")
				SUS->US_COD     := GETSXENUM("SUS", "US_COD")
				_tmpCod         := SUS->US_COD
				SUS->US_LOJA    := "01"
				SUS->US_NOME    := cNome
				SUS->US_NREDUZ  := cFant
				SUS->US_TIPO    := "R"
				SUS->US_END     := cEnder
				SUS->US_CONTATO := cContato
				SUS->US_BAIRRO  := cBairro
				SUS->US_MUN     := cCidade
				SUS->US_EST     := cUF
				SUS->US_TEL     := cFone1
				SUS->US_INSCR   := cInscMun
				SUS->US_CGC     := cNumCNPJ
				SUS->US_COND    := cIdTab
				SUS->US_LC      := cLimValor
				SUS->US_EMAIL   := cMail
				SUS->US_CEP     := cCEP
				SUS->US_CANAL   := cCanal
				SUS->US_TEL1    := cFone2
				SUS->US_TEL2    := cFone3
				SUS->US_INSCRM  := cInscMun
				SUS->US_SOCIO1  := cSocio1
				SUS->US_CPF1    := cCPFsoc1
				SUS->US_SOCIO2  := cSocio2
				SUS->US_CPF2    := cCPFsoc2
				SUS->US_NOMBCO  := cBanco
				SUS->US_NUMAGE  := cAgencia
				SUS->US_NUMCTA  := cConta
				SUS->US_FREQUEN := RIGHT(cFreq,1)
				SUS->US_PRAZO   := STRZERO(VAL(dPrazo), 6)
				SUS->US_CPCNPJ  := cCNPJ
				SUS->US_CPCPF   := cCPFsoc
				SUS->US_CPATA   := cEstAta
				SUS->US_CPCONTR := cContrSoc
				SUS->US_CPRG    := cRGsocios
				SUS->US_CPIND   := cDecFirIn
				SUS->US_CPRES   := cCmpRessC
				SUS->US_CPOUTR  := cOutros
				SUS->US_POTENCI := cPotenc
				SUS->US_DTANIVE := STOD(cConAniv)
				SUS->US_VEND    := cVendedor
				Msunlock("SUS")

				lTroca := .T.

				CONFIRMSX8()

				//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
				if lTroca
					cImp := _tmpCod+SPACE(1)+"C"
				Endif

			End If

			RestArea(_aAreaTmp)

		END CASE

		_lImpConc := .T.

		lRet  := .T.

	End Do

	jPostJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := cCliente
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aResp := {"True"}

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno'] :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	else
		cStatus :=  "1"
		cId := cCliente
		cObs:= "Json vazio"
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

Return .T.
