#Include 'Protheus.ch'

User Function DLATUDCF()
	Local aArea		:= GetArea()
	Local cAliasOrig:= ParamIXB[01]
	Local cOrigem	:= ParamIXB[02]
	Local cServico	:= ParamIXB[03]
	Local cDoc		:= ParamIXB[04]
	Local cSerie	:= ParamIXB[05]
	Local cCliFor	:= ParamIXB[06]
	Local cLoja		:= ParamIXB[07]
	Local cProduto	:= ParamIXB[08]
	Local cArmazem	:= ParamIXB[09]
	Local cNumSeq	:= ParamIXB[10]
	Local nQuant	:= ParamIXB[11]
	Local cUFCid	:= ""
	Local cTransp	:= ""
	Local cMAviso	:= ""
	Local cDescP	:= ""

	SB1->(DbSetOrder(1))
	SB1->(MsSeek(xFilial("SB1") + cProduto ))
	cDescP := SB1->B1_DESC

	do Case
	Case cAliasOrig  == "DBN"
	Case cAliasOrig  == "SC9"
		cDoc := PadR(cDoc, Len(SC9->C9_PEDIDO))

		SC5->(DbSetOrder(1))
		SC5->(MsSeek(xFilial("SC5") + cDoc))
		IF SC5->C5_TIPO $ "DB"
			SA2->(DbSetOrder(1))
			SA2->(MsSeek(xFilial("SA2") + cCliFor + cLoja))
			cUFCid := SA2->A2_EST + " - " + Alltrim(SA2->A2_MUN)
		else
			SA1->(DbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1") + cCliFor + cLoja))
			cUFCid := SA1->A1_EST + " - " + Alltrim(SA1->A1_MUN)
		endif
		IF !Empty(SC5->C5_TRANSP)
			SA4->(DbSetOrder(1))
			SA4->(MsSeek(xFilial("SA4") + SC5->C5_TRANSP))
			cTransp := SA4->A4_NREDUZ
		endif
		cMAviso := SC5->C5_MAVISO

	Case cAliasOrig  == "SD1"
		cDoc   := PadR(cDoc, Len(SD1->D1_DOC))
		cSerie := PadR(cSerie, Len(SD1->D1_SERIE))

		SF1->(DbSetOrder(1))
		SF1->(MsSeek(xFilial("SC5") + cDoc + cSerie + cCliFor + cLoja))
		IF SF1->F1_TIPO $ "DB"
			SA2->(DbSetOrder(1))
			SA2->(MsSeek(xFilial("SA2") + cCliFor + cLoja))
			cUFCid := SA2->A2_EST + " - " + Alltrim(SA2->A2_MUN)
		else
			SA1->(DbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1") + cCliFor + cLoja))
			cUFCid := SA1->A1_EST + " - " + Alltrim(SA1->A1_MUN)
		endif
		IF !Empty(SD1->D1_TRANSP)
			SA4->(DbSetOrder(1))
			SA4->(MsSeek(xFilial("SA4") + SD1->D1_TRANSP))
			cTransp := SA4->A4_NREDUZ
		endif
	Case cAliasOrig  == "SDA"
	Case cAliasOrig  == "SD3"
	Case cAliasOrig  == "SDB"
	Case cAliasOrig  == "SD2"
	Case cAliasOrig  == "DCF"
	End Case

	IF Empty(DCF->DCF_MHORA)
		RecLock("DCF",.F.)
		DCF->DCF_MHORA	:= Left(Time(),5)
		DCF->DCF_UFCID	:= cUFCid
		DCF->DCF_TRANSP	:= cTransp
		DCF->DCF_MAVISO	:= cMAviso
		DCF->DCF_MDPROD	:= cDescP
		MsUnLock()
	endif


	RestArea(aArea)
Return

