#include 'totvs.ch'

/*/{Protheus.doc} MS170QTD
Altera a quantidade de um produto na geração de Solicitação de Compra por Ponto de Pedido.
@type function
@author TOTVS RS - Bruno Silva
@since 03/02/2016
@version 1.0
@see http://tdn.totvs.com/display/public/PROT/MS170QTD+-+Altera+Quantidade+de+Produto
/*/

// **** Qualquer alterção nas regras desse fonte devem ser replicadas ao fonte MR440QTD
User Function MS170QTD()
	
	Local _aArea     := GetArea()
	Local nQuant     := PARAMIXB		
	Local nQtdPonPed := 0
	Local nQtdEstSeg := 0
	Local nQtdPrdFam := 0
	Local nSaldoFam  := 0
	Local nPedsFam   := 0
	Local nQntOri    := nQuant
	Local nSCsFam    := 0		
	Local lDivis
	
	// Indicador do produto
	dbSelectArea("SBZ") 
	SBZ->(dbSetOrder(1))
	
	// Posiciona na familia do produto
	dbSelectArea("ZB0")
	ZB0->(dbSetOrder(1))
	ZB0->(dbSeek(xFilial("ZB0") + SB1->B1_ZCODFAM ))
					
	// Quantidade de produtos na familia
	nQtdPrdFam := U_QtdProds(ZB0->ZB0_CODIGO)	
	
	// Busca quantidade informada no indicador do produto SBZ, do produto Pai da Familia
	If SBZ->(dbSeek(xFilial("SBZ") + "0000" + Alltrim(SB1->B1_ZCODFAM) + "000"))
		nQtdPonPed := SBZ->BZ_EMIN   // Quantidade Ponto de pedido		
		nQtdEstSeg := SBZ->BZ_ESTSEG // Saldo do estoque de seguranca		
	Else
		Return 0
	EndIf
	
	// Saldo da Familia para a filial
	// Função que retorno o saldo disponível para todos os produtos da familia de todas as filiais
	nSaldoFam := U_GeraTot(ZB0->ZB0_CODIGO,"","Fam", .F., cEmpAnt)	
	
	// Saldo de PC em aberto da familia
	nPedsFam := U_QntPedOP(ZB0->ZB0_CODIGO)
	
	// Saldo de SC em aberto da familia
	nSCsFam := U_QntSCFam(ZB0->ZB0_CODIGO)	
					
	nQuant := (nQtdPonPed + nQtdEstSeg) - ( nSCsFam + nPedsFam + nSaldoFam )	
					
	If nQuant < 0
		nQuant := 0
	Else
		nQuant += 1
		
		// quantidade deve ser divisivel pela quantidade de embalagem
		If SBZ->BZ_QE > 0
			lDivis := nQuant % SBZ->BZ_QE == 0
			While ! lDivis
				nQuant ++
				lDivis := nQuant % SBZ->BZ_QE == 0
			EndDo
		EndIf
	EndIf	

	RestArea(_aArea)

Return nQuant



// Funcao que retorno a quantidade de produtos da familia
User Function QtdProds(cCodFam)
	
	Local nQuant := 0 
	Local cQry
	Local aRet := {}
	
	cQry := " SELECT COUNT(*) FROM " + RetSQLName("SB1") + " SB1 "
	cQry += " WHERE SB1.D_E_L_E_T_ = '' "
	cQry += " AND B1_FILIAL = '"+xFilial("SB1")+"' "
	cQry += " AND B1_ZCODFAM = '"+ cCodFam + "' "
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		nQuant := aRet[1,1]
	EndIf			
Return nQuant



// Retorna a quantidade de PC em aberto da familia
User Function QntPedOP(_cCodFam)
	Local nRet := 0
	Local cQry
	Local aRet
	Local aCods := U_CodProds(_cCodFam) // Retorn os produtos da familia
	Local nX
	
	//U_ShowArray(aCods)
	
	If Len(aCods) > 0
	
		cQry := " SELECT SUM((C7_QUANT - C7_QUJE)) AS QUANT "
		cQry += " FROM " + RetSQLName("SC7") + " SC7 "
		cQry += " WHERE SC7.D_E_L_E_T_ = '' "
		cQry += " AND C7_FILIAL = '" + xFilial("SC7") + "' "	
		cQry += " AND ( "
		
		For nX := 1 To Len(aCods)			
			cQry += " C7_PRODUTO = '" + aCods[nX] + "' " 
			If nX != Len(aCods)
				cQry += " OR "
			EndIf						
		Next	
		cQry += " ) "
			
		//MemoWrite("C:\temp\MS170QTD-QntPedSC.txt", cQry)
		
		aRet := U_Qry2Array(cQry)
		If Len(aRet) > 0 
			nRet := aRet[1,1]
		EndIf	
	
	EndIf 
	
Return nRet


// Retorna a quantidade de SC em aberto da familia
User Function QntSCFam(_cCodFam)
	
	Local nRet := 0
	Local cQry
	Local aRet
	Local aCods := U_CodProds(_cCodFam) // Retorna os produtos da familia
	Local nX
	
	//U_ShowArray(aCods)
	
	If Len(aCods) > 0
	
		cQry := " SELECT SUM((C1_QUANT - C1_QUJE)) AS QUANT "
		cQry += " FROM " + RetSQLName("SC1") + " SC1 "
		
		cQry += "	INNER JOIN "+ RetSQLName("SB1") +" SB1 "
		cQry += " 	ON SB1.D_E_L_E_T_ = '' "
		cQry += " 	AND B1_FILIAL = '"+ xFilial("SB1") +"' "
		cQry += " 	AND B1_COD = C1_PRODUTO "
		cQry += " 	AND B1_ZCODFAM = '"+ _cCodFam +"' "
		//cQry += " 	AND B1_GRUPO = '0000' " // Somente produtos PAI
			
		cQry += " WHERE SC1.D_E_L_E_T_ = '' "
		cQry += " AND C1_FILIAL = '" + xFilial("SC1") + "' "	
		cQry += " AND C1_APROV = 'L' " // APENAS SC LIBERADAS
		
		// So considera parciais se o produo não for PAI 
		cQry += " AND((C1_QUJE > 0 AND B1_GRUPO <> '0000') OR
	 	cQry += "     (C1_QUJE = 0 AND B1_GRUPO  = '0000'))

		MemoWrite("C:\temp\MS170QTD-QntSC.txt", cQry)
		
		aRet := U_Qry2Array(cQry)
		If Len(aRet) > 0 
			nRet := aRet[1,1]
		EndIf	
	
	EndIf 
	
Return nRet


// Funcao que retorno os codigos dos produtos da familia
User Function CodProds(cCodFam)
			
	Local aCods := {} 
	Local cQry
	Local aRet := {}
	Local nI
	Local nX		
	
	cQry := " SELECT B1_COD FROM " + RetSQLName("SB1") + " SB1 "
	cQry += " WHERE SB1.D_E_L_E_T_ = '' "
	cQry += " AND B1_FILIAL = '"+xFilial("SB1")+"' "
	cQry += " AND B1_ZCODFAM = '"+ cCodFam + "' "	
	cQry += " ORDER BY B1_COD "
	
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		For nI := 1 To Len(aRet)
			aAdd(aCods, aRet[nI,1])
		Next
	EndIf	
		
Return aCods



