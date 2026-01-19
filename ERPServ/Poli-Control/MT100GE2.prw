#INCLUDE "TOTVS.CH"
#include 'protheus.ch'
#include 'parmtype.ch'

User Function MT100GE2()

	Local aArea    := FWGetArea()
	Local cPortador := ""
	Local cFiliLog  := ""
	Local nOpc      := PARAMIXB[2]
	// Parâmetros para portadores de Contas a Pagar por filial
	local cPortP01 := SuperGetMV("PC_FINP1", .F., "341")  // Filial 01 - CONTAS A PAGAR
	local cPortP02 := SuperGetMV("PC_FINP2", .F., "341")  // Filial 02 - CONTAS A PAGAR
	local cPortP03 := SuperGetMV("PC_FINP3", .F., "001")  // Filial 03 - CONTAS A PAGAR

	// Obtém a filial logada
	cFiliLog := FWCodFil()
	If nOpc == 1 //.. inclusao
		Do Case
		Case cFiliLog == "01"
			RecLock("SE2",.F.)
			SE2->E2_PORTADO := cPortP01
			MsUnlock()
		Case cFiliLog == "02"
			RecLock("SE2",.F.)
			SE2->E2_PORTADO := cPortP02
			MsUnlock()
		Case cFiliLog == "03"
			RecLock("SE2",.F.)
			SE2->E2_PORTADO := cPortP03
			MsUnlock()
		Otherwise
			// Filial não mapeada - usa padrão da filial 01
			cPortador := ""
		EndCase
	Endif

	FWRestArea(aArea)

Return (Nil)


