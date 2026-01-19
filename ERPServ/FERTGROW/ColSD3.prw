User function ColSD3()
	
    local cAliasNew := GetNextAlias()
	local cQRY := ""
	local cD3TM := ""

	cQRY := " SELECT D3_TM"
	cQRY += " FROM "+RetSqlName("SD3")+" D3"
	cQRY += " WHERE D3_NUMSA = '"+Alltrim(SCP->CP_NUM)+"'"
	cQRY += " AND D3_ITEMSA = '"+Alltrim(SCP->CP_ITEM)+"'"
	cQRY += " AND D3.D_E_L_E_T_<>'*' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQRY),cAliasnew,.T.,.T.) //entra na query

	cD3TM := ALLTRIM((cAliasnew)->D3_TM)

Return cD3TM
