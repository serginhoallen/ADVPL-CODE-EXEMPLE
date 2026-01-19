#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "FWEditPanel.CH"

User Function copF22()

	Local cFilOrig := "02041"
	Local cQuery   := ""
	Local cAliasNew:= GetNextAlias()
	//Local aFilDest := {"02021","02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local aFilDest := {"02021"}

	Local nX       := 0
	Local nRec     := 0

	For nX := 1 to Len(aFilDest)

		DbSelectArea("F22")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT * "
		cQuery += " FROM F22000 TAB "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*' "
		cQuery += " AND  TAB.F22_FILIAL  = '"+cFilOrig+"'"
		cQuery += " AND  TAB.F22_CLIFOR  = 'TODOS'"
		cQuery += " AND  TAB.F22_CODIGO  = 'TPP001'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec := (cAliasnew)->(Recno())

			cF22FIL   := aFilDest[nX]
			cF22COD   := (cAliasnew)->F22_CODIGO
			cF22TPART := (cAliasnew)->F22_TPPART
			cF22CLIF  := (cAliasnew)->F22_CLIFOR
			cF22LOJA  := (cAliasnew)->F22_LOJA
			cF22TIPF  := (cAliasnew)->F22_TIPOPF

			if !Empty(cF22COD) .AND. !Empty(cF22TPART)
				DbSelectArea("F22")
				DBSetOrder(2)
				if !dbseek(avkey(cF22FIL,"F22_FILIAL")+avkey(cF22TPART,"F22_TPPART")+avkey(cF22CLIF,"F22_CLIFOR")+avkey(cF22LOJA,"F22_LOJA"))
					Reclock("F22",.T.)
					F22->F22_FILIAL := cF22FIL
					F22->F22_CODIGO := cF22COD
					F22->F22_TPPART := cF22TPART
					F22->F22_CLIFOR := cF22CLIF
					F22->F22_LOJA   := cF22LOJA
					F22->F22_TIPOPF := cF22TIPF
					MsUnlock()
				EndIf
				("F22")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		endDo

		(cAliasnew)->(DbCloseArea())

	Next

	FWAlertSuccess("Processo finalizado!", "F22 Sucesso!")

	//if FWAlertYesNo("Chamar o proximo fontes?", "Seguir?")
	//	u_replcaF20()
	//endif

Return
