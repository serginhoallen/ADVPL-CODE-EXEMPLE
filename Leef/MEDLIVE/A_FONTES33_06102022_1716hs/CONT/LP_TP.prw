#Include "Protheus.ch"

/**
    Função utilizada no lançamento padrão que monta a conta contábil de acordo com o tipo de produto
*/
User Function LP_TP()
	Local nVal

	nVal := "1102020"
	If SB1->B1_TIPO == "HL"
		nVal += "10"
	ElseIf SB1->B1_TIPO == "ME"
		nVal += "11"
	ElseIf SB1->B1_TIPO == "MH"
		nVal += "12"
	ElseIf SB1->B1_TIPO == "MO"
		nVal += "13"
	ElseIf SB1->B1_TIPO == "NU"
		nVal += "14"
	ElseIf SB1->B1_TIPO == "OF"
		nVal += "15"
	ElseIf SB1->B1_TIPO == "ON"
		nVal += "16"
	ElseIf SB1->B1_TIPO == "SA"
		nVal += "17"
	ElseIf SB1->B1_TIPO == "SN"
		nVal += "18"
	ElseIf SB1->B1_TIPO == "SM"
		nVal += "19"
	ElseIf SB1->B1_TIPO == "CM"
		nVal += "20"
	ElseIf SB1->B1_TIPO == "SP"
		nVal += "21"
	ElseIf SB1->B1_TIPO == "IA"
		nVal += "22"
	ElseIf SB1->B1_TIPO == "MM"
		nVal += "24"
	EndIf
Return nVal
