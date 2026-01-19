#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
// INCLUIR CHAMADA DESTE FONTE NO M460FIM   -ASSIS 161220 1940
User function M460FIML
	Local aAlias    := GetArea()
	Local cMVPort   := PadR(AllTrim(SuperGetMV("SL_PORTAUT", .F., "", xFilial())), TamSX3("A6_COD")[01])
	Local cMVAget   := PadR(AllTrim(SuperGetMV("SL_AGETAUT", .F., "", xFilial())), TamSX3("A6_AGENCIA")[01])
	Local cMVCont   := PadR(AllTrim(SuperGetMV("SL_CONTAUT", .F., "", xFilial())), TamSX3("A6_NUMCON")[01])
	Local aSpeedRet
	Local aMsg      := {}
	Local cDoc      := ""
	Local cSerie    := ""
	Local cCodCli   := ''
	Local cLoja     := ''
	Local cFunCham  := AllTrim(Upper(ProcName(3)))
	Local cImprime  := ""
	Local lErrTran  := .F.
	if cEmpAnt == '02'
		cCodCli  := SF2->F2_CLIENTE
		cLoja    := SF2->F2_LOJA
		cCond    := SF2->F2_COND
		cEmail   := SA1->A1_EMAIL
		cDoc     := SF2->F2_DOC
		cSerie   := SF2->F2_SERIE
		nREcSF2  := SF2->(RECNO())
		If cFunCham == "MA410PVNFS"   .or.  cFunCham == "MAPVLNFS" //cFunCham == "MA410PVNFS" ## Prep. Doc na Tela do PV. Inclui boleto e imprime
		ElseIF cFunCham == "MA460PROC" // ## Prep. Doc na Tela do Faturamento. Inclui Boleto
		Else
			Return
		Endif
	endif
	//MaPvlNfs2
	RestArea(aAlias)
Return


