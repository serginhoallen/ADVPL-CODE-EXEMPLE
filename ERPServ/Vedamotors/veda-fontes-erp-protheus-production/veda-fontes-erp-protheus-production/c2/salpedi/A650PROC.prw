#Include "Protheus.ch"

//Ponto de entrada executado apos geracao das intermediarias e locks de tabelas
User Function A650PROC()
	Local aArea := GetArea()
	Local aAreaSC2 := SC2->(GetArea())
	Local aAreaSC1 := SC1->(GetArea())
	Local nX := 0
//msgalert("A650PROC")                                      
	
	If Type("_S_C_2_Temp") == "A"

		For nX := 1 To Len(_S_C_2_Temp)

			C2SC2(_S_C_2_Temp[nX])

		Next nX

	EndIf
	
	RestArea(aAreaSC1)
	RestArea(aAreaSC2)
	RestArea(aArea)

Return

//Percorre a op e todas as intermediarias
Static Function C2SC2(nRecNo)

	Local cChave := ""

	DbSelectArea("SC2")
	DbGoTo(nRecno)
	
	C2SC1()

Return

//Percorre todas as colicitacoes de compras para a OP
Static Function C2SC1()

	Local cChave := AllTrim(xFilial("SC1")+SC2->(C2_NUM + C2_ITEM + C2_SEQUEN))
	Local _cQuery := ""
	local _cAlias := GetNextAlias()
	
	_cQuery += " Select * From " + RetSqlTab("SC1")
	_cQuery += " Where " + RetSqlCond("SC1")
	_cQuery += " And Left(C1_OP, 6) = '" + SC2->C2_NUM + "' "
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,_cQuery),_cAlias,.T.,.F.)
	
	While (_cAlias)->(!EoF()) .and. left((_cAlias)->C1_OP,6) == SC2->C2_NUM
		
		U_C2COMA01((_cAlias)->C1_PRODUTO,,.T.,(_cAlias)->C1_QUANT)

		(_cAlias)->(DbSkip())
	enddo

//	DbSelectArea("SC1")
//	DbSetOrder(4)//C1_FILIAL+C1_OP+C1_NUM+C1_ITEM
//	DbGoTop()
//	DbSeek(cChave)

//	While SC1->(!EoF()) .And. AllTrim(SC1->(C1_FILIAL + C1_OP)) == cChave
//	
//		U_C2COMA01(SC1->C1_PRODUTO,,.T.,SC1->C1_QUANT)
//		
//		SC1->(DBSkip())
//		
//	EndDo

Return
