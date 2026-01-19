/*/{Protheus.doc} ECCTBM02
Função para contabilização de itens do documento de entrada com rateio por centro de custo.
    @type  Function
    @author Eder Fernandes
    @since 23/04/2021
    @version P12
/*/
User Function ECCTBM02()

	Local aAreaAnt      := GetArea()
	Local aAreaSD1      := SD1->(GetArea())
	Local aAreaSDE      := SDE->(GetArea())
	Local nVlrContab    := 0
	Local nVlrDif       := 0
	Local cQuery        := ""
	Local cAliasTmp     := GetNextAlias()

	IF SD1->D1_RATEIO == '1'

		//SDE9901 : DE_FILIAL, DE_DOC, DE_SERIE, DE_FORNECE, DE_LOJA, DE_ITEMNF, DE_ITEM, R_E_C_N_O_, D_E_L_E_T_
		cQuery  := " SELECT MAX(SDE.R_E_C_N_O_) MAXRECNO"
		cQuery  += "     , ROUND(SUM((DE_PERC / 100) * (D1_TOTAL + D1_VALIPI + D1_VALFRE - D1_VALDESC)) " // 01/07/2021 - Eder Fernandes - Atualizado para calcular frete e desconto por item
		cQuery  += 	" 	 - SUM(ROUND((DE_PERC / 100) * (D1_TOTAL + D1_VALIPI + D1_VALFRE - D1_VALDESC),2)),2) DIFERENCA "  // 01/07/2021
		cQuery  += " FROM " + RETSQLNAME("SDE") + " SDE "
		cQuery  += "    INNER JOIN " + RETSQLNAME("SD1") + " SD1 ON "
		cQuery  += "    	D1_FILIAL = DE_FILIAL AND D1_DOC = DE_DOC AND D1_SERIE = DE_SERIE AND "
		cQuery  += "    	D1_FORNECE = DE_FORNECE AND D1_LOJA = DE_LOJA AND "
		cQuery  += "    	DE_ITEMNF = D1_ITEM AND SD1.D_E_L_E_T_ = SDE.D_E_L_E_T_
		cQuery  += " WHERE SDE.D_E_L_E_T_   = ' ' "
		cQuery  += "    AND DE_FILIAL   = '" + XFILIAL("SDE") + "' "
		cQuery  += "    AND DE_DOC      = '" + SDE->DE_DOC + "' "
		cQuery  += "    AND DE_SERIE    = '" + SDE->DE_SERIE + "' "
		cQuery  += "    AND DE_FORNECE  = '" + SDE->DE_FORNECE + "' "
		cQuery  += "    AND DE_LOJA     = '" + SDE->DE_LOJA + "' "
		
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), cAliasTmp, .F., .T.)

		If !(cAliasTmp)->(Eof())
			If (cAliasTmp)->(MAXRECNO) == SDE->(RECNO())
				nVlrDif := (cAliasTmp)->DIFERENCA
			Endif
			nVlrContab := ((SDE->DE_PERC / 100) * (SD1->D1_TOTAL + SD1->D1_VALIPI + SD1->D1_VALFRE - SD1->D1_VALDESC)) + nVlrDif // 01/07/2021 - Eder Fernandes - Atualizado para calcular frete e desconto por item
		Endif
	EndIf

	RestArea(aAreaSD1)
	RestArea(aAreaSDE)
	RestArea(aAreaAnt)


Return (nVlrContab)
