#Include "Protheus.ch"

//Ponto de entrada executado antes de gerar as intermediarias da OP
User Function MTA650OK()

	Local _cQuery := ""
	Local _cAlias := GetNextAlias()
	Local cEmissao := cValToChar(Year(dDataBase)) + StrZero(Month(dDataBase),2) + StrZero(Day(dDataBase)-1,2)
	                              
	Public _S_C_2_Temp := {}
//msgalert("mta650ok")	
	//Percorre todas as OP's intermediarias e guarda seu RecNo para utilizacao no fonte A650PROC
	_cQuery += "Select R_E_C_N_O_ RecNo From "
	_cQuery += RetSqlName("SC2") + " SC2 "
	_cQuery += "Where D_E_L_E_T_ = '' "
	_cQuery += "And C2_FILIAL = '" + xFilial("SC2") + "' "
	_cQuery += "And C2_BATCH = '' "
	_cQuery += "And C2_DATRF = '' "
	_cQuery += "And C2_EMISSAO >= '" + cEmissao + "' "

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,_cQuery),_cAlias,.T.,.F.)

	While (_cAlias)->(!EoF())

		AADD(_S_C_2_Temp, (_cAlias)->RecNo)

		(_cAlias)->(DbSkip())

	EndDo  
	
	DbSelectArea(_cAlias)
	DbCloseArea()

Return