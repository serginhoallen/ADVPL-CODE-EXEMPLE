/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT131VAL  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Verificar se a cotação pode ser gerada					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function MT131VAL
	Local cMarca := PARAMIXB[1]
	Local cQuerySC1 := PARAMIXB[2]
	Local cQuery := ''
	Local cMy1Alias := GetNextAlias()
	Local aArea := getArea()
	Local lRet := .T.
		local lRAprSC := GetMV("MV_XAPRSC",,.F.)

	if	!lRAprSC
		return lRet
	endif
	
	dbSelectArea("SC1")
	dbSetOrder(1)

	cQuery := "SELECT * "
	cQuery += "FROM " + RetSqlName("SC1") + " SC1 "
	cQuery += "WHERE SC1.D_E_L_E_T_ = ' ' "
	cQuery += "AND C1_OK = '"+cMarca+"' AND C1_FILIAL = '"+xFilial("SC1")+"' AND C1_COTACAO = ''"
	
	MemoWrite("C:\temp\MT131VAL.txt",cQuery)
	
	cQuery := ChangeQuery(cQuery)
	Iif( Select(cMy1Alias) > 0,(cMy1Alias)->(dbCloseArea()),Nil )
	dbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cMy1Alias, .F., .T. )

	While (cMy1Alias)->(!Eof())
		If IsMark("C1_OK",cMarca)
			If Alltrim((cMy1Alias)->C1_XSTAP) <> '0'
				Help( , , 'Help', ,"A solicitacao "+alltrim((cMy1Alias)->C1_NUM)+" não pode ser selecionada! A solicitacao nao esta aprovada!", 1, 0 )
				lRet := .F.
			EndIf
		EndIf
		(cMy1Alias)->(DbSkip())
	EndDo

	restArea(aArea)
return lRet