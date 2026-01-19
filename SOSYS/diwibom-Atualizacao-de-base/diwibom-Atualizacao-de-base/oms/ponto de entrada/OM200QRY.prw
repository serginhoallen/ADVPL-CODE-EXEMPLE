                                       

User Function OM200QRY()

Local cQuery     := PARAMIXB[1]
Local aArrayTipo := PARAMIXB[2]
Local cTipo      := ""
Local nX         := 0//-- Carrega String com tipos de cargas selecionados pelo usuário.

//20140926 - usuário de importação    
If SC5->(FieldPos('C5_USRIMP')) > 0
	If !(Upper(UsrRetName(__CUSERID)) $ Upper(SuperGetMV("DW_USRCARG")))				             
	//If MV_PAR20 == 1 
	// TODO Trocar por paraemtro gerar - Sempre dár problema nas conversões... ou criar função para ajustar
	     
		cQuery += " AND C5_USRIMP = '" +__CUSERID+ "' "	
	

	//Endif
	EndIf
Endif	

Return cQuery
