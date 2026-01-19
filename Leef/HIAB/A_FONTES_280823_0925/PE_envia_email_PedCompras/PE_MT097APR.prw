User Function MT097APR

	If SCR->CR_TIPO = 'PC' .and. SC7->C7_CONAPRO = 'L'
	    // ALERT("PE MT097APR ")
	   /*	dbSelectArea('SX5')
		dbSetOrder(1) // X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_

		If !(dbSeek(xFilial('SX5') + 'PO' + SC7->C7_NUM))  */

        if !sc7->c7_envmail

     	    // ALERT("PE MT097APR - chamando u_AprovPdfPcEMail ")
			u_AprovPdfPcEMail()

		Endif

	Endif

Return

