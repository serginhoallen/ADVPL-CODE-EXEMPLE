#INCLUDE "TOTVS.CH"
#Include 'Protheus.ch'


User Function FA040GRV()
	Local aArea    := FWGetArea()
	Local cPortador := ""
	Local cFiliLog  := ""

	// Parâmetros para portadores de Contas a Receber por filial
	local cPortR01 := SuperGetMV("PC_FINR1", .F., "001")  // Filial 01 - CONTAS A RECEBER
	local cPortR02 := SuperGetMV("PC_FINR2", .F., "341")  // Filial 02 - CONTAS A RECEBER
	local cPortR03 := SuperGetMV("PC_FINR3", .F., "001")  // Filial 03 - CONTAS A RECEBER

	// Obtém a filial logada
	cFiliLog := FWCodFil()


	Do Case
	Case cFiliLog == "01"
		RecLock("SE1",.F.)
		SE1->E1_PORTADO := cPortR01
		MsUnlock()
	Case cFiliLog == "02"
		RecLock("SE1",.F.)
		SE1->E1_PORTADO := cPortR02
		MsUnlock()
	Case cFiliLog == "03"
		RecLock("SE1",.F.)
		SE1->E1_PORTADO := cPortR03
		MsUnlock()
	Otherwise
		// Filial não mapeada - usa padrão da filial 01
		cPortador := ""
	EndCase



	FWRestArea(aArea)

Return
