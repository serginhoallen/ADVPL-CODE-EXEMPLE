#Include 'Protheus.ch'

/*/{Protheus.doc} FB904FAT
Rotina que retorna Orçamento ou Pedido de venda bloqueado
@type function
@author Everson da Costa Almeida
@since 01/09/2016
@version 1.0
@param nTipo, numerico, Identifica como orçamento(1) ou pedido de venda(2)
@return aDados, Array de dados com os orçamentos ou pedidos de venda com bloqueio para serem analisados
/*/
User Function FB904FAT( nTipo, _lDir )
	Local aDados := {}
	Local cQuery := ""
	
	dbSelectArea("SA3")
	//SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	SA3->(dbOrderNickName("HDA_SA3"))  // A3_FILIAL + A3_CODUSR
	SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
	
	//se houver mudança na ordem ou quantidade de campos, lembrar de ajustar em todos os locais necessários além da rotina FB102FAT
	
	If nTipo == 1 //orçamento
	
		cQuery += " SELECT " + CRLF
		cQuery += " 	'' AS TCHECK, " + CRLF		
		//cQuery += " 	'' AS STAT, " + CRLF
		cQuery += " 	(CASE " + CRLF		
		cQuery += " 		WHEN SCK.CK_HENVDIR = 'S' AND SCK.CK_XSTATUS ='2' THEN '5' " + CRLF 
		cQuery += " 		ELSE SCK.CK_XSTATUS " + CRLF
		cQuery += " 	END) AS STAT,  " + CRLF		
		cQuery += " 	SCK.CK_NUM, " + CRLF
		cQuery += " 	SCK.CK_ITEM, " + CRLF
		cQuery += " 	SCK.CK_PRODUTO, " + CRLF
		cQuery += " 	SB1.B1_DESC, " + CRLF
		cQuery += " 	SCK.CK_PRUNIT, " + CRLF
		cQuery += " 	SCK.CK_PRCVEN, " + CRLF
		cQuery += " 	SCK.CK_DESCONT, " + CRLF
		cQuery += " 	SCJ.CJ_XVEND1, " + CRLF
		cQuery += " 	SA3.A3_NOME AS NOME1, " + CRLF
		cQuery += " 	SCJ.CJ_XVEND2, " + CRLF
		cQuery += " 	SA3_.A3_NOME AS NOME2, " + CRLF
		cQuery += " 	SCJ.CJ_CLIENTE, " + CRLF
		cQuery += " 	SCJ.CJ_LOJA, " + CRLF
		cQuery += " 	SA1.A1_NOME, " + CRLF
		cQuery += " 	SCJ.CJ_EMISSAO, " + CRLF	
		cQuery += " 	SCK.CK_HDRECUS, " + CRLF
		cQuery += " 	SCK.CK_HDAPROV " + CRLF
		cQuery += " FROM " + RetSQLName( "SCJ" ) + " SCJ " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SCK" ) + " SCK " + CRLF
		cQuery += " 		ON SCJ.CJ_NUM = SCK.CK_NUM " + CRLF
		cQuery += " 		AND SCK.CK_FILIAL = '" + xFilial( "SCK" ) + "' " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SB1" ) + " SB1 " + CRLF
		cQuery += " 		ON SCK.CK_PRODUTO = SB1.B1_COD " + CRLF
		cQuery += " 		AND SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SA3" ) + " SA3 " + CRLF
		cQuery += " 		ON SCJ.CJ_XVEND1 = SA3.A3_COD " + CRLF
		cQuery += " 		AND SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SA3" ) + " SA3_ " + CRLF
		cQuery += " 		ON SCJ.CJ_XVEND2 = SA3_.A3_COD " + CRLF
		cQuery += " 		AND SA3_.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SA1" ) + " SA1 " + CRLF
		cQuery += " 		ON SCJ.CJ_CLIENTE = SA1.A1_COD " + CRLF
		cQuery += " 		AND SCJ.CJ_LOJA = SA1.A1_LOJA " + CRLF
		cQuery += " 		AND SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' " + CRLF		
		cQuery += " WHERE SCJ.CJ_FILIAL = '" + xFilial( "SCJ" ) + "' " + CRLF
		cQuery += " AND SCJ.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SCK.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SB1.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SA3.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SA3_.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SA1.D_E_L_E_T_ = '' " + CRLF
		
		// Nao exibe Orcamentos efetivados
		cQuery += " 	AND SCK.CK_NUMPV = '' " + CRLF
		
		// Filtra somente orcamento que ja foram enviado ao diretor
		If _lDir // Com usuario diretor
			cQuery += " 	AND SCK.CK_HENVDIR = 'S' " + CRLF	
			//cQuery += " 	AND IN CK_HDAPROV " + CRLF
		Else  // Com usuario Gestor			
			// Filtra os itens para o Gestor responsavel
			cQuery += " 	AND SCK.CK_HRESPON = '"+ SA3->A3_COD +"' " + CRLF
			//cQuery += " 	AND SCK.CK_HENVDIR <> 'S' " + CRLF				
		EndIf
		
		//1 = Pendente, 2 = Aprovado, 3 = Recusado, 4 = Todos
		If MV_PAR01 == 1		
			If ! _lDir // Com usuario diretor				
				cQuery += " 	AND SCK.CK_XSTATUS = '2' " + CRLF
			Else
				cQuery += " 	AND (SCK.CK_XSTATUS = '2' OR SCK.CK_XSTATUS = '3')  " + CRLF
			EndIf	
		ElseIf MV_PAR01 == 2	 
			cQuery += " 	AND SCK.CK_XSTATUS = '4' " + CRLF
		ElseIf MV_PAR01 == 3	 
			cQuery += " 	AND SCK.CK_XSTATUS = '3' " + CRLF
		Else
			cQuery += " 	AND ( SCK.CK_XSTATUS = '1' OR SCK.CK_XSTATUS = '2' OR SCK.CK_XSTATUS = '3' OR SCK.CK_XSTATUS = '4' ) " + CRLF	
		EndIf					
		cQuery += " ORDER BY SCK.CK_NUM + SCK.CK_ITEM " + CRLF
		
		MemoWrite("C:\TEMP\aaa.txt",cQuery)
				 		
 		aDados := U_Qry2Array(cQuery)
 		If _lDir .And. MV_PAR01 == 1
 			aDados := aClone(fFiltraDir(aDados))	
		Endif 	 		
 	
	Else//pedido de venda
	
		cQuery := " SELECT " + CRLF
		cQuery += " 	'' AS TCHECK, " + CRLF
		//cQuery += " 	'' AS STAT, " + CRLF
		cQuery += " 	(CASE " + CRLF		
		cQuery += " 		WHEN SC6.C6_HENVDIR = 'S' AND SC6.C6_XSTATUS ='2' THEN '5' " + CRLF 
		cQuery += " 		ELSE SC6.C6_XSTATUS " + CRLF
		cQuery += " 	END) AS STAT,  " + CRLF
		cQuery += " 	SC6.C6_NUM, " + CRLF
		cQuery += " 	SC6.C6_ITEM, " + CRLF
		cQuery += " 	SC6.C6_PRODUTO, " + CRLF
		cQuery += " 	SB1.B1_DESC, " + CRLF
		cQuery += " 	SC6.C6_PRUNIT, " + CRLF
		cQuery += " 	SC6.C6_PRCVEN, " + CRLF
		cQuery += " 	SC6.C6_DESCONT, " + CRLF
		cQuery += " 	SC5.C5_VEND1, " + CRLF
		cQuery += " 	SA3.A3_NOME AS NOME1, " + CRLF
		cQuery += " 	SC5.C5_VEND2, " + CRLF
		cQuery += " 	SA3_.A3_NOME AS NOME2, " + CRLF
		cQuery += " 	SC5.C5_CLIENTE, " + CRLF
		cQuery += " 	SC5.C5_LOJACLI, " + CRLF
		cQuery += " 	SA1.A1_NOME, " + CRLF
		cQuery += " 	SC5.C5_EMISSAO, " + CRLF
		cQuery += " 	SC6.C6_HDRECUS, " + CRLF
		cQuery += " 	SC6.C6_HDAPROV " + CRLF
		cQuery += " FROM " + RetSQLName( "SC5" ) + " SC5 " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SC6" ) + " SC6 " + CRLF
		cQuery += " 		ON SC5.C5_NUM = SC6.C6_NUM " + CRLF
		cQuery += " 		AND SC6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SB1" ) + " SB1 " + CRLF
		cQuery += " 		ON SC6.C6_PRODUTO = SB1.B1_COD " + CRLF
		cQuery += " 		AND SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
		//cQuery += " 	INNER JOIN " + RetSQLName( "SA3" ) + " SA3 " + CRLF
		cQuery += " 	LEFT JOIN " + RetSQLName( "SA3" ) + " SA3 " + CRLF //20190329
		cQuery += " 		ON SC5.C5_VEND1 = SA3.A3_COD " + CRLF
		cQuery += " 		AND SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
		cQuery += " 		AND SA3.D_E_L_E_T_ = '' " + CRLF //20190329
		//cQuery += " 	INNER JOIN " + RetSQLName( "SA3" ) + " SA3_ " + CRLF
		cQuery += " 	LEFT JOIN " + RetSQLName( "SA3" ) + " SA3_ " + CRLF //20190329
		cQuery += " 		ON SC5.C5_VEND2 = SA3_.A3_COD " + CRLF
		cQuery += " 		AND SA3_.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
		cQuery += " 		AND SA3_.D_E_L_E_T_ = '' " + CRLF //20190329
		cQuery += " 	INNER JOIN " + RetSQLName( "SA1" ) + " SA1 " + CRLF
		cQuery += " 		ON SC5.C5_CLIENTE = SA1.A1_COD " + CRLF
		cQuery += " 		AND SC5.C5_LOJACLI = SA1.A1_LOJA " + CRLF		
		cQuery += " 		AND SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' " + CRLF		
		cQuery += " WHERE SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
		cQuery += " AND SC5.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SC6.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SB1.D_E_L_E_T_ = '' " + CRLF
		//cQuery += " 	AND SA3.D_E_L_E_T_ = '' " + CRLF - 20190329
		//cQuery += " 	AND SA3_.D_E_L_E_T_ = '' " + CRLF - 20190329
		cQuery += " 	AND SA1.D_E_L_E_T_ = '' " + CRLF		
				
		// Não exibe Pedidos efetivados
		cQuery += " 	AND SC6.C6_NOTA = '' AND  SC6.C6_SERIE = '' " + CRLF
				
		// FIltra somente orcamento que ja foram enviado ao diretor
		If   _lDir // Com usuario diretor
			cQuery += " 	AND SC6.C6_HENVDIR = 'S' " + CRLF				
		Else  // Com usuario Gestor			
			// Filtra os itens para o Gestor responsavel
			cQuery += " 	AND SC6.C6_HRESPON = '"+ SA3->A3_COD +"' " + CRLF
			//cQuery += " 	AND SCK.CK_HENVDIR <> 'S' " + CRLF				
		EndIf
		
		//1 = Pendente, 2 = Aprovado, 3 = Recusado, 4 = Todos
		If MV_PAR01 == 1		
			If ! _lDir // Com usuario diretor	
				cQuery += " 	AND SC6.C6_XSTATUS = '2' " + CRLF
			Else	
				cQuery += " 	AND (SC6.C6_XSTATUS = '2' OR SC6.C6_XSTATUS = '3')  " + CRLF
			EndIf	
		ElseIf MV_PAR01 == 2	 
			cQuery += " 	AND SC6.C6_XSTATUS = '4' " + CRLF
		ElseIf MV_PAR01 == 3	 
			cQuery += " 	AND SC6.C6_XSTATUS = '3' " + CRLF
		Else
			cQuery += " 	AND ( SC6.C6_XSTATUS = '1' OR SC6.C6_XSTATUS = '2' OR SC6.C6_XSTATUS = '3' OR SC6.C6_XSTATUS = '4' ) " + CRLF	
		EndIf
							
		cQuery += " ORDER BY SC6.C6_NUM + SC6.C6_ITEM " + CRLF
		
		MemoWrite("C:\TEMP\aaaaa.txt",cQuery)
 		
 		aDados := U_Qry2Array( cQuery )
 		
 		If _lDir .And. MV_PAR01 == 1 
 			aDados := aClone(fFiltraDir(aDados))	
		Endif
	Endif


Return aDados


Static Function fFiltraDir(_aDados)
	Local aNewDados := {}
	Local nI
	
	For nI := 1 to Len(_aDados)
		//If _aDados[nI,2] $ '1,4' .Or. ( ! __cUserID $ Alltrim(_aDados[nI,18]) .Or. ! __cUserID $ Alltrim(_aDados[nI,19]) )
		If ! __cUserID $ Alltrim(_aDados[nI,18]) .And. ! __cUserID $ Alltrim(_aDados[nI,19])
			aAdd(aNewDados, _aDados[nI])
		EndIf
	Next nI
	
Return aNewDados


