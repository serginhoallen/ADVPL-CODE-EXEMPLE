/*/{Protheus.doc} ECCTBM03
Função para buscar as contas contabeis relacionadas a frete quando é lançado um CTE 
pela rotina de conhecimento de frete.
@type function
@version 1.0
@author Eder Fernandes
@since 21/07/2021

/*/
User Function ECCTBM03()

	Local aAreaAnt      := GetArea()
	Local aAreaSF1      := SF1->(GetArea())
	Local aAreaSD1      := SD1->(GetArea())
	Local aAreaSDE      := SDE->(GetArea())
	Local cCtaCont      := ""
	Local cQuery        := ""
	Local cAliasTmp     := GetNextAlias()
	Local cClassctb		:= "000054"


	IF  AllTrim(SF1->F1_ESPECIE) == 'CTE'



		cQuery  := " SELECT DISTINCT Z5.Z5_CONTA,CTT.CTT_XCLCTB"
		If SD1->D1_RATEIO <> '1'
			cQuery  += " FROM " + RETSQLNAME("SD1") + " D1 "
			cQuery  += "    INNER JOIN " + RETSQLNAME("CTT") + " CTT ON "
			cQuery  += "    	D1_FILIAL     = '" + XFILIAL("SD1") + "' AND "
			cQuery  += "    	D1_CC         = CTT.CTT_CUSTO            AND "
			cQuery  += "    	D1.D_E_L_E_T_ = CTT.D_E_L_E_T_ "
		Else
			cQuery  += " FROM " + RETSQLNAME("SDE") + " DE "
			cQuery  += "    INNER JOIN " + RETSQLNAME("CTT") + " CTT ON "
			cQuery  += "    	DE_FILIAL     = '" + XFILIAL("SDE") + "' AND "
			cQuery  += "    	DE_CC         = CTT.CTT_CUSTO            AND "
			cQuery  += "    	DE.D_E_L_E_T_ = CTT.D_E_L_E_T_ "
		Endif

		cQuery  += "    INNER JOIN " + RETSQLNAME("SZ5") + " Z5  ON "
		cQuery  += "        Z5.Z5_FILIAL  = '" + XFILIAL("SZ5") + "' AND "
		cQuery  += "        Z5.Z5_CLACCUS = CTT.CTT_XCLCTB           AND"
		cQuery  += "        Z5.D_E_L_E_T_ = CTT.D_E_L_E_T_ "
		cQuery  += " WHERE CTT.D_E_L_E_T_   = ' ' "

		If SD1->D1_RATEIO <> '1'
			cQuery  += "    AND D1_FILIAL     = '" + XFILIAL("SD1") + "' "
			cQuery  += "    AND D1_DOC        = '" + SD1->D1_DOC + "' "
			cQuery  += "    AND D1_SERIE      = '" + SD1->D1_SERIE + "' "
			cQuery  += "    AND D1_FORNECE    = '" + SD1->D1_FORNECE + "' "
			cQuery  += "    AND D1_LOJA       = '" + SD1->D1_LOJA + "' "
		Else
			cQuery  += "    AND DE_FILIAL     = '" + XFILIAL("SDE") + "' "
			cQuery  += "    AND DE_DOC        = '" + SDE->DE_DOC + "' "
			cQuery  += "    AND DE_SERIE      = '" + SDE->DE_SERIE + "' "
			cQuery  += "    AND DE_FORNECE    = '" + SDE->DE_FORNECE + "' "
			cQuery  += "    AND DE_LOJA       = '" + SDE->DE_LOJA + "' "
		Endif
		cQuery  += "    AND Z5.Z5_CLAPROD = '" + cClassctb + "' "

		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), cAliasTmp, .F., .T.)

		If !(cAliasTmp)->(Eof())

			If !Empty((cAliasTmp)->Z5_CONTA)
				cCtaCont := Alltrim((cAliasTmp)->Z5_CONTA)
			Else
				cCtaCont := "N/D"
			Endif

		Endif
	EndIf

	RestArea(aAreaSF1)
	RestArea(aAreaSD1)
	RestArea(aAreaSDE)
	RestArea(aAreaAnt)

Return (cCtaCont)
